# R/b_05 without WeMix or Mplus: formulas, the WeMix -> Mplus name map, and the E3 tolerance logic.
source(root_path("R", "b_02_power_mplus.R")); source(root_path("R", "b_measures.R")); source(root_path("R", "b_03_models_mplus.R"))
source(root_path("R", "b_05_wemix_crosscheck.R"))

test_that("formulas and the name map match the Mplus models", {
  f2 <- paste(deparse(b05_formula("b2", "ICTR")), collapse = "")
  for (z in c("SESW:ICTR", "SESW:SESB", "SBXI", "(1 + SESW | SCHID)")) expect_true(grepl(z, f2, fixed = TRUE), info = z)
  expect_false(grepl("SBXI", paste(deparse(b05_formula("b1", "ICTU")), collapse = "")))
  expect_equal(b05_key("SESW:ICTR", "b2", "ICTR"), c("Between", "S ON", "ICTR"))
  expect_equal(b05_key("ICTR:SESW", "b2", "ICTR"), c("Between", "S ON", "ICTR"))
  expect_equal(b05_key("SESW", "b2", "ICTR"), c("Between", "Intercepts", "S"))
  expect_equal(b05_key("SESW", "b1", "ICTR"), c("Within", "Y ON", "SESW"))
  expect_equal(b05_key("PRIV", "b1", "ICTR"), c("Between", "Y ON", "PRIV"))
})

test_that("tolerances are applied per quantity type", {
  d <- tempfile("b4_"); dir.create(d)
  writeLines(c("THE MODEL ESTIMATION TERMINATED NORMALLY", "MODEL RESULTS", "", "Within Level", "", " Residual Variances", "    Y                 43.900      2.100     20.900      0.000", "",
               "Between Level", "", " S          ON", "    ICTR              -0.258      0.207     -1.246      0.213", "",
               " Residual Variances", "    Y                  7.900      1.300      6.077      0.000", "    S                  0.019      0.046      0.413      0.680"),
             file.path(d, "cc_b2_cre_res_pv1.out"))
  w <- data.frame(name = "cc_b2_cre_res_pv1", model = "b2", out = "CRE", ict = "res", k = 1,
                  level = c("Within", "Between", "Between", "Between"), header = c("Residual Variances", "S ON", "Residual Variances", "Residual Variances"),
                  param = c("Y", "ICTR", "Y", "S"), est = c(43.8667, -0.2584, 7.9081, 0.0190), se = c(2.0966, 0.2073, 1.3007, 0.0463), wemix_version = "4.0.4")
  x <- b05_compare(w, dir = d)
  expect_equal(nrow(x), 4)
  expect_true(all(x$pass_est))
  expect_true(x$pass_se[x$header == "S ON"])
  w$est[w$header == "S ON"] <- -0.30                       # off by 0.042 > 0.05 * 0.207
  x2 <- b05_compare(w, dir = d); expect_false(x2$pass_est[x2$header == "S ON"])
})
