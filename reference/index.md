# Package index

## Connection

Functions for managing ChromaDB connections

- [`chroma_docker_run()`](https://cynkra.github.io/rchroma/reference/chroma_docker_run.md)
  : Start ChromaDB Docker Container
- [`chroma_docker_running()`](https://cynkra.github.io/rchroma/reference/chroma_docker_running.md)
  : Check ChromaDB Docker Container Status
- [`chroma_docker_stop()`](https://cynkra.github.io/rchroma/reference/chroma_docker_stop.md)
  : Stop ChromaDB Docker Container
- [`chroma_connect()`](https://cynkra.github.io/rchroma/reference/chroma_connect.md)
  : ChromaDB Client
- [`version()`](https://cynkra.github.io/rchroma/reference/version.md) :
  Get ChromaDB Server Version
- [`pre_flight_checks()`](https://cynkra.github.io/rchroma/reference/pre_flight_checks.md)
  : Get ChromaDB Server Information
- [`heartbeat()`](https://cynkra.github.io/rchroma/reference/heartbeat.md)
  : Check ChromaDB Server Heartbeat
- [`get_auth_identity()`](https://cynkra.github.io/rchroma/reference/get_auth_identity.md)
  : Get Authentication Identity
- [`reset()`](https://cynkra.github.io/rchroma/reference/reset.md) :
  Reset ChromaDB

## Database and Tenants

Functions for managing databases and tenants

- [`create_database()`](https://cynkra.github.io/rchroma/reference/create_database.md)
  : Create a Database
- [`get_database()`](https://cynkra.github.io/rchroma/reference/get_database.md)
  : Get a Database
- [`create_tenant()`](https://cynkra.github.io/rchroma/reference/create_tenant.md)
  : Create a Tenant
- [`get_tenant()`](https://cynkra.github.io/rchroma/reference/get_tenant.md)
  : Get a Tenant

## Collections

Functions for working with collections

- [`create_collection()`](https://cynkra.github.io/rchroma/reference/create_collection.md)
  : Create a Collection in ChromaDB
- [`delete_collection()`](https://cynkra.github.io/rchroma/reference/delete_collection.md)
  : Delete a Collection
- [`get_collection()`](https://cynkra.github.io/rchroma/reference/get_collection.md)
  : Get a Collection
- [`update_collection()`](https://cynkra.github.io/rchroma/reference/update_collection.md)
  : Update a Collection
- [`list_collections()`](https://cynkra.github.io/rchroma/reference/list_collections.md)
  : List Collections in a Database
- [`count_collections()`](https://cynkra.github.io/rchroma/reference/count_collections.md)
  : Count Collections in a Database

## Documents and Queries

Functions for managing documents and performing queries

- [`add_documents()`](https://cynkra.github.io/rchroma/reference/add_documents.md)
  : Add Documents to a Collection
- [`delete_documents()`](https://cynkra.github.io/rchroma/reference/delete_documents.md)
  : Delete Documents from a Collection
- [`update_documents()`](https://cynkra.github.io/rchroma/reference/update_documents.md)
  : Update Documents in a Collection
- [`upsert_documents()`](https://cynkra.github.io/rchroma/reference/upsert_documents.md)
  : Upsert Documents to a Collection
- [`query()`](https://cynkra.github.io/rchroma/reference/query.md) :
  Query Documents in a Collection
