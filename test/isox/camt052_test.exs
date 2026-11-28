defmodule ISOX.Camt052Test do
  use ExUnit.Case, async: true

  alias ISOX.{AppHdr, CAMT052}

  @header %AppHdr{
    from_ispb: "00000000",
    to_ispb: "11111111",
    biz_msg_idr: "M123456780123456789abcdefghijklm",
    created_at: DateTime.utc_now() |> DateTime.truncate(:millisecond)
  }

  @message %CAMT052{
    msg_id: "M123456780123456789abcdefghijklm",
    created_at: DateTime.utc_now() |> DateTime.truncate(:millisecond),
    rpt_id: "M123456780123456789abcdefghijkln",
    acct_ispb: "11111111",
    nb_of_ntries: "42",
    addtl_rpt_inf: "42 lancamentos no periodo"
  }

  test "monta e volta pra struct" do
    assert {:ok, xml} = CAMT052.encode(@message, @header, :v1_3)
    assert {:ok, de_volta, :v1_3} = CAMT052.decode(xml)
    assert de_volta == @message
  end

  test "campo obrigatório ausente é rejeitado antes de montar XML" do
    message = %{@message | acct_ispb: nil}
    assert {:error, reason} = CAMT052.encode(message, @header, :v1_3)
    assert reason =~ "acct_ispb"
  end

  test "lote: encode aceita lista, decode devolve lista de volta" do
    outro = %{@message | rpt_id: "M123456780123456789abcdefghijklo", acct_ispb: "22222222"}

    assert {:ok, xml} = CAMT052.encode([@message, outro], @header, :v1_3)
    assert {:ok, [de_volta1, de_volta2], :v1_3} = CAMT052.decode(xml)

    assert de_volta1.acct_ispb == "11111111"
    assert de_volta2.acct_ispb == "22222222"
  end

  test "parse rejeita XML de outra mensagem" do
    outro_xml = """
    <?xml version="1.0" encoding="UTF-8"?>
    <Envelope xmlns="https://www.bcb.gov.br/pi/camt.052/1.3"><Nada/></Envelope>
    """

    assert {:error, _reason} = CAMT052.decode(outro_xml)
  end
end
