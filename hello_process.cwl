#!/usr/bin/env cwl-runner
cwlVersion: v1.0
$graph:
- class: Workflow
  s:softwareVersion: 0.1.0
  label: This is a basic echo process
  # doc: |
  #   An example process that takes a name as input, and echoes
  #   it back as output. Intended to demonstrate a simple 
  #   process with a single literal input.

  inputs:
    name:
      label: Name
      doc: Name input field
      type: string
    message:
      label: Message
      doc: Message input field
      type: string

  outputs:
    echo:
      type: File
      outputSource: node_hello/echo

  steps:
    node_hello:
      in:
        name: name
        message: message
      run: '#hello-cl'
      out: [echo]
  id: hello
  s:keywords: hello world, example, echo

- class: CommandLineTool
  id: hello-cl
  baseCommand: echo
  s:softwareVersion: 1.0.0

  hints:
    requirements:
      DockerRequirement:
        dockerPull: debian:stretch-slim
      # cwltool:CUDARequirement:
      #   cudaVersionMin: "12.0"
      #   cudaComputeCapability: "7.5"
      #   cudaDeviceCountMin: 1
      #   cudaDeviceCountMax: 4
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
  cwltool: "http://commonwl.org/cwltool#"
$schemas:
- https://schema.org/version/latest/schemaorg-current-https.rdf
- http://schema.org/version/9.0/schemaorg-current-http.rdf
