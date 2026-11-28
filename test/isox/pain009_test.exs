defmodule ISOX.Pain009Test do
  use ExUnit.Case, async: true

  alias ISOX.{AppHdr, PAIN009}

  @agora DateTime.utc_now() |> DateTime.truncate(:millisecond)

  @header %AppHdr{
    from_ispb: "22222222",
    to_ispb: "11111111",
    biz_msg_idr: "M123456780123456789abcdefghijklm",
    created_at: @agora
  }

  @message %PAIN009{
    msg_id: "M123456780123456789abcdefghijklm",
    created_at: @agora,
    mndt_id: "RR1234567820260912abcdefghijk",
    mndt_req_id: "SC1234567820260912abcdefghijk",
    frqcy_tp: "MNTH",
    frst_colltn_dt: ~D[2026-09-12],
    trckg_ind: "true",
    cdtr_name: "Fulano Recebedor",
    cdtr_cpf_cnpj: "12345678901",
    cdtr_agt_ispb: "11111111",
    dbtr_cpf_cnpj: "98765432100",
    dbtr_acct_id: "12345",
    dbtr_agt_ispb: "22222222",
    rfrd_doc_nb: "DOC001",
    mndt_prcg_dtls: [
      %{tp: "CRTN", dt_tm: @agora},
      %{tp: "CRAT", dt_tm: @agora},
      %{tp: "EXPR", dt_tm: @agora}
    ]
  }

  test "monta e volta pra struct, só com o obrigatório" do
    assert {:ok, xml} = PAIN009.encode(@message, @header, :v1_1)
    assert {:ok, de_volta, :v1_1} = PAIN009.decode(xml)

    assert de_volta.mndt_id == @message.mndt_id
    assert de_volta.frqcy_tp == "MNTH"
    assert de_volta.frst_colltn_dt == ~D[2026-09-12]
    assert de_volta.mndt_prcg_dtls == @message.mndt_prcg_dtls
    assert xml =~ "<SeqTp>RCUR</SeqTp>"
    refute xml =~ "ColltnAmt"
    refute xml =~ "Adjstmnt"
    refute xml =~ "UltmtDbtr"
  end

  test "com valor, ajuste e devedor final (UltmtDbtr) opcionais" do
    message = %{
      @message
      | colltn_amt: "100.00",
        adjstmnt_dt_ind: "false",
        adjstmnt_amt: "10.00",
        ultmt_dbtr_name: "Empresa Final Ltda",
        ultmt_dbtr_cpf_cnpj: "12345678000199",
        fnl_colltn_dt: ~D[2027-09-12]
    }

    assert {:ok, xml} = PAIN009.encode(message, @header, :v1_1)
    assert {:ok, de_volta, :v1_1} = PAIN009.decode(xml)

    assert de_volta.colltn_amt == "100.00"
    assert de_volta.adjstmnt_amt == "10.00"
    assert de_volta.ultmt_dbtr_name == "Empresa Final Ltda"
    assert de_volta.fnl_colltn_dt == ~D[2027-09-12]
  end

  test "trckg_ind fora do léxico xs:boolean (true/false/1/0) é rejeitado" do
    message = %{@message | trckg_ind: "sim"}
    assert {:error, reason} = PAIN009.encode(message, @header, :v1_1)
    assert reason =~ "boolean válido"
  end

  # MndtPrcgDtls é minOccurs="3" maxOccurs="3" no schema real: exatamente
  # 3, não "pelo menos 1". Mais de 3 tinha que ser rejeitado e não era
  # (motor só checava o mínimo).
  test "mais de 3 MndtPrcgDtls é rejeitado (schema real exige exatamente 3)" do
    message = %{
      @message
      | mndt_prcg_dtls: @message.mndt_prcg_dtls ++ [%{tp: "CRAT", dt_tm: @agora}]
    }

    assert {:error, reason} = PAIN009.encode(message, @header, :v1_1)
    assert reason =~ "MndtPrcgDtls"
  end

  test "sem MndtPrcgDtls é rejeitado (exige ao menos 1 no schema real)" do
    message = %{@message | mndt_prcg_dtls: []}
    assert {:error, reason} = PAIN009.encode(message, @header, :v1_1)
    assert reason =~ "MndtPrcgDtls"
  end

  test "campo obrigatório ausente é rejeitado antes de montar XML" do
    message = %{@message | cdtr_name: nil}
    assert {:error, reason} = PAIN009.encode(message, @header, :v1_1)
    assert reason =~ "cdtr_name"
  end

  test "parse rejeita XML de outra mensagem" do
    outro_xml = """
    <?xml version="1.0" encoding="UTF-8"?>
    <Envelope xmlns="https://www.bcb.gov.br/pi/pain.009/1.1"><Nada/></Envelope>
    """

    assert {:error, _reason} = PAIN009.decode(outro_xml)
  end
end
