# Delete a Collection

Delete a Collection

## Usage

``` r
delete_collection(
  client,
  name,
  tenant = "default_tenant",
  database = "default_database"
)
```

## Arguments

- client:

  A ChromaDB client object

- name:

  The name of the collection

- tenant:

  The tenant name (default: "default")

- database:

  The database name (default: "default")

## Value

Invisible NULL on success
