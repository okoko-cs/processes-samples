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

## Generate workflow graph

*cwltool* can export workflow graphs into Graphviz DOT graph format.

```bash
cwltool --print-dot --debug cog.cwl#cog > /tmp/cog.dot
```

Then `dot` file can be converted to image with Graphviz (`apt install graphviz`):

```bash
dot -Tpng /tmp/cog.dot -o cog.png
```

**Warning**: *cwltool* is not compatible with Python pydot latest package (v3.0.1)
and should be downgraded: `pip install pydot=2`.

**Notice**: Rabix composer does not support single file CWL and is able to print workflow graph only when graph isput into a separated file. 

## References

- [CWL introduction](https://www.commonwl.org/user_guide/introduction/index.html)
- [CWL references](https://www.commonwl.org/user_guide/topics/index.html)
- [cwltool: The reference implementation of the Common Workflow Language standards](https://cwltool.readthedocs.io/en/latest/)
