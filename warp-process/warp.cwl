#!/usr/bin/env cwl-runner
cwlVersion: v1.0
$graph:
- class: Workflow
  s:softwareVersion: 0.1.0
  label: This is a warp workflow
  doc: |
    The workflow is composed of 2 steps,
    the first one searches for input products
    and the second one reprojects the products
    to the desired target projection.
    
  inputs:
    bounding_box:
      label: Bounding box
      doc: Area of interest bounding box
      type: float[]
      inputBinding:
        prefix: --bbox
        itemSeparator: ","
    date:
      label: Date
      doc: Considered date used to search input products
      type: string
      inputBinding:
        prefix: --date
    cloud_cover:
      label: Cloud cover
      doc: Allowed cloud cover in processing input products
      type: int
      default: 100
      inputBinding:
        prefix: --cloudCover
    epsg_code:
      label: Target projection EPSG code
      type: string
      default: "EPSG:3857"
      inputBinding:
        prefix: --epsg_code
  
  outputs:
    output_products:
      type: File[]
      outputSource: node_warp/output_products

  steps:
    node_search:
      in:
        bounding_box: bounding_box
        date: date
        cloud_cover: cloud_cover
      run: '#eodag-cl'
      out: [download_products_paths]
    node_warp:
      in:
        epsg_code: epsg_code
        input_dirs:
          source: node_search/download_products_paths
      run: '#warp-cl'
      out: [output_products]
  id: warp
  s:keywords: eodag, imagery, search, warp

- class: CommandLineTool
  id: eodag-cl
  # baseCommand is useless as it is the default eodag-search container entrypoint
  s:softwareVersion: latest

  hints:
    DockerRequirement:
      dockerPull: eodag-search

  inputs:
    bounding_box:
      label: Bounding box
      doc: Area of interest bounding box
      type: float[]
      inputBinding:
        prefix: --bbox
        itemSeparator: ","
    date:
      label: Date
      doc: Considered date used to search input products
      type: string
      inputBinding:
        prefix: --date
    cloud_cover:
      label: Cloud cover
      doc: Allowed cloud cover in processing input products
      type: int
      default: 100
      inputBinding:
        prefix: --cloudCover

  arguments:
    # eodag download destination is current execution output dir
    - "--outputs_prefix"
    - $(runtime.outdir)
    # hard coded eodag search parameters related to current process
    - "--provider"
    - "cop_dataspace"
    - "--productType"
    - "S2_MSI_L2A"

  outputs:
    download_products_paths:
      type: Directory[]
      outputBinding:
        glob: 'S2*'

- class: CommandLineTool
  id: warp-cl
  s:softwareVersion: latest

  hints:
    DockerRequirement:
      dockerPull: warp:latest
  inputs:
    epsg_code:
      label: Target projection EPSG code
      type: string
      default: "EPSG:3857"
      inputBinding:
        prefix: --epsg_code
    input_dirs:
      label: A list of input S2 products directory
      type: Directory[]
      inputBinding:
        prefix: --input_dirs
        itemSeparator: ","

  arguments:
    - "--output_dir"
    - $(runtime.outdir)

  outputs:
    output_products:
      type: File[]
      outputBinding:
        glob: '*.jp2'

$namespaces:
  s: https://schema.org/
$schemas:
- https://schema.org/version/latest/schemaorg-current-https.rdf
- http://schema.org/version/9.0/schemaorg-current-http.rdf
