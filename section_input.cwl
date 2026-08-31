#!/usr/bin/env cwl-runner
cwlVersion: v1.2
$graph:
  - class: Workflow
    id: main
    label: Basic process to test record input
    doc: |
      An example process that takes an address record as input,
      then echoes it back as output.

    requirements:
      SchemaDefRequirement:
        types:
          - name: AddressRecord
            type: record
            fields:
              - name: name
                type: string
              - name: lastname
                type: string
              - name: zip_code
                type: string
              - name: country
                type: string
      StepInputExpressionRequirement: {}

    inputs:
      adress:
        label: Address Input
        doc: Address record input field
        type: string

      boolean_1:  
        label: boolean_1
        doc: check input value
        type: boolean
      boolean_2:
        label: boolean_2
        doc: check default input value
        type: boolean?
        default: false

      boolean_3:
        label: boolean_3
        doc:  default input value
        type: boolean?
        default: true
        

    outputs:
      echo:
        type: File
        outputSource: node_echo/echo_stdout

    steps:
      node_echo:
        in:
          string_input:
            source: adress
            valueFrom: |
              ${
                return [self.name, self.lastname, self.zip_code, self.country].join(" ");
              }
        run: "#echo-cl"
        out: [echo_stdout]

  - class: CommandLineTool
    id: echo-cl
    baseCommand: [echo]
    stdout: output.txt
    inputs:
      adress:
        type: string
        inputBinding:
          position: 1
    outputs:
      echo_stdout:
        type: stdout
    hints:
      DockerRequirement:
        dockerPull: debian:stretch-slim