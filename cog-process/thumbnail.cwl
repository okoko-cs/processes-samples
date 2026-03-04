#!/usr/bin/env cwl-runner
cwlVersion: v1.2
class: CommandLineTool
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
