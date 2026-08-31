#!/usr/bin/env cwl-runner
cwlVersion: v1.2
$graph:
- class: Workflow
  id: main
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
- class: CommandLineTool
  id: sleep-cl
  requirements:
    DockerRequirement:
      dockerPull: debian:stretch-slim
  baseCommand: sleep
  arguments: []
  inputs:
    duration:
      type: int
      default: 60
      inputBinding:
        position: 1
  outputs: []
