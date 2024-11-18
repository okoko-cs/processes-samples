#!/usr/bin/env cwl-runner
cwlVersion: v1.0
$graph:
- class: Workflow
  id: hello
  s:softwareVersion: 0.1.0
  s:keywords: hello world, example, echo
  label: This is a basic echo process
  doc: |
    An example process that takes a name as input, and echoes
    it back as output. Intended to demonstrate a simple 
    process with a single literal input.

  inputs:
    optional_input:
      type: "string?"
      default: ""

  outputs:
    echo:
      type: File
      outputSource: node_hello/echo

  steps:
    node_hello:
      in:
        optional_input: optional_input
      run: '#hello-cl'
      out: [echo]

- class: CommandLineTool
  id: hello-cl
  s:softwareVersion: 1.0.0
  baseCommand: gdalinfo
  arguments:
    - "--version"

  hints:
    DockerRequirement:
      dockerPull: osgeo/gdal:alpine-normal-3.2.2
  inputs:
    optional_input:
      type: "string?"
      default: ""

  stdout: output.txt
  outputs:
    echo:
      type: File
      outputBinding:
        glob: output.txt

$namespaces:
  s: https://schema.org/
  cwltool: "http://commonwl.org/cwltool#"
$schemas:
- https://schema.org/version/latest/schemaorg-current-https.rdf
- http://schema.org/version/9.0/schemaorg-current-http.rdf
