# Eodag-search CWL example

A CWL using
[eodag-search](https://gitlab.si.c-s.fr/space_applications/process-services/eodag-search)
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
