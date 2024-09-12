#!/usr/bin/env cwl-runner
cwlVersion: v1.0
$graph:
- class: Workflow
  id: cog
  s:softwareVersion: 0.1.0
  label: GDAL Cloud Optimized GeoTIFF creation workflow
  doc: |
    The workflow is composed of 2 steps,
    the first one searches for input products
    and the second one creates the COG files.
  s:keywords: eodag, imagery, search, COG

  requirements: 
    ScatterFeatureRequirement: {}  

  inputs:
    bounding_box:
      label: Bounding box
      doc: Area of interest bounding box
      type: float[]
    date:
      label: Date
      doc: Considered date used to search input products
      type: string
    cloud_cover:
      label: Cloud cover
      doc: Allowed cloud cover in processing input products
      type: int
  
  steps:
    node_search:
      in:
        bounding_box: bounding_box
        date: date
        cloud_cover: cloud_cover
      run: '#eodag-cl'
      out:
      - result_files
    node_cog:
      scatter: input_file_path
      in:
        input_file_path:
          source: node_search/result_files
      run: '#cog-cl'
      out:
      - output_files

  outputs:
    output_files:
      type: File[]
      outputSource: node_cog/output_files

- class: CommandLineTool
  id: eodag-cl
  s:softwareVersion: latest
  # baseCommand is useless as it is the default eodag-search container entrypoint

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
    result_files:
      type: File[]
      outputBinding:
        glob: 'S2*/**/GRANULE/**/IMG_DATA/R60m/*_TCI_60m.jp2'

- class: CommandLineTool
  id: cog-cl
  s:softwareVersion: latest

  hints:
    DockerRequirement:
      dockerPull: osgeo/gdal:alpine-small-3.6.3

  baseCommand: gdal_translate

  arguments:
    - "-ot"
    - "Byte"
    - "-of"
    - "COG"
    - "-co"
    - "BIGTIFF=YES"
    - "-co"
    - "NUM_THREADS=ALL_CPUS"

  inputs:
    input_file_path:
      label: A S2 products file
      type: File
      inputBinding:
        position: 1
    output_file_name:
      label: Optional name of generated COG
      type: string?
      default: cog.tif
      inputBinding:
        position: 2

  outputs:
    output_files:
      type: File
      outputBinding:
        glob: '*.tif'

$namespaces:
  s: https://schema.org/
$schemas:
- https://schema.org/version/latest/schemaorg-current-https.rdf
- http://schema.org/version/9.0/schemaorg-current-http.rdf
