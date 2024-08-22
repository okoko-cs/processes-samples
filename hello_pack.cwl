{
    "$graph": [
        {
            "class": "CommandLineTool",
            "id": "#hello_command.cwl",
            "baseCommand": "echo",
            "requirements": [
                {
                    "dockerPull": "debian:stretch-slim",
                    "class": "DockerRequirement"
                }
            ],
            "inputs": [
                {
                    "type": "string",
                    "default": "Hello",
                    "inputBinding": {
                        "position": 1
                    },
                    "id": "#hello_command.cwl/hello-cl/message"
                },
                {
                    "type": "string",
                    "default": "John Doe",
                    "inputBinding": {
                        "position": 2
                    },
                    "id": "#hello_command.cwl/hello-cl/name"
                }
            ],
            "stdout": "output.txt",
            "arguments": [],
            "https://schema.org/softwareVersion": "1.0.0",
            "outputs": [
                {
                    "type": "File",
                    "outputBinding": {
                        "glob": "output.txt"
                    },
                    "id": "#hello_command.cwl/hello-cl/echo"
                }
            ]
        },
        {
            "class": "Workflow",
            "label": "This is a basic echo process",
            "doc": "An example process that takes a name as input, and echoes\nit back as output. Intended to demonstrate a simple \nprocess with a single literal input.\n",
            "inputs": [
                {
                    "type": "string",
                    "id": "#main/message"
                },
                {
                    "type": "string",
                    "id": "#main/name"
                }
            ],
            "outputs": [
                {
                    "type": "File",
                    "outputSource": "#main/node_hello/echo",
                    "id": "#main/echo"
                }
            ],
            "steps": [
                {
                    "in": [
                        {
                            "source": "#main/message",
                            "id": "#main/node_hello/message"
                        },
                        {
                            "source": "#main/name",
                            "id": "#main/node_hello/name"
                        }
                    ],
                    "run": "#hello_command.cwl",
                    "out": [
                        "#main/node_hello/echo"
                    ],
                    "id": "#main/node_hello"
                }
            ],
            "id": "#main",
            "https://schema.org/softwareVersion": "0.1.0",
            "https://schema.org/keywords": "hello world, example, echo"
        }
    ],
    "cwlVersion": "v1.0",
    "$schemas": [
        "https://schema.org/version/latest/schemaorg-current-https.rdf",
        "http://schema.org/version/9.0/schemaorg-current-http.rdf"
    ],
    "$namespaces": {
        "s": "https://schema.org/"
    }
}
