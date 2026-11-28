defmodule ISOX.Envelope do
  @moduledoc """
  Cabeçalho mais mensagem: o par que `ISOX.encode/2` recebe e
  `ISOX.decode/1` devolve.

  Não confundir com o `<Envelope>` do XML, que é o elemento raiz de toda
  mensagem do catálogo. Esta struct é só a representação em Elixir do
  mesmo par.
  """

  defstruct [:header, :message]

  @type t :: %__MODULE__{header: ISOX.AppHdr.t(), message: struct()}
end
