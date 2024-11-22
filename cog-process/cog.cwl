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
      type: int?
      default: 50
    provider:
      label: Provider
      type: string?
      default: "cop_dataspace"

    product_type:
      label: Product Type
      type: string?
      default: "S2_MSI_L2A"
  
  steps:
    node_search:
      in:
        bounding_box: bounding_box
        date: date
        cloud_cover: cloud_cover
        provider: provider
        product_type: product_type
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
      - output_cog
    node_merge:
      in:
        input_tifs:
          source: node_cog/output_cog
      run: '#merge-cl'
      out:
      - output_file
    node_thumbnail:
      in:
        input_file:
          source: node_merge/output_file
      run: '#thumbnail-cl'
      out:
      - output_file

  outputs:
    output_cogs:
      type: File[]
      outputSource: node_cog/output_cog
    thumbnail:
      type: File
      outputSource: node_thumbnail/output_file

- class: CommandLineTool
  id: eodag-cl
  s:softwareVersion: latest
  # baseCommand is useless as it is the default eodag-search container entrypoint

  hints:
    DockerRequirement:
      dockerPull: 643vlk6z.gra7.container-registry.ovh.net/space_applications/eodag-search:0.1.0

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
      type: int?
      default: 100
      inputBinding:
        prefix: --cloudCover
    provider:
      label: Provider
      doc: |
        EODAG search provider.
        See https://eodag.readthedocs.io/en/stable/getting_started_guide/register.html?highlight=provider
      type: string?
      default: "cop_dataspace"
      inputBinding:
        prefix: --provider
    product_type:
      label: Product Type
      doc: |
        EODAG product type to search.
        See https://eodag.readthedocs.io/en/stable/getting_started_guide/product_types.html?highlight=product%20type#product-types-information-csv
      type: string?
      default: "S2_MSI_L2A"
      inputBinding:
        prefix: --productType

  arguments:
    # eodag download destination is current execution output dir
    - prefix: --outputs_prefix
      valueFrom: $(runtime.outdir)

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

  requirements:
    InlineJavascriptRequirement: {}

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
    - valueFrom: ${ return inputs.input_file_path; }
    # dst_dataset is input file basename without extension plus suffix and tif extension
    - valueFrom: ${ return inputs.input_file_path.path.split("/").slice(-1)[0].split(".")[0] + "_cog.tif"; }

  # No binding in input field to avoid adding value to command line.
  # gdal_translate src_dataset and dst_dataset
  # are created as arguments upper to manage dst_dataset file name.
  # Not possible to use InlineJavascriptRequirement in input field default entry
  inputs:
    input_file_path:
      label: A S2 products file
      type: File

  outputs:
    output_cog:
      type: File
      outputBinding:
        glob: '*.tif'

- class: CommandLineTool
  id: merge-cl
  s:softwareVersion: latest

  hints:
    DockerRequirement:
      dockerPull: osgeo/gdal:ubuntu-small-3.6.3

  baseCommand: python3

  arguments:
    - "/usr/bin/gdal_merge.py"
    - "-o"
    - "thumbnail.tif"
    - "-of"
    - "GTiff"
    - "-ps"
    - "256"
    - "256"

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

- class: CommandLineTool
  id: thumbnail-cl
  s:softwareVersion: latest

  hints:
    DockerRequirement:
      dockerPull: osgeo/gdal:ubuntu-small-3.6.3

  baseCommand: gdal_translate

  arguments:
    - "-of"
    - "PNG"
    - "-co"
    - "QUALITY=90"
    - "-co"
    - "EXIF_THUMBNAIL=YES"
    - "-outsize"
    - "256"
    - "256"
    - "-a_nodata"
    - "0"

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

$namespaces:
  s: https://schema.org/
$schemas:
- https://schema.org/version/latest/schemaorg-current-https.rdf
- http://schema.org/version/9.0/schemaorg-current-http.rdf
