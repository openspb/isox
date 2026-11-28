defmodule Isox.Dictionary.Cheatsheet do
  # Monta guides/mensagens.cheatmd a partir do dicionário e do primeiro
  # parágrafo do @moduledoc de cada mensagem. O arquivo é versionado para
  # o ExDoc ler direto, mas não é editado à mão: Isox.CheatsheetTest falha
  # quando ele e o dicionário divergem, e `mix isox.cheatsheet` regenera.
  @moduledoc false

  alias Isox.Dictionary
  alias Isox.Dictionary.Entry

  @path "guides/mensagens.cheatmd"

  @groups [
    {"Cabeçalho", [Isox.AppHdr]},
    {"Pagamento e devolução", [Isox.Pacs008, Isox.Pacs002, Isox.Pacs004]},
    {"Pix Automático", [Isox.Pain009, Isox.Pain011, Isox.Pain012, Isox.Pain013, Isox.Pain014]},
    {"Pix Agendado", [Isox.Camt055, Isox.Camt029]},
    {"Conta PI", [Isox.Camt060, Isox.Camt052, Isox.Camt053, Isox.Camt054]},
    {"Transferência interna", [Isox.Trck002, Isox.Camt025]},
    {"Cadastro de participantes",
     [
       Isox.Camt014,
       Isox.Reda014,
       Isox.Reda016,
       Isox.Reda017,
       Isox.Reda022,
       Isox.Reda031,
       Isox.Reda041
     ]},
    {"Sistema", [Isox.Admi002, Isox.Admi004, Isox.Pibr001, Isox.Pibr002]}
  ]

  @doc "Caminho do arquivo gerado, relativo à raiz do projeto."
  @spec path() :: String.t()
  def path, do: @path

  @doc "Mensagens na ordem em que aparecem, agrupadas por fluxo."
  @spec groups() :: [{String.t(), [module()]}]
  def groups, do: @groups

  @doc "O conteúdo inteiro do cheatsheet."
  @spec render() :: String.t()
  def render do
    index = Enum.map_join(@groups, "\n", &index_block/1)
    sections = Enum.map_join(@groups, "\n", &group_section/1)

    """
    # Mensagens do catálogo

    Para que serve cada mensagem e o que quer dizer cada campo. Este arquivo
    é gerado por `mix isox.cheatsheet` a partir de `Isox.Dictionary`; não
    edite à mão.

    ## Índice
    {: .col-3}

    #{index}
    ## Como ler
    {: .col-2}

    ### As tabelas

    - sem marca: campo obrigatório
    - **cond.**: obrigatório sob condição
    - **opc.**: opcional
    - `lista[].campo`: campo de cada item de uma lista

    Entre parênteses, no fim da descrição, vem o nome que o BCB dá ao
    campo, o que se procura nos manuais e na planilha do catálogo.

    ### No IEx

    ```elixir
    Isox.Dictionary.explain(Isox.Pacs008, :end_to_end_id)
    Isox.Dictionary.search("devolução")
    Isox.Dictionary.codes(Isox.Pacs002, :sts_rsn_cd)
    ```

    Caminho no XML, tipo, tamanho, regra e domínio de cada campo ficam na
    página de cada mensagem e em `explain/2`.

    #{sections}\
    """
  end

  defp index_block({title, messages}) do
    links =
      Enum.map_join(messages, "\n", fn message ->
        id = catalog_id(message)
        "- [#{id}](##{anchor(id)}) #{short_purpose(message)}"
      end)

    "### #{title}\n\n#{links}\n"
  end

  # O id que o ExDoc dá ao cabeçalho: minúsculas, e cada sequência de
  # caracteres que não é letra nem dígito vira um hífen.
  defp anchor(heading) do
    heading
    |> String.downcase()
    |> String.replace(~r/[^\p{L}\p{N}]+/u, "-")
    |> String.trim("-")
  end

  # Rótulo curto para o índice: o que vem antes dos dois-pontos na frase de
  # propósito. Três mensagens não seguem esse molde e têm rótulo próprio.
  defp short_purpose(Isox.AppHdr), do: "Cabeçalho de toda mensagem"
  defp short_purpose(Isox.Pibr001), do: "Eco (ping)"
  defp short_purpose(Isox.Pibr002), do: "Eco (pong)"

  defp short_purpose(message) do
    message
    |> purpose()
    |> String.split(": ", parts: 2)
    |> hd()
    |> String.trim_trailing(".")
  end

  defp group_section({title, messages}) do
    "## #{title}\n\n" <> Enum.map_join(messages, "\n", &message_block/1)
  end

  defp message_block(message) do
    rows = message |> Dictionary.fields() |> Enum.map_join("\n", &row/1)

    """
    ### #{catalog_id(message)}

    #{purpose(message)} Detalhes em `#{inspect(message)}`.

    | Campo | O que é |
    | --- | --- |
    #{rows}
    """
  end

  defp row(%Entry{} = e) do
    "| #{label(e)}#{marker(e.requirement)} | #{cell(e.what)}#{catalog_name(e.name_br)} |"
  end

  defp label(%Entry{within: nil, field: field}), do: "`#{field}`"
  defp label(%Entry{within: parent, field: field}), do: "`#{parent}[].#{field}`"

  defp marker(:required), do: ""
  defp marker(:conditional), do: " **cond.**"
  defp marker(:optional), do: " **opc.**"

  defp catalog_name(nil), do: ""
  defp catalog_name(name), do: " *(#{name})*"

  defp cell(text), do: text |> String.replace("|", "\\|") |> String.replace("\n", " ")

  defp catalog_id(Isox.AppHdr), do: "HEAD.001 (AppHdr)"

  defp catalog_id(message) do
    [name] = Module.split(message) |> Enum.take(-1)
    {family, number} = String.split_at(String.downcase(name), 4)
    String.upcase("#{family}.#{number}")
  end

  # Primeiro parágrafo do @moduledoc: por convenção do projeto, é a frase
  # que diz para que a mensagem serve.
  defp purpose(message) do
    {:docs_v1, _, _, _, %{} = moduledoc, _, _} = Code.fetch_docs(message)

    moduledoc
    |> Map.values()
    |> hd()
    |> String.split(~r/\n\s*\n/, parts: 2)
    |> hd()
    |> String.replace(~r/\s+/, " ")
    |> String.trim()
  end
end
