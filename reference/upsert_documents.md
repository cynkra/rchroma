# Upsert Documents to a Collection

Upsert Documents to a Collection

## Usage

``` r
upsert_documents(
  client,
  collection_name,
  documents,
  metadatas = NULL,
  ids = NULL,
  embeddings = NULL,
  uris = NULL,
  tenant = "default_tenant",
  database = "default_database"
)
```

## Arguments

- client:

  A ChromaDB client object

- collection_name:

  Name of the collection

- documents:

  List of documents to upsert

- metadatas:

  List of metadata for each document

- ids:

  Vector of unique IDs for the documents

- embeddings:

  Optional pre-computed embeddings

- uris:

  Optional vector of URIs associated with the documents

- tenant:

  The tenant name (default: "default")

- database:

  The database name (default: "default")

## Value

Response from the API
