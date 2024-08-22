class: CommandLineTool
cwlVersion: v1.2
$namespaces:
  sbg: 'https://www.sevenbridges.com/'
baseCommand:
  - gdalwarp
inputs:
  - id: input_path
    type: string
    inputBinding:
      position: 1
    doc: The path to the input data to process
  - default: ''
    id: destination_epsg_code
    type: string
    inputBinding:
      position: 2
    doc: EPSG code of output file with EPSG prefix
outputs:
  - id: output_path
    doc: Path to the output file on S3 storage
    type: string
    outputBinding:
      glob: '*.tif'
doc: |
  Running a GDAL Warp on a GIS input file.
  [More information](https://example.org/process)
requirements:
  - class: DockerRequirement
    dockerPull: your-docker-image
  - class: InlineJavascriptRequirement
'sbg:toolAuthor': CS GROUP
'sbg:license': MIT
'sbg:links':
  - id: 'http://127.0.0.1:8000/processes/warp'
    label: ZerOGCProcessesServer
