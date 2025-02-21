#!/usr/bin/env cwl-runner
$graph:
- class: Workflow
  id: eodag-search
  label: Download STAC asset from S3 with eoadg-search tool
  doc: |
    The workflow uses eodag-search tool to search
    a product from a STAC catalog and
    download it.
  s:keywords: eodag, search, STAC, S3
  s:softwareVersion: 0.1.0

  inputs:
    product_type:
      label: Product type
      type: string?
    provider:
      label: Provider
      type: string?
    stac_url:
      label: STAC URL
      doc: URL of the STAC catalog to search
      type: string?
    s3_url:
      label: S3 URL
      doc: URL of the S3 bucket to download the product
      type: string?
    bounding_box:
      label: Bounding box
      doc: Area of interest bounding box
      type: float[]?
    date:
      label: Date
      doc: Considered date used to search input products
      type: string?
    cloud_cover:
      label: Cloud cover
      doc: Allowed cloud cover in processing input products
      type: int?
    output_glob:
      label: Output glob
      doc: Glob pattern to search for output files
      type: string?
      default: '**/*'

  outputs:
    result_files:
      type: File[]
      outputSource: node_eodag/result_files

  steps:
    node_eodag:
      run: '#eodag-cl'
      in:
        product_type: product_type
        provider: provider
        stac_url: stac_url
        s3_url: s3_url
        bounding_box: bounding_box
        date: date
        cloud_cover: cloud_cover
        output_glob: output_glob
      out:
      - result_files

- class: CommandLineTool
  id: eodag-cl
  s:softwareVersion: latest

  hints:
    DockerRequirement:
      dockerPull: |-
        643vlk6z.gra7.container-registry.ovh.net/space_applications/eodag-search:0.2.2

  requirements:
    InlineJavascriptRequirement: {}

  baseCommand:
  - eodag-search
  - search
  arguments:
  - prefix: --output_dir
    valueFrom: $(runtime.outdir)

  inputs:
    product_type:
      label: Product Type
      doc: |
        EODAG product type to search.
        See https://eodag.readthedocs.io/en/stable/getting_started_guide/product_types.html?highlight=product%20type#product-types-information-csv
      type: string?
      inputBinding:
        prefix: --productType
    provider:
      label: Provider
      doc: |
        EODAG search provider.
        See https://eodag.readthedocs.io/en/stable/getting_started_guide/register.html?highlight=provider
      type: string?
    stac_url:
      label: STAC URL
      doc: |
        URL of the STAC catalog to search.
      type: string?
      inputBinding:
        prefix: --stacUrl
    s3_url:
      label: S3 URL
      doc: |
        URL of the S3 bucket to download the product.
      type: string?
      inputBinding:
        prefix: --s3Url
    bounding_box:
      label: Bounding box
      doc: Area of interest bounding box
      type: float[]?
      inputBinding:
        prefix: --bbox
        itemSeparator: ','
    date:
      label: Date
      doc: Considered date used to search input products
      type: string?
    cloud_cover:
      label: Cloud cover
      doc: Allowed cloud cover in processing input products
      type: int?
      inputBinding:
        prefix: --cloudCover
    output_glob:
      type: string

  outputs:
    result_files:
      type: File[]
      outputBinding:
        glob: $(inputs.output_glob)

$namespaces:
  s: https://schema.org/
cwlVersion: v1.2
