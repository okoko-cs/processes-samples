#!/usr/bin/env cwl-runner
$graph:
- class: CommandLineTool
  doc: Sort lines using the `sort` command

  requirements:
  - class: DockerRequirement
    dockerPull: debian:stretch-slim
  - class: InlineJavascriptRequirement

  inputs:
  - id: reverse
    type: boolean
    inputBinding:
      prefix: --reverse
      position: 1
  - id: input
    type: File
    inputBinding:
      position: 2

  outputs:
  - id: output
    type: File
    outputBinding:
      glob: $('sorted-' + inputs.input.basename)
  stdout: $('sorted-' + inputs.input.basename)

  baseCommand: sort
cwlVersion: v1.0
