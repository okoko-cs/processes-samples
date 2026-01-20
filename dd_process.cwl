#!/usr/bin/env cwl-runner
cwlVersion: v1.2
$graph:
- class: Workflow
  id: wf
  label: Big file process
  doc: Creates a big File

  inputs:
    size_mb:
      type: int
      default: 1
    block_size:
      type:
        type: enum
        symbols:
        - "1K"
        - "1M"
        - "10M"
        - "100M"
      default: "1M"

  outputs:
    echo:
      type: File
      outputSource: node_dd/output_file

  steps:
    node_dd:
      in:
        size_mb: size_mb
        block_size: block_size
      run: '#dd-cl'
      out:
      - output_file

- class: CommandLineTool
  id: dd-cl
  requirements:
    DockerRequirement:
      dockerPull: ubuntu:latest
    EnvVarRequirement:
      envDef:
        PATH: /usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin
  baseCommand: dd
  arguments:
  - if=/dev/urandom
  - of=big.file
  inputs:
    block_size:
      type:
        type: enum
        symbols:
        - "1"
        - "1K"
        - "1M"
        - "10M"
        - "100M"
      inputBinding:
        prefix: "bs="
        separate: false
      default: "1M"
    size_mb:
      type: int
      inputBinding:
        prefix: "count="
        separate: false
      default: 1
  outputs:
    output_file:
      type: File
      outputBinding:
        glob: "big.file"