defmodule ISOX.Generated.REDA017.V1_2 do
  @moduledoc false

  alias ISOX.Xml.Codec

  def namespace, do: "https://www.bcb.gov.br/pi/reda.017/1.2"
  def msg_def_idr, do: "reda.017.spi.1.2"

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
                  tag: "PtyRpt",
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
                                  tag: "PtyRpt",
                                  type: %ISOX.Schema.ComplexType{
                                    content: [
                                      %ISOX.Schema.Element{
                                        tag: "PtyId",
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
                                        tag: "PtyOrErr",
                                        type: %ISOX.Schema.ComplexType{
                                          content: [
                                            %ISOX.Schema.Choice{
                                              options: [
                                                %ISOX.Schema.Element{
                                                  tag: "SysPty",
                                                  type: %ISOX.Schema.ComplexType{
                                                    content: [
                                                      %ISOX.Schema.Element{
                                                        tag: "MktSpcfcAttr",
                                                        type: %ISOX.Schema.ComplexType{
                                                          content: [
                                                            %ISOX.Schema.Element{
                                                              tag: "Nm",
                                                              type: %ISOX.Schema.SimpleType{
                                                                base: "string",
                                                                pattern: nil,
                                                                enum: ["PRAZOCONFI"],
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
