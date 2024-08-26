#!/usr/bin/env cwl-runner
cwlVersion: v1.0
$graph:
- class: Workflow
  label: This is a basic echo process
  doc: |
    An example process that takes a name as input, and echoes
    it back as output. Intended to demonstrate a simple 
    process with a single literal input.

  inputs:
    string_input:
      label: String Input
      doc: String input field
      type: string
    boolean_input:
      label: Boolean Input
      doc: Boolean input field
      type: boolean
    int_input:
      label: Integer Input
      doc: Integer input field
      type: int

    file_input:
      label: File Input
      doc: File input field
      type: File
    directory_input:
      label: Directory Input
      doc: Directory input field
      type: Directory

    # array_input_1:
    #   type: string[]
    array_input_2:
      type:
        type: array
        items: string
    # array_input_3:
    #   type: string[]
    #   inputBinding:
    #     itemSeparator: ","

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
