#!/usr/bin/env cwl-runner
cwlVersion: v1.0
$graph:
- class: Workflow
  label: This is a touch process

  inputs:
    touchfiles:
      type:
        type: array
        items: string

  outputs:
    output:
      type:
        type: array
        items: File
      outputSource: node_touch/output

  steps:
    node_touch:
      in:
        touchfiles: touchfiles
      run: '#touch-cl'
      out: [output]
  id: touch

- class: CommandLineTool
  id: touch-cl
  baseCommand: touch

  inputs:
    touchfiles:
      type:
        type: array
        items: string
      inputBinding:
        position: 1

  outputs:
    output:
      type:
        type: array
        items: File
      outputBinding:
        glob: "*.txt"
