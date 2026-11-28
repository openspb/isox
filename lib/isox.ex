defmodule ISOX do
  @moduledoc """
  Codec das mensagens ISO 20022 do catálogo do SPI (Pix).

  `encode/2` e `decode/1` são genéricos: despacham pelo tipo do modelo na
  ida e pelo namespace do XML na volta, então você não precisa saber de
  antemão qual mensagem está em jogo. O schema vem dos XSDs publicados
  pelo Banco Central, que não são redistribuídos aqui (ver
  `mix catalog.gen`).

      envelope = %ISOX.Envelope{
        header: %ISOX.AppHdr{...},
        message: %ISOX.PACS008{...}
      }

      {:ok, xml} = ISOX.encode(envelope, :v1_16)
      {:ok, %ISOX.Envelope{message: %ISOX.PACS008{}}, :v1_16} = ISOX.decode(xml)

  `encode/2` recebe um `ISOX.Envelope`, que é o par cabeçalho e mensagem,
  mais a versão do schema, e devolve o XML pronto e já validado.
  `decode/1` faz o caminho inverso e devolve os dois de volta dentro de um
  envelope.

  Cada mensagem também tem seu módulo de baixo nível, com a mesma forma de
  API mas sem o despacho automático. Serve para quando você já sabe o que
  está manipulando:

      {:ok, xml} = ISOX.PACS008.encode(mensagem, cabecalho, :v1_16)
      {:ok, mensagem, :v1_16} = ISOX.PACS008.decode(xml)

  ## O que cada campo quer dizer

  A pergunta que mais aparece integrando com o SPI é o que é um campo. O
  `ISOX.Dictionary` responde, sem sair do editor:

      iex> {:ok, entrada} = ISOX.Dictionary.field(ISOX.PACS008, :dbtr_acct_id)
      iex> entrada.name_br
      "contaUsuarioPagador"

  `explain/2` mostra o campo inteiro, com caminho no XML, regra de
  preenchimento e valores aceitos. `search/1` procura por qualquer termo
  em todas as mensagens. A documentação de cada mensagem traz a mesma
  informação em tabela.

  ## Assinatura digital

  `sign/4`, `verify/2` e `generate_test_certificate/0` cobrem o dia a dia:
  assinar o que sua aplicação envia, verificar o que ela recebe e gerar
  certificado descartável para testar.

  Por baixo, quem faz isso é `ISOX.Xmldsig`, um módulo à parte que não
  conhece estrutura de mensagem nenhuma. Para esta camada de codec,
  `<Sgntr>` é sempre opaco. Vá direto lá só se precisar de controle mais
  fino, como um perfil com outro número de referências.

      # Os dois lados usam chaves opostas. Para assinar o que você manda,
      # é a sua chave privada com o seu certificado. Para verificar o que
      # você recebe, é o certificado público de quem assinou. Nenhum dos
      # lados precisa da chave privada do outro. Ver a seção de
      # certificados no README.
      signature_xml = ISOX.sign(app_hdr_xml, document_xml, minha_chave_privada_der, meu_certificado_der)
      :ok = ISOX.verify(envelope_recebido_xml, certificado_de_quem_enviou_der)
  """

  alias ISOX.{AppHdr, Dictionary, Envelope, Registry}
  alias ISOX.Xmldsig.{Signer, TestCA, Verifier}

  @doc """
  Codifica um envelope (cabeçalho + modelo da mensagem) para XML, na
  versão de schema dada. Despacha pelo tipo do modelo em
  `envelope.message` para o módulo de baixo nível certo: se for um
  `ISOX.PACS008`, chama `ISOX.PACS008.encode/3`.
  """
  @spec encode(Envelope.t(), atom()) :: {:ok, binary()} | {:error, term()}
  def encode(%Envelope{header: %AppHdr{} = header, message: %module{} = message}, version) do
    module.encode(message, header, version)
  end

  @doc """
  Decodifica um XML de qualquer mensagem do catálogo, identificando
  sozinho o tipo e a versão a partir do namespace. É o ponto de entrada
  para quem recebe XML sem saber de antemão que mensagem é, no lugar de
  `ISOX.Registry.decode/1`.
  """
  @spec decode(binary()) :: {:ok, Envelope.t(), atom()} | {:error, term()}
  def decode(xml) when is_binary(xml) do
    with {:ok, generated_module, term} <- Registry.decode(xml),
         {:ok, wrapper} <- wrapper_module(generated_module),
         {:ok, message, version} <- wrapper.decode(xml) do
      {:ok, %Envelope{header: AppHdr.from_term(term["AppHdr"]), message: message}, version}
    end
  end

  # ISOX.Generated.<Mensagem>.<Versao> -> ISOX.<Mensagem> (ADR 0004): o
  # módulo de baixo nível achado pelo namespace e o módulo de mensagem que
  # sabe montar o modelo a partir dele têm sempre esses dois nomes, então
  # não precisa de mais uma tabela de despacho pra manter em dia.
  defp wrapper_module(generated_module) do
    case Module.split(generated_module) do
      ["ISOX", "Generated", message_module, _version_module] ->
        {:ok, Module.concat(ISOX, message_module)}

      _ ->
        {:error, {:unsupported_message, generated_module}}
    end
  end

  @doc """
  O campo explicado em texto corrido, para ler no IEx.

      ISOX.PACS008 |> ISOX.explain(:purp_cd) |> IO.puts()

  Encaminha para `ISOX.Dictionary.explain/2`.
  """
  @spec explain(module(), atom()) :: String.t()
  defdelegate explain(message, field), to: Dictionary

  @doc """
  Todos os campos de uma mensagem, com nome no catálogo, caminho no XML,
  obrigatoriedade e descrição. Encaminha para `ISOX.Dictionary.fields/1`.
  """
  @spec fields(module()) :: [ISOX.Dictionary.Entry.t()]
  defdelegate fields(message), to: Dictionary

  @doc """
  Procura um termo nos campos de todas as mensagens, ignorando acento e
  caixa. Encaminha para `ISOX.Dictionary.search/1`.
  """
  @spec search(String.t()) :: [{module(), ISOX.Dictionary.Entry.t()}]
  defdelegate search(term), to: Dictionary

  @doc """
  Assina `app_hdr_xml` + `document_xml` no perfil de três `<ds:Reference>`
  do Manual de Segurança do SFN. Ambos precisam já vir em forma canônica
  exclusiva. Esta função só encaminha para `ISOX.Xmldsig.Signer.sign/4`.

  A chave privada é RSA em DER, em PKCS#1 (`BEGIN RSA PRIVATE KEY`) ou
  PKCS#8 sem cifra (`BEGIN PRIVATE KEY`, o padrão do OpenSSL 3 e o formato
  de dentro de um `.pfx`/`.p12`). O certificado também vai em DER. Chave
  de outro algoritmo levanta `ArgumentError`.
  """
  @spec sign(binary(), binary(), binary(), binary()) :: binary()
  defdelegate sign(app_hdr_xml, document_xml, private_key_der, certificate_der), to: Signer

  @doc """
  Verifica a assinatura de `envelope_xml` contra `certificate_der`, o
  certificado que você confia para quem assinou. Encaminha para
  `ISOX.Xmldsig.Verifier.verify/2`.
  """
  @spec verify(binary(), binary()) :: :ok | {:error, Verifier.error()}
  defdelegate verify(envelope_xml, certificate_der), to: Verifier

  @doc """
  Gera, em memória, um par de chave privada + certificado autoassinado
  para testes. **Nunca em produção**. Ver `ISOX.Xmldsig.TestCA`.
  """
  @spec generate_test_certificate() :: TestCA.ca()
  defdelegate generate_test_certificate, to: TestCA, as: :generate
end
