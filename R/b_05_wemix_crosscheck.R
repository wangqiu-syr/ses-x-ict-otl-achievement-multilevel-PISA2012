# Phase B step 5: the Mplus-WeMix cross-check (spec section 9, check E3). B1 and B2 on complete cases, for
# digital and print reading x ICT resources and ICT use x 5 PVs, fitted in R WeMix and compared with the
# matching Mplus runs of R/b_04 (mplus/b4/cc_*). Same data and the same scaled weights: WeMix takes the
# conditional weights W1 and W2 as given (cWeights = TRUE; WeMix 4.0.4 does not rescale them: check C2).
# Outcome on the Mplus scale, Y = PV / 10.
#   source("R/b_05_wemix_crosscheck.R"); b05_main()
# Options: B05_ONLY = "wemix" (fit WeMix only; needs WeMix and data/derived/) or "compare" (needs
# results/b/b05_wemix.csv and the Mplus cc outputs).
# Outputs: results/b/b05_wemix.csv, b05_crosscheck.csv, b05_crosscheck.md

if (!exists("b02_find_mplus")) source(file.path("R", "b_02_power_mplus.R"))
if (!exists("wsd")) source(file.path("R", "b_measures.R"))
if (!exists("b03_parse")) source(file.path("R", "b_03_models_mplus.R"))

B05 <- list(outcomes = c("CRE", "REA"), icts = c(res = "ICTR", use = "ICTU"), models = c("b1", "b2"))

b05_formula <- function(model, ict) {
  fx <- c("SESW", "OTLW", "SESB", "OTLB", ict, B03$controls)
  if (model == "b1") return(stats::as.formula(paste("Y ~", paste(fx, collapse = " + "), "+ (1 | SCHID)")))
  stats::as.formula(paste("Y ~", paste(c(fx, "SBXI", paste0("SESW:", ict), "SESW:SESB"), collapse = " + "), "+ (1 + SESW | SCHID)"))
}
# WeMix term -> the Mplus output key (level, header, parameter)
b05_key <- function(term, model, ict) {
  if (term == "(Intercept)") return(c("Between", "Intercepts", "Y"))
  if (term == "SESW") return(if (model == "b1") c("Within", "Y ON", "SESW") else c("Between", "Intercepts", "S"))
  if (term == "OTLW") return(c("Within", "Y ON", "OTLW"))
  if (term %in% paste0(c("SESW:", ""), ict, c("", ":SESW"))) return(c("Between", "S ON", ict))
  if (term %in% c("SESW:SESB", "SESB:SESW")) return(c("Between", "S ON", "SESB"))
  c("Between", "Y ON", term)
}

b05_wemix <- function() {
  if (!requireNamespace("WeMix", quietly = TRUE)) stop("Install WeMix first: install.packages(\"WeMix\")")
  rows <- list()
  for (ik in names(B05$icts)) {
    ict <- B05$icts[[ik]]; a0 <- utils::read.csv(file.path("data/derived", sprintf("b_%s_cc.csv", ik)))
    a0$SBXI <- a0$SESB * a0[[ict]]
    for (o in B05$outcomes) for (m in B05$models) for (k in 1:5) {
      a <- a0; a$Y <- a[[paste0(o, k)]] * B03$scale
      fit <- WeMix::mix(b05_formula(m, ict), data = a, weights = c("W1", "W2"), cWeights = TRUE)
      cf <- summary(fit)$coef
      fx <- do.call(rbind, lapply(rownames(cf), function(t) { kk <- b05_key(t, m, ict)
        data.frame(level = kk[1], header = kk[2], param = kk[3], est = cf[t, 1], se = cf[t, 2]) }))
      v <- fit$varDF
      vk <- function(i) {
        if (v$grp[i] == "Residual") return(c("Within", "Residual Variances", "Y"))
        if (is.na(v$var2[i])) return(c("Between", "Residual Variances", if (v$var1[i] == "(Intercept)") "Y" else "S"))
        c("Between", "Y WITH", "S") }
      vr <- do.call(rbind, lapply(seq_len(nrow(v)), function(i) { kk <- vk(i)
        data.frame(level = kk[1], header = kk[2], param = kk[3], est = v$vcov[i], se = v$SEvcov[i]) }))
      rows[[length(rows) + 1]] <- cbind(data.frame(name = sprintf("cc_%s_%s_%s_pv%d", m, tolower(o), ik, k),
                                                   model = m, out = o, ict = ik, k = k), rbind(fx, vr), row.names = NULL)
      message("WeMix: ", rows[[length(rows)]]$name[1])
    }
  }
  w <- do.call(rbind, rows)
  w$wemix_version <- as.character(utils::packageVersion("WeMix"))
  utils::write.csv(w, "results/b/b05_wemix.csv", row.names = FALSE)
  invisible(w)
}

# Tolerances of spec section 9, E3, on the Mplus scale (Y = PV / 10; variances x 100 relative to PV / 100).
b05_compare <- function(w, dir = "mplus/b4") {
  mp <- do.call(rbind, lapply(unique(w$name), function(n) { fz <- b03_final(dir, n)   # only runs that pass check E1
    p <- if (fz$ok) b03_parse(fz$out) else b03_parse("")
    if (nrow(p)) cbind(name = n, p) else NULL }))
  if (is.null(mp)) stop("No Mplus cc outputs in mplus/b4: run R/b_04 first.")
  x <- merge(w, mp, by = c("name", "level", "header", "param"), suffixes = c("_w", "_m"))
  x$type <- ifelse(grepl("Variances|WITH", x$header), ifelse(x$header == "Y WITH" | x$param == "S", "tau11_tau01", "sigma2_tau00"), "fixed")
  x$diff <- x$est_w - x$est_m
  x$pass_est <- with(x, ifelse(type == "fixed", abs(diff) <= 0.05 * se_m,
                        ifelse(type == "sigma2_tau00", abs(diff) <= 0.02 * abs(est_m),
                               abs(diff) <= 0.10 * abs(est_m) | (abs(est_m) < 0.5 & abs(diff) <= 0.05))))
  x$se_rel <- with(x, ifelse(type == "fixed", abs(se_w - se_m) / se_m, NA))
  x$pass_se <- with(x, ifelse(type == "fixed", se_rel <= 0.10, NA))
  x
}
b05_report <- function(x, path) {
  f <- function(v, d = 3) ifelse(is.na(v), "", formatC(v, format = "f", digits = d))
  by <- split(x, x$type)
  tab <- vapply(names(by), function(t) { z <- by[[t]]
    sprintf("| %s | %d | %d | %s | %s |", t, nrow(z), sum(z$pass_est), f(max(abs(z$diff))),
            if (t == "fixed") paste0(sum(z$pass_se, na.rm = TRUE), " of ", sum(!is.na(z$pass_se)), " (max ", f(max(z$se_rel, na.rm = TRUE), 2), ")") else "") }, "")
  g <- x[x$header == "S ON" & x$param %in% B05$icts, ]
  verdict <- lapply(split(g, paste(g$out, g$ict)), function(z) {
    pw <- b03_pool(z$est_w, z$se_w, 120); pm <- b03_pool(z$est_m, z$se_m, 120)
    c(w = stats::pt(pw[["est"]] / pw[["se"]], pw[["df"]], lower.tail = FALSE), m = stats::pt(pm[["est"]] / pm[["se"]], pm[["df"]], lower.tail = FALSE)) })
  rep <- c("# Mplus–WeMix cross-check (check E3)", "",
    sprintf("Built by `R/b_05_wemix_crosscheck.R` on %s. B1 and B2 on complete cases; digital and print reading × ICT resources and ICT use × 5 PVs. WeMix %s, conditional weights as given (C2); Mplus scale Y = PV/10; Mplus values at printed precision.",
            Sys.Date(), x$wemix_version[1]), "",
    "| Quantity | Compared | Within tolerance | Largest |difference| | SEs within 10% (fixed effects) |", "|---|---|---|---|---|", tab, "",
    "Tolerances (spec section 9): fixed effects |Δ| ≤ 0.05 × SE; σ², τ00 within 2%; τ11, τ01 within 10% (or |Δ| ≤ 0.05 when below 0.5 on this scale); SEs within 10%.", "",
    "## Verdict on γ11 (B2 only; pooled one-sided p, H1 rule p < .025)", "",
    "| Outcome, ICT | WeMix p | Mplus p | Same verdict |", "|---|---|---|---|",
    vapply(names(verdict), function(n) { v <- verdict[[n]]
      sprintf("| %s | %s | %s | %s |", n, f(v[["w"]]), f(v[["m"]]), (v[["w"]] < .025) == (v[["m"]] < .025)) }, ""), "",
    "Rows outside tolerance are listed in `results/b/b05_crosscheck.csv` (`pass_est`, `pass_se`). Per spec, Mplus stays primary and any gap is a reported deviation.")
  writeLines(rep, path)
}

b05_main <- function() {
  only <- Sys.getenv("B05_ONLY", "")
  w <- if (only == "compare") utils::read.csv("results/b/b05_wemix.csv") else b05_wemix()
  if (only == "wemix") return(invisible(w))
  x <- b05_compare(w)
  utils::write.csv(x, "results/b/b05_crosscheck.csv", row.names = FALSE)
  b05_report(x, "results/b/b05_crosscheck.md")
  message("Done: results/b/b05_crosscheck.md")
  invisible(x)
}

if (sys.nframe() == 0L) b05_main()
