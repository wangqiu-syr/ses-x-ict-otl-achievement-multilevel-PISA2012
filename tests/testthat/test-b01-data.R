# After the authors run R/b_01 on the real file, every hard data check must pass (spec section 9).
test_that("R/b_01 hard data checks pass on the PISA file", {
  f <- root_path("results", "b", "b_01_checks.csv")
  skip_if_not(file.exists(f), "results/b/b_01_checks.csv not yet produced (run R/b_01 on the laptop)")
  chk <- utils::read.csv(f, stringsAsFactors = FALSE)
  hard <- chk[chk$type == "hard", ]
  expect_true(all(c("D0_sha256", "D1_n_students", "D1_n_schools", "D4_schools_ict_resources", "D7_variables_present") %in% hard$check))
  expect(all(as.logical(hard$pass)), paste("Failed:", paste(hard$check[!as.logical(hard$pass)], collapse = ", ")))
})

test_that("S3 indicators IRC1-IRC3 average to the ICT resources composite", {
  f <- root_path("data", "derived", "b_school.csv")
  skip_if_not(file.exists(f), "data/derived not built (run R/b_01 with the .sav)")
  s <- utils::read.csv(f); s <- s[s$in_res, ]
  skip_if_not(all(c("IRC1", "IRC2", "IRC3") %in% names(s)), "b_school.csv predates the S3 items")
  expect_equal(unname(rowMeans(s[, c("IRC1", "IRC2", "IRC3")])), s$ICTR_raw, tolerance = 1e-12)
  expect_true(all(unlist(s[, c("IRC1", "IRC2", "IRC3")]) %in% 1:4))
})
