#!/usr/bin/env cwl-runner

# Execution command example:
# cwltool --tmp-outdir-prefix /tmp/processing/TMP- --leave-tmpdir initial_workdir_big_file.cwl#wf

$graph:
- class: Workflow
  id: wf
  label: Test sharing a working directory
  doc: Creates a big file, copies it to a folder, creates a file in the folder, sleeps for 3 seconds, and lists the folder.
  s:keywords: test, big, shared folder
  s:softwareVersion: 0.1.0

  inputs: []

  outputs:
    echo:
      type: File
      outputSource: node_ls/echo

  steps:
    node_dd:
      in: []
      run: '#dd-cl'
      out:
      - output_file
    node_cp:
      in:
        input_file: node_dd/output_file
      run: '#cp-cl'
      out:
      - output_folder
    node_touch:
      in:
        reference_folder: node_cp/output_folder
      run: '#touch-cl'
      out:
      - output_folder
    node_touch2:
      in:
        reference_folder: node_touch/output_folder
      run: '#touch2-cl'
      out:
      - output_folder
    node_sleep:
      in:
        reference_folder: node_touch2/output_folder
      run: '#sleep-cl'
      out:
      - output_folder
    node_ls:
      in:
        reference_folder: node_sleep/output_folder
      run: '#ls-cl'
      out:
      - echo

- class: CommandLineTool
  id: dd-cl
  hints:
    DockerRequirement:
      dockerPull: debian:stretch-slim
  baseCommand: dd
  arguments:
  - if=/dev/urandom
  - bs=1M
  - count=16
  inputs:
    filename:
      type: string
      inputBinding:
        prefix: "of="
        separate: false
        valueFrom: "$(inputs.filename)"
      default: big.file
  outputs:
    output_file:
      type: File
      outputBinding:
        glob: "$(inputs.filename)"

- class: CommandLineTool
  id: cp-cl
  hints:
    DockerRequirement:
      dockerPull: debian:stretch-slim
  baseCommand: cp
  arguments:
  - $(inputs.input_file)
  - $(runtime.outdir)
  inputs:
    input_file:
      type: File
  outputs:
    output_folder:
      type: Directory
      outputBinding:
        glob: $(runtime.outdir)

- class: CommandLineTool
  id: touch-cl
  hints:
    DockerRequirement:
      dockerPull: debian:stretch-slim
  baseCommand: touch
  arguments:
  - $(inputs.reference_folder.basename)/foo.txt
  inputs:
    reference_folder:
      type: Directory
  outputs:
    output_folder:
      type: Directory
      outputBinding:
        glob: $(inputs.reference_folder.path)/

  requirements:
    InplaceUpdateRequirement:
      inplaceUpdate: true
    InitialWorkDirRequirement:
      listing:
        - entry: $(inputs.reference_folder)  # Bind the reference folder into the working directory
          writable: true

- class: CommandLineTool
  id: touch2-cl
  hints:
    DockerRequirement:
      dockerPull: debian:stretch-slim
  baseCommand: touch
  arguments:
  - $(inputs.reference_folder.basename)/bar.txt
  inputs:
    reference_folder:
      type: Directory
  outputs:
    output_folder:
      type: Directory
      outputBinding:
        glob: $(inputs.reference_folder.path)/

  requirements:
    InplaceUpdateRequirement:
      inplaceUpdate: true
    InitialWorkDirRequirement:
      listing:
        - entry: $(inputs.reference_folder)  # Bind the reference folder into the working directory
          writable: true

- class: CommandLineTool
  id: sleep-cl
  hints:
    DockerRequirement:
      dockerPull: debian:stretch-slim
  baseCommand: sleep
  arguments:
  - "3"
  inputs:
    reference_folder:
      type: Directory
  outputs:
    output_folder:
      type: Directory
      outputBinding:
        # glob: mylink
        glob: $(inputs.reference_folder.path)/

  requirements:
    InplaceUpdateRequirement:
      inplaceUpdate: true
    InitialWorkDirRequirement:
      listing:
        - entry: $(inputs.reference_folder)  # Bind the reference folder into the working directory
          writable: true

- class: CommandLineTool
  id: ls-cl
  hints:
    DockerRequirement:
      dockerPull: debian:stretch-slim
  baseCommand: ls
  arguments:
  - -laRL
  - $(inputs.reference_folder.basename)
  inputs:
    reference_folder:
      type: Directory
  outputs:
    echo:
      type: File
      outputBinding:
        glob: output.txt
  stdout: output.txt

  requirements:
    InplaceUpdateRequirement:
      inplaceUpdate: true
    InitialWorkDirRequirement:
      listing:
        - entry: $(inputs.reference_folder)  # Bind the reference folder into the working directory
          writable: true

$namespaces:
  cwltool: http://commonwl.org/cwltool#
  s: https://schema.org/
$schemas:
- https://schema.org/version/latest/schemaorg-current-https.rdf
- http://schema.org/version/9.0/schemaorg-current-http.rdf
cwlVersion: v1.2