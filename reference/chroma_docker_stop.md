# Stop ChromaDB Docker Container

This function stops the running ChromaDB Docker container. It uses the
`processx` package to issue the Docker stop command.

## Usage

``` r
chroma_docker_stop(container_name = "chromadb")
```

## Arguments

- container_name:

  A string specifying the name of the Docker container to stop.

## Value

Invisibly returns `TRUE` if the container was stopped or is not running.
