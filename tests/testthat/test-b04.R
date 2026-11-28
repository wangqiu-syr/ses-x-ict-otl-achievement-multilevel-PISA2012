# R/b_04 without Mplus: every input is well formed and each set has its defining statements.
source(root_path("R", "b_02_power_mplus.R")); source(root_path("R", "b_measures.R")); source(root_path("R", "b_03_models_mplus.R"))
source(root_path("R", "b_04_models_more.R"))
nm <- utils::read.csv(root_path("results", "b", "b_01_variables.csv"))$name

test_that("all b_04 inputs are well formed", {
  cells <- b04_cells()
  expect_equal(length(cells), 5 * (1 + 12 + 14 + 8) + 1)
  expect_equal(anyDuplicated(vapply(cells, `[[`, "", "name")), 0)
  for (x in cells) {
    L <- b04_input(x, nm, c("PRIV", "LSIZE", "STRAT"))
    expect_true(all(nchar(L) <= 90), info = x$name)
    u <- paste(L[grep("USEVARIABLES", L):(grep("USEVARIABLES", L) + 3)], collapse = " ")
    u <- sub(";.*", "", u)
    newv <- c(if (isTRUE(x$joint)) c("YD", "YP") else "Y", if (isTRUE(x$bridge) && x$model == "b2") "SBXI", if (isTRUE(x$print_cov)) "PR")
    expect_true(endsWith(trimws(u), paste(newv, collapse = " ")), info = x$name)
  }
})

test_that("each set has its defining statements", {
  cells <- b04_cells(); get <- function(n) b04_input(Filter(function(x) x$name == n, cells)[[1]], nm, "PRIV")
  j <- get("b2j_cre_rea_res_pv1")
  for (z in c("SLD ON ICTR (gd);", "SLP ON ICTR (gp);", "NEW(delta);", "delta = gd - gp;", "YD = CRE1 * 10;", "YP = REA1 * 10;"))
    expect_true(any(grepl(z, j, fixed = TRUE)), info = z)
  s3 <- get("s3_cre_res_pv1")   # S3 option 1, latent bridge (C)
  for (z in c("ICTF BY IRC1* IRC2 IRC3 (l1-l3);", "ICTF@1;", "IRC1 IRC2 IRC3 (t1-t3);", "s ON ICTF SESB;", "OTLW ON SESW (aw);",
              "OTLB ON SESB (ab);", "ind_b = ab * bb;", "NEW(ind_w ind_b omega);", "WEIGHT = W1; BWEIGHT = W2;",
              "SXE | ICTF XWITH SESB;", "ALGORITHM = INTEGRATION;", "Y ON SESB ICTF PRIV TCSH DISC COGA SXE;"))
    expect_true(any(grepl(z, s3, fixed = TRUE)), info = z)
  expect_true(any(grepl("^  BETWEEN = SESB OTLB PRIV TCSH DISC COGA IRC1 IRC2 IRC3;$", s3)))
  expect_false(any(grepl("SBXI|ICTR|SESR", s3[-grep("NAMES ARE", s3):-(grep("MISSING", s3) - 1)])))
  expect_true(any(grepl("PRIV ON SESB OTLB ICTF TCSH DISC COGA;", s3, fixed = TRUE)))   # no SXE in the FIML regression
  s3r <- get("s3r_cre_res_pv1")  # S3-ref: same model with the observed composite
  for (z in c("s ON ICTR SESB;", "OTLB ON SESB (ab);", "NEW(ind_w ind_b);", "SBXI = SESB * ICTR;")) expect_true(any(grepl(z, s3r, fixed = TRUE)), info = z)
  expect_false(any(grepl("INTEGRATION", s3r))); expect_false(any(grepl("XWITH|ICTF|IRC1", s3r[-grep("NAMES ARE", s3r):-(grep("MISSING", s3r) - 1)])))
  q <- b04_quantities(Filter(function(x) x$name == "s3_cre_res_pv1", cells)[[1]])
  expect_equal(q[q[, 1] == "gamma11_ICTxSES", 4], "ICTF"); expect_true(all(c("omega", "gamma04_bridge") %in% q[, 1]))
  expect_true(any(grepl("BWEIGHT = W2; BWTSCALE = UNSCALED;", get("s8_cre_res_pv1"), fixed = TRUE)))
  expect_false(any(grepl("WEIGHT", get("s9_cre_res_pv1")[-(1:2)])))
  expect_true(any(grepl("CENTER PR (GROUPMEAN);", get("s10_cre_res_pv1"), fixed = TRUE)))
  expect_true(any(grepl("s ON SESB PRIV TCSH DISC COGA;|s ON ICTR SESB PRIV TCSH DISC COGA;", get("s11_cre_res_pv1"))))
  expect_true(any(grepl("b_res_cba.dat", get("s7_cre_res_pv1"), fixed = TRUE)))
  e4 <- b04_input(Filter(function(x) x$name == "e4_b1_cre_res_pv1", cells)[[1]], nm, "PRIV")
  expect_true(any(grepl("WTSCALE = CLUSTER; BWTSCALE = SAMPLE;", e4, fixed = TRUE)))
  s1 <- get("s1_mat_use_pv2")
  expect_true(any(grepl("s | Y ON ESCW;", s1, fixed = TRUE))); expect_true(any(grepl("SBXI = ESCB * ICTU;", s1, fixed = TRUE)))
  s12 <- b04_input(Filter(function(x) x$name == "s12_cre_res_pv1", cells)[[1]], nm, c("PRIV", "LSIZE", "STRAT"))
  expect_true(any(grepl("PRIV WITH LSIZE STRAT;", s12, fixed = TRUE)))
})
