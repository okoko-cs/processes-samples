#!/usr/bin/env cwl-runner
cwlVersion: v1.0

class: CommandLineTool
id: hello-cl
baseCommand: echo
s:softwareVersion: 1.0.0

requirements:
  DockerRequirement:
    dockerPull: debian:stretch-slim

inputs:
  name:
    type: string
    default: John Doe
    inputBinding:
      position: 2
  message:
    type: string
    default: Hello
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
