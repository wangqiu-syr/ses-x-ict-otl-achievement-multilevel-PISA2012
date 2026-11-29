# Relative links in the READMEs and docs resolve to files (as in the Phase A repository).
test_that("relative links in the READMEs and docs resolve to files", {
  root  <- root_path()
  files <- c(file.path(root, c("README.md", "data/README.md", "R/README.md", "mplus/README.md")),
             list.files(file.path(root, c("docs", "results", "from_code")), pattern = "\\.md$",
                        recursive = TRUE, full.names = TRUE))
  files <- files[!grepl("docs/frozen_plan/", files, fixed = TRUE)]   # byte-identical copies of b78a414; their relative links are historical
  files <- files[!grepl("from_code/cowork_", files, fixed = TRUE)]   # incoming review notes; their draft text links relative to the repository root
  broken <- character(0)
  for (f in files[file.exists(files)]) {
    txt   <- readLines(f, encoding = "UTF-8", warn = FALSE)
    links <- unlist(regmatches(txt, gregexpr("\\]\\(([^)[:space:]]+)\\)", txt)))
    links <- sub("^\\]\\((.*)\\)$", "\\1", links)
    links <- links[!grepl("^(https?:|mailto:|#)", links)]
    miss  <- links[!file.exists(file.path(dirname(f), sub("#.*$", "", links)))]
    if (length(miss)) broken <- c(broken, paste0(basename(f), ": ", miss))
  }
  expect(length(broken) == 0, paste(c("Broken links:", broken), collapse = "\n  "))
})

test_that("the OSF paste file can be regenerated and holds no Markdown", {
  source(root_path("R", "b_prereg_paste.R"))
  out <- tempfile(fileext = ".txt")
  b_prereg_paste(root_path("docs", "prereg_osf.md"), out)
  txt <- readLines(out, encoding = "UTF-8")
  expect_false(any(grepl("`|\\*\\*|^\\|", txt)))
  expect_true(any(grepl("^--- Hypotheses ---$", txt)))
})
