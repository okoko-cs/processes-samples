# Eodag-search CWL example

A CWL using
[eodag-search](https://gitlab.si.c-s.fr/space_applications/products/antflow/sandbox/eodag-search)
tool.

Run with:

```sh
EODAG__STAC__AUTH__CREDENTIALS__AWS_ACCESS_KEY_ID=<AWS_ACCESS_KEY_ID> \
EODAG__STAC__AUTH__CREDENTIALS__AWS_SECRET_ACCESS_KEY=<AWS_SECRET_ACCESS_KEY> \
cwltool \
    --outdir /tmp \
    --preserve-environment EODAG__STAC__AUTH__CREDENTIALS__AWS_ACCESS_KEY_ID \
    --preserve-environment EODAG__STAC__AUTH__CREDENTIALS__AWS_SECRET_ACCESS_KEY \
    eodag-search.cwl#eodag-search eodag-search.yaml
```

The input option `output_glob` is used to match output files in the downloaded resource
e.g. `S2*/GRANULE/**/IMG_DATA/R60m/*_TCI_60m.jp2` for a Sentinel 2 archive and matching 60m resolution TCI file
or `**/*.tar.gz` to match TGZ archives found in output sub-folders.
The default value is `**/*` so that every file in the output is considered as an output.
