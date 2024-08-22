#!/usr/bin/env cwl-runner
cwlVersion: v1.0
class: Workflow
s:softwareVersion: 0.1.0
label: This is a basic echo process
doc: |
  An example process that takes a name as input, and echoes
  it back as output. Intended to demonstrate a simple 
  process with a single literal input.

inputs:
  name: string
  message: string

outputs:
  echo:
    type: File
    outputSource: node_hello/echo

steps:
  node_hello:
    in:
      name: name
      message: message
    run: hello_command.cwl
    out: [echo]
id: hello
s:keywords: hello world, example, echo

$namespaces:
  s: https://schema.org/
$schemas:
- https://schema.org/version/latest/schemaorg-current-https.rdf
- http://schema.org/version/9.0/schemaorg-current-http.rdf
