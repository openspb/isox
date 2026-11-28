defmodule ISOX.Generated.CAMT014.V1_6 do
  @moduledoc false

  alias ISOX.Xml.Codec

  def namespace, do: "https://www.bcb.gov.br/pi/camt.014/1.6"
  def msg_def_idr, do: "camt.014.spi.1.6"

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
                  tag: "RtrMmb",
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
                        tag: "RptOrErr",
                        type: %ISOX.Schema.ComplexType{
                          content: [
                            %ISOX.Schema.Choice{
                              options: [
                                %ISOX.Schema.Element{
                                  tag: "Rpt",
                                  type: %ISOX.Schema.ComplexType{
                                    content: [
                                      %ISOX.Schema.Element{
                                        tag: "MmbId",
                                        type: %ISOX.Schema.ComplexType{
                                          content: [
                                            %ISOX.Schema.Choice{
                                              options: [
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
                                        tag: "MmbOrErr",
                                        type: %ISOX.Schema.ComplexType{
                                          content: [
                                            %ISOX.Schema.Choice{
                                              options: [
                                                %ISOX.Schema.Element{
                                                  tag: "Mmb",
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
                                                        tag: "RtrAdr",
                                                        type: %ISOX.Schema.ComplexType{
                                                          content: [
                                                            %ISOX.Schema.Element{
                                                              tag: "Othr",
                                                              type: %ISOX.Schema.ComplexType{
                                                                content: [
                                                                  %ISOX.Schema.Element{
                                                                    tag: "Id",
                                                                    type: %ISOX.Schema.SimpleType{
                                                                      base: "string",
                                                                      pattern:
                                                                        "[0-9A-Z]{12}[0-9]{2}",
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
                                                                    enum: ["DRCT", "IDRT"],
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
                                                                    enum: ["DLTD", "ENBL"],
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
                        tag: "PtyRoleIdSD1",
                        type: %ISOX.Schema.ComplexType{
                          content: [
                            %ISOX.Schema.Element{
                              tag: "FullLglNm",
                              type: %ISOX.Schema.SimpleType{
                                base: "string",
                                pattern: nil,
                                enum: nil,
                                max_length: 350,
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
                              tag: "RolePlyr",
                              type: %ISOX.Schema.ComplexType{
                                content: [
                                  %ISOX.Schema.Choice{
                                    options: [
                                      %ISOX.Schema.Element{
                                        tag: "PtyRole",
                                        type: %ISOX.Schema.ComplexType{
                                          content: [
                                            %ISOX.Schema.Choice{
                                              options: [
                                                %ISOX.Schema.Element{
                                                  tag: "Prtry",
                                                  type: %ISOX.Schema.SimpleType{
                                                    base: "string",
                                                    pattern: nil,
                                                    enum: ["GOVE", "ITUS", "LESP", "PDCT"],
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
