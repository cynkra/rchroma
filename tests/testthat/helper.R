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
