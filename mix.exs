defmodule ISOX.MixProject do
  use Mix.Project

  @source_url "https://github.com/openspb/isox"
  @version "0.3.0"

  def project do
    [
      app: :isox,
      version: @version,
      elixir: "~> 1.17",
      start_permanent: Mix.env() == :prod,
      elixirc_paths: elixirc_paths(Mix.env()),
      deps: deps(),
      aliases: aliases(),
      description: description(),
      package: package(),
      name: "ISOX",
      source_url: @source_url,
      docs: docs(),
      dialyzer: [plt_add_apps: [:mix]]
    ]
  end

  def cli do
    [preferred_envs: [precommit: :test, credo: :test, dialyzer: :test]]
  end

  def application do
    [
      extra_applications: [:logger, :xmerl, :crypto, :public_key]
    ]
  end

  defp elixirc_paths(:test), do: ["lib", "test/support"]
  defp elixirc_paths(_), do: ["lib"]

  defp description do
    "Codec ISO 20022 do catálogo de mensagens do SPI (Pix): encode e decode " <>
      "genéricos por envelope, dicionário de campos com o nome de cada um no " <>
      "catálogo do BCB, e assinatura XMLDSig no perfil do Manual de Segurança " <>
      "do SFN."
  end

  defp package do
    [
      files: ~w(lib mix.exs .formatter.exs README.md CHANGELOG.md LICENSE),
      licenses: ["MIT"],
      links: %{"GitHub" => @source_url}
    ]
  end

  defp docs do
    [
      main: "readme",
      extras: [
        "README.md",
        "guides/mensagens.cheatmd": [title: "Mensagens (cheatsheet)"],
        "CHANGELOG.md": [],
        LICENSE: []
      ],
      groups_for_extras: [Guias: ~r{guides/}],
      # O CHANGELOG cita módulos pelo nome que tinham antes da 0.4.0
      # (Isox.Pacs008). Sem pular esses nomes, o ExDoc tenta carregar cada
      # um e, em sistema de arquivos que não diferencia caixa, acha o .beam
      # de ISOX.PACS008 e loga erro de carga.
      skip_code_autolink_to: &String.match?(&1, ~r/^Isox(\.|$)/),
      source_url: @source_url,
      source_ref: "v#{@version}",
      groups_for_modules: [
        Modelos: [
          ISOX.AppHdr,
          ISOX.Envelope
        ],
        "Dicionário de campos": [
          ISOX.Dictionary,
          ISOX.Dictionary.Entry
        ],
        "Mensagens (API de baixo nível)": [
          ISOX.Registry,
          ISOX.ADMI002,
          ISOX.ADMI004,
          ISOX.CAMT014,
          ISOX.CAMT025,
          ISOX.CAMT029,
          ISOX.CAMT052,
          ISOX.CAMT053,
          ISOX.CAMT054,
          ISOX.CAMT055,
          ISOX.CAMT060,
          ISOX.PACS002,
          ISOX.PACS004,
          ISOX.PACS008,
          ISOX.PAIN009,
          ISOX.PAIN011,
          ISOX.PAIN012,
          ISOX.PAIN013,
          ISOX.PAIN014,
          ISOX.PIBR001,
          ISOX.PIBR002,
          ISOX.REDA014,
          ISOX.REDA016,
          ISOX.REDA017,
          ISOX.REDA022,
          ISOX.REDA031,
          ISOX.REDA041,
          ISOX.TRCK002
        ],
        "Assinatura digital (avançado)": [
          ISOX.Xmldsig.Signer,
          ISOX.Xmldsig.Verifier,
          ISOX.Xmldsig.TestCA
        ]
      ]
    ]
  end

  defp deps do
    [
      {:credo, "~> 1.7", only: [:dev, :test], runtime: false},
      {:dialyxir, "~> 1.4", only: [:dev, :test], runtime: false},
      {:ex_doc, "~> 0.40", only: :dev, runtime: false}
    ]
  end

  defp aliases do
    [
      docs: ["docs", &titles_without_dash/1],
      precommit: [
        "compile --warnings-as-errors",
        "deps.unlock --unused",
        "format",
        "credo --strict",
        "test"
      ]
    ]
  end

  # O ExDoc separa a página do projeto no <title> com travessão, fixo no
  # template dele, sem opção para trocar. O projeto não usa travessão em
  # texto nenhum, então a doc gerada troca o separador por ponto médio.
  # O caractere vem por codepoint pelo mesmo motivo de ISOX.EstiloTest.
  defp titles_without_dash(_args) do
    dash = " " <> <<0x2014::utf8>> <> " "

    for path <- Path.wildcard("doc/**/*.html") do
      content = File.read!(path)
      fixed = Regex.replace(~r{<title>[^<]*</title>}, content, &String.replace(&1, dash, " · "))
      if fixed != content, do: File.write!(path, fixed)
    end

    :ok
  end
end
