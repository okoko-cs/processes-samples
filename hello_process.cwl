#!/usr/bin/env cwl-runner
cwlVersion: v1.2

$namespaces:
  s: "https://schema.org/"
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

  requirements:
    StepInputExpressionRequirement: {}

  inputs:
    user:
      type:
        type: record
        name: User
        fields:
        - type: string
          name: name
        - type: string
          name: email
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
        name:
          source: user
          valueFrom: $(self.name)
        message: message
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
