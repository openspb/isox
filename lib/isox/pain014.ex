defmodule ISOX.PAIN014 do
  @moduledoc """
  Resposta a uma instrução agendada: o participante do pagador aceita ou
  recusa a `ISOX.PAIN013`.

  Versões 2.3 e 2.4 coexistindo. A correlação é por `orgnl_pmt_inf_id` e
  `orgnl_end_to_end_id`.

  O schema só define dois status, `"ACSP"` e `"RJCT"`. Não existe estado
  de fila ou pendência aqui, então não há o que modelar.

  ## Três campos obrigatórios que não são campos

  `InitgPty` é `[0]{14}` no schema, e o grupo original é `[0]{32}` em
  `OrgnlMsgId` e `[0]{8}` em `OrgnlMsgNmId`. São zeros literais exigidos
  pelo XSD, não valores a preencher: a correlação de verdade acontece em
  `OrgnlPmtInfAndSts`, não no grupo.

  ## Regra cruzada que o XSD não expressa

  `rsn_prtry` é obrigatório quando `tx_sts` é `"RJCT"` e proibido quando é
  `"ACSP"`. Confirmado nos quatro exemplos oficiais e validado em
  `encode/3`.

  ## Lote

  `OrgnlPmtInfAndSts` é ilimitado no schema. `encode/3` aceita uma
  mensagem ou uma lista, e `decode/1` devolve uma struct ou uma lista.

  #{ISOX.Dictionary.doc(__MODULE__)}
  """

  alias ISOX.AppHdr
  alias ISOX.Generated.PAIN014.{V2_3, V2_4}

  @type version :: :v2_3 | :v2_4

  defstruct [
    :msg_id,
    :created_at,
    :orgnl_pmt_inf_id,
    :orgnl_end_to_end_id,
    :tx_sts,
    :rsn_prtry,
    :dbtr_dcsn_dt_tm,
    :cdtr_agt_ispb,
    :cdtr_cpf_cnpj
  ]

  @type t :: %__MODULE__{
          msg_id: String.t(),
          created_at: DateTime.t(),
          orgnl_pmt_inf_id: String.t(),
          orgnl_end_to_end_id: String.t(),
          tx_sts: String.t(),
          rsn_prtry: String.t() | nil,
          dbtr_dcsn_dt_tm: DateTime.t(),
          cdtr_agt_ispb: String.t(),
          cdtr_cpf_cnpj: String.t()
        }

  @required_fields [
    :msg_id,
    :created_at,
    :orgnl_pmt_inf_id,
    :orgnl_end_to_end_id,
    :tx_sts,
    :dbtr_dcsn_dt_tm,
    :cdtr_agt_ispb,
    :cdtr_cpf_cnpj
  ]

  @module_by_version %{v2_3: V2_3, v2_4: V2_4}
  @version_by_module Map.new(@module_by_version, fn {v, m} -> {m, v} end)

  @doc """
  Monta o XML (envelope completo, `AppHdr` + `Document`) para a versão
  dada. Aceita 1 mensagem ou uma lista de mensagens (lote: vira vários
  `OrgnlPmtInfAndSts` na mesma `Document`).

  `msg_id`/`created_at` são de `GrpHdr` (uma vez por mensagem XML). Em
  lote, têm que ser iguais em todos os itens da lista.
  """
  @spec encode(t() | [t(), ...], AppHdr.t(), version()) ::
          {:ok, binary()} | {:error, String.t()}
  def encode(%__MODULE__{} = message, %AppHdr{} = header, version) do
    encode([message], header, version)
  end

  def encode([%__MODULE__{} | _] = messages, %AppHdr{} = header, version)
      when version in [:v2_3, :v2_4] do
    with :ok <- validate_all_required(messages),
         :ok <- validate_all_status_consistency(messages),
         :ok <- validate_shared_header(messages) do
      module = Map.fetch!(@module_by_version, version)
      [first | _] = messages

      term = %{
        "AppHdr" => AppHdr.term(header, module.msg_def_idr()),
        "Document" => document_term(first, messages)
      }

      with {:ok, xml} <- module.encode(term) do
        confirm(module, xml)
      end
    end
  end

  @doc """
  Decodifica um XML de pain.014 de volta para a struct, ou
  para uma lista de structs quando a
  mensagem traz mais de um `OrgnlPmtInfAndSts` (lote), para uma lista de
  structs.
  """
  @spec decode(binary()) :: {:ok, t() | [t(), ...], version()} | {:error, term()}
  def decode(xml) when is_binary(xml) do
    with {:ok, module, term} <- ISOX.Registry.decode(xml),
         {:ok, version} <- version_for(module),
         {:ok, message_or_messages} <- struct_from_term(term) do
      {:ok, message_or_messages, version}
    end
  end

  defp version_for(module) do
    case Map.fetch(@version_by_module, module) do
      {:ok, version} -> {:ok, version}
      :error -> {:error, {:not_pain014, module.msg_def_idr()}}
    end
  end

  defp confirm(module, xml) do
    case module.decode(xml) do
      {:ok, _term} -> {:ok, xml}
      {:error, reason} -> {:error, reason}
    end
  end

  defp validate_all_required(messages) do
    Enum.reduce_while(messages, :ok, fn message, :ok ->
      case validate_required(message) do
        :ok -> {:cont, :ok}
        error -> {:halt, error}
      end
    end)
  end

  defp validate_required(message) do
    missing = Enum.filter(@required_fields, &(Map.get(message, &1) in [nil, ""]))

    if missing == [],
      do: :ok,
      else: {:error, "campos obrigatórios ausentes: #{inspect(missing)}"}
  end

  defp validate_all_status_consistency(messages) do
    Enum.reduce_while(messages, :ok, fn message, :ok ->
      case validate_status_consistency(message) do
        :ok -> {:cont, :ok}
        error -> {:halt, error}
      end
    end)
  end

  defp validate_status_consistency(%{tx_sts: "ACSP", rsn_prtry: rsn}) when not is_nil(rsn) do
    {:error, "rsn_prtry não deve ser preenchido quando tx_sts = \"ACSP\""}
  end

  defp validate_status_consistency(%{tx_sts: "RJCT", rsn_prtry: nil}) do
    {:error, "rsn_prtry é obrigatório quando tx_sts = \"RJCT\""}
  end

  defp validate_status_consistency(_message), do: :ok

  defp validate_shared_header([_single]), do: :ok

  defp validate_shared_header([%{msg_id: msg_id, created_at: created_at} | rest]) do
    if Enum.all?(rest, &(&1.msg_id == msg_id and &1.created_at == created_at)) do
      :ok
    else
      {:error, "msg_id/created_at precisam ser iguais em todas as mensagens do lote"}
    end
  end

  defp document_term(first, messages) do
    %{
      "CdtrPmtActvtnReqStsRpt" => %{
        "GrpHdr" => %{
          "MsgId" => first.msg_id,
          "CreDtTm" => format_datetime(first.created_at),
          "InitgPty" => %{
            "Id" => %{"OrgId" => %{"Othr" => %{"Id" => String.duplicate("0", 14)}}}
          }
        },
        "OrgnlGrpInfAndSts" => %{
          "OrgnlMsgId" => String.duplicate("0", 32),
          "OrgnlMsgNmId" => String.duplicate("0", 8)
        },
        "OrgnlPmtInfAndSts" => Enum.map(messages, &orgnl_pmt_inf_and_sts_term/1)
      }
    }
  end

  defp orgnl_pmt_inf_and_sts_term(m) do
    %{
      "OrgnlPmtInfId" => m.orgnl_pmt_inf_id,
      "TxInfAndSts" =>
        %{
          "OrgnlEndToEndId" => m.orgnl_end_to_end_id,
          "TxSts" => m.tx_sts,
          "DbtrDcsnDtTm" => format_datetime(m.dbtr_dcsn_dt_tm),
          "OrgnlTxRef" => %{
            "CdtrAgt" => agent_term(m.cdtr_agt_ispb),
            "Cdtr" => %{"Id" => %{"PrvtId" => %{"Othr" => %{"Id" => m.cdtr_cpf_cnpj}}}}
          }
        }
        |> maybe_put("StsRsnInf", if(m.rsn_prtry, do: %{"Rsn" => %{"Prtry" => m.rsn_prtry}}))
    }
  end

  defp agent_term(ispb), do: %{"FinInstnId" => %{"ClrSysMmbId" => %{"MmbId" => ispb}}}

  defp maybe_put(map, _key, nil), do: map
  defp maybe_put(map, key, value), do: Map.put(map, key, value)

  defp struct_from_term(term) do
    doc = get_in(term, ["Document", "CdtrPmtActvtnReqStsRpt"])
    grp = doc["GrpHdr"]

    case doc["OrgnlPmtInfAndSts"] do
      [orgnl] -> {:ok, orgnl_from_term(grp, orgnl)}
      orgnls -> {:ok, Enum.map(orgnls, &orgnl_from_term(grp, &1))}
    end
  end

  defp orgnl_from_term(grp, orgnl) do
    tx = orgnl["TxInfAndSts"]

    %__MODULE__{
      msg_id: grp["MsgId"],
      created_at: parse_datetime(grp["CreDtTm"]),
      orgnl_pmt_inf_id: orgnl["OrgnlPmtInfId"],
      orgnl_end_to_end_id: tx["OrgnlEndToEndId"],
      tx_sts: tx["TxSts"],
      rsn_prtry: get_in(tx, ["StsRsnInf", "Rsn", "Prtry"]),
      dbtr_dcsn_dt_tm: parse_datetime(tx["DbtrDcsnDtTm"]),
      cdtr_agt_ispb: get_in(tx, ["OrgnlTxRef", "CdtrAgt", "FinInstnId", "ClrSysMmbId", "MmbId"]),
      cdtr_cpf_cnpj: get_in(tx, ["OrgnlTxRef", "Cdtr", "Id", "PrvtId", "Othr", "Id"])
    }
  end

  defp format_datetime(%DateTime{} = dt) do
    dt |> DateTime.truncate(:millisecond) |> DateTime.to_iso8601()
  end

  defp parse_datetime(nil), do: nil

  defp parse_datetime(text) do
    {:ok, dt, _offset} = DateTime.from_iso8601(text)
    dt
  end
end
