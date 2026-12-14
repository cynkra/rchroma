make_request <- function(
  base,
  endpoint,
  query = list(),
  body = NULL,
  method = "GET"
) {
  req <- httr2::req_url_path_append(base, endpoint)
  req <- httr2::req_url_query(req, !!!query)
  req <- httr2::req_method(req, method)
  if (!is.null(body)) {
    # drop NULL fields: ChromaDB >= 1.0 rejects `null` for optional fields
    body <- body[!vapply(body, is.null, logical(1))]
    req <- httr2::req_body_json(req, body)
  }
  resp <- tryCatch(
    httr2::req_perform(req),
    error = function(e) handle_chroma_error(e)
  )

  httr2::resp_body_json(resp)
}

# Helper function for consistent error handling
handle_chroma_error <- function(e) {
  if (inherits(e, "httr2_error")) {
    err_body <- tryCatch(
      {
        httr2::resp_body_json(e$resp)
      },
      error = function(e2) {
        list(error = "UnknownError", message = httr2::resp_body_string(e$resp))
      }
    )

    if (!is.null(err_body$error) && !is.null(err_body$message)) {
      msg <- paste0(err_body$error, ": ", err_body$message)
      if (grepl("missing field `embeddings`", msg, fixed = TRUE)) {
        msg <- paste0(
          msg,
          "\nChromaDB >= 1.0 does not compute embeddings on the server. ",
          "Pass `embeddings` explicitly."
        )
      }
      stop(msg, call. = FALSE)
    } else if (!is.null(err_body$detail)) {
      if (is.list(err_body$detail) && length(err_body$detail) > 0) {
        # Extract type and message from first detail entry
        detail <- err_body$detail[[1]]
        stop(paste0(detail$type, ": ", detail$msg), call. = FALSE)
      } else {
        stop(err_body$detail, call. = FALSE)
      }
    } else {
      stop(httr2::resp_body_string(e$resp), call. = FALSE)
    }
  } else {
    stop(e$message, call. = FALSE)
  }
}

# ChromaDB expects JSON arrays. Without this, length-one vectors are unboxed
# to scalars by httr2 (auto_unbox = TRUE) and the server rejects them.
as_json_array <- function(x) {
  if (is.null(x) || is.list(x)) {
    return(x)
  }
  as.list(x)
}

# Embeddings must be a list of numeric vectors. A single numeric vector is
# treated as one embedding.
as_embeddings <- function(x) {
  if (is.null(x)) {
    return(x)
  }
  if (is.matrix(x)) {
    x <- lapply(seq_len(nrow(x)), function(i) x[i, ])
  }
  if (is.numeric(x)) {
    x <- list(x)
  }
  lapply(x, function(e) I(as.numeric(e)))
}

server_major_version <- function(client) {
  as.integer(sub("\\..*$", "", version(client)))
}

# A single named list is one metadata record; wrap it so it becomes an array.
as_metadatas <- function(x) {
  if (is.null(x)) {
    return(x)
  }
  if (!is.null(names(x))) {
    x <- list(x)
  }
  x
}
