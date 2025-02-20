# cog-process

## About

The processes search for Sentinel 2 TCI JP2000 images recursively
into input folder and reproject it to given EPSG code projection
in output folder.

This is the `gdal_translate` command to run to create a COG:

```sh
gdal_translate \
    ${input_dir}/${input_file} \
    ${working_dir}/ortho_cog.tif \
    -ot Byte \
    -of COG \
    -co BIGTIFF=YES \
    -co NUM_THREADS=ALL_CPUS
```

## CWL

```bash
mkdir -p /tmp/cwltool_run/input /tmp/cwltool_run/output

# Run eodag command line
EODAG__COP_DATASPACE__AUTH__CREDENTIALS__USERNAME=CHANGE_ME \
EODAG__COP_DATASPACE__AUTH__CREDENTIALS__PASSWORD=CHANGE_ME \
cwltool \
    --leave-tmpdir \
    --preserve-environment EODAG__COP_DATASPACE__AUTH__CREDENTIALS__USERNAME \
    --preserve-environment EODAG__COP_DATASPACE__AUTH__CREDENTIALS__PASSWORD \
    --outdir /tmp/cwltool_run/input \
    cog.cwl#eodag-cl cog\~eodag-cl.yml

# Run COG command line
cwltool \
    --outdir /tmp/cwltool_run/output \
    cog.cwl#cog-cl \
    --input_file_path /tmp/cwltool_run/input/T30TXP_20240427T105619_TCI_60m.jp2
    # --input_file_path /tmp/cwltool_run/input/T30TWN_20240422T105621_TCI_60m.jp2
    # --input_file_path /tmp/cwltool_run/input/T30TWP_20240422T105621_TCI_60m.jp2

# Run merge command line
cwltool \
    --outdir /tmp/cwltool_run/output \
    cog.cwl#merge-cl \
    cog\~merge-cl.yml

# Run thumbnail command line
cwltool \
    --outdir /tmp/cwltool_run/output \
    cog.cwl#thumbnail-cl \
    cog\~thumbnail-cl.yml

# Run full workflow
EODAG__COP_DATASPACE__AUTH__CREDENTIALS__USERNAME=CHANGE_ME \
EODAG__COP_DATASPACE__AUTH__CREDENTIALS__PASSWORD=CHANGE_ME \
cwltool \
    --preserve-environment EODAG__COP_DATASPACE__AUTH__CREDENTIALS__USERNAME \
    --preserve-environment EODAG__COP_DATASPACE__AUTH__CREDENTIALS__PASSWORD \
    --outdir /tmp/cwltool_run/output \
    cog.cwl#cog \
    cog\~eodag-cl.yml
```
