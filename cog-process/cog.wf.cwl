#!/usr/bin/env cwl-runner
cwlVersion: v1.2
class: Workflow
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
  SubworkflowFeatureRequirement: {}
  ScatterFeatureRequirement: {}
  StepInputExpressionRequirement: {}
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
    doc: List of COG files created from input products
    type: File[]
    outputSource: node_cog/output_cog
  thumbnail:
    label: Thumbnail
    doc: Thumbnail created from merged COG files
    type: File
    outputSource: node_thumbnail/output_file
steps:
  node_eodag:
    run: "eodag.cwl#eodag-search-and-download"
    label: EODAG search & download
    doc: |
      EODAG search and download step for input products.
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
    out:
      - result_files
  node_cog:
    run: "./gdal-cog.cwl"
    label: COG creation
    doc: |
      COG creation step to convert input files to Cloud Optimized GeoTIFF format.
    in:
      input_file_path:
        source: node_eodag/result_files
    scatter: input_file_path
    out:
      - output_cog
  node_merge:
    run: "https://gitlab.si.c-s.fr/space_applications/products/antflow/processes/processes-samples/-/blob/29a7808af994beecd38715b8bfda384e8c9e8102/cog-process/merge.cwl"
    label: COG merge
    doc: |
      COG merge step to merge all COG files into a single file.
    in:
      input_tifs:
        source: node_cog/output_cog
    out:
      - output_file
  node_thumbnail:
    run: "./thumbnail.cwl#thumbnail-cl"
    label: Thumbnail creation
    doc: |
      Thumbnail creation step to create a thumbnail from the merged COG files.
    in:
      input_file:
        source: node_merge/output_file
    out:
      - output_file

$namespaces:
  s: https://schema.org/
  json-schema: https://json-schema.org/
