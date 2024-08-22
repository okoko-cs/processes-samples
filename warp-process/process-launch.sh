#!/bin/bash

SINGULARITY_BIN=/softs/rh8/spack_install/linux-rhel8-x86_64/gcc-8.5.0/singularityce-3.10.2-a4xcczafgzfm6ob3mnwzomsis23uebrn/bin/singularity
SINGULARITY_IMAGE=/home/qt/triquetc/code/flooddam/containers_repo/warp.simg

COMMAND="${SINGULARITY_BIN} run ${SINGULARITY_IMAGE} EPSG:3857 ../data/in/cog_paris.tif ../data/out/cog_paris_3857.tif"

JOB_NAME="gdalwarp"

# See https://slurm.schedmd.com/sbatch.html
sbatch \
    --parsable \
    --job-name="${JOB_NAME}" \
    --partition=cpu2022 \
    --account=ai4geo \
    --output=./%x-%j-$(date +%Y%m%d-%H%M%S).log \
    -N 1 \
    --ntasks=1 \
    --cpus-per-task=64 \
    --time=8:00:00 \
    --mem-per-cpu=8G \
    --wrap="${COMMAND}"

exit 0
