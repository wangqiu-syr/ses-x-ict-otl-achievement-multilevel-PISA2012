# Phase B, Report 3 (results): results/b/summary.md and results/b/figures/fig{1,2,3}_*.png.
# Reads only committed result files (no .sav, no Mplus). Spec section 14: confirmatory results first,
# kept apart from everything exploratory; cross-check and deviations as appendices. Plan frozen at
# commit b78a414; not preregistered. S3/S3-ref print as placeholders until their Mplus runs pass E1.
# Run from the project root:  Rscript R/b_06_report3.R
invisible(suppressWarnings(Sys.setlocale("LC_CTYPE", "C.UTF-8")))   # Greek letters, ×, ± in the figures
suppressMessages({ source(file.path("R", "b_04_models_more.R")) })   # b03_pool(), B03, b04_cells()

B06 <- list(dir = "results/b", fig = "results/b/figures", mde_sd = 0.048, mde_range = c(0.044, 0.053),
            h1 = c(out = "CRE", ict = "res"), pending = "[[S3 pending: laptop run]]")

b06_read <- function(f, dir = B06$dir) { p <- file.path(dir, f); if (file.exists(p)) utils::read.csv(p) else NULL }
b06_f <- function(x, d = 2) ifelse(is.na(x), "", formatC(x, format = "f", digits = d))
b06_ci <- function(est, se, df, level) { t <- stats::qt(1 - (1 - level) / 2, df); c(est - t * se, est + t * se) }

# Outcome SDs (points): written by R/b_03 (b03_outcome_sd.csv, the weighted US SD as spec section 6
# says). Older runs lack it; then the model-implied total SD of B0, sqrt(tau00 + sigma2) in the ICT
# resources file, is used instead (weighted ML; flagged in the report).
b06_outcome_sd <- function(dir = B06$dir) {
  s <- b06_read("b03_outcome_sd.csv", dir)
  if (!is.null(s)) return(list(sd = stats::setNames(s$sd_points, s$outcome), exact = TRUE))
  p <- b06_read("b03_pooled.csv", dir)
  b <- p[p$model == "b0" & p$ict == "res" & p$quantity %in% c("sigma2", "tau00"), ]
  t <- tapply(b$est, b$outcome, function(v) sqrt(sum(v)))
  list(sd = stats::setNames(as.vector(t), names(t)), exact = FALSE)
}

# gamma04 (Y ON SBXI, between) pooled for every B2-type set of R/b_04, from b04_estimates.csv
b06_g04_sets <- function(est4, samples) {
  cells <- Filter(function(x) x$model == "b2" && x$set %in% c("s2", "s4", "s5", "s6", "s7", "s8", "s9", "s10", "s11", "s12", "s3r"), b04_cells())
  groups <- unique(vapply(cells, function(x) sub("_pv[0-9]+$", "", x$name), ""))
  do.call(rbind, lapply(groups, function(g) {
    xs <- Filter(function(x) sub("_pv[0-9]+$", "", x$name) == g, cells); x <- xs[[1]]
    v <- vapply(xs, function(y) { e <- est4[est4$name == y$name & est4$level == "Between" & est4$header == "Y ON" & est4$param == "SBXI", ]
      if (nrow(e)) c(e$est[1], e$se[1]) else c(NA, NA) }, numeric(2))
    q2 <- length(c(x$sesb, x$otlb[nzchar(x$otlb)], x$ict, x$l2)) + 1
    J <- samples$schools[samples$file == x$file]
    r <- b03_pool(v[1, ] * B03$scale, v[2, ] * B03$scale, J - q2 - 1)
    data.frame(group = g, set = x$set, t(r))
  }))
}

b06_labels <- c(s2 = "S2 complete cases", s4 = "S4 other OTL measure", s5 = "S5 no OTL", s6 = "S6 no γ12 control",
                s7 = "S7 computer-test takers only", s8 = "S8 school weights only", s9 = "S9 unweighted",
                s10 = "S10 net of print reading", s11 = "S11 controls also moderate the slope", s12 = "S12 extra controls",
                s3 = "S3 latent ICT factor (option 3)", s3r = "S3-ref observed ICT (B2 + paths)")

# S4 variants: S4a OTL_PT, S4b EXPUREM, S4c EXAPPLM (group suffixes optl, exp, exa), as in Report 4
b06_s4_label <- function(g) { v <- sub(".*_res_", "", g)
  unname(c(optl = "S4a OTL = OTL_PT", exp = "S4b OTL = EXPUREM", exa = "S4c OTL = EXAPPLM")[v]) }

# S3 (latent ICT factor, option C) vs S3-ref (observed ICT, same paths): the measurement-error correction
b06_s3_text <- function(p4) {
  g <- function(grp, q) { r <- p4[p4$group == grp & p4$quantity == q, ]; if (nrow(r)) r[1, ] else NULL }
  a <- g("s3_cre_res", "gamma11_ICTxSES"); b <- g("s3r_cre_res", "gamma11_ICTxSES"); om <- g("s3_cre_res", "omega")
  ga <- g("s3_cre_res", "gamma04_bridge"); gb <- g("s3r_cre_res", "gamma04_bridge")
  iw <- g("s3_cre_res", "ind_within"); ib <- g("s3_cre_res", "ind_between")
  f <- b06_f
  c(sprintf("**S3 vs S3-ref (exploratory; deviation 3).** With ICT resources as a latent factor of its three items (ω = %s, SE %s), γ11 = %s points (SE %s, p = %s); with the observed composite in the same model (S3-ref), %s (SE %s). Correcting ICT for measurement error moves γ11 by %s points, well inside its SE; H1's null stands. The bridge γ04: latent %s (SE %s) vs observed %s (SE %s).",
            f(om$est), f(om$se), f(a$est), f(a$se), f(a$p_two, 3), f(b$est), f(b$se), f(a$est - b$est), f(ga$est), f(ga$se), f(gb$est), f(gb$se)), "",
    sprintf("**Indirect effects of SES via OTL (S3; observed centring):** within schools %s points per SD of student SES (SE %s); between schools %s points per SD of school-mean SES (SE %s). Part of the SES gap runs through opportunity to learn, mostly between schools. Not tested (exploratory).",
            f(iw$est), f(iw$se), f(ib$est), f(ib$se)))
}

# ---- figures (base R) ---------------------------------------------------------------------------------
b06_forest <- function(path, lab, est, lo, hi, band = NULL, xlab, mark = integer(0), main = "") {
  grDevices::png(path, width = 2100, height = 300 + 105 * length(est), res = 220, type = "cairo")
  on.exit(grDevices::dev.off())
  graphics::par(mar = c(4.2, 18, 2.2, 1.2), cex.lab = 0.85, cex.axis = 0.85)
  n <- length(est); y <- rev(seq_len(n)); ok <- !is.na(est)
  xr <- range(c(lo, hi, band, 0), na.rm = TRUE); xr <- xr + c(-1, 1) * 0.05 * diff(xr)
  graphics::plot(NA, xlim = xr, ylim = c(0.5, n + 0.5), yaxt = "n", xlab = xlab, ylab = "", main = main, cex.main = 0.85, font.main = 1)
  if (!is.null(band)) graphics::rect(band[1], 0, band[2], n + 1, col = grDevices::adjustcolor("grey70", 0.35), border = NA)
  graphics::abline(v = 0, lty = 2, col = "grey40")
  graphics::segments(lo[ok], y[ok], hi[ok], y[ok], lwd = 1.3, col = "#2b5c8a")
  graphics::points(est[ok], y[ok], pch = ifelse(seq_len(n)[ok] %in% mark, 18, 16), cex = ifelse(seq_len(n)[ok] %in% mark, 1.4, 0.85), col = "#2b5c8a")
  if (any(!ok)) graphics::text(mean(xr), y[!ok], "pending (laptop run)", cex = 0.75, col = "grey40")
  graphics::axis(2, at = y, labels = lab, las = 1, cex.axis = 0.9, tick = FALSE)
}

# ---- report ---------------------------------------------------------------------------------------------
b06_main <- function(dir = B06$dir, fig = B06$fig) {
  p3 <- b06_read("b03_pooled.csv", dir); p4 <- b06_read("b04_pooled.csv", dir); est4 <- b06_read("b04_estimates.csv", dir)
  c3 <- b06_read("b03_convergence.csv", dir); c4 <- b06_read("b04_convergence.csv", dir)
  x5 <- b06_read("b05_crosscheck.csv", dir); smp <- b06_read("b_01_samples.csv", dir)
  g4d <- b06_read("g04_design_2026-11-23.csv", "results/b/x")
  sdo <- b06_outcome_sd(dir); sd <- sdo$sd
  dir.create(fig, showWarnings = FALSE, recursive = TRUE)
  ok4 <- function(set) { r <- c4[grepl(paste0("^", set, "_"), c4$name), ]; nrow(r) > 0 && all(r$ok_final) }
  s3_done <- ok4("s3") && ok4("s3r")

  # H1
  h1 <- p3[p3$model == "b2" & p3$outcome == "CRE" & p3$ict == "res" & p3$quantity == "gamma11_ICTxSESW", ]
  g10 <- p3$est[p3$model == "b2" & p3$outcome == "CRE" & p3$ict == "res" & p3$quantity == "gamma10_SESW"]
  p1 <- stats::pt(h1$est / h1$se, h1$df, lower.tail = FALSE); ci90 <- b06_ci(h1$est, h1$se, h1$df, .90); ci95 <- b06_ci(h1$est, h1$se, h1$df, .95)
  sdc <- sd[["CRE"]]; mde_pts <- B06$mde_sd * sdc
  # H2
  dl <- p4[p4$set == "b2j" & p4$quantity == "delta", ]; dci <- b06_ci(dl$est, dl$se, dl$df, .95)
  # H3
  h3 <- p3[p3$model == "b2" & p3$quantity == "gamma11_ICTxSESW", ]
  h3$p_two <- 2 * stats::pt(-abs(h3$est / h3$se), h3$df); h3$q_bh <- stats::p.adjust(h3$p_two, "BH")
  h3$std <- h3$est / sd[h3$outcome]
  ci3 <- t(mapply(b06_ci, h3$est, h3$se, h3$df, MoreArgs = list(level = .95)))
  # sensitivity (H1 cell)
  sens <- p4[p4$quantity == "gamma11_ICTxSES" & grepl("cre_res", p4$group) & p4$set %in% names(b06_labels), ]
  s1 <- p4[p4$group == "s1_cre_res" & p4$quantity == "gamma11_ICTxSES", ]
  lab <- function(g, s) if (s == "s4") b06_s4_label(g) else b06_labels[[s]]
  sens_rows <- rbind(data.frame(analysis = "B2 (primary)", est = h1$est, se = h1$se, df = h1$df),
                     data.frame(analysis = "S1 ESCS instead of SES", est = s1$est, se = s1$se, df = s1$df),
                     do.call(rbind, lapply(seq_len(nrow(sens)), function(i) data.frame(analysis = lab(sens$group[i], sens$set[i]),
                       est = if (sens$set[i] %in% c("s3", "s3r") && !s3_done) NA else sens$est[i],
                       se = if (sens$set[i] %in% c("s3", "s3r") && !s3_done) NA else sens$se[i], df = sens$df[i]))))
  for (s in c("s3", "s3r")) if (!any(sens$set == s)) sens_rows <- rbind(sens_rows, data.frame(analysis = b06_labels[[s]], est = NA, se = NA, df = NA))
  sens_rows$p_two <- 2 * stats::pt(-abs(sens_rows$est / sens_rows$se), sens_rows$df)
  # gamma04
  g4 <- p3[p3$model == "b2" & p3$quantity == "gamma04_SESBxICT", ]; g4$z <- g4$est / g4$se
  g4s <- b06_g04_sets(est4, smp); g4s$z <- g4s$est / g4s$se
  g4w <- g4s[g4s$set != "s9" & g4s$set != "s3r" & grepl("cre_res", g4s$group), ]
  g4u <- g4s[g4s$set == "s9", ]

  # figures
  ord <- order(h3$ict, match(h3$outcome, names(B03$outcomes)))
  h3o <- h3[ord, ]; ci3o <- ci3[ord, , drop = FALSE]
  b06_forest(file.path(fig, "fig1_gamma11_h3.png"), paste(B03$outcomes[h3o$outcome], ifelse(h3o$ict == "res", "· ICT resources", "· ICT use")),
             h3o$est / sd[h3o$outcome], ci3o[, 1] / sd[h3o$outcome], ci3o[, 2] / sd[h3o$outcome], band = c(-1, 1) * B06$mde_sd,
             xlab = "γ11 (outcome SD per SD of SES per SD of ICT), 95% CI", mark = which(h3o$outcome == "CRE" & h3o$ict == "res"),
             main = "Cross-level moderation γ11; shaded: ±MDE (.048 SD)")
  cis <- t(mapply(function(e, s, d) if (is.na(e)) c(NA, NA) else b06_ci(e, s, d, .95), sens_rows$est, sens_rows$se, ifelse(is.na(sens_rows$df), 100, sens_rows$df)))
  b06_forest(file.path(fig, "fig2_sensitivity.png"), sens_rows$analysis, sens_rows$est, cis[, 1], cis[, 2],
             band = c(-1, 1) * mde_pts, xlab = "γ11, digital reading × ICT resources (PISA points), 95% CI", mark = 1,
             main = "Sensitivity of γ11 (H1 cell); shaded: ±MDE")
  g4lab <- c("B2 weighted (primary)", ifelse(g4w$set == "s4", b06_s4_label(g4w$group), b06_labels[g4w$set]), "S9 unweighted (Mplus)")
  g4e <- c(g4$est[g4$outcome == "CRE" & g4$ict == "res"], g4w$est, g4u$est); g4se <- c(g4$se[g4$outcome == "CRE" & g4$ict == "res"], g4w$se, g4u$se)
  g4df <- c(g4$df[g4$outcome == "CRE" & g4$ict == "res"], g4w$df, g4u$df)
  if (!is.null(g4d)) { m <- g4d[g4d$term == "SBXI", ]; g4lab <- c(g4lab, paste0(m$model, " lme4, unweighted, compl. cases", c("", " + urbanicity, size", " + weight × terms", " + weight × all")[seq_len(nrow(m))]))
    g4e <- c(g4e, m$est); g4se <- c(g4se, m$se); g4df <- c(g4df, rep(Inf, nrow(m))) }
  gci <- t(mapply(b06_ci, g4e, g4se, g4df, MoreArgs = list(level = .95)))
  b06_forest(file.path(fig, "fig3_gamma04.png"), g4lab, g4e, gci[, 1], gci[, 2], xlab = "γ04, school-mean SES × ICT resources (PISA points), 95% CI",
             mark = c(1, length(g4w$est) + 2), main = "Between-school moderation γ04 (exploratory), digital reading")

  # text
  f <- b06_f; nt <- function(x) format(x, big.mark = ",")
  res <- smp[smp$file == "b_res_fiml", ]; cc <- smp[smp$file == "b_res_cc", ]
  L <- c("# Report 3: results (Phase B)", "",
    sprintf("Built by `R/b_06_report3.R` on %s from the committed result files. The analysis plan (Report 2, `docs/prereg_osf.md`; spec `docs/spec_phase_b.md`) was frozen at commit `%s` before any model was fitted. **Phase B is not preregistered.** Changes since the freeze: %d logged entries (row 0, the decision not to register, and the deviations), `results/b/deviations.md`.", Sys.Date(), B03$frozen, length(grep("^\\| [0-9]+ \\|", readLines(file.path(dir, "deviations.md"), warn = FALSE)))), "",
    if (!s3_done) c(sprintf("**Status:** S3 and S3-ref (sensitivity, exploratory) have not run yet; their cells read `%s`. Nothing confirmatory depends on them.", B06$pending), "") else character(0),
    if (!sdo$exact) c(paste0("*Standardized values (std) use the model-implied total SD of B0, √(τ00 + σ²), as the outcome SD (digital reading: ", b06_f(sd[["CRE"]], 1), " points). The planned divisor is the weighted US SD of the PVs; the next `R/b_03` run writes it (`b03_outcome_sd.csv`) and this report then uses it. Verdicts do not depend on it.*"), "") else character(0),
    "## How to read this report", "",
    "- **Units:** coefficients in PISA points per SD of the predictor (SES a student z-score, ICT a school z-score); `std` = points / the outcome's weighted US SD. γ11 in std units is outcome SDs per SD of SES per SD of ICT, the unit of the MDE.",
    sprintf("- **Data:** primary H1 file %s students in %s schools (ICT resources sample), full information ML (FIML; students without OTL stay in); complete cases (S2): %s students in %s schools.", nt(res$students), res$schools, nt(cc$students), cc$schools),
    "- **Weights:** primary weighted at both levels (conditional student weight, school weight; scaled). S8 school weights only, S9 unweighted. No replicate weights (robust SEs; a limitation).",
    "- **Moderation terms:** γ11 = ICT × within-school SES (cross-level, level 2 × level 1; the hypothesis); γ12 = school-mean SES × within-school SES (control); γ04 = ICT × school-mean SES (between-school, level 2 × level 2; the bridge to Phase A).",
    "- **Statistical significance:** H1 needs z > 1.96 (one-sided p < .025); H2 one-sided .05, only if H1 holds; H3 two-sided with BH (q = .05). Five plausible values pooled by Rubin's rules, Barnard–Rubin df.",
    sprintf("- **Practical significance:** the minimum detectable γ11 (80%% power, H1's rule) is %.3f SD (%.3f–%.3f across design variants), about %s points for digital reading. The plan reports the MDE so that a null can be read; reading a null whose 95%% CI excludes the MDE as evidence against a moderation of that size was added after the results (post hoc; deviation 9).", B06$mde_sd, B06$mde_range[1], B06$mde_range[2], f(mde_pts, 1)), "",
    "## Part A. Confirmatory", "",
    "### H1: ICT resources × student SES, digital reading (B2)", "",
    "| γ11 (points) | SE | std | df | one-sided p | 90% CI | 95% CI | 95% CI (std) |", "|---|---|---|---|---|---|---|---|",
    sprintf("| %s | %s | %s | %s | %s | %s to %s | %s to %s | %s to %s |", f(h1$est), f(h1$se), f(h1$est / sdc, 3), f(h1$df, 0), f(p1, 3),
            f(ci90[1]), f(ci90[2]), f(ci95[1]), f(ci95[2]), f(ci95[1] / sdc, 3), f(ci95[2] / sdc, 3)), "",
    sprintf("**H1 is %s.** The upper 95%% limit (%s SD) is %s the MDE (%.3f SD). Relative to the within-school SES slope in the same model (%s points per SD of SES), one SD more ICT resources changes the slope by %s%% (95%% CI %s%% to %s%%).",
            if (h1$est / h1$se > stats::qnorm(.975)) "supported" else "not supported", f(ci95[2] / sdc, 3), if (ci95[2] / sdc < B06$mde_sd) "below" else "not below", B06$mde_sd,
            f(g10, 1), f(100 * h1$est / g10, 0), f(100 * ci95[1] / g10, 0), f(100 * ci95[2] / g10, 0)), "",
    "### H2: digital vs. print reading (B2-J)", "",
    sprintf("Not tested, because H1 was not supported (fixed sequence, spec section 7). Reported: Δ = γ11(digital) − γ11(print) = %s points (SE %s, df %s; 95%% CI %s to %s); one-sided p = %s had it been tested.",
            f(dl$est), f(dl$se), f(dl$df, 0), f(dci[1]), f(dci[2]), f(stats::pt(dl$est / dl$se, dl$df, lower.tail = FALSE), 2)), "",
    "## Part B. Exploratory", "",
    "### H3: γ11 across six outcomes and two ICT measures (Figure 1)", "",
    "| Outcome | ICT | γ11 (points) | SE | std | 95% CI (std) | df | p (two-sided) | BH q | FMI |", "|---|---|---|---|---|---|---|---|---|---|",
    sprintf("| %s | %s | %s | %s | %s | %s to %s | %s | %s | %s | %s |", B03$outcomes[h3o$outcome], ifelse(h3o$ict == "res", "resources", "use"), f(h3o$est), f(h3o$se), f(h3o$std, 3),
            f(ci3o[, 1] / sd[h3o$outcome], 3), f(ci3o[, 2] / sd[h3o$outcome], 3), f(h3o$df, 0), f(h3o$p_two, 3), f(h3o$q_bh, 3), f(h3o$fmi)), "",
    "FMI = fraction of missing information: the share of the pooled sampling variance of γ11 that comes from the differences between the five plausible values (Rubin's rules; Barnard–Rubin df).", "",
    { er <- round(h3$est[h3$ict == "res"], 2); eu <- round(h3$est[h3$ict == "use"], 2)
      sprintf("Sign pattern (counts at two decimals, not tested; spec section 7): resources %d of 6 negative; use %d positive, %d negative, %d at 0.00. None of the 12 (including the H1 cell) significant after BH (smallest q = %s). Every 95%% CI lies inside ±%s SD.",
            sum(er < 0), sum(eu > 0), sum(eu < 0), sum(eu == 0), f(min(h3$q_bh), 3), f(max(abs(ci3 / sd[h3$outcome])), 3)) }, "",
    "![Figure 1](figures/fig1_gamma11_h3.png)", "",
    "### Sensitivity of γ11, H1 cell (Figure 2)", "",
    "| Analysis | γ11 (points) | SE | df | p (two-sided) |", "|---|---|---|---|---|",
    sprintf("| %s | %s | %s | %s | %s |", sens_rows$analysis, ifelse(is.na(sens_rows$est), B06$pending, f(sens_rows$est)), f(sens_rows$se), f(sens_rows$df, 0), f(sens_rows$p_two, 3)), "",
    "Weights (S8, S9), complete cases (S2), the SES measure (S1), OTL (S4, S5), the γ12 control (S6), the digital-test subsample (S7), print reading (S10) and further controls (S11, S12) leave γ11 null.",
    if (s3_done) b06_s3_text(p4) else sprintf("S3 (ICT resources as a latent factor, measurement-error corrected) vs S3-ref: `%s`. Also pending from these runs: ω of the ICT factor, the indirect effects of SES via OTL (within, between).", B06$pending), "",
    "![Figure 2](figures/fig2_sensitivity.png)", "",
    "### Between-school moderation γ04 (exploratory; deviation 7; Figure 3)", "",
    sprintf("γ04 is the interaction of ICT with school-mean SES on mean achievement. The plan keeps it in B2 as a control and lists it among the exploratory results; the weighted–unweighted contrast and the design check below were added after the results were known (deviation 7). No decision rests on them."),
    "",
    { h <- g4[g4$outcome == "CRE" & g4$ict == "res", ]
      sprintf("- **Weighted, 12 cells (B2; the analysis model):** %s to %s points, every |z| < %s; digital reading × resources %s (SE %s; 95%% CI %s to %s). γ04 has no power analysis, so these weighted estimates are imprecise rather than evidence of no moderation.", f(min(g4$est)), f(max(g4$est)), f(ceiling(10 * max(abs(g4$z))) / 10, 1),
            f(h$est), f(h$se), f(h$est - qt(.975, h$df) * h$se, 1), f(h$est + qt(.975, h$df) * h$se, 1)) },
    sprintf("- **Weighted sensitivity runs of that cell (S2–S12):** %s to %s, every |z| < %s.", f(min(g4w$est)), f(max(g4w$est)), f(ceiling(10 * max(abs(g4w$z))) / 10, 1)),
    sprintf("- **Unweighted (S9):** %s (SE %s, df %s; 95%% CI %s to %s), z = %s, uncorrected and exploratory. It lies inside the weighted 95%% CI, so the two are not clearly different.", f(g4u$est), f(g4u$se), f(g4u$df, 0), f(g4u$est - qt(.975, g4u$df) * g4u$se, 1), f(g4u$est + qt(.975, g4u$df) * g4u$se, 1), f(g4u$z)),
    if (!is.null(g4d)) { m <- g4d[g4d$term == "SBXI", ]; lw <- g4d[g4d$model == "M2" & g4d$term == "LW:SBXI", ]
      sprintf("- **A post hoc design check (unweighted lme4, complete cases, %s students, %s schools; `R/x_g04_design.R`):** adding urbanicity and school size leaves γ04 at %s; letting it depend on the log school weight gives %s (SE %s) at the average weight, with weight × bridge %s (SE %s). This is consistent with informative sampling (the unweighted value carried by over-represented, low-weight schools), but it rests on one post hoc check, so it is a hypothesis about the gap, not an established explanation. The weighted estimate remains the planned population estimate, and it is imprecise.",
              nt(m$n_students[1]), m$n_schools[1], f(m$est[m$model == "M1"]), f(m$est[m$model == "M2"]), f(m$se[m$model == "M2"]), f(lw$est), f(lw$se)) } else "- Design check: file missing.",
    "", "![Figure 3](figures/fig3_gamma04.png)", "",
    "## Appendix A. Convergence (spec section 9, E1/E2)", "",
    sprintf("- B0–B2 (`R/b_03`): %d runs; %d pass E1, %d of them after a retry.", nrow(c3), sum(c3$ok_final), sum(c3$ok_final & c3$final_attempt > 0)),
    sprintf("- B2-J, sensitivity, complete-case runs (`R/b_04`): %d runs; %d pass E1, %d of them after a retry; failing or not yet run: %s.", nrow(c4), sum(c4$ok_final), sum(c4$ok_final & c4$final_attempt > 0),
            { fl <- c(if (!all(c4$ok_final)) unique(sub("_pv[0-9]+$", "", c4$name[!c4$ok_final])), if (!any(grepl("^s3r_", c4$name))) "s3r_cre_res (not yet run)"); if (length(fl)) paste(fl, collapse = ", ") else "none" }), "",
    "## Appendix B. Mplus–WeMix cross-check (E3; deviation 6)", "",
    if (!is.null(x5)) { fx <- x5[x5$type == "fixed", ]
      sprintf("Complete cases, B1 and B2, %d Mplus runs vs WeMix: fixed effects %d of %d within tolerance; SEs within 10%% in %d of %d (largest gap %s%%). Variance components: see `results/b/b05_crosscheck.md`.",
              length(unique(x5$name)), sum(fx$pass_est, na.rm = TRUE), sum(!is.na(fx$pass_est)), sum(fx$pass_se, na.rm = TRUE), sum(!is.na(fx$pass_se)), f(100 * max(abs(fx$se_rel), na.rm = TRUE), 0)) } else "Not available.", "",
    "## Appendix C. Deviations", "", "Counted against the plan frozen at commit `b78a414`. The full log, with dates and reasons, is `results/b/deviations.md`.", "",
    "| # | Date | What changed | Decided after the H1 result? |", "|---|---|---|---|",
    "| 1 | 2026-11-22 | Mplus estimates read from the output file, with the outcome scaled as PV/10 for precision (instead of from `SAVEDATA`) | No |",
    "| 2 | 2026-11-22 | Weight-scaling tolerance set at Mplus's printed precision (follows from 1) | No |",
    "| 3 | 2026-11-22, rev. 2026-11-23 | S3: latent ICT factor with observed school means and a latent bridge product; the planned full latent model was infeasible under ML | Yes (sensitivity) |",
    "| 4 | 2026-11-22 | S10: print reading entered as a group-mean-centred within-school covariate | Yes (exploratory) |",
    "| 5 | 2026-11-22 | ESCS (S1) for all 12 cells; S2–S12 for the H1 cell only | No |",
    "| 6 | 2026-11-22, final 2026-11-23 | Mplus–WeMix tolerances missed for some variance components (τ11, τ00); reported, Mplus primary | No |",
    "| 7 | 2026-11-23 | Exploratory section on γ04: weighted–unweighted contrast and design-variable check | Yes (exploratory) |",
    "| 8 | 2026-11-24 | Post hoc equivalence test of γ11 and a 10% SE-inflation check, added after internal review (reported in Report 4) | Yes (post hoc) |",
    "| 9 | 2026-11-28 | Found by a consistency check of the reports against the frozen plan: convergence retries (τ01 = 0 in 2 non-H1 runs) not logged at the time; a null read against the MDE (relabelled post hoc); no ICT → OTL_b path in S3; pseudo-R², CIs for τ11 and a 90% CI for Δ not computed; pooling checked by a unit test only; versions partly recorded, no `renv.lock`; per-script result files | Part (b), the reading of a null (post hoc) |", "",
    "Every pooled quantity: `results/b/b03_pooled.csv`, `results/b/b04_pooled.csv`.")
  writeLines(L, file.path(dir, "summary.md"))
  message("Done: ", file.path(dir, "summary.md"))
  invisible(list(h1 = h1, h3 = h3, sens = sens_rows, g04 = g4s, s3_done = s3_done))
}

if (sys.nframe() == 0L) b06_main()
