defmodule ISOX.CAMT029 do
  @moduledoc """
  Resposta ao pedido de cancelamento de Pix Agendado: aceita ou recusa a
  `ISOX.CAMT055`.

  Versões 1.1 e 1.2 coexistindo. Os enums de `rsn_prtry` diferem entre
  elas: a 1.1 tem quatro códigos a mais que a 1.2. A correlação com o
  pedido é pelo `pmt_cxl_id` da camt.055, que aqui se chama
  `orgnl_pmt_inf_cxl_id`.

  `Sts.Conf` tem valor único (`"INFO"`) e fica fixo.

  ## Regra cruzada que o XSD não expressa

  O XSD não sabe expressar dependência entre campos, então estas duas
  combinações são validadas em `encode/3`, a partir da planilha do
  catálogo:

  - `pmt_inf_cxl_sts` igual a `"ACCR"` exige `rsn_prtry` ausente e
    `cxl_prcg_tp` igual a `"DHAC"`.
  - `pmt_inf_cxl_sts` igual a `"RJCR"` exige `rsn_prtry` presente e
    `cxl_prcg_tp` igual a `"DHRC"`.

  #{ISOX.Dictionary.doc(__MODULE__)}
  """

  alias ISOX.AppHdr
  alias ISOX.Generated.CAMT029.{V1_1, V1_2}

  @type version :: :v1_1 | :v1_2

  defstruct [
    :assgnmt_id,
    :created_at,
    :assgnr_ispb,
    :assgne_ispb,
    :orgnl_pmt_inf_cxl_id,
    :orgnl_pmt_inf_id,
    :pmt_inf_cxl_sts,
    :orgnl_end_to_end_id,
    :cxl_prcg_tp,
    :prcg_dt_tm,
    :rsn_prtry
  ]

  @type t :: %__MODULE__{
          assgnmt_id: String.t(),
          created_at: DateTime.t(),
          assgnr_ispb: String.t(),
          assgne_ispb: String.t(),
          orgnl_pmt_inf_cxl_id: String.t(),
          orgnl_pmt_inf_id: String.t(),
          pmt_inf_cxl_sts: String.t(),
          orgnl_end_to_end_id: String.t(),
          cxl_prcg_tp: String.t(),
          prcg_dt_tm: DateTime.t(),
          rsn_prtry: String.t() | nil
        }

  @required_fields [
    :assgnmt_id,
    :created_at,
    :assgnr_ispb,
    :assgne_ispb,
    :orgnl_pmt_inf_cxl_id,
    :orgnl_pmt_inf_id,
    :pmt_inf_cxl_sts,
    :orgnl_end_to_end_id,
    :cxl_prcg_tp,
    :prcg_dt_tm
  ]

  @module_by_version %{v1_1: V1_1, v1_2: V1_2}
  @version_by_module Map.new(@module_by_version, fn {v, m} -> {m, v} end)

  @doc "Monta o XML (envelope completo, `AppHdr` + `Document`) para a versão dada."
  @spec encode(t(), AppHdr.t(), version()) :: {:ok, binary()} | {:error, String.t()}
  def encode(%__MODULE__{} = message, %AppHdr{} = header, version)
      when version in [:v1_1, :v1_2] do
    with :ok <- validate_required(message),
         :ok <- validate_cancellation_consistency(message) do
      module = Map.fetch!(@module_by_version, version)

      term = %{
        "AppHdr" => AppHdr.term(header, module.msg_def_idr()),
        "Document" => document_term(message)
      }

      with {:ok, xml} <- module.encode(term) do
        confirm(module, xml)
      end
    end
  end

  @doc "Decodifica um XML de camt.029 de volta para a struct."
  @spec decode(binary()) :: {:ok, t(), version()} | {:error, term()}
  def decode(xml) when is_binary(xml) do
    case ISOX.Registry.decode(xml) do
      {:ok, module, term} ->
        case Map.fetch(@version_by_module, module) do
          {:ok, version} -> {:ok, struct_from_term(term), version}
          :error -> {:error, {:not_camt029, module.msg_def_idr()}}
        end

      error ->
        error
    end
  end

  defp confirm(module, xml) do
    case module.decode(xml) do
      {:ok, _term} -> {:ok, xml}
      {:error, reason} -> {:error, reason}
    end
  end

  defp validate_required(message) do
    missing = Enum.filter(@required_fields, &(Map.get(message, &1) in [nil, ""]))

    if missing == [],
      do: :ok,
      else: {:error, "campos obrigatórios ausentes: #{inspect(missing)}"}
  end

  # "Regra para o Brasil" da planilha (confirmada pelos dois exemplos
  # oficiais do BCB, ACEITA/REJEITA): ACCR nunca leva motivo e sempre é
  # DHAC; RJCR sempre leva motivo e sempre é DHRC. O XSD não força nada
  # disso (CxlStsRsnInf é só opcional pro schema; cxl_prcg_tp é campo
  # livre com seu próprio enum). Sem esta checagem, dava pra montar um
  # RJCR sem motivo nenhum (mensagem estruturalmente válida, mas muda
  # sem dizer por quê) ou uma combinação ACCR/DHRC inconsistente, sem
  # erro nenhum em lugar nenhum.
  defp validate_cancellation_consistency(%{pmt_inf_cxl_sts: "ACCR"} = m) do
    cond do
      m.rsn_prtry != nil ->
        {:error, "rsn_prtry não deve ser informado quando pmt_inf_cxl_sts é ACCR"}

      m.cxl_prcg_tp != "DHAC" ->
        {:error, "cxl_prcg_tp deve ser \"DHAC\" quando pmt_inf_cxl_sts é ACCR"}

      true ->
        :ok
    end
  end

  defp validate_cancellation_consistency(%{pmt_inf_cxl_sts: "RJCR"} = m) do
    cond do
      m.rsn_prtry == nil ->
        {:error, "rsn_prtry é obrigatório quando pmt_inf_cxl_sts é RJCR"}

      m.cxl_prcg_tp != "DHRC" ->
        {:error, "cxl_prcg_tp deve ser \"DHRC\" quando pmt_inf_cxl_sts é RJCR"}

      true ->
        :ok
    end
  end

  defp validate_cancellation_consistency(_message), do: :ok

  defp document_term(m) do
    %{
      "RsltnOfInvstgtn" => %{
        "Assgnmt" => %{
          "Id" => m.assgnmt_id,
          "Assgnr" => %{"Agt" => agent_term(m.assgnr_ispb)},
          "Assgne" => %{"Agt" => agent_term(m.assgne_ispb)},
          "CreDtTm" => format_datetime(m.created_at)
        },
        "Sts" => %{"Conf" => "INFO"},
        "CxlDtls" => %{
          "OrgnlPmtInfAndSts" =>
            %{
              "OrgnlPmtInfCxlId" => m.orgnl_pmt_inf_cxl_id,
              "OrgnlPmtInfId" => m.orgnl_pmt_inf_id,
              "PmtInfCxlSts" => m.pmt_inf_cxl_sts,
              "TxInfAndSts" => %{"OrgnlEndToEndId" => m.orgnl_end_to_end_id}
            }
            |> maybe_put(
              "CxlStsRsnInf",
              if(m.rsn_prtry, do: %{"Rsn" => %{"Prtry" => m.rsn_prtry}})
            )
        },
        "SplmtryData" => %{
          "Envlp" => %{
            "CxlPrcgDtls" => %{
              "CxlPrcgTp" => m.cxl_prcg_tp,
              "PrcgDtTm" => format_datetime(m.prcg_dt_tm)
            }
          }
        }
      }
    }
  end

  defp agent_term(ispb), do: %{"FinInstnId" => %{"ClrSysMmbId" => %{"MmbId" => ispb}}}

  defp maybe_put(map, _key, nil), do: map
  defp maybe_put(map, key, value), do: Map.put(map, key, value)

  defp struct_from_term(term) do
    doc = get_in(term, ["Document", "RsltnOfInvstgtn"])
    assgnmt = doc["Assgnmt"]
    orgnl = get_in(doc, ["CxlDtls", "OrgnlPmtInfAndSts"])
    cxl_prcg = get_in(doc, ["SplmtryData", "Envlp", "CxlPrcgDtls"])

    %__MODULE__{
      assgnmt_id: assgnmt["Id"],
      created_at: parse_datetime(assgnmt["CreDtTm"]),
      assgnr_ispb: get_in(assgnmt, ["Assgnr", "Agt", "FinInstnId", "ClrSysMmbId", "MmbId"]),
      assgne_ispb: get_in(assgnmt, ["Assgne", "Agt", "FinInstnId", "ClrSysMmbId", "MmbId"]),
      orgnl_pmt_inf_cxl_id: orgnl["OrgnlPmtInfCxlId"],
      orgnl_pmt_inf_id: orgnl["OrgnlPmtInfId"],
      pmt_inf_cxl_sts: orgnl["PmtInfCxlSts"],
      orgnl_end_to_end_id: get_in(orgnl, ["TxInfAndSts", "OrgnlEndToEndId"]),
      rsn_prtry: get_in(orgnl, ["CxlStsRsnInf", "Rsn", "Prtry"]),
      cxl_prcg_tp: cxl_prcg["CxlPrcgTp"],
      prcg_dt_tm: parse_datetime(cxl_prcg["PrcgDtTm"])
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
