defmodule ISOX.Generated.PACS002.V1_17 do
  @moduledoc false

  alias ISOX.Xml.Codec

  def namespace, do: "https://www.bcb.gov.br/pi/pacs.002/1.17"
  def msg_def_idr, do: "pacs.002.spi.1.17"

  def schema do
    %ISOX.Schema.Element{
      tag: "Envelope",
      type: %ISOX.Schema.ComplexType{
        content: [
          %ISOX.Schema.Element{
            tag: "AppHdr",
            type: ISOX.Generated.HEAD001.type(),
            min: 1,
            max: 1
          },
          %ISOX.Schema.Element{
            tag: "Document",
            type: %ISOX.Schema.ComplexType{
              content: [
                %ISOX.Schema.Element{
                  tag: "FIToFIPmtStsRpt",
                  type: %ISOX.Schema.ComplexType{
                    content: [
                      %ISOX.Schema.Element{
                        tag: "GrpHdr",
                        type: %ISOX.Schema.ComplexType{
                          content: [
                            %ISOX.Schema.Element{
                              tag: "MsgId",
                              type: %ISOX.Schema.SimpleType{
                                base: "string",
                                pattern: "[M][0-9A-Z]{8}[a-zA-Z0-9]{23}",
                                enum: nil,
                                max_length: 32,
                                min_length: nil,
                                fraction_digits: nil,
                                total_digits: nil,
                                min_inclusive: nil,
                                max_inclusive: nil
                              },
                              min: 1,
                              max: 1
                            },
                            %ISOX.Schema.Element{
                              tag: "CreDtTm",
                              type: %ISOX.Schema.SimpleType{
                                base: "dateTime",
                                pattern:
                                  "[0-9]{4}-[0-9]{2}-[0-9]{2}T[0-9]{2}:[0-9]{2}:[0-9]{2}\\.[0-9]{3}Z",
                                enum: nil,
                                max_length: nil,
                                min_length: nil,
                                fraction_digits: nil,
                                total_digits: nil,
                                min_inclusive: nil,
                                max_inclusive: nil
                              },
                              min: 1,
                              max: 1
                            }
                          ],
                          attributes: [],
                          text: nil
                        },
                        min: 1,
                        max: 1
                      },
                      %ISOX.Schema.Element{
                        tag: "TxInfAndSts",
                        type: %ISOX.Schema.ComplexType{
                          content: [
                            %ISOX.Schema.Element{
                              tag: "OrgnlInstrId",
                              type: %ISOX.Schema.SimpleType{
                                base: "string",
                                pattern:
                                  "[E|D][0-9A-Z]{8}[0-9]{4}[0-1][0-9][0-3][0-9][0-2][0-9][0-5][0-9][a-zA-Z0-9]{11}",
                                enum: nil,
                                max_length: 32,
                                min_length: nil,
                                fraction_digits: nil,
                                total_digits: nil,
                                min_inclusive: nil,
                                max_inclusive: nil
                              },
                              min: 1,
                              max: 1
                            },
                            %ISOX.Schema.Element{
                              tag: "OrgnlEndToEndId",
                              type: %ISOX.Schema.SimpleType{
                                base: "string",
                                pattern:
                                  "[E][0-9A-Z]{8}[0-9]{4}[0-1][0-9][0-3][0-9][0-2][0-9][0-5][0-9][a-zA-Z0-9]{11}",
                                enum: nil,
                                max_length: 32,
                                min_length: nil,
                                fraction_digits: nil,
                                total_digits: nil,
                                min_inclusive: nil,
                                max_inclusive: nil
                              },
                              min: 1,
                              max: 1
                            },
                            %ISOX.Schema.Element{
                              tag: "TxSts",
                              type: %ISOX.Schema.SimpleType{
                                base: "string",
                                pattern: nil,
                                enum: ["ACCC", "ACSC", "ACSP", "RJCT"],
                                max_length: nil,
                                min_length: nil,
                                fraction_digits: nil,
                                total_digits: nil,
                                min_inclusive: nil,
                                max_inclusive: nil
                              },
                              min: 1,
                              max: 1
                            },
                            %ISOX.Schema.Element{
                              tag: "StsRsnInf",
                              type: %ISOX.Schema.ComplexType{
                                content: [
                                  %ISOX.Schema.Element{
                                    tag: "Rsn",
                                    type: %ISOX.Schema.ComplexType{
                                      content: [
                                        %ISOX.Schema.Choice{
                                          options: [
                                            %ISOX.Schema.Element{
                                              tag: "Cd",
                                              type: %ISOX.Schema.SimpleType{
                                                base: "string",
                                                pattern: nil,
                                                enum: [
                                                  "AB03",
                                                  "AB09",
                                                  "AB11",
                                                  "AC03",
                                                  "AC06",
                                                  "AC07",
                                                  "AC14",
                                                  "AG03",
                                                  "AG12",
                                                  "AG13",
                                                  "AGNT",
                                                  "AM01",
                                                  "AM02",
                                                  "AM04",
                                                  "AM09",
                                                  "AM12",
                                                  "AM18",
                                                  "AM23",
                                                  "BE01",
                                                  "BE05",
                                                  "BE15",
                                                  "BE17",
                                                  "CH11",
                                                  "CH16",
                                                  "CN01",
                                                  "DS02",
                                                  "DS04",
                                                  "DS0G",
                                                  "DS27",
                                                  "DT02",
                                                  "DT05",
                                                  "DU03",
                                                  "DUPL",
                                                  "ED05",
                                                  "FF07",
                                                  "FF08",
                                                  "FRAD",
                                                  "INDT",
                                                  "MD01",
                                                  "RC09",
                                                  "RC10",
                                                  "RR04",
                                                  "RR06",
                                                  "SL02",
                                                  "UPAY"
                                                ],
                                                max_length: nil,
                                                min_length: nil,
                                                fraction_digits: nil,
                                                total_digits: nil,
                                                min_inclusive: nil,
                                                max_inclusive: nil
                                              },
                                              min: 1,
                                              max: 1
                                            }
                                          ],
                                          min: 1,
                                          max: 1
                                        }
                                      ],
                                      attributes: [],
                                      text: nil
                                    },
                                    min: 0,
                                    max: 1
                                  },
                                  %ISOX.Schema.Element{
                                    tag: "AddtlInf",
                                    type: %ISOX.Schema.SimpleType{
                                      base: "string",
                                      pattern: nil,
                                      enum: nil,
                                      max_length: 105,
                                      min_length: 1,
                                      fraction_digits: nil,
                                      total_digits: nil,
                                      min_inclusive: nil,
                                      max_inclusive: nil
                                    },
                                    min: 0,
                                    max: :unbounded
                                  }
                                ],
                                attributes: [],
                                text: nil
                              },
                              min: 0,
                              max: :unbounded
                            },
                            %ISOX.Schema.Element{
                              tag: "FctvIntrBkSttlmDt",
                              type: %ISOX.Schema.ComplexType{
                                content: [
                                  %ISOX.Schema.Choice{
                                    options: [
                                      %ISOX.Schema.Element{
                                        tag: "DtTm",
                                        type: %ISOX.Schema.SimpleType{
                                          base: "dateTime",
                                          pattern:
                                            "[0-9]{4}-[0-9]{2}-[0-9]{2}T[0-9]{2}:[0-9]{2}:[0-9]{2}\\.[0-9]{3}Z",
                                          enum: nil,
                                          max_length: nil,
                                          min_length: nil,
                                          fraction_digits: nil,
                                          total_digits: nil,
                                          min_inclusive: nil,
                                          max_inclusive: nil
                                        },
                                        min: 1,
                                        max: 1
                                      }
                                    ],
                                    min: 1,
                                    max: 1
                                  }
                                ],
                                attributes: [],
                                text: nil
                              },
                              min: 0,
                              max: 1
                            },
                            %ISOX.Schema.Element{
                              tag: "OrgnlTxRef",
                              type: %ISOX.Schema.ComplexType{
                                content: [
                                  %ISOX.Schema.Element{
                                    tag: "IntrBkSttlmDt",
                                    type: %ISOX.Schema.SimpleType{
                                      base: "date",
                                      pattern: nil,
                                      enum: nil,
                                      max_length: nil,
                                      min_length: nil,
                                      fraction_digits: nil,
                                      total_digits: nil,
                                      min_inclusive: nil,
                                      max_inclusive: nil
                                    },
                                    min: 1,
                                    max: 1
                                  }
                                ],
                                attributes: [],
                                text: nil
                              },
                              min: 0,
                              max: 1
                            }
                          ],
                          attributes: [],
                          text: nil
                        },
                        min: 1,
                        max: :unbounded
                      }
                    ],
                    attributes: [],
                    text: nil
                  },
                  min: 1,
                  max: 1
                }
              ],
              attributes: [],
              text: nil
            },
            min: 1,
            max: 1
          }
        ]
      }
    }
  end

  def decode(xml), do: Codec.parse(schema(), xml)
  def encode(term), do: Codec.build(schema(), term, namespace())
end
