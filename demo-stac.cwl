#!/usr/bin/env cwl-runner
cwlVersion: v1.2

$graph:
  - class: Workflow
    id: main
    label: STAC outputs layout demonstration
    doc: |
      A sample process that output multiple types and use scatter.
      Demonstrate STAC generated from 'File', 'Directory', and 'Directory[]'.
    requirements:
      ScatterFeatureRequirement: {}
    inputs:
      productA: string
      productB: string[]
      thumbnail: string
      thumbnail_name:
        type: string
        default: "thumbnail.png"
    outputs:
      output_productA:
        type: Directory
        outputSource: make_productA/assets_dir
        publish:stac:
          properties:
            software: "product A downloader"
      output_productB:
        type: Directory[]
        outputSource: make_productB/assets_dir
        publish:stac:
          properties:
            software: "product B downloader"
      output_thumbnail:
        type: File
        outputSource: make_thumbnail/image
        publish:stac:
          properties:
            software: "thumbnail downloader"
    steps:
      make_productA:
        run: "#download-stac"
        in:
          stac_item: productA
        out:
          - assets_dir
      make_productB:
        run: "#download-stac"
        scatter: stac_item
        in:
          stac_item: productB
        out:
          - assets_dir
      make_thumbnail:
        run: "#download-png"
        in:
          url: thumbnail
          output: thumbnail_name
        out:
          - image

  - class: CommandLineTool
    id: download-stac
    label: Download STAC assets
    baseCommand: ["uvx", "eodag", "download"]
    arguments: ["--output-dir", "_assets"]
    hints:
      DockerRequirement:
        dockerPull: astral/uv:0.7-python3.12-bookworm-slim
    requirements:
      ResourceRequirement:
        coresMin: 1
        coresMax: 1
        ramMin: 512
        ramMax: 512
      NetworkAccess:
        networkAccess: true
    inputs:
      stac_item:
        type: string
        inputBinding:
          prefix: --stac-item
    outputs:
      assets_dir:
        type: Directory
        outputBinding:
          glob: "_assets"

  - class: CommandLineTool
    id: download-png
    label: Download PNG image
    baseCommand: ["curl"]
    hints:
      DockerRequirement:
        dockerPull: curlimages/curl:8.17.0
    requirements:
      ResourceRequirement:
        coresMin: 1
        coresMax: 1
        ramMin: 128
        ramMax: 128
      NetworkAccess:
        networkAccess: true
    inputs:
      url:
        type: string
        inputBinding:
          position: 1
      output:
        type: string
        default: image.png
        inputBinding:
          prefix: --output
    outputs:
      image:
        type: File
        outputBinding:
          glob: $(inputs.output)
