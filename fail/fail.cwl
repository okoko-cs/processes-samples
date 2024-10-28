#!/usr/bin/env cwl-runner

$graph:
- class: Workflow
  doc: Run failtool which will fail

  inputs:
    input:
      doc: The input file to be processed.
      type: File

  outputs:
    output:
      doc: The output
      type: File
      outputSource: fail/output

  steps:
    fail:
      in:
        input: input
      run: '#fail-cl'
      out:
      - output
  id: fail
- class: CommandLineTool
  doc: Fail example

  requirements:
  - class: DockerRequirement
    dockerPull: debian:stretch-slim
  - class: InlineJavascriptRequirement

  inputs:
  - id: input
    type: File

  outputs:
  - id: output
    type: File
    outputBinding:
      glob: $('failed-' + inputs.input.basename)
  stdout: $('failed-' + inputs.input.basename)

  baseCommand:
  - ls
  - /foo
  id: fail-cl
cwlVersion: v1.0
