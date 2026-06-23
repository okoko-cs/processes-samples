#!/usr/bin/env cwl-runner
cwlVersion: v1.2

$graph:
  - id: stac_echo
    class: CommandLineTool
    label: STAC Echo Tool
    doc: |
      Takes a fake STAC item as a stringified JSON on the command line,
      echoes it to stdout and writes it to a stac.json file output.
    hints:
      DockerRequirement:
        dockerPull: debian:stretch-slim
    requirements:
      InlineJavascriptRequirement: {}
    baseCommand: [bash, -c]
    arguments:
      - valueFrom: |
          stac_json="$0"
          out_file="$1"
          mkdir -p "\$(dirname "$out_file")"
          printf '%s\n' "$stac_json" | tee "$out_file"
        position: 0
    inputs:
      stac_json:
        type: string
        label: STAC JSON string
        doc: The stringified STAC item to echo and write to file.
        inputBinding:
          position: 1
      out_file:
        type: string
        label: Output file name
        doc: Name of the file the STAC JSON is written to.
        default: product-a/stac.json
        inputBinding:
          position: 2
    outputs:
      stac:
        type: Directory
        label: STAC product directory
        doc: |
          Parent directory of out_file. When out_file is a path like
          product-a/stac.json the output is the product-a directory.
        outputBinding:
          glob: |
            ${
              var parts = inputs.out_file.split("/");
              parts.pop();
              return parts.length > 0 ? parts.join("/") : ".";
            }

  - id: fake_items_writer
    class: CommandLineTool
    label: Fake Items Writer
    doc: |
      Takes a list of fake items from the command line. Each item has a relative
      file_path (which may include sub-directories) and a string content.
      For every item the tool creates the file (making parent directories as
      needed), writes the content into it and echoes the created content.
    hints:
      DockerRequirement:
        dockerPull: debian:stretch-slim
    requirements:
      InlineJavascriptRequirement: {}
    baseCommand: [bash, -c]
    arguments:
      - position: 0
        valueFrom: |
          ${
            var script = "set -eu\n";
            var dir = inputs.output_dir;
            var items = inputs.fake_items;
            for (var i = 0; i < items.length; i++) {
              var p = dir + "/" + items[i].file_path;
              var c = items[i].content;
              script += "mkdir -p \"$(dirname \"" + p + "\")\"\n";
              script += "cat > \"" + p + "\" <<'CWL_ITEM_EOF'\n";
              script += c + "\n";
              script += "CWL_ITEM_EOF\n";
              script += "echo \"----- " + p + " -----\"\n";
              script += "cat \"" + p + "\"\n";
            }
            return script;
          }
    inputs:
      output_dir:
        type: string
        label: Output directory name
        doc: Precise name of the directory the fake items are written into.
        default: records
      fake_items:
        type:
          type: array
          items:
            type: record
            name: fake_item
            fields:
              file_path:
                type: string
                doc: Relative output path, may contain sub-directories.
              content:
                type: string
                doc: String content written into the file.
        label: List of fake items
        doc: List of (file_path, content) records to create.
    outputs:
      records:
        type: Directory
        label: Output tree
        doc: Directory tree containing all files created from the fake items.
        outputBinding:
          glob: $(inputs.output_dir)

  - id: main
    class: Workflow
    label: STAC Echo and Fake Items Workflow
    doc: |
      Combines the STAC echo tool and the fake items writer.
      Writes a stac.json from a stringified STAC item and generates a tree of
      fake output files, exposing both as workflow outputs. Useful to produce
      fake outputs to test antflow-publish with cwltool.
    inputs:
      stac_json:
        type: string
        label: STAC JSON string
        doc: The stringified STAC item to echo and write to file.
      out_file:
        type: string
        label: STAC output file name
        default: product-a/stac.json
      fake_items:
        type:
          type: array
          items:
            type: record
            name: fake_item
            fields:
              file_path:
                type: string
              content:
                type: string
        label: List of fake items
        doc: List of (file_path, content) records to create.
      output_dir:
        type: string
        label: Output directory name
        doc: Precise name of the directory the fake items are written into.
        default: product-b/outputs
    steps:
      echo_stac:
        run: "#stac_echo"
        label: STAC JSON to file
        in:
          stac_json: stac_json
          out_file: out_file
        out: [stac]
      write_items:
        run: "#fake_items_writer"
        label: Fake items to files
        in:
          output_dir: output_dir
          fake_items: fake_items
        out: [records]
    outputs:
      stac:
        type: Directory
        label: STAC product directory
        outputSource: echo_stac/stac
      records:
        type: Directory
        label: Fake items output tree
        outputSource: write_items/records
