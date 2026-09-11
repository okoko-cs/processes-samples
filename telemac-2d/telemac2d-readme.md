# TELEMAC-2D CWL samples

This folder contains two CWL workflows already bundled in the `simvia/opentelemac` image for running TELEMAC-2D:

- `telemac2d-littoral.cwl`
- `telemac2d-malpasset.cwl`

Those workflows use the study directories already present in the container for their respective examples.

During the execution of the workflows, a copy of the content of the study directories is made in the output directory specified with `--outdir` because `.cas` files assume that other resources are present in the same directory.

Allocated memory and number of MPI processes can be configured through the `ncsize` and `ram_min_mb` inputs in the CWL job files. Default values are defined in the workflow.

Telemac is running in mononode mode (`ncnode=1`).

## Validate the CWL files

From this directory:

```bash
uvx cwltool --validate telemac2d-littoral.cwl
uvx cwltool --validate telemac2d-malpasset.cwl
```

## Test the CWL files locally

From this directory:

```bash
uvx cwltool --outdir /tmp/t2d_out telemac2d-littoral.cwl#telemac2d
uvx cwltool --outdir /tmp/t2d_out telemac2d-malpasset.cwl#telemac2d
```
