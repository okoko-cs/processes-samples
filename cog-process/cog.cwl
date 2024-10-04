#!/usr/bin/env cwl-runner
$graph:
- class: Workflow
  label: GDAL Cloud Optimized GeoTIFF creation workflow
  doc: |
    The workflow is composed of 2 steps,
    the first one searches for input products
    and the second one creates the COG files.

  requirements:
    ScatterFeatureRequirement: {}

  inputs:
    bounding_box:
      label: Bounding box
      doc: Area of interest bounding box
      type: float[]
    cloud_cover:
      label: Cloud cover
      doc: Allowed cloud cover in processing input products
      type: int?
      default: 50
    date:
      label: Date
      doc: Considered date used to search input products
      type: string
    product_type:
      label: Product Type
      type: string?
      default: S2_MSI_L2A
    provider:
      label: Provider
      type: string?
      default: cop_dataspace

  outputs:
    output_cogs:
      type: File[]
      outputSource: node_cog/output_cog
    thumbnail:
      type: File
      outputSource: node_thumbnail/output_file

  steps:
    node_cog:
      in:
        input_file_path:
          source: node_search/result_files
      scatter: input_file_path
      run: '#cog-cl'
      out:
      - output_cog
    node_merge:
      in:
        input_tifs:
          source: node_cog/output_cog
      run: '#merge-cl'
      out:
      - output_file
    node_search:
      in:
        bounding_box: bounding_box
        cloud_cover: cloud_cover
        date: date
        product_type: product_type
        provider: provider
      run: '#eodag-cl'
      out:
      - result_files
    node_thumbnail:
      in:
        input_file:
          source: node_merge/output_file
      run: '#thumbnail-cl'
      out:
      - output_file
  id: cog
  s:keywords: eodag, imagery, search, COG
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
      type: int?
      default: 100
      inputBinding:
        prefix: --cloudCover
    date:
      label: Date
      doc: Considered date used to search input products
      type: string
      inputBinding:
        prefix: --date
    product_type:
      label: Product Type
      doc: |
        EODAG product type to search.
        See https://eodag.readthedocs.io/en/stable/getting_started_guide/product_types.html?highlight=product%20type#product-types-information-csv
      type: string?
      default: S2_MSI_L2A
      inputBinding:
        prefix: --productType
    provider:
      label: Provider
      doc: |
        EODAG search provider.
        See https://eodag.readthedocs.io/en/stable/getting_started_guide/register.html?highlight=provider
      type: string?
      default: cop_dataspace
      inputBinding:
        prefix: --provider

  outputs:
    result_files:
      type: File[]
      outputBinding:
        glob: S2*/**/GRANULE/**/IMG_DATA/R60m/*_TCI_60m.jp2

  baseCommand:
  - eodag-search
  - search
  arguments:
  - prefix: --outputs_prefix
    valueFrom: $(runtime.outdir)

  requirements:
    ResourceRequirement:
      coresMin: 1
      coresMax: 1
      ramMin: 100
      ramMax: 500
  hints:
    DockerRequirement:
      dockerPull: 643vlk6z.gra7.container-registry.ovh.net/space_applications/eodag-search:0.1.3
  id: eodag-cl
  s:softwareVersion: latest
- class: CommandLineTool

  requirements:
    InlineJavascriptRequirement: {}
    ResourceRequirement:
      coresMin: 1
      coresMax: 1
      ramMin: 100
      ramMax: 500

  inputs:
    input_file_path:
      label: A S2 products file
      type: File

  outputs:
    output_cog:
      type: File
      outputBinding:
        glob: '*.tif'

  baseCommand: gdal_translate
  arguments:
  - -ot
  - Byte
  - -of
  - COG
  - -co
  - BIGTIFF=YES
  - -co
  - NUM_THREADS=ALL_CPUS
  - valueFrom: ${ return inputs.input_file_path; }
  - valueFrom: |-
      ${ return inputs.input_file_path.path.split("/").slice(-1)[0].split(".")[0] + "_cog.tif"; }

  hints:
    DockerRequirement:
      dockerPull: osgeo/gdal:alpine-small-3.6.3
  id: cog-cl
  s:softwareVersion: latest
- class: CommandLineTool

  inputs:
    input_tifs:
      type: File[]
      inputBinding:
        position: 1

  outputs:
    output_file:
      type: File
      outputBinding:
        glob: '*.tif'

  baseCommand: python3
  arguments:
  - /usr/bin/gdal_merge.py
  - -o
  - thumbnail.tif
  - -of
  - GTiff
  - -ps
  - '256'
  - '256'

  requirements:
    ResourceRequirement:
      coresMin: 1
      coresMax: 1
      ramMin: 100
      ramMax: 500
  hints:
    DockerRequirement:
      dockerPull: osgeo/gdal:ubuntu-small-3.6.3
  id: merge-cl
  s:softwareVersion: latest
- class: CommandLineTool

  inputs:
    input_file:
      type: File
      inputBinding:
        position: 1
    output_file_name:
      type: string?
      default: thumbnail.png
      inputBinding:
        position: 2

  outputs:
    output_file:
      type: File
      outputBinding:
        glob: '*.png'

  baseCommand: gdal_translate
  arguments:
  - -of
  - PNG
  - -co
  - QUALITY=90
  - -co
  - EXIF_THUMBNAIL=YES
  - -outsize
  - '256'
  - '256'
  - -a_nodata
  - '0'

  hints:
    DockerRequirement:
      dockerPull: osgeo/gdal:ubuntu-small-3.6.3
  id: thumbnail-cl
  s:softwareVersion: latest
$namespaces:
  s: https://schema.org/
$schemas:
- https://schema.org/version/latest/schemaorg-current-https.rdf
- http://schema.org/version/9.0/schemaorg-current-http.rdf
cwlVersion: v1.0
