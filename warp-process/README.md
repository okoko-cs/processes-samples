# warp-process

## About

The processes search for TCI JP2000 images recursively
into input folder and reproject it to given EPSG code projection
in output folder.

## Docker

```sh
mkdir -p /tmp/cwltool_run/input /tmp/cwltool_run/output
$ docker run \
    -ti --rm \
    -v /tmp:/tmp \
    warp:latest \
        --epsg_code EPSG:3857 \
        --input_dirs /tmp/cwltool_run/input \
        --output_dir /tmp/cwltool_run/output
```

`input_dirs` parameter support a coma separated list of directories.

See also `process-launch.sh` for running on HPC.

## CWL

```bash
mkdir -p /tmp/cwltool_run/input /tmp/cwltool_run/output
# Run eodag command line
PROVIDER_USERNAME=CHANGE_ME \
PROVIDER_PASSWORD=CHANGE_ME \
cwltool \
    --preserve-environment PROVIDER_USERNAME \
    --preserve-environment PROVIDER_PASSWORD \
    --outdir /tmp/cwltool_run/input \
    warp.cwl#eodag-cl warp\~eodag-cl.yml

# Run warp command line
cwltool --outdir /tmp/cwltool_run/output warp.cwl#warp-cl warp\~warp-cl.yml

# Run full workflow
PROVIDER_USERNAME=CHANGE_ME \
PROVIDER_PASSWORD=CHANGE_ME \
cwltool \
    --outdir /tmp/cwltool_run/output \
    --preserve-environment PROVIDER_USERNAME \
    --preserve-environment PROVIDER_PASSWORD \
    warp.cwl#warp warp.yml
```
