#' Add Documents to a Collection
#'
#' @param client A ChromaDB client object
#' @param collection_name Name of the collection
#' @param documents List of documents to add
#' @param ids Vector of unique IDs for the documents (required)
#' @param metadatas List of metadata for each document (optional)
#' @param embeddings Optional pre-computed embeddings
#' @param uris Optional vector of URIs associated with the documents
#' @param tenant The tenant name (default: "default")
#' @param database The database name (default: "default")
#'
#' @return TRUE on success
#' @export
add_documents <- function(
  client,
  collection_name,
  documents,
  ids,
  metadatas = NULL,
  embeddings = NULL,
  uris = NULL,
  tenant = "default_tenant",
  database = "default_database"
) {
  # First get the collection to get its ID
  collection <- get_collection(
    client,
    collection_name,
    tenant = tenant,
    database = database
  )

  endpoint <- paste0(
    "/tenants/",
    tenant,
    "/databases/",
    database,
    "/collections/",
    collection$id,
    "/add"
  )

  body <- list(
    documents = as_json_array(documents),
    ids = as_json_array(ids),
    metadatas = as_metadatas(metadatas),
    embeddings = as_embeddings(embeddings),
    uris = as_json_array(uris)
  )

  # ChromaDB < 1.0 returns `true`, ChromaDB >= 1.0 an empty object
  make_request(client$req, endpoint, body = body, method = "POST")
  TRUE
}

#' Update Documents in a Collection
#'
#' @param client A ChromaDB client object
#' @param collection_name Name of the collection
#' @param ids Vector of document IDs to update
#' @param documents List of new document contents
#' @param metadatas List of new metadata
#' @param embeddings Optional new pre-computed embeddings
#' @param tenant The tenant name (default: "default")
#' @param database The database name (default: "default")
#'
#' @return NULL invisibly on success
#' @export
update_documents <- function(
  client,
  collection_name,
  ids,
  documents = NULL,
  metadatas = NULL,
  embeddings = NULL,
  tenant = "default_tenant",
  database = "default_database"
) {
  # First get the collection to get its ID
  collection <- get_collection(
    client,
    collection_name,
    tenant = tenant,
    database = database
  )

  endpoint <- paste0(
    "/tenants/",
    tenant,
    "/databases/",
    database,
    "/collections/",
    collection$id,
    "/update"
  )

  body <- list(
    ids = as_json_array(ids),
    documents = as_json_array(documents),
    metadatas = as_metadatas(metadatas),
    embeddings = as_embeddings(embeddings)
  )
  resp <- make_request(client$req, endpoint, body = body, method = "POST")
  invisible(NULL)
}

#' Delete Documents from a Collection
#'
#' @param client A ChromaDB client object
#' @param collection_name Name of the collection
#' @param ids Vector of document IDs to delete
#' @param where Optional filtering conditions
#' @param tenant The tenant name (default: "default")
#' @param database The database name (default: "default")
#'
#' @return NULL invisibly on success
#' @export
delete_documents <- function(
  client,
  collection_name,
  ids = NULL,
  where = NULL,
  tenant = "default_tenant",
  database = "default_database"
) {
  # First get the collection to get its ID
  collection <- get_collection(
    client,
    collection_name,
    tenant = tenant,
    database = database
  )

  endpoint <- paste0(
    "/tenants/",
    tenant,
    "/databases/",
    database,
    "/collections/",
    collection$id,
    "/delete"
  )
  body <- list()
  if (!is.null(ids)) {
    if (is.character(ids)) {
      ids <- as.list(ids)
    }
    body$ids <- ids
  }
  if (!is.null(where)) body$where <- where
  resp <- make_request(client$req, endpoint, body = body, method = "POST")
  invisible(NULL)
}

#' Upsert Documents to a Collection
#'
#' @param client A ChromaDB client object
#' @param collection_name Name of the collection
#' @param documents List of documents to upsert
#' @param metadatas List of metadata for each document
#' @param ids Vector of unique IDs for the documents
#' @param embeddings Optional pre-computed embeddings
#' @param uris Optional vector of URIs associated with the documents
#' @param tenant The tenant name (default: "default")
#' @param database The database name (default: "default")
#'
#' @return Response from the API
#' @export
upsert_documents <- function(
  client,
  collection_name,
  documents,
  metadatas = NULL,
  ids = NULL,
  embeddings = NULL,
  uris = NULL,
  tenant = "default_tenant",
  database = "default_database"
) {
  collection <- get_collection(
    client,
    collection_name,
    tenant = tenant,
    database = database
  )

  endpoint <- paste0(
    "/tenants/",
    tenant,
    "/databases/",
    database,
    "/collections/",
    collection$id,
    "/upsert"
  )

  if (is.null(ids)) {
    ids <- paste0("id_", seq_along(documents))
  }

  body <- list(
    documents = as_json_array(documents),
    ids = as_json_array(ids),
    metadatas = as_metadatas(metadatas),
    embeddings = as_embeddings(embeddings),
    uris = as_json_array(uris)
  )

  make_request(client$req, endpoint, body = body, method = "POST")
}
