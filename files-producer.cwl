cwlVersion: v1.2
class: Workflow
label: "File producer"
doc: |
  Producer process that generates a number of binary files.
requirements:
  ScatterFeatureRequirement: {}
inputs:
  nf:
    type: int
    default: 2
    doc: Number of files to generate
  sf:
    type: int
    default: 1024
    doc: Size of each file in bytes
outputs:
  files:
    type: File[]
    outputSource: process/outfile
steps:
  produce:
    run:
      class: CommandLineTool
      requirements:
        DockerRequirement:
          dockerPull: ubuntu:latest
        InlineJavascriptRequirement: {}
      baseCommand: [bash, -c]
      arguments:
        - valueFrom: |
            for ((i=0; i<$(inputs.nf); i++)); do
              dd if=/dev/random of=file_"$i".bin bs=$(inputs.sf) count=1 status=none
            done
      inputs:
        nf:
          type: int
          inputBinding:
            position: 1
        sf:
          type: int
          inputBinding:
            position: 2
      outputs:
        files:
          type: File[]
          outputBinding:
            glob: "file_*.bin"
    in:
      nf: nf
      sf: sf
    out: [files]
  process:
    scatter: in_file
    scatterMethod: dotproduct
    run:
      class: CommandLineTool
      requirements:
        DockerRequirement:
          dockerPull: ubuntu:latest
      baseCommand: [bash, -c]
      arguments:
        - |
          cp "$0" output.bin
      inputs:
        in_file:
          type: File
          inputBinding:
            position: 1
      outputs:
        outfile:
          type: File
          outputBinding:
            glob: output.bin
    in:
      in_file: produce/files
    out: [outfile]
