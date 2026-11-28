# Locate the project root whether tests run from the root or from tests/testthat.
root_path <- function(...) {
  dir <- normalizePath(getwd(), mustWork = TRUE)
  repeat {
    if (file.exists(file.path(dir, "README.md")) && dir.exists(file.path(dir, "results", "b"))) return(file.path(dir, ...))
    parent <- dirname(dir)
    if (identical(parent, dir)) stop("Project root not found from ", getwd())
    dir <- parent
  }
}
