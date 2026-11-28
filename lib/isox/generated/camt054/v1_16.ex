defmodule ISOX.Generated.CAMT054.V1_16 do
  @moduledoc false

  alias ISOX.Xml.Codec

  def namespace, do: "https://www.bcb.gov.br/pi/camt.054/1.16"
  def msg_def_idr, do: "camt.054.spi.1.16"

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
                  tag: "BkToCstmrDbtCdtNtfctn",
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
                        tag: "Ntfctn",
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
                              tag: "Acct",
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
                              tag: "Ntry",
                              type: %ISOX.Schema.ComplexType{
                                content: [
                                  %ISOX.Schema.Element{
                                    tag: "Amt",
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
                                    tag: "CdtDbtInd",
                                    type: %ISOX.Schema.SimpleType{
                                      base: "string",
                                      pattern: nil,
                                      enum: ["CRDT", "DBIT"],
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
                                    tag: "Sts",
                                    type: %ISOX.Schema.ComplexType{
                                      content: [
                                        %ISOX.Schema.Choice{
                                          options: [
                                            %ISOX.Schema.Element{
                                              tag: "Cd",
                                              type: %ISOX.Schema.SimpleType{
                                                base: "string",
                                                pattern: nil,
                                                enum: ["BOOK", "INFO"],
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
                                    tag: "BookgDt",
                                    type: %ISOX.Schema.ComplexType{
                                      content: [
                                        %ISOX.Schema.Choice{
                                          options: [
                                            %ISOX.Schema.Element{
                                              tag: "Dt",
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
                                    tag: "ValDt",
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
                                    tag: "BkTxCd",
                                    type: %ISOX.Schema.ComplexType{
                                      content: [
                                        %ISOX.Schema.Element{
                                          tag: "Domn",
                                          type: %ISOX.Schema.ComplexType{
                                            content: [
                                              %ISOX.Schema.Element{
                                                tag: "Cd",
                                                type: %ISOX.Schema.SimpleType{
                                                  base: "string",
                                                  pattern: nil,
                                                  enum: ["CAMT", "PMNT"],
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
                                                tag: "Fmly",
                                                type: %ISOX.Schema.ComplexType{
                                                  content: [
                                                    %ISOX.Schema.Element{
                                                      tag: "Cd",
                                                      type: %ISOX.Schema.SimpleType{
                                                        base: "string",
                                                        pattern: nil,
                                                        enum: ["IRCT", "MCOP", "MDOP", "RRCT"],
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
                                                      tag: "SubFmlyCd",
                                                      type: %ISOX.Schema.SimpleType{
                                                        base: "string",
                                                        pattern: nil,
                                                        enum: ["DMCT", "NTAV", "RRTN"],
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
                                  },
                                  %ISOX.Schema.Element{
                                    tag: "AddtlInfInd",
                                    type: %ISOX.Schema.ComplexType{
                                      content: [
                                        %ISOX.Schema.Element{
                                          tag: "MsgNmId",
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
                                        }
                                      ],
                                      attributes: [],
                                      text: nil
                                    },
                                    min: 1,
                                    max: 1
                                  },
                                  %ISOX.Schema.Element{
                                    tag: "NtryDtls",
                                    type: %ISOX.Schema.ComplexType{
                                      content: [
                                        %ISOX.Schema.Element{
                                          tag: "TxDtls",
                                          type: %ISOX.Schema.ComplexType{
                                            content: [
                                              %ISOX.Schema.Element{
                                                tag: "Refs",
                                                type: %ISOX.Schema.ComplexType{
                                                  content: [
                                                    %ISOX.Schema.Element{
                                                      tag: "InstrId",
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
                                                      min: 0,
                                                      max: 1
                                                    },
                                                    %ISOX.Schema.Element{
                                                      tag: "EndToEndId",
                                                      type: %ISOX.Schema.SimpleType{
                                                        base: "string",
                                                        pattern:
                                                          "[E|L][0-9A-Z]{8}[0-9]{4}[0-1][0-9][0-3][0-9][0-2][0-9][0-5][0-9][a-zA-Z0-9]{11}",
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
                                                      tag: "TxId",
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
                                                    },
                                                    %ISOX.Schema.Element{
                                                      tag: "ClrSysRef",
                                                      type: %ISOX.Schema.SimpleType{
                                                        base: "string",
                                                        pattern:
                                                          "[A-Z]{3}[0-9]{4}[0-1][0-9][0-3][0-9][a-zA-Z0-9]{9}",
                                                        enum: nil,
                                                        max_length: 20,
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
                                                      tag: "Prtry",
                                                      type: %ISOX.Schema.ComplexType{
                                                        content: [
                                                          %ISOX.Schema.Element{
                                                            tag: "Tp",
                                                            type: %ISOX.Schema.SimpleType{
                                                              base: "string",
                                                              pattern: nil,
                                                              enum: ["ServiceLevel"],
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
                                                            tag: "Ref",
                                                            type: %ISOX.Schema.SimpleType{
                                                              base: "string",
                                                              pattern: nil,
                                                              enum: ["PAGAGD", "PAGFRD", "PAGPRI"],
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
                                                tag: "RltdPties",
                                                type: %ISOX.Schema.ComplexType{
                                                  content: [
                                                    %ISOX.Schema.Element{
                                                      tag: "InitgPty",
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
                                                                      type:
                                                                        %ISOX.Schema.ComplexType{
                                                                          content: [
                                                                            %ISOX.Schema.Choice{
                                                                              options: [
                                                                                %ISOX.Schema.Element{
                                                                                  tag: "OrgId",
                                                                                  type:
                                                                                    %ISOX.Schema.ComplexType{
                                                                                      content: [
                                                                                        %ISOX.Schema.Element{
                                                                                          tag:
                                                                                            "Othr",
                                                                                          type:
                                                                                            %ISOX.Schema.ComplexType{
                                                                                              content:
                                                                                                [
                                                                                                  %ISOX.Schema.Element{
                                                                                                    tag:
                                                                                                      "Id",
                                                                                                    type:
                                                                                                      %ISOX.Schema.SimpleType{
                                                                                                        base:
                                                                                                          "string",
                                                                                                        pattern:
                                                                                                          "[0-9A-Z]{12}[0-9]{2}",
                                                                                                        enum:
                                                                                                          nil,
                                                                                                        max_length:
                                                                                                          nil,
                                                                                                        min_length:
                                                                                                          nil,
                                                                                                        fraction_digits:
                                                                                                          nil,
                                                                                                        total_digits:
                                                                                                          nil,
                                                                                                        min_inclusive:
                                                                                                          nil,
                                                                                                        max_inclusive:
                                                                                                          nil
                                                                                                      },
                                                                                                    min:
                                                                                                      1,
                                                                                                    max:
                                                                                                      1
                                                                                                  }
                                                                                                ],
                                                                                              attributes:
                                                                                                [],
                                                                                              text:
                                                                                                nil
                                                                                            },
                                                                                          min: 1,
                                                                                          max: 1
                                                                                        }
                                                                                      ],
                                                                                      attributes:
                                                                                        [],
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
                                                      min: 0,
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
                                                                      tag: "Nm",
                                                                      type:
                                                                        %ISOX.Schema.SimpleType{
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
                                                                      type:
                                                                        %ISOX.Schema.ComplexType{
                                                                          content: [
                                                                            %ISOX.Schema.Choice{
                                                                              options: [
                                                                                %ISOX.Schema.Element{
                                                                                  tag: "PrvtId",
                                                                                  type:
                                                                                    %ISOX.Schema.ComplexType{
                                                                                      content: [
                                                                                        %ISOX.Schema.Element{
                                                                                          tag:
                                                                                            "Othr",
                                                                                          type:
                                                                                            %ISOX.Schema.ComplexType{
                                                                                              content:
                                                                                                [
                                                                                                  %ISOX.Schema.Element{
                                                                                                    tag:
                                                                                                      "Id",
                                                                                                    type:
                                                                                                      %ISOX.Schema.SimpleType{
                                                                                                        base:
                                                                                                          "string",
                                                                                                        pattern:
                                                                                                          "[0-9]{11}|[0-9A-Z]{12}[0-9]{2}",
                                                                                                        enum:
                                                                                                          nil,
                                                                                                        max_length:
                                                                                                          nil,
                                                                                                        min_length:
                                                                                                          nil,
                                                                                                        fraction_digits:
                                                                                                          nil,
                                                                                                        total_digits:
                                                                                                          nil,
                                                                                                        min_inclusive:
                                                                                                          nil,
                                                                                                        max_inclusive:
                                                                                                          nil
                                                                                                      },
                                                                                                    min:
                                                                                                      1,
                                                                                                    max:
                                                                                                      1
                                                                                                  }
                                                                                                ],
                                                                                              attributes:
                                                                                                [],
                                                                                              text:
                                                                                                nil
                                                                                            },
                                                                                          min: 1,
                                                                                          max: 1
                                                                                        }
                                                                                      ],
                                                                                      attributes:
                                                                                        [],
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
                                                                              "[0-9A-Z]{1,20}",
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
                                                                        type:
                                                                          %ISOX.Schema.SimpleType{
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
                                                                      type:
                                                                        %ISOX.Schema.SimpleType{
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
                                                                      type:
                                                                        %ISOX.Schema.ComplexType{
                                                                          content: [
                                                                            %ISOX.Schema.Choice{
                                                                              options: [
                                                                                %ISOX.Schema.Element{
                                                                                  tag: "PrvtId",
                                                                                  type:
                                                                                    %ISOX.Schema.ComplexType{
                                                                                      content: [
                                                                                        %ISOX.Schema.Element{
                                                                                          tag:
                                                                                            "Othr",
                                                                                          type:
                                                                                            %ISOX.Schema.ComplexType{
                                                                                              content:
                                                                                                [
                                                                                                  %ISOX.Schema.Element{
                                                                                                    tag:
                                                                                                      "Id",
                                                                                                    type:
                                                                                                      %ISOX.Schema.SimpleType{
                                                                                                        base:
                                                                                                          "string",
                                                                                                        pattern:
                                                                                                          "[0-9]{11}|[0-9A-Z]{12}[0-9]{2}",
                                                                                                        enum:
                                                                                                          nil,
                                                                                                        max_length:
                                                                                                          nil,
                                                                                                        min_length:
                                                                                                          nil,
                                                                                                        fraction_digits:
                                                                                                          nil,
                                                                                                        total_digits:
                                                                                                          nil,
                                                                                                        min_inclusive:
                                                                                                          nil,
                                                                                                        max_inclusive:
                                                                                                          nil
                                                                                                      },
                                                                                                    min:
                                                                                                      1,
                                                                                                    max:
                                                                                                      1
                                                                                                  }
                                                                                                ],
                                                                                              attributes:
                                                                                                [],
                                                                                              text:
                                                                                                nil
                                                                                            },
                                                                                          min: 1,
                                                                                          max: 1
                                                                                        }
                                                                                      ],
                                                                                      attributes:
                                                                                        [],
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
                                                                              "[0-9A-Z]{1,20}",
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
                                                                        type:
                                                                          %ISOX.Schema.SimpleType{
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
                                                                      type:
                                                                        %ISOX.Schema.SimpleType{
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
                                                min: 0,
                                                max: 1
                                              },
                                              %ISOX.Schema.Element{
                                                tag: "RltdAgts",
                                                type: %ISOX.Schema.ComplexType{
                                                  content: [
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
                                                                        type:
                                                                          %ISOX.Schema.SimpleType{
                                                                            base: "string",
                                                                            pattern:
                                                                              "[0-9A-Z]{8}",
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
                                                      min: 0,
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
                                                                        type:
                                                                          %ISOX.Schema.SimpleType{
                                                                            base: "string",
                                                                            pattern:
                                                                              "[0-9A-Z]{8}",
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
                                                      min: 0,
                                                      max: 1
                                                    },
                                                    %ISOX.Schema.Element{
                                                      tag: "Prtry",
                                                      type: %ISOX.Schema.ComplexType{
                                                        content: [
                                                          %ISOX.Schema.Element{
                                                            tag: "Tp",
                                                            type: %ISOX.Schema.SimpleType{
                                                              base: "string",
                                                              pattern: nil,
                                                              enum: [
                                                                "ContraparteSelic",
                                                                "ContraparteSTR"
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
                                                            tag: "Agt",
                                                            type: %ISOX.Schema.ComplexType{
                                                              content: [
                                                                %ISOX.Schema.Element{
                                                                  tag: "FinInstnId",
                                                                  type: %ISOX.Schema.ComplexType{
                                                                    content: [
                                                                      %ISOX.Schema.Element{
                                                                        tag: "ClrSysMmbId",
                                                                        type:
                                                                          %ISOX.Schema.ComplexType{
                                                                            content: [
                                                                              %ISOX.Schema.Element{
                                                                                tag: "MmbId",
                                                                                type:
                                                                                  %ISOX.Schema.SimpleType{
                                                                                    base:
                                                                                      "string",
                                                                                    pattern:
                                                                                      "[0-9A-Z]{8}",
                                                                                    enum: nil,
                                                                                    max_length: 8,
                                                                                    min_length:
                                                                                      nil,
                                                                                    fraction_digits:
                                                                                      nil,
                                                                                    total_digits:
                                                                                      nil,
                                                                                    min_inclusive:
                                                                                      nil,
                                                                                    max_inclusive:
                                                                                      nil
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
                                                min: 0,
                                                max: 1
                                              },
                                              %ISOX.Schema.Element{
                                                tag: "Purp",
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
                                                              "GSCB",
                                                              "IPAY",
                                                              "IPRT",
                                                              "OTHR",
                                                              "REFU"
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
                                                tag: "RmtInf",
                                                type: %ISOX.Schema.ComplexType{
                                                  content: [
                                                    %ISOX.Schema.Element{
                                                      tag: "Ustrd",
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
                                                      min: 0,
                                                      max: 1
                                                    },
                                                    %ISOX.Schema.Element{
                                                      tag: "Strd",
                                                      type: %ISOX.Schema.ComplexType{
                                                        content: [
                                                          %ISOX.Schema.Element{
                                                            tag: "RfrdDocInf",
                                                            type: %ISOX.Schema.ComplexType{
                                                              content: [
                                                                %ISOX.Schema.Element{
                                                                  tag: "Tp",
                                                                  type: %ISOX.Schema.ComplexType{
                                                                    content: [
                                                                      %ISOX.Schema.Element{
                                                                        tag: "CdOrPrtry",
                                                                        type:
                                                                          %ISOX.Schema.ComplexType{
                                                                            content: [
                                                                              %ISOX.Schema.Choice{
                                                                                options: [
                                                                                  %ISOX.Schema.Element{
                                                                                    tag: "Prtry",
                                                                                    type:
                                                                                      %ISOX.Schema.SimpleType{
                                                                                        base:
                                                                                          "string",
                                                                                        pattern:
                                                                                          nil,
                                                                                        enum: [
                                                                                          "AGFSS",
                                                                                          "AGTEC",
                                                                                          "AGTOT"
                                                                                        ],
                                                                                        max_length:
                                                                                          nil,
                                                                                        min_length:
                                                                                          nil,
                                                                                        fraction_digits:
                                                                                          nil,
                                                                                        total_digits:
                                                                                          nil,
                                                                                        min_inclusive:
                                                                                          nil,
                                                                                        max_inclusive:
                                                                                          nil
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
                                                                        tag: "Issr",
                                                                        type:
                                                                          %ISOX.Schema.SimpleType{
                                                                            base: "string",
                                                                            pattern:
                                                                              "[0-9A-Z]{8}",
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
                                                          },
                                                          %ISOX.Schema.Element{
                                                            tag: "RfrdDocAmt",
                                                            type: %ISOX.Schema.ComplexType{
                                                              content: [
                                                                %ISOX.Schema.Element{
                                                                  tag: "AdjstmntAmtAndRsn",
                                                                  type: %ISOX.Schema.ComplexType{
                                                                    content: [
                                                                      %ISOX.Schema.Element{
                                                                        tag: "Amt",
                                                                        type:
                                                                          %ISOX.Schema.ComplexType{
                                                                            content: [],
                                                                            attributes: [
                                                                              %ISOX.Schema.Attribute{
                                                                                tag: "Ccy",
                                                                                type:
                                                                                  %ISOX.Schema.SimpleType{
                                                                                    base:
                                                                                      "string",
                                                                                    pattern: nil,
                                                                                    enum: ["BRL"],
                                                                                    max_length:
                                                                                      nil,
                                                                                    min_length:
                                                                                      nil,
                                                                                    fraction_digits:
                                                                                      nil,
                                                                                    total_digits:
                                                                                      nil,
                                                                                    min_inclusive:
                                                                                      nil,
                                                                                    max_inclusive:
                                                                                      nil
                                                                                  },
                                                                                required: true
                                                                              }
                                                                            ],
                                                                            text:
                                                                              %ISOX.Schema.SimpleType{
                                                                                base: "decimal",
                                                                                pattern: nil,
                                                                                enum: nil,
                                                                                max_length: nil,
                                                                                min_length: nil,
                                                                                fraction_digits:
                                                                                  2,
                                                                                total_digits: 18,
                                                                                min_inclusive:
                                                                                  "0",
                                                                                max_inclusive: nil
                                                                              }
                                                                          },
                                                                        min: 1,
                                                                        max: 1
                                                                      },
                                                                      %ISOX.Schema.Element{
                                                                        tag: "Rsn",
                                                                        type:
                                                                          %ISOX.Schema.SimpleType{
                                                                            base: "string",
                                                                            pattern: nil,
                                                                            enum: ["VLCP", "VLDN"],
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
                                                                  max: 2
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
                                                min: 0,
                                                max: 1
                                              },
                                              %ISOX.Schema.Element{
                                                tag: "RltdDts",
                                                type: %ISOX.Schema.ComplexType{
                                                  content: [
                                                    %ISOX.Schema.Element{
                                                      tag: "AccptncDtTm",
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
                                                max: 1
                                              },
                                              %ISOX.Schema.Element{
                                                tag: "Tax",
                                                type: %ISOX.Schema.ComplexType{
                                                  content: [
                                                    %ISOX.Schema.Element{
                                                      tag: "RefNb",
                                                      type: %ISOX.Schema.SimpleType{
                                                        base: "string",
                                                        pattern: "[a-zA-Z0-9]{1,50}",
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
                                                      tag: "Rcrd",
                                                      type: %ISOX.Schema.ComplexType{
                                                        content: [
                                                          %ISOX.Schema.Element{
                                                            tag: "Tp",
                                                            type: %ISOX.Schema.SimpleType{
                                                              base: "string",
                                                              pattern: nil,
                                                              enum: ["CBSSPLIT", "IBSSPLIT"],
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
                                                            tag: "Ctgy",
                                                            type: %ISOX.Schema.SimpleType{
                                                              base: "string",
                                                              pattern: nil,
                                                              enum: ["INF"],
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
                                                            tag: "TaxAmt",
                                                            type: %ISOX.Schema.ComplexType{
                                                              content: [
                                                                %ISOX.Schema.Element{
                                                                  tag: "TtlAmt",
                                                                  type: %ISOX.Schema.ComplexType{
                                                                    content: [],
                                                                    attributes: [
                                                                      %ISOX.Schema.Attribute{
                                                                        tag: "Ccy",
                                                                        type:
                                                                          %ISOX.Schema.SimpleType{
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
                                                      min: 2,
                                                      max: 2
                                                    }
                                                  ],
                                                  attributes: [],
                                                  text: nil
                                                },
                                                min: 0,
                                                max: 1
                                              },
                                              %ISOX.Schema.Element{
                                                tag: "RtrInf",
                                                type: %ISOX.Schema.ComplexType{
                                                  content: [
                                                    %ISOX.Schema.Element{
                                                      tag: "Rsn",
                                                      type: %ISOX.Schema.ComplexType{
                                                        content: [
                                                          %ISOX.Schema.Element{
                                                            tag: "Cd",
                                                            type: %ISOX.Schema.SimpleType{
                                                              base: "string",
                                                              pattern: nil,
                                                              enum: [
                                                                "BE08",
                                                                "FR01",
                                                                "MD06",
                                                                "SL02"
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
                                                      min: 1,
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
                                                tag: "AddtlTxInf",
                                                type: %ISOX.Schema.SimpleType{
                                                  base: "string",
                                                  pattern: nil,
                                                  enum: ["HIGH", "NORM"],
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
                                    min: 1,
                                    max: 1
                                  },
                                  %ISOX.Schema.Element{
                                    tag: "AddtlNtryInf",
                                    type: %ISOX.Schema.SimpleType{
                                      base: "string",
                                      pattern: nil,
                                      enum: nil,
                                      max_length: 4,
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
                            },
                            %ISOX.Schema.Element{
                              tag: "AddtlNtfctnInf",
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
