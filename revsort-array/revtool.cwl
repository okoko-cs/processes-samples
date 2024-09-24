#!/usr/bin/env cwl-runner

$graph:
- class: CommandLineTool
  doc: Reverse each line using the `rev` command

  requirements:
  - class: DockerRequirement
    dockerPull: debian:stretch-slim
  - class: InlineJavascriptRequirement

  inputs:
    input:
      type: File
      inputBinding: {}

  outputs:
    output:
      type: File
      outputBinding:
        glob: $('reversed-' + inputs.input.basename)
  stdout: $('reversed-' + inputs.input.basename)

  baseCommand: rev
cwlVersion: v1.0
