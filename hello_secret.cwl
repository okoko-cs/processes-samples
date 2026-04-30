#!/usr/bin/env cwl-runner
cwlVersion: v1.2

$namespaces:
  s: "https://schema.org/"
  cwltool: "http://commonwl.org/cwltool#"
$schemas:
  - "http://schema.org/version/latest/schemaorg-current-http.rdf"

$graph:
- class: Workflow
  id: hello
  s:keywords: hello world, example, echo
  s:softwareVersion: 0.1.0
  label: A basic echo process
  doc: |
    An example process that takes a name as input, and echoes
    it back as output. Intended to demonstrate a simple
    process with a single literal input.

  hints:
    cwltool:Secrets:
      secrets:
        - name

  inputs:
    message:
      label: Message
      doc: Message input field
      type: string
    name:
      label: Name
      doc: Name input field
      type: string
    titles:
      label: Titles
      doc: Titles input field
      type:
        - "null"
        - string[]

  outputs:
    - id: echo
      type: File
      outputSource: node_hello/echo

  steps:
    node_hello:
      in:
        message: message
        name: name
        titles: titles
      run: '#hello-cl'
      out:
      - echo
- class: CommandLineTool
  id: hello-cl
  s:softwareVersion: 1.0.0
  baseCommand: echo

  requirements:
    DockerRequirement:
      dockerPull: ubuntu:latest
    EnvVarRequirement:
      envDef:
        PATH: /usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin

  inputs:
    message:
      type: string
      default: Hello
      inputBinding:
        position: 1
    name:
      type: string
      default: John Doe
      inputBinding:
        position: 2
    titles:
      type: string[]
      default: []
      inputBinding:
        position: 3
        prefix: "known as "
        itemSeparator: ", "

  outputs:
    echo:
      type: File
      outputBinding:
        glob: output.txt
  stdout: output.txt
