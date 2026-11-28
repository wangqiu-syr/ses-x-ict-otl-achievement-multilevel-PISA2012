# R/b_06 (Report 3) from the committed result files: placeholders while S3 is pending, numbers once it ran.
local({ old <- setwd(root_path()); on.exit(setwd(old)); sys.source(file.path("R", "b_06_report3.R"), envir = globalenv()) })

b06_tmp <- function() {
  d <- tempfile("b06_"); dir.create(d)
  for (f in c("b03_pooled.csv", "b04_pooled.csv", "b04_estimates.csv", "b03_convergence.csv", "b04_convergence.csv",
              "b05_crosscheck.csv", "b_01_samples.csv", "deviations.md", "b03_summary.md"))
    file.copy(root_path("results", "b", f), file.path(d, f))
  d
}

test_that("Report 3 builds with S3 pending and states H1 against the MDE", {
  d <- b06_tmp(); old <- setwd(root_path()); on.exit(setwd(old))
  c4 <- utils::read.csv(file.path(d, "b04_convergence.csv"))   # simulate S3 not yet run
  utils::write.csv(c4[!grepl("^s3r?_", c4$name), ], file.path(d, "b04_convergence.csv"), row.names = FALSE)
  r <- suppressMessages(b06_main(dir = d, fig = file.path(d, "figures")))
  txt <- readLines(file.path(d, "summary.md"), encoding = "UTF-8")
  expect_false(r$s3_done)
  expect_true(any(grepl("S3 pending: laptop run", txt, fixed = TRUE)))
  expect_true(any(grepl("H1 is not supported", txt, fixed = TRUE)))
  expect_true(any(grepl("not preregistered", txt, fixed = TRUE)))
  expect_false(any(grepl("is preregistered|was preregistered", txt)))
  expect_true(all(file.exists(file.path(d, "figures", c("fig1_gamma11_h3.png", "fig2_sensitivity.png", "fig3_gamma04.png")))))
  expect_equal(nrow(r$h3), 12); expect_true(all(r$h3$q_bh >= r$h3$p_two - 1e-12))
})

test_that("Report 3 fills S3 once its runs pass E1", {
  d <- b06_tmp(); old <- setwd(root_path()); on.exit(setwd(old))
  c4 <- utils::read.csv(file.path(d, "b04_convergence.csv")); c4$ok_final[grepl("^s3_", c4$name)] <- TRUE
  add <- c4[grepl("^s3_", c4$name), ]; add$name <- sub("^s3_", "s3r_", add$name)
  utils::write.csv(rbind(c4, add), file.path(d, "b04_convergence.csv"), row.names = FALSE)
  p4 <- utils::read.csv(file.path(d, "b04_pooled.csv"))
  new <- p4[p4$group == "s3_cre_res" & p4$quantity == "gamma11_ICTxSES", ]; new$est <- -0.61; new$se <- 1.8; new$df <- 100; new$m <- 5
  new2 <- new; new2$group <- "s3r_cre_res"; new2$set <- "s3r"; new2$est <- -0.40
  p4 <- rbind(p4[!(p4$group == "s3_cre_res" & p4$quantity == "gamma11_ICTxSES"), ], new, new2)
  utils::write.csv(p4, file.path(d, "b04_pooled.csv"), row.names = FALSE)
  r <- suppressMessages(b06_main(dir = d, fig = file.path(d, "figures")))
  txt <- readLines(file.path(d, "summary.md"), encoding = "UTF-8")
  expect_true(r$s3_done)
  expect_false(any(grepl("S3 pending", txt, fixed = TRUE)))
  expect_true(any(grepl("^\\| S3 latent ICT factor \\(option C\\) \\| -0.61 \\|", txt)))
  expect_true(any(grepl("S3 vs S3-ref", txt, fixed = TRUE)))
})
