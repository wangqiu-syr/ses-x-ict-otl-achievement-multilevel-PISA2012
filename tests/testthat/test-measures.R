# b_measures.R reproduces Phase A's construction rules on a small synthetic file.
source(root_path("R", "b_measures.R"))

fake <- function() {
  d <- data.frame(SCHOOLID = rep(c("1", "2"), each = 3), W_FSTUWT = c(1, 2, 1, 1, 1, 2),
                  ST28Q01 = c(1, 6, 3, NA, 2, 5), HISCED = c(2, 6, NA, NA, 4, 5), HOMEPOS = c(-1, 1, 0, 0.5, NA, 1.2),
                  ESCS = c(-1, 1, 0, 0, 0, 1), FAMCONC = c(NA, 0.3, -0.2, 1, NA, 0),
                  EXPUREM = 0, EXAPPLM = 0,
                  SC13Q01 = rep(c(2, 4), each = 3), SC13Q02 = 3, SC13Q03 = 1,
                  SC14Q07 = rep(c(1, 4), each = 3), SC14Q08 = 2, SC14Q09 = rep(c(3, NA), each = 3),
                  W_FSCHWT = rep(c(10, 20), each = 3))
  for (v in paste0("ST7", rep(3:6, each = 2), "Q0", 1:2)) d[[v]] <- c(1, 2, 3, 4, 1, 2)
  d$ST73Q01[1:3] <- NA; d$ST74Q01[1] <- NA; d$ST75Q01[1] <- NA   # student 1 keeps 5 of 8 items
  d
}

test_that("SES needs at least 2 of its 3 parts and is a weighted z-score", {
  m <- b_student_measures(fake())
  expect_true(is.na(m$SES[4]))                       # only HOMEPOS present
  expect_false(anyNA(m$SES[-4]))
  expect_equal(wmean(m$SES, m$W_FSTUWT), 0, tolerance = 1e-12)
  expect_equal(wsd(m$SES, m$W_FSTUWT), 1, tolerance = 1e-12)
})

test_that("OTL is FAMCONC; OTL_PT reverses ST73-76 and needs 6 of 8 items", {
  m <- b_student_measures(fake())
  expect_identical(m$OTL, fake()$FAMCONC)
  expect_true(is.na(m$OTL_PT[1]))                    # 5 of 8 items
  expect_equal(m$OTL_PT[2], 5 - 2)                    # 7 items, all 2 -> 3
  expect_equal(m$OTL_PT[4], 5 - 4)
})

test_that("ICT resources are reversed shortages; ICT use is SC13 as is", {
  ict <- b_ict_items(fake())
  expect_equal(ict$ICTRES_COMP, 5 - fake()$SC14Q07)
  expect_equal(ict$ICTUSE_LESSON, fake()$SC13Q01)
  expect_false("RATCMP15" %in% names(ict))
})
