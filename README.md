# Processes samples

A collection of demonstration CWL files.

## Requirements

```bash
pip install cwltool
```

## Usage

Creating example parameters file:

```bash
cwltool --make-template hello_process.cwl#hello > hello_params.yaml
```

then update content of params file and run the workflow with:

```bash
cwltool hello_process.cwl#hello hello_params.yaml
```

## References

- [CWL introduction](https://www.commonwl.org/user_guide/introduction/index.html)
- [CWL references](https://www.commonwl.org/user_guide/topics/index.html)
- [cwltool: The reference implementation of the Common Workflow Language standards](https://cwltool.readthedocs.io/en/latest/)
