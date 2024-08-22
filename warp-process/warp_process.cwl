cwlVersion: v1.0
$graph:
- class: Workflow
  id: warp
  inputs:
    product:
      type: File
    proj:
      type: string
      label: EPSG code
      doc: Projection EPSG code for the bounding box
      default: "EPSG:4326"
  steps:
    node_warp:
      run: "#warp-cl"
      in:
        product: product
        epsg: proj
      out:
        - warped_tif
  outputs:
    results:
      outputSource:
      - node_warp/warped_tif
      type: Directory

- class: CommandLineTool
  id: warp-cl
  requirements:
    DockerRequirement:
      dockerPull: warp:latest
  baseCommand: /usr/bin/warp
  arguments: []
  inputs:
    epsg:
      type: string
      inputBinding:
        position: 1
    product:
      type: File
      inputBinding:
        position: 2
  outputs:
    warped_tif:
      outputBinding:
        glob: .
      type: Directory
