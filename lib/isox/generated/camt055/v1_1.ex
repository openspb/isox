defmodule ISOX.Generated.CAMT055.V1_1 do
  @moduledoc false

  alias ISOX.Xml.Codec

  def namespace, do: "https://www.bcb.gov.br/pi/camt.055/1.1"
  def msg_def_idr, do: "camt.055.spi.1.1"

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
                  tag: "CstmrPmtCxlReq",
                  type: %ISOX.Schema.ComplexType{
                    content: [
                      %ISOX.Schema.Element{
                        tag: "Assgnmt",
                        type: %ISOX.Schema.ComplexType{
                          content: [
                            %ISOX.Schema.Element{
                              tag: "Id",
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
                              tag: "Assgnr",
                              type: %ISOX.Schema.ComplexType{
                                content: [
                                  %ISOX.Schema.Choice{
                                    options: [
                                      %ISOX.Schema.Element{
                                        tag: "Agt",
                                        type: %ISOX.Schema.ComplexType{
                                          content: [
                                            %ISOX.Schema.Element{
                                              tag: "FinInstnId",
                                              type: %ISOX.Schema.ComplexType{
                                                content: [
                                                  %ISOX.Schema.Element{
                                                    tag: "ClrSysMmbId",
                                                    type: %ISOX.Schema.ComplexType{
                                                      content: [
                                                        %ISOX.Schema.Element{
                                                          tag: "MmbId",
                                                          type: %ISOX.Schema.SimpleType{
                                                            base: "string",
                                                            pattern: "[0-9A-Z]{8}",
                                                            enum: nil,
                                                            max_length: 8,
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
                                    ],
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
                              tag: "Assgne",
                              type: %ISOX.Schema.ComplexType{
                                content: [
                                  %ISOX.Schema.Choice{
                                    options: [
                                      %ISOX.Schema.Element{
                                        tag: "Agt",
                                        type: %ISOX.Schema.ComplexType{
                                          content: [
                                            %ISOX.Schema.Element{
                                              tag: "FinInstnId",
                                              type: %ISOX.Schema.ComplexType{
                                                content: [
                                                  %ISOX.Schema.Element{
                                                    tag: "ClrSysMmbId",
                                                    type: %ISOX.Schema.ComplexType{
                                                      content: [
                                                        %ISOX.Schema.Element{
                                                          tag: "MmbId",
                                                          type: %ISOX.Schema.SimpleType{
                                                            base: "string",
                                                            pattern: "[0-9A-Z]{8}",
                                                            enum: nil,
                                                            max_length: 8,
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
                                    ],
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
                        tag: "Undrlyg",
                        type: %ISOX.Schema.ComplexType{
                          content: [
                            %ISOX.Schema.Element{
                              tag: "OrgnlPmtInfAndCxl",
                              type: %ISOX.Schema.ComplexType{
                                content: [
                                  %ISOX.Schema.Element{
                                    tag: "PmtCxlId",
                                    type: %ISOX.Schema.SimpleType{
                                      base: "string",
                                      pattern:
                                        "[C][A][0-9A-Z]{8}[0-9]{4}[0-1][0-9][0-3][0-9][a-zA-Z0-9]{11}",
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
                                  },
                                  %ISOX.Schema.Element{
                                    tag: "OrgnlPmtInfId",
                                    type: %ISOX.Schema.SimpleType{
                                      base: "string",
                                      pattern: "[a-zA-Z0-9]{1,35}",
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
                                  },
                                  %ISOX.Schema.Element{
                                    tag: "CxlRsnInf",
                                    type: %ISOX.Schema.ComplexType{
                                      content: [
                                        %ISOX.Schema.Element{
                                          tag: "Orgtr",
                                          type: %ISOX.Schema.ComplexType{
                                            content: [
                                              %ISOX.Schema.Element{
                                                tag: "Id",
                                                type: %ISOX.Schema.ComplexType{
                                                  content: [
                                                    %ISOX.Schema.Choice{
                                                      options: [
                                                        %ISOX.Schema.Element{
                                                          tag: "PrvtId",
                                                          type: %ISOX.Schema.ComplexType{
                                                            content: [
                                                              %ISOX.Schema.Element{
                                                                tag: "Othr",
                                                                type: %ISOX.Schema.ComplexType{
                                                                  content: [
                                                                    %ISOX.Schema.Element{
                                                                      tag: "Id",
                                                                      type:
                                                                        %ISOX.Schema.SimpleType{
                                                                          base: "string",
                                                                          pattern:
                                                                            "[0-9]{11}|[0-9A-Z]{12}[0-9]{2}",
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
                                                              }
                                                            ],
                                                            attributes: [],
                                                            text: nil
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
                                          tag: "Rsn",
                                          type: %ISOX.Schema.ComplexType{
                                            content: [
                                              %ISOX.Schema.Choice{
                                                options: [
                                                  %ISOX.Schema.Element{
                                                    tag: "Prtry",
                                                    type: %ISOX.Schema.SimpleType{
                                                      base: "string",
                                                      pattern: nil,
                                                      enum: [
                                                        "ACCT",
                                                        "BLCK",
                                                        "CCLD",
                                                        "FAIL",
                                                        "OTHR",
                                                        "SLBD",
                                                        "SLCR"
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
                                    tag: "TxInf",
                                    type: %ISOX.Schema.ComplexType{
                                      content: [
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
                                          tag: "SplmtryData",
                                          type: %ISOX.Schema.ComplexType{
                                            content: [
                                              %ISOX.Schema.Element{
                                                tag: "Envlp",
                                                type: %ISOX.Schema.ComplexType{
                                                  content: [
                                                    %ISOX.Schema.Element{
                                                      tag: "CxlPrcgDtls",
                                                      type: %ISOX.Schema.ComplexType{
                                                        content: [
                                                          %ISOX.Schema.Element{
                                                            tag: "CxlPrcgTp",
                                                            type: %ISOX.Schema.SimpleType{
                                                              base: "string",
                                                              pattern: nil,
                                                              enum: ["DHIP", "DHSR"],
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
                                                            tag: "PrcgDtTm",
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
