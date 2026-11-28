# Run the test suite from the project root:
#   Rscript tests/testthat.R
# Tests that need the PISA file skip (rather than fail) until it exists.
library(testthat)
test_dir(file.path("tests", "testthat"), stop_on_failure = TRUE)
