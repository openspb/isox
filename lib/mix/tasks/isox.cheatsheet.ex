defmodule Mix.Tasks.Isox.Cheatsheet do
  @shortdoc "Regenera o cheatsheet das mensagens a partir do dicionário"

  @moduledoc """
  Escreve `guides/mensagens.cheatmd` a partir de `ISOX.Dictionary` e do
  primeiro parágrafo da documentação de cada mensagem. Rode depois de
  mudar o dicionário; o teste do cheatsheet falha enquanto o arquivo
  estiver desatualizado.

      mix isox.cheatsheet
  """

  use Mix.Task

  alias ISOX.Dictionary.Cheatsheet

  @impl Mix.Task
  def run(_args) do
    Mix.Task.run("compile")
    File.mkdir_p!(Path.dirname(Cheatsheet.path()))
    File.write!(Cheatsheet.path(), Cheatsheet.render())
    Mix.shell().info("#{Cheatsheet.path()} atualizado")
  end
end
