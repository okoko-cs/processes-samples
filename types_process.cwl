#!/usr/bin/env cwl-runner
cwlVersion: v1.2
$namespaces:
  json-schema: https://json-schema.org/
$graph:
  - class: Workflow
    id: main
    label: This is a basic echo process
    doc: |
      An example process that takes a name as input, and echoes
      it back as output. Intended to demonstrate a simple
      process with a single literal input.

    requirements:
      SchemaDefRequirement:
        types:
          - $import: https://raw.githubusercontent.com/eoap/schemas/0.2.0/ogc.yaml
          - $import: https://gitlab.si.c-s.fr/space_applications/products/antflow/processes/processes-samples/-/blob/9316628b98699472da975859182a59c7d68dd8a8/types-enum.yaml
          - $import: ./types.yaml
          - name: CommitBis
            type: record
            fields:
              - name: sha
                type: string
              - name: author
                type: string

    inputs:
      boolean_input:
        label: Boolean Input
        doc: Boolean input field
        type: boolean
      boolean_input_with_default:
        label: Boolean Input with default
        doc: Boolean input with default field
        type: boolean
        default: true

      string_input:
        label: String Input
        doc: String input field
        type: string
      string_input_with_default:
        label: String Input with default
        doc: String input with default field
        type: string
        default: something
      string_optional_input_1:
        label: String Optional Input 1
        doc: String optional input 1 field
        type: string?
      string_optional_input_2:
        label: String Optional Input 2
        doc: String optional input 2 field
        type: ["null", string]

      datetime_input:
        label: Date Input
        doc: Date input field
        type: string
        json-schema:format: date-time
      date_range_input:
        label: Date Range Input
        doc: Date range input field
        type:
          type: array
          items: string
          json-schema:minItems: 2
          json-schema:maxItems: 2
          json-schema:items.format: date
      datetime_range_input_2:
        label: Date Range Input 2
        doc: Date range input 2 field
        type:
          type: array
          items: string
          json-schema:schema:
            minItems: 2
            maxItems: 2
            items:
              format: date-time

      int_input:
        label: Integer Input
        doc: Integer input field
        type: int
      long_input:
        label: Long Input
        doc: Long input field
        type: long
      float_input:
        label: Float Input
        doc: Float input field
        type: float
      double_input:
        label: Double Input
        doc: Double input field
        type: double

      cloud_cover:
        label: Cloud Cover Percent Input
        doc: Cloud cover percent input field
        type: int
        json-schema:schema:
          minimum: 0
          maximum: 100
      cloud_cover_float:
        label: Cloud Cover Percent Input
        doc: Cloud cover percent input field
        type: float
        json-schema:schema:
          minimum: 0
          maximum: 100

      enum_input:
        label: Enum input
        doc: Enum Input field
        type:
          type: enum
          symbols:
            - rock
            - paper
            - scissors
      enum_optional_input:
        label: Enum optional input
        doc: Enum Optional Input field
        type:
          - "null"
          - "https://gitlab.si.c-s.fr/space_applications/products/antflow/processes/processes-samples/-/blob/9316628b98699472da975859182a59c7d68dd8a8/types-enum.yaml#RockPaperScissors"

      array_input_1:
        label: Array Input 1
        doc: Array Input 1 field
        type: string[]
      array_input_2:
        label: Array Input 2
        doc: Array Input 2 field
        type:
          type: array
          items: string
      array_input_3:
        label: Array Input 3
        doc: Array Input 3 field
        type: float[]
      array_input_4:
        label: Array Input 4
        doc: Array Input 4 field
        type:
          type: array
          items:
            type: array
            items: int
      array_enums:
        label: Array of Enums
        doc: Array of Enums field
        type:
          type: array
          items: "https://gitlab.si.c-s.fr/space_applications/products/antflow/processes/processes-samples/-/blob/9316628b98699472da975859182a59c7d68dd8a8/types-enum.yaml#RockPaperScissors"

      bbox_input:
        label: Bounding box
        doc: Bbox Input field
        type: https://raw.githubusercontent.com/eoap/schemas/0.2.0/ogc.yaml#BBox
      bbox_input_optional:
        label: Bounding box
        doc: Bbox Input field
        type:
          - "null"
          - https://raw.githubusercontent.com/eoap/schemas/0.2.0/ogc.yaml#BBox

      record_input:
        label: Record Input
        doc: Record input field
        type:
          type: record
          name: Person
          fields:
            name: string
            alive: boolean
            sex:
              type:
                type: enum
                symbols:
                  - male
                  - female
                  - unknown
            age:
              type: int
              json-schema:schema:
                minimum: 0
            groups:
              type:
                type: array
                items: string
            extra_groups:
              type: string[]
            roles:
              - "null"
              - string[]
            custom:
              type:
                type: record
                name: Custom
                fields:
                  a: string
                  b: double
      record_input_2:
        label: Record Input 2
        doc: Record input 2 field
        type: "./types.yaml#Commit"
      record_array:
        label: Record Array Input
        doc: Record array input field
        type:
          type: array
          items: "./types.yaml#PersonCard"
      record_array_2:
        label: Record Array Input
        doc: Record array input field
        type:
          type: array
          items: "#main/CommitBis"

      file_input:
        label: File Input
        doc: File input field
        type: File
      image_input:
          label: Image Input
          doc: Image input field
          type: string
          json-schema:contentEncoding: base64
          json-schema:contentMediaType: image/png
      directory_input:
        label: Directory Input
        doc: Directory input field
        type: Directory

    outputs:
      echo:
        type: File
        outputSource: node_echo/echo_stdout

    steps:
      node_echo:
        run: "#echo-cl"
        in:
          string_input: string_input
          # string_input_with_default: string_input_with_default
          # boolean_input: boolean_input
          # boolean_input_with_default: boolean_input_with_default
          # int_input: int_input
          # long_input: long_input
          # float_input: float_input
          # double_input: double_input
          # file_input: file_input
          # directory_input: directory_input
          # array_input_1: array_input_1
          # array_input_2: array_input_2
          # array_input_3: array_input_3
          # enum_input: enum_input
          # enum_optional_input: enum_optional_input
          # date_input: date_input
          # date_range_input: date_range_input
          # bbox_input: { bbox_input }
        out: [echo_stdout]
  - class: CommandLineTool
    id: echo-cl
    baseCommand:
      - echo
    stdout: output.txt
    inputs:
      string_input:
        type: string
        inputBinding:
          position: 1
    outputs:
      echo_stdout:
        type: stdout
    hints:
      DockerRequirement:
        dockerPull: debian:stretch-slim
