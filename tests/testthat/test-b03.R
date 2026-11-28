# R/b_03 without Mplus: input files, the MODEL RESULTS parser, PV pooling and the key-parameter map.
source(root_path("R", "b_02_power_mplus.R")); source(root_path("R", "b_measures.R"))
source(root_path("R", "b_03_models_mplus.R"))
nm <- utils::read.csv(root_path("results", "b", "b_01_variables.csv"))$name

test_that("B0, B1 and B2 inputs follow the spec", {
  b2 <- b03_input("b2", "CRE", 1, "res", nm, l2_missing = "PRIV")
  expect_true(all(nchar(b2) <= 90))
  for (x in c("s | Y ON SESW;", "s ON ICTR SESB;", "Y WITH s;", "OTLW ON SESW;", "Y = CRE1 * 10;",
              "SBXI = SESB * ICTR;", "TYPE = TWOLEVEL RANDOM;", "WEIGHT = W1; BWEIGHT = W2;", "CLUSTER = SCHID;"))
    expect_true(any(grepl(x, b2, fixed = TRUE)), info = x)
  expect_true(any(grepl("^  PRIV ON SESB OTLB ICTR TCSH DISC COGA SBXI;$", b2)))      # FIML for PRIV
  usev <- paste(b2[grep("USEVARIABLES", b2):(grep("USEVARIABLES", b2) + 2)], collapse = " ")
  expect_match(usev, "Y SBXI;")                                                       # DEFINE variables last
  b0 <- b03_input("b0", "REA", 3, "use", nm)
  expect_false(any(grepl("WITHIN =", b0))); expect_true(any(grepl("Y = REA3 * 10;", b0, fixed = TRUE)))
  b1 <- b03_input("b1", "MAT", 2, "use", nm, l2_missing = character(0))
  expect_true(any(grepl("Y ON SESB OTLB ICTU PRIV TCSH DISC COGA;", b1, fixed = TRUE)))
  expect_false(any(grepl("PRIV ON", b1)))
  expect_equal(nrow(b03_cells()), 3 * 6 * 2 * 5)
})

test_that("the parser reads levels, headers and parameters, and stops at the next section", {
  out <- tempfile(fileext = ".out")
  writeLines(c("THE MODEL ESTIMATION TERMINATED NORMALLY", "", "MODEL RESULTS", "",
    "                                                    Two-Tailed",
    "                    Estimate       S.E.  Est./S.E.    P-Value", "", "Within Level", "",
    " Y          ON", "    OTLW               0.312      0.040      7.800      0.000", "",
    " Residual Variances", "    Y                 72.104      2.000     36.052      0.000", "",
    "Between Level", "", " S          ON", "    ICTR               0.480      0.160      3.000      0.003",
    "    SESB              -0.050      0.300     -0.167      0.867", "", " Y        WITH", "    S                  0.200      0.100      2.000      0.046", "",
    " Intercepts", "    Y                 50.100      0.500    100.200      0.000", "    S                  2.000      0.150     13.333      0.000", "",
    "QUALITY OF NUMERICAL RESULTS", "    Y                  9.999      9.999      1.000      0.000"), out)
  p <- b03_parse(out)
  expect_equal(nrow(p), 7)
  expect_equal(p$est[p$level == "Between" & p$header == "S ON" & p$param == "ICTR"], 0.48)
  expect_equal(p$se[p$header == "Y WITH"], 0.1)
  expect_equal(p$est[p$level == "Within" & p$header == "Residual Variances"], 72.104)
  expect_true(b03_convergence(out)[["normal"]])
  expect_false(b03_convergence(out)[["se_warning"]])
})

test_that("pooling follows Rubin's rules with Barnard-Rubin df", {
  est <- c(1, 1.2, 0.8, 1.1, 0.9); se <- rep(0.2, 5)
  r <- b03_pool(est, se, dfcom = 100)
  B <- stats::var(est); Tv <- 0.04 + 1.2 * B
  expect_equal(unname(r["est"]), 1); expect_equal(unname(r["se"]), sqrt(Tv))
  lam <- 1.2 * B / Tv; nu_old <- 4 / lam^2; nu_obs <- 101 / 103 * 100 * (1 - lam)
  expect_equal(unname(r["df"]), 1 / (1 / nu_old + 1 / nu_obs))
  expect_equal(unname(b03_pool(rep(1, 5), rep(.2, 5), 100)["df"]), 101 / 103 * 100)   # no between-PV variance
  expect_true(is.na(b03_pool(c(1, NA, NA, NA, NA), rep(.2, 5), 100)["df"]))
})

test_that("key parameters map to the Mplus output", {
  k <- b03_keys("b2", "ICTR")
  expect_equal(k$header[k$quantity == "gamma11_ICTxSESW"], "S ON")
  expect_equal(k$param[k$quantity == "gamma11_ICTxSESW"], "ICTR")
  expect_equal(k$header[k$quantity == "gamma10_SESW"], "Intercepts")
  expect_equal(nrow(b03_keys("b0", "ICTR")), 2)
})

test_that("saddle points fail check E1 and the retry inputs follow E1/E2", {
  out <- tempfile(fileext = ".out")
  writeLines(c("THE MODEL ESTIMATION TERMINATED NORMALLY", "     WARNING: THE MODEL ESTIMATION HAS REACHED A SADDLE POINT OR A POINT WHERE THE", "MODEL RESULTS"), out)
  cv <- b03_convergence(out); expect_true(cv[["saddle"]]); expect_false(b03_ok(cv))
  inp <- b03_input("b2", "SCI", 1, "res", nm, "PRIV")
  r1 <- b03_retry_input(inp, 1); r2 <- b03_retry_input(inp, 2)
  expect_true(any(grepl("MCONVERGENCE = 0.00001", r1))); expect_true(any(grepl("^  Y WITH s;", r1)))
  expect_true(any(grepl("^  Y WITH s@0;", r2))); expect_true(all(nchar(r2) <= 90))
  d <- tempfile("fin_"); dir.create(d)
  file.copy(out, file.path(d, "m.out")); writeLines(c("THE MODEL ESTIMATION TERMINATED NORMALLY", "MODEL RESULTS"), file.path(d, "m_r1.out"))
  f <- b03_final(d, "m"); expect_true(f$ok); expect_equal(f$attempt, 1)
  # A folder with no failed runs: no retry inputs and no Mplus call (it used to try to open NA.inp)
  expect_silent(b03_fix_runs(d, "m", cmd = "no-mplus", cores = 1))
  expect_false(any(grepl("^NA", list.files(d))))
})

test_that("edge cases from the 2026-11-24 audit: stale retries, non-MLR inputs, missing outputs", {
  d <- tempfile("stale_"); dir.create(d)
  ok <- c("THE MODEL ESTIMATION TERMINATED NORMALLY", "MODEL RESULTS")
  # A refit (no .out yet, or B0x_RERUN) removes old retries, which would otherwise win in b03_final
  writeLines(ok, file.path(d, "a_r1.out")); writeLines("x", file.path(d, "a_r1.inp"))
  expect_message(b03_clear_retries(d, "a"), "Removing 2")
  expect_false(file.exists(file.path(d, "a_r1.out")))
  # A run with results is left alone unless rerun = TRUE
  writeLines(c(ok[1], "SADDLE POINT", ok[2]), file.path(d, "b.out")); writeLines(ok, file.path(d, "b_r1.out"))
  b03_clear_retries(d, "b"); expect_true(file.exists(file.path(d, "b_r1.out")))
  b03_clear_retries(d, "b", rerun = TRUE); expect_false(file.exists(file.path(d, "b_r1.out")))
  # Missing output (e.g. an Mplus input error): not ok, attempt 0
  f <- b03_final(d, "none"); expect_false(f$ok); expect_equal(f$attempt, 0)
  expect_error(b03_retry_input(c("TITLE: x;", "  ESTIMATOR = BAYES;"), 1), "ESTIMATOR = MLR")
})
