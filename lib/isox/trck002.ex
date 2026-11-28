defmodule ISOX.TRCK002 do
  @moduledoc """
  Autorrelato de transferência interna: o participante avisa ao BC um
  pagamento que ele liquidou por dentro, sem passar pelo SPI.

  Versão 1.1. É o chamado book transfer. Independe de pacs.008 e
  pacs.002, e a resposta é uma `ISOX.CAMT025`.

  `TxSts.Sts` tem valor único (`"ACCC"`) e fica fixo: só se reporta o que
  já foi liquidado.

  ## Três regras da planilha que o XSD não expressa

  Validadas em `encode/3`:

  - `cdtr_acct_proxy`, a chave Pix, é obrigatório quando `lcl_instrm` é
    `"DICT"`, `"QRDN"`, `"QRES"`, `"APDN"`, `"APES"` ou `"INIC"`, e
    proibido quando é `"MANU"` ou `"AUTO"`.
  - `cdtr_acct_type` nunca pode ser `"SLRY"`, porque conta-salário não
    recebe pagamento. O XSD aceita porque reusa o mesmo enum de cinco
    opções para os dois lados.
  - `instr_id` presente significa que a transação reportada é uma
    devolução, e devolução exige `lcl_instrm` igual a `"MANU"`.

  ## Prazo e indicador de nível de serviço

  O Manual de Tempos pede 99% dos reportes em até 300 segundos. Isso é
  percentil, não limite por mensagem: reporte atrasado continua sendo
  aceito. O prazo que é regra são os 30 dias.

  ## Lote

  `TrckrStsAndTx/Tx` é ilimitado no schema. `encode/3` aceita uma mensagem
  ou uma lista, e `decode/1` devolve uma struct ou uma lista.

  #{ISOX.Dictionary.doc(__MODULE__)}
  """

  alias ISOX.AppHdr
  alias ISOX.Generated.TRCK002.V1_1

  @type version :: :v1_1

  defstruct [
    :msg_id,
    :created_at,
    :end_to_end_id,
    :instr_id,
    :lcl_instrm,
    :pmt_scnro_prtry,
    :value,
    :reqd_exctn_dt,
    :dbtr_cpf_cnpj,
    :dbtr_acct_id,
    :dbtr_acct_issr,
    :dbtr_acct_type,
    :dbtr_agt_ispb,
    :cdtr_agt_ispb,
    :cdtr_cpf_cnpj,
    :cdtr_acct_id,
    :cdtr_acct_issr,
    :cdtr_acct_type,
    :cdtr_acct_proxy
  ]

  @type t :: %__MODULE__{}

  @required_fields [
    :msg_id,
    :created_at,
    :end_to_end_id,
    :lcl_instrm,
    :pmt_scnro_prtry,
    :value,
    :reqd_exctn_dt,
    :dbtr_cpf_cnpj,
    :dbtr_acct_id,
    :dbtr_acct_type,
    :dbtr_agt_ispb,
    :cdtr_agt_ispb,
    :cdtr_cpf_cnpj,
    :cdtr_acct_id,
    :cdtr_acct_type
  ]

  @module_by_version %{v1_1: V1_1}
  @version_by_module Map.new(@module_by_version, fn {v, m} -> {m, v} end)

  @doc """
  Monta o XML (envelope completo, `AppHdr` + `Document`) para a versão
  dada. Aceita 1 mensagem ou uma lista de mensagens (lote: vira vários
  `Tx` na mesma `Document`).

  `msg_id`/`created_at` são de `GrpHdr` (uma vez por mensagem XML). Em
  lote, têm que ser iguais em todos os itens da lista.
  """
  @spec encode(t() | [t(), ...], AppHdr.t(), version()) ::
          {:ok, binary()} | {:error, String.t()}
  def encode(%__MODULE__{} = message, %AppHdr{} = header, version) do
    encode([message], header, version)
  end

  def encode([%__MODULE__{} | _] = messages, %AppHdr{} = header, version)
      when version in [:v1_1] do
    with :ok <- validate_all_required(messages),
         :ok <- validate_all_business_rules(messages),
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
  Decodifica um XML de trck.002 de volta para a struct, ou
  para uma lista de structs quando a
  mensagem traz mais de um `Tx` (lote), para uma lista de structs.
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
      :error -> {:error, {:not_trck002, module.msg_def_idr()}}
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

  @lcl_instrm_sem_proxy ["MANU", "AUTO"]
  @lcl_instrm_com_proxy ["DICT", "QRDN", "QRES", "APDN", "APES", "INIC"]

  defp validate_all_business_rules(messages) do
    Enum.reduce_while(messages, :ok, fn message, :ok ->
      case validate_business_rules(message) do
        :ok -> {:cont, :ok}
        error -> {:halt, error}
      end
    end)
  end

  defp validate_business_rules(message) do
    with :ok <- validate_lcl_instrm_proxy(message),
         :ok <- validate_cdtr_acct_type(message) do
      validate_devolucao_lcl_instrm(message)
    end
  end

  defp validate_lcl_instrm_proxy(%{lcl_instrm: lcl_instrm, cdtr_acct_proxy: proxy})
       when lcl_instrm in @lcl_instrm_sem_proxy and not is_nil(proxy) do
    {:error, "cdtr_acct_proxy não deve ser preenchido quando lcl_instrm = #{inspect(lcl_instrm)}"}
  end

  defp validate_lcl_instrm_proxy(%{lcl_instrm: lcl_instrm, cdtr_acct_proxy: nil})
       when lcl_instrm in @lcl_instrm_com_proxy do
    {:error, "cdtr_acct_proxy é obrigatório quando lcl_instrm = #{inspect(lcl_instrm)}"}
  end

  defp validate_lcl_instrm_proxy(_message), do: :ok

  defp validate_cdtr_acct_type(%{cdtr_acct_type: "SLRY"}) do
    {:error, "cdtr_acct_type não pode ser \"SLRY\" (Conta-Salário não recebe pagamentos)"}
  end

  defp validate_cdtr_acct_type(_message), do: :ok

  defp validate_devolucao_lcl_instrm(%{instr_id: instr_id, lcl_instrm: lcl_instrm})
       when not is_nil(instr_id) and lcl_instrm != "MANU" do
    {:error,
     "lcl_instrm deve ser \"MANU\" quando instr_id está presente (transação de devolução)"}
  end

  defp validate_devolucao_lcl_instrm(_message), do: :ok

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
      "PmtStsTrckrRpt" => %{
        "GrpHdr" => %{"MsgId" => first.msg_id, "CreDtTm" => format_datetime(first.created_at)},
        "TrckrStsAndTx" => %{
          "TxSts" => %{"Sts" => "ACCC"},
          "Tx" => Enum.map(messages, &tx_term/1)
        }
      }
    }
  end

  defp tx_term(m) do
    %{
      "PmtId" => %{"InstrId" => m.instr_id, "EndToEndId" => m.end_to_end_id},
      "PmtTpInf" => %{"LclInstrm" => %{"Prtry" => m.lcl_instrm}},
      "PmtScnro" => %{"Prtry" => m.pmt_scnro_prtry},
      "IntrBkSttlmAmt" => %{value: to_string(m.value), attributes: %{"Ccy" => "BRL"}},
      "ReqdExctnDt" => %{"DtTm" => format_datetime(m.reqd_exctn_dt)},
      "Dbtr" => %{"Pty" => %{"Id" => %{"PrvtId" => %{"Othr" => %{"Id" => m.dbtr_cpf_cnpj}}}}},
      "DbtrAcct" => account_term(m.dbtr_acct_id, m.dbtr_acct_issr, m.dbtr_acct_type),
      "DbtrAgt" => agent_term(m.dbtr_agt_ispb),
      "CdtrAgt" => agent_term(m.cdtr_agt_ispb),
      "Cdtr" => %{"Pty" => %{"Id" => %{"PrvtId" => %{"Othr" => %{"Id" => m.cdtr_cpf_cnpj}}}}},
      "CdtrAcct" =>
        account_term(m.cdtr_acct_id, m.cdtr_acct_issr, m.cdtr_acct_type, m.cdtr_acct_proxy)
    }
  end

  defp account_term(id, issr, type, proxy \\ nil) do
    base = %{"Id" => %{"Othr" => %{"Id" => id, "Issr" => issr}}, "Tp" => %{"Cd" => type}}
    if proxy, do: Map.put(base, "Prxy", %{"Id" => proxy}), else: base
  end

  defp agent_term(ispb), do: %{"FinInstnId" => %{"ClrSysMmbId" => %{"MmbId" => ispb}}}

  defp struct_from_term(term) do
    doc = get_in(term, ["Document", "PmtStsTrckrRpt"])
    grp = doc["GrpHdr"]

    case get_in(doc, ["TrckrStsAndTx", "Tx"]) do
      [tx] -> {:ok, tx_from_term(grp, tx)}
      txs -> {:ok, Enum.map(txs, &tx_from_term(grp, &1))}
    end
  end

  defp tx_from_term(grp, tx) do
    dbtr_acct = tx["DbtrAcct"]
    cdtr_acct = tx["CdtrAcct"]

    %__MODULE__{
      msg_id: grp["MsgId"],
      created_at: parse_datetime(grp["CreDtTm"]),
      end_to_end_id: get_in(tx, ["PmtId", "EndToEndId"]),
      instr_id: get_in(tx, ["PmtId", "InstrId"]),
      lcl_instrm: get_in(tx, ["PmtTpInf", "LclInstrm", "Prtry"]),
      pmt_scnro_prtry: get_in(tx, ["PmtScnro", "Prtry"]),
      value: get_in(tx, ["IntrBkSttlmAmt", :value]),
      reqd_exctn_dt: get_in(tx, ["ReqdExctnDt", "DtTm"]) |> parse_datetime(),
      dbtr_cpf_cnpj: get_in(tx, ["Dbtr", "Pty", "Id", "PrvtId", "Othr", "Id"]),
      dbtr_acct_id: get_in(dbtr_acct, ["Id", "Othr", "Id"]),
      dbtr_acct_issr: get_in(dbtr_acct, ["Id", "Othr", "Issr"]),
      dbtr_acct_type: get_in(dbtr_acct, ["Tp", "Cd"]),
      dbtr_agt_ispb: get_in(tx, ["DbtrAgt", "FinInstnId", "ClrSysMmbId", "MmbId"]),
      cdtr_agt_ispb: get_in(tx, ["CdtrAgt", "FinInstnId", "ClrSysMmbId", "MmbId"]),
      cdtr_cpf_cnpj: get_in(tx, ["Cdtr", "Pty", "Id", "PrvtId", "Othr", "Id"]),
      cdtr_acct_id: get_in(cdtr_acct, ["Id", "Othr", "Id"]),
      cdtr_acct_issr: get_in(cdtr_acct, ["Id", "Othr", "Issr"]),
      cdtr_acct_type: get_in(cdtr_acct, ["Tp", "Cd"]),
      cdtr_acct_proxy: get_in(cdtr_acct, ["Prxy", "Id"])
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
