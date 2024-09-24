#!/usr/bin/env cwl-runner

$graph:
- class: Workflow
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
      run: revtool.cwl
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
      run: sorttool.cwl
      out:
      - output
      requirements:
      - class: ResourceRequirement
        coresMin: 1
        ramMin: 100
  id: revsort-array
cwlVersion: v1.0
