#!/usr/bin/env cwl-runner
$graph:
- class: Workflow
  id: env
  label: A basic env variables echo process
  doc: |
    Print environment variables
  s:keywords: example, echo, env
  s:softwareVersion: 0.1.0

  inputs: []

  outputs:
    echo:
      type: File
      outputSource: node_env/echo

  steps:
    node_env:
      in: []
      run: '#env-cl'
      out:
      - echo

- class: CommandLineTool
  id: env-cl
  s:softwareVersion: 1.0.0

  baseCommand: env
  arguments: []
  hints:
    DockerRequirement:
      dockerPull: ubuntu:latest
    EnvVarRequirement:
      envDef:
        PATH: /usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin

  inputs: []

  outputs:
    echo:
      type: File
      outputBinding:
        glob: output.txt
  stdout: output.txt

$namespaces:
  cwltool: http://commonwl.org/cwltool#
  s: https://schema.org/
$schemas:
- https://schema.org/version/latest/schemaorg-current-https.rdf
- http://schema.org/version/9.0/schemaorg-current-http.rdf
cwlVersion: v1.2
