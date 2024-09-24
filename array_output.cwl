#!/usr/bin/env cwl-runner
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
      out:
      - output
  id: touch
- class: CommandLineTool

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
        glob: '*.txt'

  baseCommand: touch
  id: touch-cl
cwlVersion: v1.0
