defmodule ISOX.Camt014Test do
  use ExUnit.Case, async: true

  alias ISOX.{AppHdr, CAMT014}

  @header %AppHdr{
    from_ispb: "00000000",
    to_ispb: "11111111",
    biz_msg_idr: "M123456780123456789abcdefghijklm",
    created_at: DateTime.utc_now() |> DateTime.truncate(:millisecond)
  }

  @message %CAMT014{
    msg_id: "M123456780123456789abcdefghijklm",
    created_at: DateTime.utc_now() |> DateTime.truncate(:millisecond),
    mmb_id_ispb: "11111111",
    mmb_nm: "Banco Exemplo S.A.",
    mmb_rtr_adr: "12345678000199",
    mmb_tp_cd: "DRCT",
    mmb_sts_cd: "ENBL",
    full_lgl_nm: "Banco Exemplo Sociedade Anônima",
    role_plyr_prtry: "ITUS"
  }

  test "monta e volta pra struct" do
    assert {:ok, xml} = CAMT014.encode(@message, @header, :v1_6)
    assert {:ok, de_volta, :v1_6} = CAMT014.decode(xml)
    assert de_volta == @message
  end

  test "campo obrigatório ausente é rejeitado antes de montar XML" do
    message = %{@message | mmb_nm: nil}
    assert {:error, reason} = CAMT014.encode(message, @header, :v1_6)
    assert reason =~ "mmb_nm"
  end

  test "tipo de participante fora do enum é rejeitado" do
    message = %{@message | mmb_tp_cd: "XXXX"}
    assert {:error, _reason} = CAMT014.encode(message, @header, :v1_6)
  end

  test "parse rejeita XML de outra mensagem" do
    outro_xml = """
    <?xml version="1.0" encoding="UTF-8"?>
    <Envelope xmlns="https://www.bcb.gov.br/pi/camt.014/1.6"><Nada/></Envelope>
    """

    assert {:error, _reason} = CAMT014.decode(outro_xml)
  end
end
