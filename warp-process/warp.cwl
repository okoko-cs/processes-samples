#!/usr/bin/env cwl-runner
cwlVersion: v1.0
$graph:

- class: CommandLineTool
  id: eodag-cl
  # baseCommand is useless as it is the default eodag-search container entrypoint
  s:softwareVersion: latest

  hints:
    DockerRequirement:
      dockerPull: eodag-search
    EnvVarRequirement:
      envDef:
        PROVIDER_USERNAME: $(inputs.provider_username)
        PROVIDER_PASSWORD: $(inputs.provider_password)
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
    download_products_path:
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
    input_dir:
      label: Input S2 products directory
      type: Directory
      inputBinding:
        prefix: --input_dir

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
