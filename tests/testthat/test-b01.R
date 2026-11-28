# R/b_01 on a small synthetic .sav: inclusion rules, weights, centring, file formats, check D7.
source(root_path("R", "b_measures.R"))
source(root_path("R", "b_01_prepare_pisa2012.R"))

fake_sav <- function(path, drop = character(0)) {
  set.seed(1)
  J <- 12; nj <- 20; n <- J * nj; s <- rep(seq_len(J), each = nj); i <- seq_len(n)
  by_s <- function(x) x[s]
  miss <- i %% 3 == 0                                     # rotated questionnaire: about 1/3 missing
  d <- data.frame(
    SCHOOLID = sprintf("%07d", s), W_FSTUWT = runif(n, 50, 150), W_FSCHWT = by_s(runif(J, 5, 20)),
    ST28Q01 = sample(1:6, n, TRUE), HISCED = sample(0:6, n, TRUE), HOMEPOS = rnorm(n), ESCS = rnorm(n),
    FAMCONC = ifelse(miss, NA, rnorm(n)), EXPUREM = ifelse(miss, NA, rnorm(n)), EXAPPLM = ifelse(miss, NA, rnorm(n)),
    SC13Q01 = by_s(sample(1:5, J, TRUE)), SC13Q02 = by_s(sample(1:5, J, TRUE)), SC13Q03 = by_s(sample(1:5, J, TRUE)),
    SC14Q07 = by_s(sample(1:4, J, TRUE)), SC14Q08 = by_s(sample(1:4, J, TRUE)), SC14Q09 = by_s(sample(1:4, J, TRUE)),
    RATCMP15 = by_s(runif(J, 0.2, 1.5)), TCSHORT = by_s(rnorm(J)), SCHSIZE = by_s(sample(300:2000, J)),
    STRATIO = by_s(runif(J, 10, 25)), DISCLIMA = ifelse(miss, NA, rnorm(n)), COGACT = ifelse(miss, NA, rnorm(n)),
    STUDREL = ifelse(miss, NA, rnorm(n)), FORMID = ifelse(i %% 2 == 0, 31, NA))
  for (v in paste0("ST7", rep(3:6, each = 2), "Q0", 1:2)) d[[v]] <- ifelse(miss, NA, sample(1:4, n, TRUE))
  for (dom in c("MATH", "READ", "CREA", "SCIE", "CMAT", "CPRO")) for (k in 1:5) d[[paste0("PV", k, dom)]] <- rnorm(n, 500, 100)
  d$SC13Q01[s == 11] <- NA                                 # school 11: no ICT use  -> not in the use files
  d$RATCMP15[s == 12] <- NA                                # school 12: no RATCMP15 -> not in the res files (Phase A rule)
  d$SCHLTYPE <- haven::labelled(ifelse(s == 10, NA, by_s(c(3, 3, 1, 3, 2, 3, 3, 3, 3, 3, 3, 3))),
                                labels = c("Private Independent" = 1, "Private Government-dependent" = 2, "Public" = 3))
  d$SC03Q01 <- haven::labelled(by_s(c(1:5, 1:5, 4, 5)), labels = c("A village" = 1, "A small town" = 2, "A town" = 3,
                                                                    "A city" = 4, "A large city" = 5))
  d$SES_PART_NA <- NULL; d$TCSHORT[s == 9] <- NA           # school 9: no TCSHORT -> dropped from cc only
  d <- d[, setdiff(names(d), drop)]
  haven::write_sav(d, path)
  path
}

run_fake <- function(drop = character(0)) {
  tmp <- tempfile("b01_"); dir.create(tmp)
  sav <- fake_sav(file.path(tmp, "fake.sav"), drop)
  out <- b01_main(sav, derived = file.path(tmp, "derived"), results = file.path(tmp, "results"), expect_sha = "not-this-file")
  c(out, tmp = tmp)
}

test_that("helpers scale weights and z-score as the spec says", {
  sch <- c(1, 1, 1, 2, 2); w1 <- c(1, 2, 3, 4, 4)
  expect_equal(as.vector(tapply(scale_w1(w1, sch), sch, sum)), c(3, 2))
  w2 <- c(10, 10, 10, 30, 30)
  expect_equal(sum(scale_w2(w2, sch)[!duplicated(sch)]), 2)
  z <- zsch(c(1, 2, 3, 4), c(1, 1, 2, 2))
  expect_equal(wmean(z, c(1, 1, 2, 2)), 0, tolerance = 1e-12)
  expect_true(all(nchar(b01_variables()$name) <= 8))
  expect_identical(utils::tail(b01_variables()$name, 3), c("IRC1", "IRC2", "IRC3"))   # appended for S3: old columns keep positions
  expect_true(all(nchar(mplus_names(b01_variables()$name)) <= 90))
})

test_that("b_01 builds the analysis files with the Phase A inclusion rule", {
  out <- run_fake(); smp <- out$samples
  get <- function(f) smp[smp$file == f, ]
  expect_equal(get("b_res_fiml")$schools, 11)   # school 12 lacks RATCMP15
  expect_equal(get("b_use_fiml")$schools, 11)   # school 11 lacks SC13Q01
  expect_equal(get("b_res_cc")$schools, 9)      # schools 9 (TCSHORT) and 10 (SCHLTYPE) lack a control
  chk <- out$checks
  expect_true(chk$pass[chk$check == "D7_variables_present"])
  expect_false(chk$pass[chk$check == "D0_sha256"])
  expect_equal(chk$value[chk$check == "D6_schools_resources_without_ratcmp15_rule"], "12")
  expect_equal(chk$value[chk$check == "D6_private_coding_rule"], "value labels")
  expect_true(all(c(paste0("D", c(0:5, 7)), "D6") %in% sub("_.*", "", chk$check)))

  a <- utils::read.csv(file.path(out$tmp, "derived", "b_res_fiml.csv"))
  expect_identical(names(a), b01_variables()$name)
  expect_equal(as.vector(tapply(a$W1, a$SCHID, sum)), as.vector(table(a$SCHID)), tolerance = 1e-9)
  expect_equal(sum(a$W2[!duplicated(a$SCHID)]), length(unique(a$SCHID)), tolerance = 1e-9)
  expect_equal(as.vector(tapply(a$SESW * a$W1, a$SCHID, sum)), rep(0, 11), tolerance = 1e-9)  # fiml: all students with SES
  s1 <- a[!duplicated(a$SCHID), ]
  expect_equal(wmean(s1$ICTR, s1$W2), 0, tolerance = 1e-9)
  expect_equal(wmean(s1$SESB, s1$W2), 0, tolerance = 1e-9)
  expect_false(anyNA(a[, c("SCHID", "STID", "W1", "W2", "SESW", "ICTR", paste0("CRE", 1:5))]))

  dat <- utils::read.table(file.path(out$tmp, "derived", "mplus", "b_res_fiml.dat"))
  expect_equal(dim(dat), dim(a))
  expect_true(all(is.numeric(as.matrix(dat))))
  nm <- readLines(file.path(out$tmp, "derived", "mplus", "b_res_fiml_names.inp"))
  expect_true(all(nchar(nm) <= 90))
  expect_true(file.exists(file.path(out$tmp, "results", "b_01_data.md")))
})

test_that("b_01 stops with the names of missing variables (check D7)", {
  tmp <- tempfile("b01_"); dir.create(tmp)
  sav <- fake_sav(file.path(tmp, "fake.sav"), drop = c("COGACT", "STRATIO"))
  expect_error(b01_main(sav, file.path(tmp, "d"), file.path(tmp, "r")), "COGACT, STRATIO")
  chk <- utils::read.csv(file.path(tmp, "r", "b_01_checks.csv"))
  expect_false(chk$pass[chk$check == "D7_variables_present"])
})
