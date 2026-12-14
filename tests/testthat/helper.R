# Live tests need NOT_CRAN=true and a ChromaDB server on localhost:8000. They
# are skipped otherwise, unless RCHROMA_REQUIRE_SERVER=true, which turns a
# missing server into an error (used in CI jobs that start one).
chroma_tests_enabled <- function() {
  if (!identical(Sys.getenv("NOT_CRAN"), "true")) {
    return(FALSE)
  }
  up <- tryCatch(
    {
      chroma_connect()
      TRUE
    },
    error = function(e) FALSE
  )
  if (!up && identical(Sys.getenv("RCHROMA_REQUIRE_SERVER"), "true")) {
    stop("RCHROMA_REQUIRE_SERVER is true but no ChromaDB server is reachable")
  }
  up
}

# Helper function to ensure test environment is clean
cleanup_collections <- function(client) {
  message("Starting cleanup of collections...")

  # Get list of collections
  message("  Getting list of collections...")
  collections <- list_collections(client)
  message(sprintf("  Found %d collections", length(collections)))

  # Delete each collection by name
  for (collection in collections) {
    message(sprintf("  Deleting collection '%s'...", collection$name))
    delete_collection(client, collection$name)
  }

  message("Cleanup complete")
}

# Major version of the ChromaDB server the tests run against
chroma_major <- function() {
  server_major_version(chroma_connect())
}

# ChromaDB >= 1.0 requires embeddings on add. Returns `n` random
# 3-dimensional embeddings there, NULL on older servers.
maybe_embeddings <- function(n) {
  if (chroma_major() >= 1) {
    lapply(seq_len(n), function(i) stats::runif(3))
  } else {
    NULL
  }
}
