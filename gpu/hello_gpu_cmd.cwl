cwlVersion: v1.2
#id: hello
class: CommandLineTool
$namespaces:
  cwltool: http://commonwl.org/cwltool#
requirements:
  cwltool:CUDARequirement:
    cudaVersionMin: "12.0"
    cudaComputeCapability: "7.5"
    cudaDeviceCountMin: 1
    cudaDeviceCountMax: 4
baseCommand: nvidia-smi
stdout: output.txt
inputs: []
outputs:
  output_file:
    type: File
    outputBinding:
      glob: output.txt
