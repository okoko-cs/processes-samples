#!/usr/bin/env cwl-runner
$graph:
- class: Workflow
  label: A basic echo process
  doc: |
    An example process that takes a name as input, and echoes
    it back as output. Intended to demonstrate a simple
    process with a single literal input.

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
      out:
      - echo
  id: hello
  s:keywords: hello world, example, echo
  s:softwareVersion: 0.1.0
- class: CommandLineTool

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

  outputs:
    echo:
      type: File
      outputBinding:
        glob: output.txt
  stdout: output.txt

  requirements:
    DockerRequirement:
      dockerPull: ubuntu:latest
    EnvVarRequirement:
      envDef:
        PATH: /usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin
  baseCommand: echo

  id: hello-cl
  s:softwareVersion: 1.0.0
$namespaces:
  cwltool: http://commonwl.org/cwltool#
  s: https://schema.org/
$schemas:
- https://schema.org/version/latest/schemaorg-current-https.rdf
- http://schema.org/version/9.0/schemaorg-current-http.rdf
cwlVersion: v1.0
