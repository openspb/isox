defmodule ISOX.Pain012Test do
  use ExUnit.Case, async: true

  alias ISOX.{AppHdr, PAIN012}

  @agora DateTime.utc_now() |> DateTime.truncate(:millisecond)

  @header %AppHdr{
    from_ispb: "11111111",
    to_ispb: "22222222",
    biz_msg_idr: "M123456780123456789abcdefghijklm",
    created_at: @agora
  }

  @message %PAIN012{
    msg_id: "M123456780123456789abcdefghijklm",
    created_at: @agora,
    instg_agt_ispb: "11111111",
    accptd: "true",
    orgnl_mndt_id: "RR1234567820260912abcdefghijk",
    orgnl_mndt_req_id: "IS1234567820260912abcdefghijk",
    orgnl_frqcy_tp: "MNTH",
    orgnl_frst_colltn_dt: ~D[2026-09-12],
    orgnl_trckg_ind: "true",
    orgnl_cdtr_name: "Fulano Recebedor",
    orgnl_cdtr_cpf_cnpj: "12345678901",
    orgnl_cdtr_agt_ispb: "11111111",
    orgnl_dbtr_cpf_cnpj: "98765432100",
    orgnl_dbtr_acct_id: "12345",
    orgnl_dbtr_agt_ispb: "22222222",
    orgnl_rfrd_doc_nb: "DOC001"
  }

  # accptd "true" sempre leva mndt_sts + mndt_prcg_dtls (CRTN/UPDT no
  # mínimo) nos 12 exemplos oficiais do BCB: não existe "aceite sem
  # SplmtryData" de verdade, mesmo o bloco sendo opcional pro XSD.
  test "aceite, sem motivo, com status e histórico mínimos" do
    message = %{
      @message
      | mndt_sts: "PDNG",
        mndt_prcg_dtls: [%{tp: "CRTN", dt_tm: @agora}, %{tp: "UPDT", dt_tm: @agora}]
    }

    assert {:ok, xml} = PAIN012.encode(message, @header, :v1_4)
    assert {:ok, de_volta, :v1_4} = PAIN012.decode(xml)

    assert de_volta.accptd == "true"
    assert de_volta.rjct_rsn_prtry == nil
    assert de_volta.mndt_sts == "PDNG"
  end

  test "rejeição com reason" do
    message = %{@message | accptd: "false", rjct_rsn_prtry: "AC01"}

    assert {:ok, xml} = PAIN012.encode(message, @header, :v1_3)
    assert {:ok, de_volta, :v1_3} = PAIN012.decode(xml)
    assert de_volta.accptd == "false"
    assert de_volta.rjct_rsn_prtry == "AC01"
  end

  test "aceite sem mndt_sts é rejeitado (planilha: obrigatório quando accptd=true)" do
    assert {:error, reason} = PAIN012.encode(@message, @header, :v1_4)
    assert reason =~ "mndt_sts"
  end

  test "aceite com rjct_rsn_prtry é rejeitado" do
    message = %{
      @message
      | mndt_sts: "PDNG",
        rjct_rsn_prtry: "AC01"
    }

    assert {:error, reason} = PAIN012.encode(message, @header, :v1_4)
    assert reason =~ "rjct_rsn_prtry"
  end

  test "rejeição sem rjct_rsn_prtry é rejeitado" do
    message = %{@message | accptd: "false"}
    assert {:error, reason} = PAIN012.encode(message, @header, :v1_4)
    assert reason =~ "rjct_rsn_prtry"
  end

  test "rejeição com mndt_sts é rejeitado (planilha: não deve ser preenchido quando accptd=false)" do
    message = %{@message | accptd: "false", rjct_rsn_prtry: "AC01", mndt_sts: "PDNG"}
    assert {:error, reason} = PAIN012.encode(message, @header, :v1_4)
    assert reason =~ "mndt_sts"
  end

  test "com endereço do devedor, referência do mandato, status e histórico" do
    message = %{
      @message
      | orgnl_dbtr_twn_nm: "1234567",
        orgnl_mndt_ref: "SC1234567820260912abcdefghijk",
        mndt_sts: "PDNG",
        mndt_prcg_dtls: [%{tp: "CRTN", dt_tm: @agora}]
    }

    assert {:ok, xml} = PAIN012.encode(message, @header, :v1_4)
    assert {:ok, de_volta, :v1_4} = PAIN012.decode(xml)

    assert de_volta.orgnl_dbtr_twn_nm == "1234567"
    assert de_volta.orgnl_mndt_ref == message.orgnl_mndt_ref
    assert de_volta.mndt_sts == "PDNG"
    assert de_volta.mndt_prcg_dtls == [%{tp: "CRTN", dt_tm: @agora}]
  end

  test "campo obrigatório ausente é rejeitado antes de montar XML" do
    message = %{@message | orgnl_cdtr_name: nil}
    assert {:error, reason} = PAIN012.encode(message, @header, :v1_4)
    assert reason =~ "orgnl_cdtr_name"
  end

  test "parse rejeita XML de outra mensagem" do
    outro_xml = """
    <?xml version="1.0" encoding="UTF-8"?>
    <Envelope xmlns="https://www.bcb.gov.br/pi/pain.012/1.4"><Nada/></Envelope>
    """

    assert {:error, _reason} = PAIN012.decode(outro_xml)
  end
end
