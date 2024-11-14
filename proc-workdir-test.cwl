#!/usr/bin/env cwl-runner
cwlVersion: v1.0
$graph:
- class: Workflow
  id: ipf_workflow
  s:keywords: Simple IPF test workflow
  s:softwareVersion: 0.1.0
  label: This workflow tests a Cryosat workflow
  doc: |
    This workflow simulates the behavior of the
    Cryosat LRM2 post-processor that creates the
    output data products directly in the directory
    from which it was executed.

  inputs:
    message:
      label: Message
      doc: Message input field
      type: string
      default: |
        This is the default message

  steps:
    ipf:
      run: '#ipf'
      in:
        message: message
      out:
        - ipf_workdir
    ipf_pp:
      run: '#ipf_pp'
      in:
        ipf_workdir: ipf/ipf_workdir
      out:
        - ipf_pp_workdir

  outputs:
    ipf_workdir:
      type: Directory
      outputSource: ipf_pp/ipf_pp_workdir

- class: CommandLineTool
  id: ipf
  baseCommand: pwd
  arguments: []
  s:softwareVersion: 0.0.1
  requirements:
    DockerRequirement:
      dockerPull: debian:stretch-slim
      dockerOutputDirectory: /gpos/cwlWorkDir
  inputs:
    message:
      type: string
      default: Please provide a message
#      inputBinding:
#        position: 1
  stdout: ipf-workdir/tmp-output-product.txt
  outputs:
    ipf_workdir:
      type: Directory
      outputBinding:
        glob: "ipf-workdir"

- class: CommandLineTool
  id: ipf_pp
  # The runtime.outdir variable is not accepted in the 'baseCommand':
  # baseCommand: cd ${runtime.outdir} && pwd
  #
  # docker: Error response from daemon: failed to create task for container: failed to create shim task: OCI runtime create failed: runc create failed: unable to start container process: exec: "cd ${runtime.outdir} && pwd": executable file not found in $PATH: unknown.
  #
  # Thus, the previously created ipf working directory is hard-coded.
  baseCommand: /bin/bash
  arguments:
#     - "-x"
     - "ipf-workdir/launch-ipf-in-workdir.bash"
#    - "-c"
#    - "cd $(runtime.outdir)/ipf-workdir && pwd"
#    - "&&"
#    - "pwd"
#    - "&&"
#    - "/bin/bash"
#    - "-x"
#    - "script.bash"
  s:softwareVersion: 0.0.1
  requirements:
    InlineJavascriptRequirement: {}
    InitialWorkDirRequirement:
      listing:
        - entry: $(inputs.ipf_workdir)
          writable: true
        - entryname: "ipf-workdir/launch-ipf-in-workdir.bash"
          entry: $(inputs.script)
    DockerRequirement:
      dockerPull: debian:stretch-slim
      dockerOutputDirectory: /gpos/cwlWorkDir
  inputs:
    # Omit the binding to not include the working directory to the command line
    ipf_workdir:
      type: Directory
    script:
      type: string
      default: |
        #!/bin/bash
        echo "Starting in:"
        pwd
        echo "Moving into work dir: ipf-workdir"
        cd ipf-workdir
        pwd
        echo "Simulate creating a data product in the current folder" > final_product.txt
  stdout: ipf-workdir/output.txt
  outputs:
    ipf_pp_workdir:
      type: Directory
      outputBinding:
        glob: ipf-workdir

$namespaces:
  s: https://schema.org/
  cwltool: "http://commonwl.org/cwltool#"
$schemas:
- https://schema.org/version/latest/schemaorg-current-https.rdf
- https://schema.org/version/latest/schemaorg-current-http.rdf
