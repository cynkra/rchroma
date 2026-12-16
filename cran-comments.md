## Update from 0.2.0 to 0.3.0

This release adds support for ChromaDB 1.x, the current server version, and
fixes bugs that also affected older servers:

* request bodies no longer contain `null` fields, which ChromaDB 1.x rejects
* single documents and embeddings are sent as JSON arrays; adding or updating
  a single document failed before
* `upsert_documents()` uses the current API endpoint
* `chroma_docker_run()` starts ChromaDB 1.5.9 by default

## Test environments

* local macOS (aarch64), R 4.5.3
* GitHub Actions macOS (aarch64), R 4.6.2
* GitHub Actions Windows, R 4.6.2
* GitHub Actions Ubuntu 26.04, R-devel (2026-12-15 r91103), R 4.6.2 and R 4.5.3

## R CMD check results

0 errors | 0 warnings | 0 notes

Most tests need a running ChromaDB server. They are skipped on CRAN and run
in our CI against ChromaDB 1.5.9 and 0.6.3 server containers.

## Reverse dependencies

There are no reverse dependencies.
