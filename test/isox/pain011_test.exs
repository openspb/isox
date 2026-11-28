defmodule ISOX.Pain011Test do
  use ExUnit.Case, async: true

  alias ISOX.{AppHdr, PAIN011}

  @agora DateTime.utc_now() |> DateTime.truncate(:millisecond)

  @header %AppHdr{
    from_ispb: "22222222",
    to_ispb: "11111111",
    biz_msg_idr: "M123456780123456789abcdefghijklm",
    created_at: @agora
  }

  @message %PAIN011{
    msg_id: "M123456780123456789abcdefghijklm",
    created_at: @agora,
    instg_agt_ispb: "22222222",
    cxl_orgtr_cpf_cnpj: "12345678901",
    cxl_rsn_prtry: "ACCL",
    orgnl_mndt_id: "RR1234567820260912abcdefghijk",
    orgnl_mndt_req_id: "IC1234567820260912abcdefghijk",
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

  test "sem SplmtryData (opcional aqui), monta e volta pra struct" do
    assert {:ok, xml} = PAIN011.encode(@message, @header, :v1_3)
    assert {:ok, de_volta, :v1_3} = PAIN011.decode(xml)

    assert de_volta.orgnl_mndt_id == @message.orgnl_mndt_id
    assert de_volta.cxl_rsn_prtry == "ACCL"
    assert de_volta.mndt_prcg_dtls == []
    refute xml =~ "SplmtryData"
  end

  test "com histórico de processamento" do
    message = %{
      @message
      | mndt_prcg_dtls: [%{tp: "CRTN", dt_tm: @agora}, %{tp: "CLTN", dt_tm: @agora}]
    }

    assert {:ok, xml} = PAIN011.encode(message, @header, :v1_3)
    assert {:ok, de_volta, :v1_3} = PAIN011.decode(xml)
    assert de_volta.mndt_prcg_dtls == message.mndt_prcg_dtls
  end

  # SplmtryData é opcional como um todo, mas MndtPrcgDtls dentro dele é
  # minOccurs="2" maxOccurs="2": exatamente 2 quando presente, não
  # "pelo menos 1". Os 2 exemplos oficiais do BCB confirmam sempre 2.
  test "1 ou 3 itens em mndt_prcg_dtls é rejeitado (schema real exige exatamente 2)" do
    com_1 = %{@message | mndt_prcg_dtls: [%{tp: "CRTN", dt_tm: @agora}]}
    assert {:error, _reason} = PAIN011.encode(com_1, @header, :v1_3)

    com_3 = %{
      @message
      | mndt_prcg_dtls: [
          %{tp: "CRTN", dt_tm: @agora},
          %{tp: "CLTN", dt_tm: @agora},
          %{tp: "CRTN", dt_tm: @agora}
        ]
    }

    assert {:error, _reason} = PAIN011.encode(com_3, @header, :v1_3)
  end

  test "orgnl_trckg_ind fora do léxico xs:boolean é rejeitado" do
    message = %{@message | orgnl_trckg_ind: "sim"}
    assert {:error, reason} = PAIN011.encode(message, @header, :v1_3)
    assert reason =~ "boolean válido"
  end

  test "campo obrigatório ausente é rejeitado antes de montar XML" do
    message = %{@message | orgnl_mndt_id: nil}
    assert {:error, reason} = PAIN011.encode(message, @header, :v1_3)
    assert reason =~ "orgnl_mndt_id"
  end

  test "parse rejeita XML de outra mensagem" do
    outro_xml = """
    <?xml version="1.0" encoding="UTF-8"?>
    <Envelope xmlns="https://www.bcb.gov.br/pi/pain.011/1.3"><Nada/></Envelope>
    """

    assert {:error, _reason} = PAIN011.decode(outro_xml)
  end
end
