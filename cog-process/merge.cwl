#!/usr/bin/env cwl-runner
cwlVersion: v1.2
class: CommandLineTool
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

$namespaces:
  s: https://schema.org/
  json-schema: https://json-schema.org/
