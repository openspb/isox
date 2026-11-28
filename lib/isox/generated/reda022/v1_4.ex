defmodule ISOX.Generated.REDA022.V1_4 do
  @moduledoc false

  alias ISOX.Xml.Codec

  def namespace, do: "https://www.bcb.gov.br/pi/reda.022/1.4"
  def msg_def_idr, do: "reda.022.spi.1.4"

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
                  tag: "PtyModReq",
                  type: %ISOX.Schema.ComplexType{
                    content: [
                      %ISOX.Schema.Element{
                        tag: "MsgHdr",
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
                        tag: "SysPtyId",
                        type: %ISOX.Schema.ComplexType{
                          content: [
                            %ISOX.Schema.Element{
                              tag: "Id",
                              type: %ISOX.Schema.ComplexType{
                                content: [
                                  %ISOX.Schema.Element{
                                    tag: "Id",
                                    type: %ISOX.Schema.ComplexType{
                                      content: [
                                        %ISOX.Schema.Choice{
                                          options: [
                                            %ISOX.Schema.Element{
                                              tag: "PrtryId",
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
                                                  },
                                                  %ISOX.Schema.Element{
                                                    tag: "Issr",
                                                    type: %ISOX.Schema.SimpleType{
                                                      base: "string",
                                                      pattern: nil,
                                                      enum: ["BCB"],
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
                        tag: "Mod",
                        type: %ISOX.Schema.ComplexType{
                          content: [
                            %ISOX.Schema.Element{
                              tag: "ScpIndctn",
                              type: %ISOX.Schema.SimpleType{
                                base: "string",
                                pattern: nil,
                                enum: ["INSE"],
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
                              tag: "ReqdMod",
                              type: %ISOX.Schema.ComplexType{
                                content: [
                                  %ISOX.Schema.Choice{
                                    options: [
                                      %ISOX.Schema.Element{
                                        tag: "CtctDtls",
                                        type: %ISOX.Schema.ComplexType{
                                          content: [
                                            %ISOX.Schema.Choice{
                                              options: [
                                                [
                                                  %ISOX.Schema.Element{
                                                    tag: "PhneNb",
                                                    type: %ISOX.Schema.SimpleType{
                                                      base: "string",
                                                      pattern: "\\+(.+)-(.+)",
                                                      enum: nil,
                                                      max_length: 30,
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
                                                    tag: "MobNb",
                                                    type: %ISOX.Schema.SimpleType{
                                                      base: "string",
                                                      pattern: "\\+(.+)-(.+)",
                                                      enum: nil,
                                                      max_length: 30,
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
                                                    tag: "FaxNb",
                                                    type: %ISOX.Schema.SimpleType{
                                                      base: "string",
                                                      pattern: "\\+(.+)-(.+)",
                                                      enum: nil,
                                                      max_length: 30,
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
                                                    tag: "EmailAdr",
                                                    type: %ISOX.Schema.SimpleType{
                                                      base: "string",
                                                      pattern: "(.+)@(.+)",
                                                      enum: nil,
                                                      max_length: 77,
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
                                                    tag: "Rspnsblty",
                                                    type: %ISOX.Schema.SimpleType{
                                                      base: "string",
                                                      pattern: nil,
                                                      enum: ["CONTATOPSP", "DIRETORPSP"],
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
                                                [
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
                                                    tag: "PhneNb",
                                                    type: %ISOX.Schema.SimpleType{
                                                      base: "string",
                                                      pattern: "\\+(.+)-(.+)",
                                                      enum: nil,
                                                      max_length: 30,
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
                                                    tag: "MobNb",
                                                    type: %ISOX.Schema.SimpleType{
                                                      base: "string",
                                                      pattern: "\\+(.+)-(.+)",
                                                      enum: nil,
                                                      max_length: 30,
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
                                                    tag: "EmailAdr",
                                                    type: %ISOX.Schema.SimpleType{
                                                      base: "string",
                                                      pattern: "(.+)@(.+)",
                                                      enum: nil,
                                                      max_length: 77,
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
                                                    tag: "Rspnsblty",
                                                    type: %ISOX.Schema.SimpleType{
                                                      base: "string",
                                                      pattern: nil,
                                                      enum: ["CONTATOPSP", "DIRETORPSP"],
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
                                                ]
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
                                      [
                                        %ISOX.Schema.Element{
                                          tag: "TechAdr",
                                          type: %ISOX.Schema.ComplexType{
                                            content: [
                                              %ISOX.Schema.Choice{
                                                options: [
                                                  %ISOX.Schema.Element{
                                                    tag: "TechAdr",
                                                    type: %ISOX.Schema.SimpleType{
                                                      base: "string",
                                                      pattern: "[a-zA-Z0-9]{8}",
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
                                        }
                                      ],
                                      [
                                        %ISOX.Schema.Element{
                                          tag: "MktSpcfcAttr",
                                          type: %ISOX.Schema.ComplexType{
                                            content: [
                                              %ISOX.Schema.Element{
                                                tag: "Nm",
                                                type: %ISOX.Schema.SimpleType{
                                                  base: "string",
                                                  pattern: nil,
                                                  enum: ["CPFDIRETOR"],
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
                                                tag: "Val",
                                                type: %ISOX.Schema.SimpleType{
                                                  base: "string",
                                                  pattern: "[0-9]{11}",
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
                                      ]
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
                        min: 4,
                        max: 4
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
