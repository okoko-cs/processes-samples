#!/usr/bin/env cwl-runner
cwlVersion: v1.0
$namespaces:
  cwltool: http://commonwl.org/cwltool#

$graph:

- class: Workflow
  id: sleep

  inputs:
    duration:
      label: duration
      type: int
      default: 60

  outputs: []

  steps:
    node_sleep:
      in:
        duration: duration
      run: '#sleep-cl'
      out: []

  hints:
    - class: FlavorInfo
      flavors: ["kubernetes"]

- class: CommandLineTool
  id: sleep-cl

  baseCommand: sleep
  arguments: []

  requirements:
    cwltool:ShmSize:
      shmSize: 128m

  inputs:
    duration:
      type: int
      default: 60
      inputBinding:
        position: 1

  outputs: []

  hints:
    DockerRequirement:
      dockerPull: debian:stretch-slim
