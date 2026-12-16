# rchroma 0.3.0

* Support ChromaDB 1.x. `chroma_docker_run()` now starts version 1.5.9 by default
  and mounts the data volume at `/data`, the path used by 1.x images. Older
  servers (tested with 0.6.3) keep working.
* `create_collection(configuration = list(hnsw_space = ...))` sends the
  configuration format of the server version it talks to.
* Optional fields that are `NULL` are no longer sent as `null`, which ChromaDB
  1.x rejects.
* Length-one `ids`, `documents`, `uris` and a single numeric embedding are sent
  as JSON arrays. Before, adding or updating a single document failed.
* `upsert_documents()` used an outdated endpoint and always failed. It now gains
  `tenant` and `database` arguments like the other document functions.
* `add_documents()` returns `TRUE` on 1.x servers too, and explains that
  embeddings are required when they are missing.
* The live tests run in CI against ChromaDB 1.5.9, the latest release and 0.6.3.

# rchroma 0.2.0

* added docker convenience functions

# rchroma 0.1.0

* Initial CRAN submission.
