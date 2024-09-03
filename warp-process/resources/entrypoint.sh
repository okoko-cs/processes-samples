#!/bin/bash

epsg_code="EPSG:3857"
input_dirs=""
output_dir="."

usage() {
  echo "Usage: $0 [--epsg_code EPSG_CODE] [--input_dirs INPUT_DIR_LIST] [--output_dir OUTPUT_DIR]"
  exit 1
}

while [[ $# -gt 0 ]]; do
  case $1 in
    --epsg_code)
      epsg_code="$2"
      shift 2
      ;;
    --input_dirs)
      input_dirs="$2"
      shift 2
      ;;
    --output_dir)
      output_dir="$2"
      shift 2
      ;;
    *)
      echo "Unknown option: $1" >&2
      usage
      ;;
  esac
done

REGEX='.*/GRANULE/.*/IMG_DATA/R60m/.*_TCI_60m\.jp2'

IFS=',' read -r -a input_dirs_array <<< "${input_dirs}"

for input_dir in "${input_dirs_array[@]}"; do
  for input_file_path in $(find ${input_dir} -type f -regex $REGEX); do
      output_file_name="$(basename ${input_file_path} .jp2)_$(echo ${epsg_code} | tr -d ':').jp2"
      echo "Reprojecting ${input_file_path} to ${output_dir}/${output_file_name}"
      gdalwarp -t_srs ${epsg_code} ${input_file_path} ${output_dir}/${output_file_name}
  done
done

exit 0
