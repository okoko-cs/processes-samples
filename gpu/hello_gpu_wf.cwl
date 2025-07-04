#!/usr/bin/env cwl-runner
cwlVersion: v1.2

class: Workflow
id: main
label: Test GPU
doc: |
  Print GPU info.

inputs: []

outputs:
  echo:
    type: File
    outputSource: node_hello/output_file

steps:
  node_hello:
    in: []
    run: ./hello_gpu_minimal.cwl
    out:
    - output_file