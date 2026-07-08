cwlVersion: v1.2
class: Workflow
label: "Fake file producer test"
doc: |
  Fake producer process for testing. It generates a number of files,
  processes (sleep) them in parallel, and then finalizes the workflow by
  copying the processed files to a final directory. The finalize
  step randomly fails based on a threshold."
requirements:
  ScatterFeatureRequirement: {}
inputs:
  nf:
    type: int
    doc: Number of files to generate
  sf:
    type: int
    doc: Size of each file in bytes
  pt:
    type: int
    doc: Processing time (seconds)
  x:
    type: int
    doc: Success threshold (success if random <= x)
  n:
    type: int
    doc: Maximum random value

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
              dd if=/dev/zero of=file_"$i".bin bs=$(inputs.sf) count=1 status=none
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
          sleep "$0"
          cp "$1" output.bin
      inputs:
        sleep_time:
          type: int
          inputBinding:
            position: 1
        in_file:
          type: File
          inputBinding:
            position: 2
      outputs:
        outfile:
          type: File
          outputBinding:
            glob: output.bin
    in:
      sleep_time: pt
      in_file: produce/files
    out: [outfile]

  finalize:
    run:
      class: CommandLineTool
      requirements:
        DockerRequirement:
          dockerPull: python:3.12-slim-trixie
        InitialWorkDirRequirement:
          listing:
            - entryname: finalize.py
              entry: |
                #!/usr/bin/env python3

                import random
                import shutil
                import sys
                from pathlib import Path
                x = int(sys.argv[1])
                n = int(sys.argv[2])
                r = random.randint(1, n)
                print(f"Random value: {r}")
                if r > x:
                    print(f"Failure ({r} > {x})", file=sys.stderr)
                    sys.exit(1)
                outdir = Path("final")
                outdir.mkdir(exist_ok=True)
                for i, f in enumerate(sys.argv[3:]):
                    p = Path(f)
                    if not p.exists():
                        print(f"File {f} does not exist", file=sys.stderr)
                        sys.exit(1)
                    shutil.copy(p, outdir / f"{p.stem}.{i}{p.suffix}")

      baseCommand: [python3, finalize.py]
      inputs:
        x:
          type: int
          inputBinding:
            position: 1

        n:
          type: int
          inputBinding:
            position: 2

        in_files:
          type: File[]
          inputBinding:
            position: 3

      outputs:
        out_files:
          type: File[]
          outputBinding:
            glob: final/*
    in:
      x: x
      n: n
      in_files: process/outfile
    out: [out_files]

outputs:
  files:
    type: File[]
    outputSource: finalize/out_files
