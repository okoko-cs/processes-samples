#!/usr/bin/env cwl-runner
cwlVersion: v1.0
$graph:
- class: Workflow
  label: A bounding box echo process
  doc: |
    Get bounding box array of floats
    and echo it.

  inputs:
    bbox:
      type: float[]

  outputs:
    echo:
      type: File
      outputSource: node_hello/echo

  steps:
    node_hello:
      in:
        bbox: bbox
      run: '#hello-cl'
      out: [echo]
  id: hello
  s:keywords: test, array, bbox
  s:softwareVersion: 0.1.0

- class: CommandLineTool
  id: hello-cl
  baseCommand: echo
  s:softwareVersion: 1.0.0

  inputs:
    bbox:
      type: float[]
      inputBinding:
        position: 1

  stdout: output.txt
  outputs:
    echo:
      type: File
      outputBinding:
        glob: output.txt

  arguments: []

$namespaces:
  s: https://schema.org/
$schemas:
- https://schema.org/version/latest/schemaorg-current-https.rdf
- http://schema.org/version/9.0/schemaorg-current-http.rdf
