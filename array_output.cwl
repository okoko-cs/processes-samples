#!/usr/bin/env cwl-runner
$graph:
- class: Workflow
  label: This is a touch process
  doc: This process will run a bash touch on each input file.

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
  s:keywords: test, array, touch
  s:softwareVersion: 0.1.0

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

$namespaces:
  s: https://schema.org/
