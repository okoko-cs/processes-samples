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
        EODAG__COP_DATASPACE__AUTH__CREDENTIALS__USERNAME: $(inputs.provider_username)
        EODAG__COP_DATASPACE__AUTH__CREDENTIALS__PASSWORD: $(inputs.provider_password)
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
    - "--output_dir"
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
  id: flooddam-cl
  s:softwareVersion: v1.1

  hints:
    DockerRequirement:
      dockerPull: 643vlk6z.gra7.container-registry.ovh.net/flooddam/flooddam
  inputs:
    input_dir:
      label: Input S2 products directory
      type: string
      default: $(runtime.outdir)
      inputBinding:
        prefix: --input
    output_dir:
      label: Output directory
      type: string
      default: $(runtime.outdir)
      inputBinding:
        prefix: --Inf_ouput

  arguments:
    - "--tmp"
    - $(runtime.tmpdir)
    # disk usage: 710G
    - "--meritdir"
    - "/work/FLOODML/data/deliveries/floodml/phase-1-cls/MERIT_S2/"
    # disk usage: 28M
    - "--db_path"
    - "/work/FLOODML/data/deliveries/flooddam/trained_models/DB_S2_GPU_R02108.sav"
    # disk usage: 15G
    - "--gsw"
    - "/work/datalake/static_aux/MASQUES/PEKEL/2018/occurrence/"
    # disk usage: 116G
    - "--wc_dir"
    - "/work/FLOODML/data/deliveries/flooddamdt/ESA_worldcover/2021_v200"
    - "--satellite"
    - "s2"
    - "--rad"
    - "2"

  outputs:
    echo:
      type: File[]
      outputBinding: {}

$namespaces:
  s: https://schema.org/
$schemas:
- https://schema.org/version/latest/schemaorg-current-https.rdf
- http://schema.org/version/9.0/schemaorg-current-http.rdf
