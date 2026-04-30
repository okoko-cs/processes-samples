#!/usr/bin/env cwl-runner
cwlVersion: v1.2
class: CommandLineTool
id: gdal-cog-cl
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

$namespaces:
  s: https://schema.org/
  json-schema: https://json-schema.org/
