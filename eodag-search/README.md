# Eodag-search CWL example

Run with:

```sh
EODAG__STAC__AUTH__CREDENTIALS__AWS_ACCESS_KEY_ID=<AWS_ACCESS_KEY_ID> \
EODAG__STAC__AUTH__CREDENTIALS__AWS_SECRET_ACCESS_KEY=<AWS_SECRET_ACCESS_KEY> \
cwltool \
    --outdir /tmp
    --preserve-environment EODAG__STAC__AUTH__CREDENTIALS__AWS_ACCESS_KEY_ID \
    --preserve-environment EODAG__STAC__AUTH__CREDENTIALS__AWS_SECRET_ACCESS_KEY \
    eodag-search.cwl#eodag-cl eodag-search.yaml
```
