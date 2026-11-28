defmodule ISOX.Camt054Test do
  use ExUnit.Case, async: true

  alias ISOX.{AppHdr, CAMT054}

  @agora DateTime.utc_now() |> DateTime.truncate(:millisecond)

  @header %AppHdr{
    from_ispb: "00000000",
    to_ispb: "11111111",
    biz_msg_idr: "M123456780123456789abcdefghijklm",
    created_at: @agora
  }

  @message %CAMT054{
    msg_id: "M123456780123456789abcdefghijklm",
    created_at: @agora,
    ntfctn_id: "M123456780123456789abcdefghijkln",
    acct_ispb: "11111111",
    value: "150.00",
    cdt_dbt_ind: "CRDT",
    sts_cd: "BOOK",
    bktxcd_domn_cd: "PMNT",
    bktxcd_fmly_cd: "IRCT",
    bktxcd_sub_fmly_cd: "DMCT",
    msg_nm_id: "pacs.008.spi.1.16",
    end_to_end_id: "E12345678202609121030abcdefghijk"
  }

  test "só com o obrigatório, monta e volta pra struct" do
    assert {:ok, xml} = CAMT054.encode(@message, @header, :v1_16)
    assert {:ok, de_volta, :v1_16} = CAMT054.decode(xml)

    assert de_volta.end_to_end_id == @message.end_to_end_id
    assert de_volta.dbtr_name == nil
    refute xml =~ "RltdPties"
  end

  test "com pagador e recebedor completos (RltdPties)" do
    message = %{
      @message
      | dbtr_name: "Fulano de Tal",
        dbtr_cpf_cnpj: "12345678901",
        dbtr_acct_id: "00012345",
        dbtr_acct_type: "CACC",
        cdtr_cpf_cnpj: "12345678000199",
        cdtr_acct_id: "00098765",
        cdtr_acct_type: "CACC",
        dbtr_agt_ispb: "11111111",
        cdtr_agt_ispb: "22222222",
        purp_cd: "IPAY",
        rmt_inf: "pagamento de teste"
    }

    assert {:ok, xml} = CAMT054.encode(message, @header, :v1_16)
    assert {:ok, de_volta, :v1_16} = CAMT054.decode(xml)

    assert de_volta.dbtr_name == "Fulano de Tal"
    assert de_volta.dbtr_cpf_cnpj == "12345678901"
    assert de_volta.cdtr_cpf_cnpj == "12345678000199"
    assert de_volta.dbtr_agt_ispb == "11111111"
    assert de_volta.cdtr_agt_ispb == "22222222"
    assert de_volta.purp_cd == "IPAY"
    assert de_volta.rmt_inf == "pagamento de teste"
  end

  test "lançamento de devolução, com RtrInf" do
    message = %{
      @message
      | cdt_dbt_ind: "DBIT",
        rtr_rsn_cd: "MD06",
        rtr_rsn_addtl_inf: "devolução solicitada"
    }

    assert {:ok, xml} = CAMT054.encode(message, @header, :v1_15)
    assert {:ok, de_volta, :v1_15} = CAMT054.decode(xml)

    assert de_volta.cdt_dbt_ind == "DBIT"
    assert de_volta.rtr_rsn_cd == "MD06"
    assert de_volta.rtr_rsn_addtl_inf == "devolução solicitada"
  end

  # AddtlTxInf não é texto livre apesar do nome: o tipo XSD real é o
  # mesmo enum HIGH/NORM do InstrPrty (planilha: "prioridadePagamento").
  # Confirmado com os exemplos oficiais do BCB (camt.054_det_lancamento e
  # _dinheiro_especie vêm com addtl_tx_inf "HIGH").
  test "addtl_tx_inf só aceita HIGH/NORM (é prioridade, não texto livre)" do
    message = %{@message | addtl_tx_inf: "HIGH"}

    assert {:ok, xml} = CAMT054.encode(message, @header, :v1_16)
    assert {:ok, de_volta, :v1_16} = CAMT054.decode(xml)
    assert de_volta.addtl_tx_inf == "HIGH"

    invalido = %{@message | addtl_tx_inf: "qualquer texto livre"}
    assert {:error, _reason} = CAMT054.encode(invalido, @header, :v1_16)
  end

  test "lote: encode aceita lista, decode devolve lista de volta" do
    outro = %{@message | ntfctn_id: "M123456780123456789abcdefghijklo", acct_ispb: "22222222"}

    assert {:ok, xml} = CAMT054.encode([@message, outro], @header, :v1_16)
    assert {:ok, [de_volta1, de_volta2], :v1_16} = CAMT054.decode(xml)

    assert de_volta1.acct_ispb == "11111111"
    assert de_volta2.acct_ispb == "22222222"
  end

  test "campo obrigatório ausente é rejeitado antes de montar XML" do
    message = %{@message | end_to_end_id: nil}
    assert {:error, reason} = CAMT054.encode(message, @header, :v1_16)
    assert reason =~ "end_to_end_id"
  end

  test "parse rejeita XML de outra mensagem" do
    outro_xml = """
    <?xml version="1.0" encoding="UTF-8"?>
    <Envelope xmlns="https://www.bcb.gov.br/pi/camt.054/1.16"><Nada/></Envelope>
    """

    assert {:error, _reason} = CAMT054.decode(outro_xml)
  end
end
