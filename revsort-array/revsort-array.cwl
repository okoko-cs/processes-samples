  #!/usr/bin/env cwl-runner

$graph:
- class: Workflow
  label: Reverse and sort
  doc: Reverse the lines in a document, then sort those lines.

  requirements:
  - class: ScatterFeatureRequirement

  inputs:
    input:
      doc: Array of input files to be processed.
      type: File[]
    reverse_sort:
      doc: If true, reverse (descending) sort
      type: boolean
      default: true

  outputs:
    output:
      doc: The output files with the lines reversed and sorted.
      type: File[]
      outputSource: sorted/output

  steps:
    rev:
      in:
        input: input
      scatter: input
      run: '#rev-cl'
      out:
      - output
      requirements:
      - class: ResourceRequirement
        coresMin: 1
        ramMin: 100
    sorted:
      in:
        input: rev/output
        reverse: reverse_sort
      scatter: input
      run: '#sort-cl'
      out:
      - output
      requirements:
      - class: ResourceRequirement
        coresMin: 1
        ramMin: 100
  id: revsort-array
  s:keywords: test, bash, files, sort, reverse
  s:softwareVersion: 0.1.0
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
  id: rev-cl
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
  id: sort-cl
cwlVersion: v1.0

$namespaces:
  s: https://schema.org/
