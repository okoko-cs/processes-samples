#!/usr/bin/env cwl-runner
cwlVersion: v1.2

$namespaces:
  s: https://schema.org/
  json-schema: https://json-schema.org/

$graph:
  - class: Workflow
    id: eodag-search-and-download
    label: EODAG search & download
    inputs:
      bounding_box:
        label: Bounding box
        doc: Area of interest bounding box
        type: float[]
      cloud_cover:
        label: Cloud cover
        type: int?
        default: 100
      date_start:
        label: Date start
        type: string
        json-schema:format: date
      date_end:
        label: Date end
        type: string
        json-schema:format: date
      product_type:
        label: Product Type
        type: string?
        default: S2_MSI_L2A
      provider:
        label: Provider
        type: string?
        default: cop_dataspace

    outputs:
      result_files:
        type: File[]
        outputSource: node_download/result_files

    steps:
      node_search:
        run: "#eodag-search"
        label: EODAG search
        doc: |
          EODAG search step to search for input products.
        in:
          bounding_box: bounding_box
          cloud_cover: cloud_cover
          date_start: date_start
          date_end: date_end
          product_type: product_type
          provider: provider
        out:
          - search_results_file
      node_download:
        run: "#eodag-download"
        label: EODAG download
        doc: |
          EODAG download step to download products from EODAG search results.
        in:
          search_results_file:
            source: node_search/search_results_file
        out:
          - result_files

  - class: CommandLineTool
    id: eodag-download
    label: EODAG download tool
    s:softwareVersion: latest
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
    id: eodag-search
    label: EODAG search tool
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
        type: string?
        default: cop_dataspace
        inputBinding: null
    outputs:
      search_results_file:
        type: File
        outputBinding:
          glob: search_results.geojson
