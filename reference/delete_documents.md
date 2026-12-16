# Delete Documents from a Collection

Delete Documents from a Collection

## Usage

``` r
delete_documents(
  client,
  collection_name,
  ids = NULL,
  where = NULL,
  tenant = "default_tenant",
  database = "default_database"
)
```

## Arguments

- client:

  A ChromaDB client object

- collection_name:

  Name of the collection

- ids:

  Vector of document IDs to delete

- where:

  Optional filtering conditions

- tenant:

  The tenant name (default: "default")

- database:

  The database name (default: "default")

## Value

NULL invisibly on success
