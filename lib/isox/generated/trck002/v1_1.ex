defmodule ISOX.Generated.TRCK002.V1_1 do
  @moduledoc false

  alias ISOX.Xml.Codec

  def namespace, do: "https://www.bcb.gov.br/pi/trck.002/1.1"
  def msg_def_idr, do: "trck.002.spi.1.1"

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
                  tag: "PmtStsTrckrRpt",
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
                        tag: "TrckrStsAndTx",
                        type: %ISOX.Schema.ComplexType{
                          content: [
                            %ISOX.Schema.Element{
                              tag: "TxSts",
                              type: %ISOX.Schema.ComplexType{
                                content: [
                                  %ISOX.Schema.Element{
                                    tag: "Sts",
                                    type: %ISOX.Schema.SimpleType{
                                      base: "string",
                                      pattern: nil,
                                      enum: ["ACCC"],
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
                              tag: "Tx",
                              type: %ISOX.Schema.ComplexType{
                                content: [
                                  %ISOX.Schema.Element{
                                    tag: "PmtId",
                                    type: %ISOX.Schema.ComplexType{
                                      content: [
                                        %ISOX.Schema.Element{
                                          tag: "InstrId",
                                          type: %ISOX.Schema.SimpleType{
                                            base: "string",
                                            pattern:
                                              "[D][0-9A-Z]{8}[0-9]{4}[0-1][0-9][0-3][0-9][0-2][0-9][0-5][0-9][a-zA-Z0-9]{11}",
                                            enum: nil,
                                            max_length: 32,
                                            min_length: nil,
                                            fraction_digits: nil,
                                            total_digits: nil,
                                            min_inclusive: nil,
                                            max_inclusive: nil
                                          },
                                          min: 0,
                                          max: 1
                                        },
                                        %ISOX.Schema.Element{
                                          tag: "EndToEndId",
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
                                        }
                                      ],
                                      attributes: [],
                                      text: nil
                                    },
                                    min: 1,
                                    max: 1
                                  },
                                  %ISOX.Schema.Element{
                                    tag: "PmtTpInf",
                                    type: %ISOX.Schema.ComplexType{
                                      content: [
                                        %ISOX.Schema.Element{
                                          tag: "LclInstrm",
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
                                                        "APDN",
                                                        "APES",
                                                        "AUTO",
                                                        "DICT",
                                                        "INIC",
                                                        "MANU",
                                                        "QRDN",
                                                        "QRES"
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
                                    tag: "PmtScnro",
                                    type: %ISOX.Schema.ComplexType{
                                      content: [
                                        %ISOX.Schema.Element{
                                          tag: "Prtry",
                                          type: %ISOX.Schema.SimpleType{
                                            base: "string",
                                            pattern: nil,
                                            enum: ["BOK1", "BOK2"],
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
                                    tag: "IntrBkSttlmAmt",
                                    type: %ISOX.Schema.ComplexType{
                                      content: [],
                                      attributes: [
                                        %ISOX.Schema.Attribute{
                                          tag: "Ccy",
                                          type: %ISOX.Schema.SimpleType{
                                            base: "string",
                                            pattern: nil,
                                            enum: ["BRL"],
                                            max_length: nil,
                                            min_length: nil,
                                            fraction_digits: nil,
                                            total_digits: nil,
                                            min_inclusive: nil,
                                            max_inclusive: nil
                                          },
                                          required: true
                                        }
                                      ],
                                      text: %ISOX.Schema.SimpleType{
                                        base: "decimal",
                                        pattern: nil,
                                        enum: nil,
                                        max_length: nil,
                                        min_length: nil,
                                        fraction_digits: 2,
                                        total_digits: 18,
                                        min_inclusive: "0",
                                        max_inclusive: nil
                                      }
                                    },
                                    min: 1,
                                    max: 1
                                  },
                                  %ISOX.Schema.Element{
                                    tag: "ReqdExctnDt",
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
                                    min: 1,
                                    max: 1
                                  },
                                  %ISOX.Schema.Element{
                                    tag: "Dbtr",
                                    type: %ISOX.Schema.ComplexType{
                                      content: [
                                        %ISOX.Schema.Choice{
                                          options: [
                                            %ISOX.Schema.Element{
                                              tag: "Pty",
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
                                                                    type:
                                                                      %ISOX.Schema.ComplexType{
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
                                                                                fraction_digits:
                                                                                  nil,
                                                                                total_digits: nil,
                                                                                min_inclusive:
                                                                                  nil,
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
                                    tag: "DbtrAcct",
                                    type: %ISOX.Schema.ComplexType{
                                      content: [
                                        %ISOX.Schema.Element{
                                          tag: "Id",
                                          type: %ISOX.Schema.ComplexType{
                                            content: [
                                              %ISOX.Schema.Choice{
                                                options: [
                                                  %ISOX.Schema.Element{
                                                    tag: "Othr",
                                                    type: %ISOX.Schema.ComplexType{
                                                      content: [
                                                        %ISOX.Schema.Element{
                                                          tag: "Id",
                                                          type: %ISOX.Schema.SimpleType{
                                                            base: "string",
                                                            pattern: "[0-9A-Z]{1,20}",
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
                                                          tag: "Issr",
                                                          type: %ISOX.Schema.SimpleType{
                                                            base: "integer",
                                                            pattern: "[0-9]{1,4}",
                                                            enum: nil,
                                                            max_length: nil,
                                                            min_length: nil,
                                                            fraction_digits: nil,
                                                            total_digits: nil,
                                                            min_inclusive: nil,
                                                            max_inclusive: nil
                                                          },
                                                          min: 0,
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
                                          tag: "Tp",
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
                                                        "CACC",
                                                        "OTHR",
                                                        "SLRY",
                                                        "SVGS",
                                                        "TRAN"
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
                                    tag: "DbtrAgt",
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
                                  },
                                  %ISOX.Schema.Element{
                                    tag: "CdtrAgt",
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
                                  },
                                  %ISOX.Schema.Element{
                                    tag: "Cdtr",
                                    type: %ISOX.Schema.ComplexType{
                                      content: [
                                        %ISOX.Schema.Choice{
                                          options: [
                                            %ISOX.Schema.Element{
                                              tag: "Pty",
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
                                                                    type:
                                                                      %ISOX.Schema.ComplexType{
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
                                                                                fraction_digits:
                                                                                  nil,
                                                                                total_digits: nil,
                                                                                min_inclusive:
                                                                                  nil,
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
                                    tag: "CdtrAcct",
                                    type: %ISOX.Schema.ComplexType{
                                      content: [
                                        %ISOX.Schema.Element{
                                          tag: "Id",
                                          type: %ISOX.Schema.ComplexType{
                                            content: [
                                              %ISOX.Schema.Choice{
                                                options: [
                                                  %ISOX.Schema.Element{
                                                    tag: "Othr",
                                                    type: %ISOX.Schema.ComplexType{
                                                      content: [
                                                        %ISOX.Schema.Element{
                                                          tag: "Id",
                                                          type: %ISOX.Schema.SimpleType{
                                                            base: "string",
                                                            pattern: "[0-9A-Z]{1,20}",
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
                                                          tag: "Issr",
                                                          type: %ISOX.Schema.SimpleType{
                                                            base: "integer",
                                                            pattern: "[0-9]{1,4}",
                                                            enum: nil,
                                                            max_length: nil,
                                                            min_length: nil,
                                                            fraction_digits: nil,
                                                            total_digits: nil,
                                                            min_inclusive: nil,
                                                            max_inclusive: nil
                                                          },
                                                          min: 0,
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
                                          tag: "Tp",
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
                                                        "CACC",
                                                        "OTHR",
                                                        "SLRY",
                                                        "SVGS",
                                                        "TRAN"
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
                                        },
                                        %ISOX.Schema.Element{
                                          tag: "Prxy",
                                          type: %ISOX.Schema.ComplexType{
                                            content: [
                                              %ISOX.Schema.Element{
                                                tag: "Id",
                                                type: %ISOX.Schema.SimpleType{
                                                  base: "string",
                                                  pattern: nil,
                                                  enum: nil,
                                                  max_length: 77,
                                                  min_length: 1,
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
