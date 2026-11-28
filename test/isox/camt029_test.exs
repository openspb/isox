defmodule ISOX.Camt029Test do
  use ExUnit.Case, async: true

  alias ISOX.{AppHdr, CAMT029}

  @agora DateTime.utc_now() |> DateTime.truncate(:millisecond)

  @header %AppHdr{
    from_ispb: "22222222",
    to_ispb: "11111111",
    biz_msg_idr: "M123456780123456789abcdefghijklm",
    created_at: @agora
  }

  @message %CAMT029{
    assgnmt_id: "M123456780123456789abcdefghijklm",
    created_at: @agora,
    assgnr_ispb: "22222222",
    assgne_ispb: "11111111",
    orgnl_pmt_inf_cxl_id: "CA1234567820260912abcdefghijk",
    orgnl_pmt_inf_id: "PMTINFO001",
    pmt_inf_cxl_sts: "ACCR",
    orgnl_end_to_end_id: "E12345678202609121030abcdefghijk",
    cxl_prcg_tp: "DHAC",
    prcg_dt_tm: @agora
  }

  test "aceite, sem reason, monta e volta pra struct" do
    assert {:ok, xml} = CAMT029.encode(@message, @header, :v1_1)
    assert {:ok, de_volta, :v1_1} = CAMT029.decode(xml)
    assert de_volta == @message
    refute xml =~ "CxlStsRsnInf"
  end

  test "rejeição com reason" do
    message = %{
      @message
      | pmt_inf_cxl_sts: "RJCR",
        rsn_prtry: "CH16",
        cxl_prcg_tp: "DHRC"
    }

    assert {:ok, xml} = CAMT029.encode(message, @header, :v1_2)
    assert {:ok, de_volta, :v1_2} = CAMT029.decode(xml)
    assert de_volta.rsn_prtry == "CH16"
  end

  # planilha do catálogo: ACCR nunca leva motivo, RJCR sempre leva, e
  # confirmado pelos exemplos oficiais camt.029_ACEITA/REJEITA_CANCELAMENTO.
  test "ACCR com reason é rejeitado" do
    message = %{@message | rsn_prtry: "CH16"}

    assert {:error, reason} = CAMT029.encode(message, @header, :v1_1)
    assert reason =~ "rsn_prtry"
  end

  test "RJCR sem reason é rejeitado" do
    message = %{@message | pmt_inf_cxl_sts: "RJCR", cxl_prcg_tp: "DHRC"}

    assert {:error, reason} = CAMT029.encode(message, @header, :v1_1)
    assert reason =~ "rsn_prtry"
  end

  test "cxl_prcg_tp inconsistente com pmt_inf_cxl_sts é rejeitado" do
    message = %{@message | pmt_inf_cxl_sts: "RJCR", rsn_prtry: "CH16", cxl_prcg_tp: "DHAC"}

    assert {:error, reason} = CAMT029.encode(message, @header, :v1_1)
    assert reason =~ "cxl_prcg_tp"
  end

  test "campo obrigatório ausente é rejeitado antes de montar XML" do
    message = %{@message | orgnl_pmt_inf_cxl_id: nil}
    assert {:error, reason} = CAMT029.encode(message, @header, :v1_1)
    assert reason =~ "orgnl_pmt_inf_cxl_id"
  end

  test "parse rejeita XML de outra mensagem" do
    outro_xml = """
    <?xml version="1.0" encoding="UTF-8"?>
    <Envelope xmlns="https://www.bcb.gov.br/pi/camt.029/1.2"><Nada/></Envelope>
    """

    assert {:error, _reason} = CAMT029.decode(outro_xml)
  end
end
