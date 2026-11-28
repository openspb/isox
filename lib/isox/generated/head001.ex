defmodule ISOX.Generated.HEAD001 do
  @moduledoc false

  def type,
    do: %ISOX.Schema.ComplexType{
      content: [
        %ISOX.Schema.Element{
          tag: "Fr",
          type: %ISOX.Schema.ComplexType{
            content: [
              %ISOX.Schema.Choice{
                options: [
                  %ISOX.Schema.Element{
                    tag: "FIId",
                    type: %ISOX.Schema.ComplexType{
                      content: [
                        %ISOX.Schema.Element{
                          tag: "FinInstnId",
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
          tag: "To",
          type: %ISOX.Schema.ComplexType{
            content: [
              %ISOX.Schema.Choice{
                options: [
                  %ISOX.Schema.Element{
                    tag: "FIId",
                    type: %ISOX.Schema.ComplexType{
                      content: [
                        %ISOX.Schema.Element{
                          tag: "FinInstnId",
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
          tag: "BizMsgIdr",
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
          tag: "MsgDefIdr",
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
          tag: "CreDt",
          type: %ISOX.Schema.SimpleType{
            base: "dateTime",
            pattern: "[0-9]{4}-[0-9]{2}-[0-9]{2}T[0-9]{2}:[0-9]{2}:[0-9]{2}\\.[0-9]{3}Z",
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
        %ISOX.Schema.Element{tag: "Sgntr", type: :opaque, min: 1, max: 1}
      ],
      attributes: [],
      text: nil
    }
end
