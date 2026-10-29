#!/usr/bin/env cwl-runner
cwlVersion: v1.2
$graph:
- class: Workflow
  id: cog
  s:keywords: eodag, imagery, search, COG
  s:softwareVersion: 0.1.0

  label: GDAL Cloud Optimized GeoTIFF creation workflow
  doc: |
    The workflow is composed of 5 steps,
    the first one searches for input products
    and the second one downloads the input files.
    Then each input file is converted to a COG file.
    Finally, the COG files are merged into a single file
    and a thumbnail is created from the merged file.

  requirements:
    ScatterFeatureRequirement: {}
    StepInputExpressionRequirement : {}
    InlineJavascriptRequirement: {}
    SchemaDefRequirement:
      types:
        - $import: https://raw.githubusercontent.com/eoap/schemas/0.2.0/ogc.yaml
        - $import: ./providers.yml

  inputs:
    bounding_box:
      label: Bounding box
      doc: Area of interest bounding box
      type: https://raw.githubusercontent.com/eoap/schemas/0.2.0/ogc.yaml#BBox
    cloud_cover:
      label: Cloud cover
      doc: Allowed cloud cover in processing input products
      type: int
      default: 50
      json-schema:schema:
        minimum: 0
        maximum: 100
    date_start:
      label: Date start
      doc: Considered start date used to search input products
      type: string
      json-schema:format: date
    date_end:
      label: Date end
      doc: Considered end date used to search input products
      type: string
      json-schema:format: date
    product_type:
      label: Product Type
      doc: Type of product to search for
      type: string?
      default: S2_MSI_L2A
    provider:
      label: Provider
      doc: EODAG search provider.
      type: ./providers.yml#EODAGProvider
      default: cop_dataspace

  outputs:
    output_cogs:
      label: COG files
      doc: |
        List of COG files created from input products.
        Each COG is published in its own directory along with a 'stac-item.json'
        merged by the publisher to describe the asset as a Cloud Optimized GeoTIFF.
      type: Directory[]
      outputSource: node_stac_item/output_dir

    thumbnail:
      label: Thumbnail
      doc: Thumbnail created from merged COG files
      type: File
      outputSource: node_thumbnail/output_file

  steps:
    node_search:
      label: EODAG search
      doc: |
        EODAG search step to search for input products.
      in:
        bounding_box:
          source: bounding_box
          valueFrom: $(self.bbox)
        cloud_cover: cloud_cover
        date_start: date_start
        date_end: date_end
        product_type: product_type
        provider:
          source: provider
          valueFrom: $(self)
      run: '#eodag-search-cl'
      out:
      - search_results_file
    node_download:
      label: EODAG download
      doc: |
        EODAG download step to download products from EODAG search results.
      in:
        search_results_file:
          source: node_search/search_results_file
      run: '#eodag-download-cl'
      out:
      - result_files
    node_cog:
      label: COG creation
      doc: |
        COG creation step to convert input files to Cloud Optimized GeoTIFF format.
      in:
        input_file_path:
          source: node_download/result_files
      scatter: input_file_path
      run: '#cog-cl'
      out:
      - output_cog
    node_stac_item:
      label: COG STAC item
      doc: |
        Package each COG file with a producer-provided STAC item
        setting the Cloud Optimized GeoTIFF media type of the asset.
      in:
        cog:
          source: node_cog/output_cog
      scatter: cog
      run: '#stac-item-cl'
      out:
      - output_dir
    node_merge:
      label: COG merge
      doc: |
        COG merge step to merge all COG files into a single file.
      in:
        input_tifs:
          source: node_cog/output_cog
      run: '#merge-cl'
      out:
      - output_file
    node_thumbnail:
      label: Thumbnail creation
      doc: |
        Thumbnail creation step to create a thumbnail from the merged COG files.
      in:
        input_file:
          source: node_merge/output_file
      run: '#thumbnail-cl'
      out:
      - output_file

- class: CommandLineTool
  id: eodag-search-cl
  s:softwareVersion: latest

  requirements:
    InlineJavascriptRequirement: {}

  hints:
    DockerRequirement:
      dockerPull: |-
        643vlk6z.gra7.container-registry.ovh.net/space_applications/eodag:3.6.0

  baseCommand: [eodag, -vvv, search]

  arguments:
  - prefix: --storage
    valueFrom: search_results.geojson
  - prefix: -q
    valueFrom: $('provider=' + inputs.provider)
  - prefix: --cruncher
    valueFrom: FilterLatestIntersect

  inputs:
    bounding_box:
      label: Bounding box
      doc: Area of interest bounding box
      type: float[]
      inputBinding:
        prefix: --box
    cloud_cover:
      label: Cloud cover
      doc: Allowed cloud cover in processing input products
      type: int?
      default: 100
      inputBinding:
        prefix: --cloudCover
    date_start:
      label: Date start
      doc: Considered start date used to search input products
      type: string
      json-schema:format: date
      inputBinding:
        prefix: --start
    date_end:
      label: Date end
      doc: Considered end date used to search input products
      type: string
      json-schema:format: date
      inputBinding:
        prefix: --end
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
      type: string
      default: cop_dataspace
      inputBinding: null

  outputs:
    search_results_file:
      type: File
      outputBinding:
        glob: search_results.geojson

- class: CommandLineTool
  id: eodag-download-cl
  s:softwareVersion: latest

  label: EODAG download tool
  doc: |
    EODAG download tool to download products from EODAG search results.

  hints:
    DockerRequirement:
      dockerPull: |-
        643vlk6z.gra7.container-registry.ovh.net/space_applications/eodag:3.6.0

  baseCommand: [eodag, -vvv, download]

  arguments:
  - prefix: --output-dir
    valueFrom: $(runtime.outdir)

  inputs:
    search_results_file:
      type: File
      inputBinding:
        prefix: --search-results

  outputs:
    result_files:
      type: File[]
      outputBinding:
        glob: S2*/GRANULE/**/IMG_DATA/R60m/*_TCI_60m.jp2

- class: CommandLineTool
  id: cog-cl
  s:softwareVersion: latest

  requirements:
    InlineJavascriptRequirement: {}

  hints:
    DockerRequirement:
      dockerPull: osgeo/gdal:alpine-small-3.6.3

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
  id: stac-item-cl
  s:softwareVersion: latest

  label: COG STAC item tool
  doc: |
    Create a directory containing the COG file and a 'stac-item.json'
    which is merged by antflow-publisher into the generated STAC item.

  requirements:
    InlineJavascriptRequirement: {}
    InitialWorkDirRequirement:
      listing:
      - entryname: stac-item.json
        entry: |-
          ${
            var assets = {};
            assets[inputs.cog.basename] = {
              href: "./" + inputs.cog.basename,
              type: "image/tiff; application=geotiff; profile=cloud-optimized",
              roles: ["data"]
            };
            return JSON.stringify({
              type: "Feature",
              stac_version: "1.1.0",
              id: inputs.cog.nameroot,
              geometry: null,
              properties: {datetime: new Date().toISOString()},
              links: [],
              assets: assets
            }, null, 2);
          }

  hints:
    DockerRequirement:
      dockerPull: osgeo/gdal:alpine-small-3.6.3

  baseCommand: [sh, -c]

  arguments:
  - valueFrom: |-
      mkdir -p "$(inputs.cog.nameroot)" && cp "$(inputs.cog.path)" stac-item.json "$(inputs.cog.nameroot)/"

  inputs:
    cog:
      label: COG file
      type: File

  outputs:
    output_dir:
      type: Directory
      outputBinding:
        glob: $(inputs.cog.nameroot)

- class: CommandLineTool
  id: merge-cl
  s:softwareVersion: latest

  hints:
    DockerRequirement:
      dockerPull: osgeo/gdal:ubuntu-small-3.6.3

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
  json-schema: https://json-schema.org/
