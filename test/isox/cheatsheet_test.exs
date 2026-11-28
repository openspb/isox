defmodule Isox.CheatsheetTest do
  @moduledoc """
  O cheatsheet é gerado do dicionário e versionado para o ExDoc ler. Se
  alguém muda o dicionário e esquece de regenerar, a página publicada
  mente; por isso o arquivo é comparado com o que o gerador produz agora.
  """

  use ExUnit.Case, async: true

  alias Isox.Dictionary
  alias Isox.Dictionary.Cheatsheet

  test "o arquivo versionado está em dia com o dicionário" do
    assert File.read!(Cheatsheet.path()) == Cheatsheet.render(),
           "#{Cheatsheet.path()} desatualizado: rode mix isox.cheatsheet"
  end

  test "toda mensagem do dicionário aparece em exatamente um grupo" do
    agrupadas = Enum.flat_map(Cheatsheet.groups(), fn {_titulo, mensagens} -> mensagens end)

    assert Enum.sort(agrupadas) == Enum.sort(Dictionary.messages())
    assert agrupadas == Enum.uniq(agrupadas)
  end

  test "cada mensagem traz a frase de propósito e todos os campos" do
    conteudo = Cheatsheet.render()

    assert conteudo =~
             "### PACS.008\n\nOrdem de crédito: a mensagem que move o dinheiro de um Pix."

    assert conteudo =~ ~r/\| `end_to_end_id` \| Identificador do Pix.* \*\(idFimAFim\)\* \|/
    assert conteudo =~ ~r/\| `tx_id` \*\*cond\.\*\* \| .* \*\(idConciliacaoRecebedor\)\* \|/
    assert conteudo =~ ~r/\| `rmt_inf` \*\*opc\.\*\* \| .* \*\(informacoesEntreUsuarios\)\* \|/
    assert conteudo =~ "`balances[]."

    linhas_de_campo =
      conteudo |> String.split("\n") |> Enum.count(&String.match?(&1, ~r/^\| `/))

    total = Dictionary.messages() |> Enum.flat_map(&Dictionary.fields/1) |> length()
    assert linhas_de_campo == total
  end

  test "o índice aponta para o cabeçalho de cada mensagem" do
    conteudo = Cheatsheet.render()

    assert conteudo =~ "- [PACS.008](#pacs-008) Ordem de crédito\n"
    assert conteudo =~ "- [HEAD.001 (AppHdr)](#head-001-apphdr) Cabeçalho de toda mensagem\n"

    links = Regex.scan(~r/^- \[[^\]]+\]\(#([^)]+)\)/m, conteudo, capture: :all_but_first)
    assert length(links) == length(Dictionary.messages())
  end
end
