#!/usr/bin/env cwl-runner
cwlVersion: v1.0
$graph:
- class: Workflow
  label: This is a basic echo process
  doc: |
    An example process that takes a name as input, and echoes
    it back as output. Intended to demonstrate a simple
    process with a single literal input.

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
