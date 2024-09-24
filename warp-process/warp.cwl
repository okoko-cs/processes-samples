#!/usr/bin/env cwl-runner
$graph:
- class: Workflow
  label: GDAL Warp workflow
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
    cloud_cover:
      label: Cloud cover
      doc: Allowed cloud cover in processing input products
      type: int
    date:
      label: Date
      doc: Considered date used to search input products
      type: string
    epsg_code:
      label: Target projection EPSG code
      type: string
      default: EPSG:3857

  outputs:
    output_products:
      type: File[]
      outputSource: node_warp/output_products

  steps:
    node_search:
      in:
        bounding_box: bounding_box
        cloud_cover: cloud_cover
        date: date
      run: '#eodag-cl'
      out:
      - download_products_paths
    node_warp:
      in:
        epsg_code: epsg_code
        input_dirs:
          source: node_search/download_products_paths
      run: '#warp-cl'
      out:
      - output_products
  id: warp
  s:keywords: eodag, imagery, search, warp
  s:softwareVersion: 0.1.0
- class: CommandLineTool

  inputs:
    bounding_box:
      label: Bounding box
      doc: Area of interest bounding box
      type: float[]
      inputBinding:
        prefix: --bbox
        itemSeparator: ','
    cloud_cover:
      label: Cloud cover
      doc: Allowed cloud cover in processing input products
      type: int
      default: 100
      inputBinding:
        prefix: --cloudCover
    date:
      label: Date
      doc: Considered date used to search input products
      type: string
      inputBinding:
        prefix: --date

  outputs:
    download_products_paths:
      type: Directory[]
      outputBinding:
        glob: S2*
  arguments:
  - --outputs_prefix
  - $(runtime.outdir)
  - --provider
  - cop_dataspace
  - --productType
  - S2_MSI_L2A

  hints:
    DockerRequirement:
      dockerPull: eodag-search
  id: eodag-cl
  s:softwareVersion: latest
- class: CommandLineTool

  inputs:
    epsg_code:
      label: Target projection EPSG code
      type: string
      default: EPSG:3857
      inputBinding:
        prefix: --epsg_code
    input_dirs:
      label: A list of input S2 products directory
      type: Directory[]
      inputBinding:
        prefix: --input_dirs
        itemSeparator: ','

  outputs:
    output_products:
      type: File[]
      outputBinding:
        glob: '*.jp2'
  arguments:
  - --output_dir
  - $(runtime.outdir)

  hints:
    DockerRequirement:
      dockerPull: warp:latest
  id: warp-cl
  s:softwareVersion: latest
$namespaces:
  s: https://schema.org/
$schemas:
- https://schema.org/version/latest/schemaorg-current-https.rdf
- http://schema.org/version/9.0/schemaorg-current-http.rdf
cwlVersion: v1.0
