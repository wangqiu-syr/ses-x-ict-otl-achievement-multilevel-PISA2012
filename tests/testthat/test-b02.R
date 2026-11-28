# R/b_02 without Mplus: population values, input files, the output parser and the MDE rule.
source(root_path("R", "b_02_power_mplus.R"))

sizes <- data.frame(size = c(14L, 30L, 40L), schools = c(2L, 5L, 3L))

test_that("population values give positive variances in every cell", {
  for (icc in B02$icc) for (sl in B02$slope) for (sd in B02$sd_slope) for (g in B02$g11) {
    p <- b02_population(icc, sl, sd, g)
    expect_gt(p$sigma2, 0); expect_gt(p$tau00, 0)
  }
  for (d in B02$delta) for (sd in B02$sd_slope) expect_gt(b02_population(B02$h2_icc, B02$h2_slope, sd, d, otl = FALSE)$sigma2, 0)
  p <- b02_population(0.24, 0.20, 0.05, 0.04)                       # total variance 1 by construction
  expl_w <- (0.20^2 + 0.05^2 + 0.04^2) * p$v_sw + B02$b_otl^2 * p$v_ow + 2 * 0.20 * B02$b_otl * p$c_so
  expect_equal(p$sigma2 + expl_w + p$tau00 + B02$b_sesb^2 * p$v_sb + p$b_ctl^2, 1, tolerance = 1e-12)
})

test_that("inputs: one per cell, the sample's cluster sizes, lines within Mplus's limit", {
  dir <- tempfile("b02_")
  cells <- b02_write_inputs(sizes, nreps = 10, dir = dir)
  expect_equal(nrow(cells), length(B02$icc) * length(B02$slope) * length(B02$sd_slope) * length(B02$g11) +
                            length(B02$delta) * length(B02$sd_slope))
  f <- list.files(dir, "\\.inp$", full.names = TRUE)
  expect_length(f, nrow(cells))
  L <- unlist(lapply(f, readLines))
  expect_true(all(nchar(L) <= 90))
  b2 <- readLines(file.path(dir, "b2_icc24_b20_sd05_g04.inp"))
  expect_true(any(grepl("NOBSERVATIONS = 298;", b2, fixed = TRUE)))   # 2*14 + 5*30 + 3*40
  expect_true(any(grepl("CSIZES = 2 (14) 5 (30) 3 (40);", b2, fixed = TRUE)))
  expect_true(any(grepl("s ON ict@0.0400", b2, fixed = TRUE)))
  expect_true(any(grepl("PATMISS = otlw", b2, fixed = TRUE)))
  h2 <- readLines(file.path(dir, "h2_sd05_d04.inp"))
  expect_true(any(grepl("delta = gd - gp", h2, fixed = TRUE)))
  w <- grep("%WITHIN%|%BETWEEN%|MODEL POPULATION|^ANALYSIS", h2)
  expect_true(all(diff(w) > 0))
  expect_lt(grep("[sesw@0]", h2, fixed = TRUE), grep("%BETWEEN%", h2)[1])
  expect_gt(grep("[sesw@0]", h2, fixed = TRUE), grep("%WITHIN%", h2)[1])
})

test_that("the parser reads a Monte Carlo summary line, and the MDE rule interpolates", {
  out <- tempfile(fileext = ".out")
  writeLines(c("Number of replications", "    Requested                     1000", "    Completed                      998", "",
    "MODEL RESULTS", "",
    "                              ESTIMATES              S. E.     M. S. E.  95%  % Sig",
    "                 Population   Average   Std. Dev.   Average             Cover Coeff", "",
    "Within Level", "", " Y          ON",
    "    OTLW                 0.150     0.1501     0.0161     0.0158     0.0003 0.944 1.000", "",
    "Between Level", "", " S          ON",
    "    ICT                  0.040     0.0398     0.0181     0.0176     0.0003 0.941 0.590",
    "    SESB                 0.000    -0.0010     0.0360     0.0352     0.0013 0.947 0.053", "",
    "New/Additional Parameters",
    "    DELTA                0.040     0.0401     0.0250     0.0245     0.0006 0.948 0.360"), out)
  r <- b02_parse(out, "^\\s*S\\s+ON\\s*$", "ICT")
  expect_equal(unname(r[c("population", "average", "sd_est", "se_avg", "pct_sig", "completed", "requested")]), c(0.04, 0.0398, 0.0181, 0.0176, 0.59, 998, 1000))
  expect_equal(unname(b02_parse(out, "^\\s*New/Additional Parameters", "DELTA")["average"]), 0.0401)
  expect_true(all(is.na(b02_parse(tempfile(), "x", "ICT"))))
  expect_equal(b02_power_one_sided(0, 1, 1), 0.05, tolerance = 1e-9)
  expect_equal(unname(b02_mde(c(0, .02, .04, .06), c(.05, .40, .70, .90))), c(.06, .05))
  expect_true(all(is.na(b02_mde(c(0, .02), c(.05, .30)))))
})

test_that("Mplus is found from MPLUS_CMD, the PATH or the usual folders, else a clear error", {
  fake <- tempfile("mplus"); file.create(fake)
  expect_identical(b02_find_mplus(env = fake), fake)
  expect_error(b02_find_mplus(env = file.path(tempdir(), "no-such-mplus")), "MPLUS_CMD is set")
  skip_if(nzchar(Sys.which("mplus")) || nzchar(Sys.which("Mplus")), "Mplus is on the PATH here")
  expect_identical(b02_find_mplus(env = "", candidates = fake), fake)
  expect_error(b02_find_mplus(env = "", candidates = character(0)), "Mplus not found")
})

test_that("a smoke-run output does not count as a finished full run", {
  out <- tempfile(fileext = ".out")
  writeLines(c("Number of replications", "    Requested                       10", "    Completed                       10", "MODEL RESULTS"), out)
  expect_true(b02_has_results(out))
  expect_true(b02_has_results(out, nreps = 10))
  expect_false(b02_has_results(out, nreps = 1000))
  expect_false(b02_has_results(tempfile(), nreps = 10))
})
