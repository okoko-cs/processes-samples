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
    timeLimit:
      label: Time limit
      type: int?
  outputs: []
  steps:
    node_sleep:
      in:
        duration: duration
        timeLimit: timeLimit
      run: '#sleep-cl'
      out: []
- class: CommandLineTool
  id: sleep-cl
  hints:
    DockerRequirement:
      dockerPull: debian:stretch-slim
  requirements:
    InlineJavascriptRequirement: {}
    ToolTimeLimit:
      timelimit: $(inputs.timeLimit)
  baseCommand: sleep
  arguments: []
  inputs:
    duration:
      type: int
      default: 60
      inputBinding:
        position: 1
    timeLimit:
      type: int
      default: 120
  outputs: []
