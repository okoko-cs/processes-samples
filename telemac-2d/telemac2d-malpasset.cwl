#!/usr/bin/env cwl-runner
cwlVersion: v1.2
$graph:
- class: Workflow
  id: telemac2d
  s:softwareVersion: 0.1.0
  s:keywords: telemac, telemac2d, hydraulics, mpi, opentelemac, malpasset, eria
  label: Run TELEMAC-2D on the Malpasset (ERIA scheme) study
  doc: |
    Run the Malpasset dam-break study with the ERIA wave-equation scheme inside
    the simvia/opentelemac image, in single-node MPI mode (ncsize procs,
    ncnode=1). The steering file is located at runtime inside the container,
    its study folder is copied into the writable working directory, then
    telemac2d.py is run on it.
    More information: https://simvia.tech/software/opentelemac

  inputs:
    steering_file:
      label: Steering file name
      doc: Name of the TELEMAC steering (.cas) file to execute inside the copied study directory.
      type: string
      default: t2d_malpasset-eria.cas
    study_dir:
      label: Study directory path
      doc: Absolute path inside the container to the Malpasset study directory copied to the runtime workspace.
      type: string
      default: /opt/open_telemac/examples/telemac2d/malpasset
    ncsize:
      label: MPI process count (ncsize)
      doc: Number of MPI processes passed to telemac2d.py with --ncsize.
      type: int
      default: 4
      json-schema:schema:
        minimum: 1
        maximum: 64
    ram_min_mb:
      label: Minimum RAM request (MiB)
      doc: Minimum memory requested for the TELEMAC step scheduler allocation.
      type: int
      default: 8192

  outputs:
    results:
      label: Simulation results directory
      doc: Runtime output directory containing generated TELEMAC result files.
      type: Directory
      outputSource: node_telemac2d/results

  steps:
    node_telemac2d:
      label: TELEMAC-2D Command Line Tool
      in:
        steering_file: steering_file
        study_dir: study_dir
        ncsize: ncsize
        ram_min_mb: ram_min_mb
      run: '#telemac2d-cl'
      out:
      - results

- class: CommandLineTool
  id: telemac2d-cl
  label: TELEMAC-2D Command Line Tool
  doc: |
    Command line tool to run TELEMAC-2D on the Malpasset ERIA steering file
    using the telemac2d.py script inside the simvia/opentelemac Docker image.
    More information: https://simvia.tech/software/opentelemac
  s:softwareVersion: 9.1.0
  requirements:
    DockerRequirement:
      dockerPull: simvia/opentelemac:v9.1.0
    EnvVarRequirement:
      envDef:
        HOME: $(runtime.outdir)
    ResourceRequirement:
      coresMin: $(inputs.ncsize)
      coresMax: $(inputs.ncsize)
      ramMin: $(inputs.ram_min_mb)
  inputs:
    steering_file:
      label: Steering file name
      doc: Name of the steering (.cas) file to run after the study directory is copied locally.
      type: string
    study_dir:
      label: Study directory path
      doc: Source directory in the container holding the Malpasset case files to copy into the work directory.
      type: string
    ncsize:
      label: MPI process count (ncsize)
      doc: MPI process count used by telemac2d.py.
      type: int
    ram_min_mb:
      label: Minimum RAM request (MiB)
      doc: Minimum memory requested for this command line tool allocation.
      type: int
  baseCommand: [bash, -o, errexit, -o, nounset, -c]
  # Moving content of study directory into the working directory
  # because .cas file assumes other resources are present in the same directory
  arguments:
  - |
    echo "Copying study directory content into work directory"
    cp -r "$(inputs.study_dir)"/. ./
    echo "Running TELEMAC-2D on $(inputs.steering_file) (ncsize=$(inputs.ncsize), ncnode=1)"
    telemac2d.py "$(inputs.steering_file)" --ncsize $(inputs.ncsize) --ncnode 1
  outputs:
    results:
      label: Simulation results directory
      doc: Output workspace directory containing copied inputs and TELEMAC execution artifacts.
      type: Directory
      outputBinding:
        glob: $(runtime.outdir)

$namespaces:
  s: https://schema.org/
  json-schema: https://json-schema.org/
$schemas:
- https://schema.org/version/latest/schemaorg-current-https.rdf
- http://schema.org/version/9.0/schemaorg-current-http.rdf
