defmodule ISOX.Pacs002Test do
  use ExUnit.Case, async: true

  alias ISOX.{AppHdr, PACS002}

  @agora DateTime.utc_now() |> DateTime.truncate(:millisecond)

  @header %AppHdr{
    from_ispb: "87654321",
    to_ispb: "12345678",
    biz_msg_idr: "M123456780123456789abcdefghijklm",
    created_at: @agora
  }

  @message %PACS002{
    msg_id: "M123456780123456789abcdefghijklm",
    created_at: @agora,
    orgnl_instr_id: "E12345678202609121030abcdefghijl",
    orgnl_end_to_end_id: "E12345678202609121030abcdefghijk",
    tx_sts: "ACSC"
  }

  test "monta e volta pra struct em 1.16, status de aceite sem reason" do
    assert {:ok, xml} = PACS002.encode(@message, @header, :v1_16)
    assert {:ok, message, :v1_16} = PACS002.decode(xml)

    assert message.orgnl_end_to_end_id == @message.orgnl_end_to_end_id
    assert message.tx_sts == "ACSC"
    assert message.sts_rsn_cd == nil
    assert message.sts_rsn_addtl_inf == []
  end

  test "rejeição com motivo e informação adicional vai e volta" do
    message = %{
      @message
      | tx_sts: "RJCT",
        sts_rsn_cd: "AC03",
        sts_rsn_addtl_inf: ["conta encerrada", "tentar outra vez em 24h"]
    }

    assert {:ok, xml} = PACS002.encode(message, @header, :v1_17)
    assert {:ok, de_volta, :v1_17} = PACS002.decode(xml)

    assert de_volta.tx_sts == "RJCT"
    assert de_volta.sts_rsn_cd == "AC03"
    assert de_volta.sts_rsn_addtl_inf == ["conta encerrada", "tentar outra vez em 24h"]
  end

  test "data/hora efetiva de liquidação e data original vão e voltam" do
    message = %{
      @message
      | fctv_intr_bk_sttlm_dt: @agora,
        orgnl_intr_bk_sttlm_dt: ~D[2026-09-12]
    }

    assert {:ok, xml} = PACS002.encode(message, @header, :v1_16)
    assert {:ok, de_volta, :v1_16} = PACS002.decode(xml)

    assert de_volta.fctv_intr_bk_sttlm_dt == @agora
    assert de_volta.orgnl_intr_bk_sttlm_dt == ~D[2026-09-12]
  end

  test "código de motivo novo em 1.17 (DS02) é rejeitado em 1.16" do
    message = %{@message | tx_sts: "RJCT", sts_rsn_cd: "DS02"}

    assert {:error, _reason} = PACS002.encode(message, @header, :v1_16)
    assert {:ok, _xml} = PACS002.encode(message, @header, :v1_17)
  end

  test "campo obrigatório ausente é rejeitado antes de montar XML" do
    message = %{@message | tx_sts: nil}

    assert {:error, reason} = PACS002.encode(message, @header, :v1_16)
    assert reason =~ "tx_sts"
  end

  test "parse rejeita XML de outra mensagem" do
    outro_xml = """
    <?xml version="1.0" encoding="UTF-8"?>
    <Envelope xmlns="https://www.bcb.gov.br/pi/pacs.002/1.17"><Nada/></Envelope>
    """

    assert {:error, _reason} = PACS002.decode(outro_xml)
  end

  # TxInfAndSts é `max: ilimitado` no XSD (confirmado com exemplo oficial
  # do BCB: pacs.002_SPI_10_msg.xml vem com 10 transações numa mensagem
  # só). encode/3 aceita uma lista de mensagens e decode/1 devolve uma
  # lista de volta, sem crashar e sem recusar a forma de mensagem que o
  # catálogo permite.
  test "lote: encode aceita lista, decode devolve lista de volta" do
    outra = %{
      @message
      | tx_sts: "RJCT",
        sts_rsn_cd: "AC03",
        orgnl_instr_id: "E98765432202609121030abcdefghijl"
    }

    assert {:ok, xml} = PACS002.encode([@message, outra], @header, :v1_17)
    assert {:ok, [de_volta1, de_volta2], :v1_17} = PACS002.decode(xml)

    assert de_volta1.tx_sts == "ACSC"
    assert de_volta2.tx_sts == "RJCT"
    assert de_volta2.sts_rsn_cd == "AC03"
  end

  test "lote: msg_id/created_at divergentes entre os itens é rejeitado" do
    outra = %{@message | created_at: DateTime.add(@agora, 60)}

    assert {:error, reason} = PACS002.encode([@message, outra], @header, :v1_17)
    assert reason =~ "msg_id/created_at"
  end
end
