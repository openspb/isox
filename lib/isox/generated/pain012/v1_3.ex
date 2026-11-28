defmodule ISOX.Generated.PAIN012.V1_3 do
  @moduledoc false

  alias ISOX.Xml.Codec

  def namespace, do: "https://www.bcb.gov.br/pi/pain.012/1.3"
  def msg_def_idr, do: "pain.012.spi.1.3"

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
                  tag: "MndtAccptncRpt",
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
                            },
                            %ISOX.Schema.Element{
                              tag: "InstgAgt",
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
                          attributes: [],
                          text: nil
                        },
                        min: 1,
                        max: 1
                      },
                      %ISOX.Schema.Element{
                        tag: "UndrlygAccptncDtls",
                        type: %ISOX.Schema.ComplexType{
                          content: [
                            %ISOX.Schema.Element{
                              tag: "AccptncRslt",
                              type: %ISOX.Schema.ComplexType{
                                content: [
                                  %ISOX.Schema.Element{
                                    tag: "Accptd",
                                    type: %ISOX.Schema.SimpleType{
                                      base: "boolean",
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
                                  },
                                  %ISOX.Schema.Element{
                                    tag: "RjctRsn",
                                    type: %ISOX.Schema.ComplexType{
                                      content: [
                                        %ISOX.Schema.Element{
                                          tag: "Prtry",
                                          type: %ISOX.Schema.SimpleType{
                                            base: "string",
                                            pattern: nil,
                                            enum: [
                                              "AC01",
                                              "AC04",
                                              "AC06",
                                              "AG12",
                                              "AM05",
                                              "AP01",
                                              "AP02",
                                              "AP03",
                                              "AP04",
                                              "AP05",
                                              "AP06",
                                              "AP07",
                                              "AP08",
                                              "AP09",
                                              "AP10",
                                              "AP11",
                                              "AP12",
                                              "AP13",
                                              "AP14",
                                              "AP15",
                                              "CH16",
                                              "DS27",
                                              "MD01",
                                              "MD20",
                                              "RC09",
                                              "RC10",
                                              "SA01"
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
                            },
                            %ISOX.Schema.Element{
                              tag: "OrgnlMndt",
                              type: %ISOX.Schema.ComplexType{
                                content: [
                                  %ISOX.Schema.Choice{
                                    options: [
                                      %ISOX.Schema.Element{
                                        tag: "OrgnlMndt",
                                        type: %ISOX.Schema.ComplexType{
                                          content: [
                                            %ISOX.Schema.Element{
                                              tag: "MndtId",
                                              type: %ISOX.Schema.SimpleType{
                                                base: "string",
                                                pattern:
                                                  "[R|C][R|N][0-9A-Z]{8}[0-9]{4}[0-1][0-9][0-3][0-9][a-zA-Z0-9]{11}",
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
                                              tag: "MndtReqId",
                                              type: %ISOX.Schema.SimpleType{
                                                base: "string",
                                                pattern:
                                                  "[I][S][0-9A-Z]{8}[0-9]{4}[0-1][0-9][0-3][0-9][a-zA-Z0-9]{11}",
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
                                              tag: "Ocrncs",
                                              type: %ISOX.Schema.ComplexType{
                                                content: [
                                                  %ISOX.Schema.Element{
                                                    tag: "SeqTp",
                                                    type: %ISOX.Schema.SimpleType{
                                                      base: "string",
                                                      pattern: nil,
                                                      enum: ["RCUR"],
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
                                                    tag: "Frqcy",
                                                    type: %ISOX.Schema.ComplexType{
                                                      content: [
                                                        %ISOX.Schema.Choice{
                                                          options: [
                                                            %ISOX.Schema.Element{
                                                              tag: "Tp",
                                                              type: %ISOX.Schema.SimpleType{
                                                                base: "string",
                                                                pattern: nil,
                                                                enum: [
                                                                  "MIAN",
                                                                  "MNTH",
                                                                  "QURT",
                                                                  "WEEK",
                                                                  "YEAR"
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
                                                    tag: "FrstColltnDt",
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
                                                  },
                                                  %ISOX.Schema.Element{
                                                    tag: "FnlColltnDt",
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
                                                    min: 0,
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
                                              tag: "TrckgInd",
                                              type: %ISOX.Schema.SimpleType{
                                                base: "boolean",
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
                                            },
                                            %ISOX.Schema.Element{
                                              tag: "ColltnAmt",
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
                                              min: 0,
                                              max: 1
                                            },
                                            %ISOX.Schema.Element{
                                              tag: "Cdtr",
                                              type: %ISOX.Schema.ComplexType{
                                                content: [
                                                  %ISOX.Schema.Element{
                                                    tag: "Nm",
                                                    type: %ISOX.Schema.SimpleType{
                                                      base: "string",
                                                      pattern: nil,
                                                      enum: nil,
                                                      max_length: 140,
                                                      min_length: 1,
                                                      fraction_digits: nil,
                                                      total_digits: nil,
                                                      min_inclusive: nil,
                                                      max_inclusive: nil
                                                    },
                                                    min: 1,
                                                    max: 1
                                                  },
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
                                              tag: "Dbtr",
                                              type: %ISOX.Schema.ComplexType{
                                                content: [
                                                  %ISOX.Schema.Element{
                                                    tag: "PstlAdr",
                                                    type: %ISOX.Schema.ComplexType{
                                                      content: [
                                                        %ISOX.Schema.Element{
                                                          tag: "TwnNm",
                                                          type: %ISOX.Schema.SimpleType{
                                                            base: "string",
                                                            pattern: "[0-9]{7}",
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
                                                  },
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
                                                                      base: "integer",
                                                                      pattern: "[0-9]{1,20}",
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
                                              tag: "UltmtDbtr",
                                              type: %ISOX.Schema.ComplexType{
                                                content: [
                                                  %ISOX.Schema.Element{
                                                    tag: "Nm",
                                                    type: %ISOX.Schema.SimpleType{
                                                      base: "string",
                                                      pattern: nil,
                                                      enum: nil,
                                                      max_length: 140,
                                                      min_length: 1,
                                                      fraction_digits: nil,
                                                      total_digits: nil,
                                                      min_inclusive: nil,
                                                      max_inclusive: nil
                                                    },
                                                    min: 1,
                                                    max: 1
                                                  },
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
                                              min: 0,
                                              max: 1
                                            },
                                            %ISOX.Schema.Element{
                                              tag: "MndtRef",
                                              type: %ISOX.Schema.SimpleType{
                                                base: "string",
                                                pattern:
                                                  "(SC|IC|IS)[0-9A-Z]{8}[0-9]{4}[0-1][0-9][0-3][0-9][a-zA-Z0-9]{11}",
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
                                            },
                                            %ISOX.Schema.Element{
                                              tag: "RfrdDoc",
                                              type: %ISOX.Schema.ComplexType{
                                                content: [
                                                  %ISOX.Schema.Element{
                                                    tag: "Nb",
                                                    type: %ISOX.Schema.SimpleType{
                                                      base: "string",
                                                      pattern: nil,
                                                      enum: nil,
                                                      max_length: 35,
                                                      min_length: 1,
                                                      fraction_digits: nil,
                                                      total_digits: nil,
                                                      min_inclusive: nil,
                                                      max_inclusive: nil
                                                    },
                                                    min: 1,
                                                    max: 1
                                                  },
                                                  %ISOX.Schema.Element{
                                                    tag: "CdtrRef",
                                                    type: %ISOX.Schema.SimpleType{
                                                      base: "string",
                                                      pattern: nil,
                                                      enum: nil,
                                                      max_length: 35,
                                                      min_length: 1,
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
                              tag: "SplmtryData",
                              type: %ISOX.Schema.ComplexType{
                                content: [
                                  %ISOX.Schema.Element{
                                    tag: "Envlp",
                                    type: %ISOX.Schema.ComplexType{
                                      content: [
                                        %ISOX.Schema.Element{
                                          tag: "MndtPrcgDtls",
                                          type: %ISOX.Schema.ComplexType{
                                            content: [
                                              %ISOX.Schema.Element{
                                                tag: "MndtPrcgTp",
                                                type: %ISOX.Schema.SimpleType{
                                                  base: "string",
                                                  pattern: nil,
                                                  enum: [
                                                    "AUT1",
                                                    "AUT2",
                                                    "AUT3",
                                                    "AUT4",
                                                    "CRTN",
                                                    "UPDT"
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
                                          min: 0,
                                          max: 3
                                        },
                                        %ISOX.Schema.Element{
                                          tag: "MndtSts",
                                          type: %ISOX.Schema.SimpleType{
                                            base: "string",
                                            pattern: nil,
                                            enum: ["CCLD", "CFDB", "PDNG"],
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
