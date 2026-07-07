cwlVersion: v1.2
class: Workflow
label: "Luck"
doc: "Try your luck"
inputs:
  seconds:
    type: int
    default: 5
    doc: "Number of seconds to wait"
  chance:
    type: int
    default: 3
    doc: "Chance of failure (1 in N)"
steps:
  print_time:
    run:
      class: CommandLineTool
      requirements:
        DockerRequirement:
          dockerPull: ubuntu:latest
      baseCommand: [bash, -c]
      arguments:
        - |
          sleep "$0"
          date +%s > timestamp.txt
          date
      inputs:
        wait:
          type: int
          inputBinding:
            position: 1
      outputs:
        timestamp:
          type: File
          outputBinding:
            glob: timestamp.txt
    in:
      wait: seconds
    out: [timestamp]

  check_luck:
    run:
      class: CommandLineTool
      requirements:
        DockerRequirement:
          dockerPull: python:3.12-slim-trixie
        InitialWorkDirRequirement:
          listing:
            - entryname: check-date.py
              entry: |
                #!/usr/bin/env python3

                import datetime
                import pathlib
                import random
                import sys

                chance = int(sys.argv[1]) - 1
                if random.randint(0, chance) == 0:
                    print(f"Failure, n={chance}")
                    sys.exit(1)

                fpath = pathlib.Path(sys.argv[2])
                timestamp = int(fpath.read_text().strip())
                dt = datetime.datetime.fromtimestamp(timestamp)
                print(f"Success, n={chance} datetime={dt.isoformat()}")
      baseCommand: [python3, check-date.py]
      inputs:
        chance:
          type: int
          inputBinding:
            position: 1
        timestamp:
          type: File
          inputBinding:
            position: 2
      outputs:
        result:
          type: File
          outputBinding:
            glob: result.txt
      stdout: result.txt
    in:
      chance: chance
      timestamp: print_time/timestamp
    out: [result]
outputs:
  check_result:
    type: File
    outputSource: check_luck/result
