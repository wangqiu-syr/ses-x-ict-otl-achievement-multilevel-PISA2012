# Exploratory (not part of the frozen plan; logged if it enters a report): why gamma04 (SESB x ICT, between-school
# moderation) is about 9 points unweighted but about 1-2 weighted. Complete-case H1 file (digital reading, ICT
# resources; Mplus weighted cc-B2: gamma04 = 1.06, SE 6.62). Unweighted two-level ML (lme4), 5 PVs, Rubin pooling.
# US strata are withheld in the public file (STRATUM undisclosed), so the design proxies are: school type (PRIV,
# already in B2), urbanicity (URBAN), log school size (LSIZE), and the school weight itself.
#   M0  B2 unweighted (observed ICTR, bridge SBXI)
#   M1  + URBAN + LSIZE (design proxies)
#   M2  + log school weight (LW) and LW x {SESB, ICTR, SBXI}   (DuMouchel-Duncan-type check on the between part)
#   M3  M2 + LW x {SESW, SESW:ICTR, SESW:SESB}                  (full: weight x every substantive term)
# Run from the repo root after R/b_01: Rscript R/x_g04_design.R  -> results/b/x/g04_design_2026-11-23.csv
suppressPackageStartupMessages(library(lme4))
D <- utils::read.csv("data/derived/b_res_cc.csv")
D$SBXI <- D$SESB * D$ICTR
s <- D[!duplicated(D$SCHID), ]; D$LW <- (log(D$W2RAW) - mean(log(s$W2RAW))) / stats::sd(log(s$W2RAW))   # z across schools
keep <- stats::complete.cases(D[, c("URBAN", "LSIZE")]); message("students dropped for missing URBAN/LSIZE: ", sum(!keep))
D <- D[keep, ]

base <- "SESB + OTLB + PRIV + TCSH + DISC + COGA + SESW + SESW:SESB + OTLW + ICTR + SESW:ICTR + SBXI"
forms <- list(
  M0 = base,
  M1 = paste(base, "+ URBAN + LSIZE"),
  M2 = paste(base, "+ URBAN + LSIZE + LW + LW:SESB + LW:ICTR + LW:SBXI"),
  M3 = paste(base, "+ URBAN + LSIZE + LW + LW:SESB + LW:ICTR + LW:SBXI + LW:SESW + LW:SESW:ICTR + LW:SESW:SESB"))
keyterms <- c("SBXI", "SESW:ICTR", "SESB", "ICTR", "LW", "LW:SBXI", "LW:SESB", "LW:ICTR", "URBAN", "LSIZE")
canon <- function(x) vapply(strsplit(x, ":"), function(p) paste(sort(p), collapse = ":"), "")   # lme4 may order terms differently

fitpv <- function(f, k) {
  D$Y <- D[[paste0("CRE", k)]] * 100
  m <- lmer(stats::as.formula(paste("Y ~", f, "+ (1 + SESW | SCHID)")), data = D, REML = FALSE)
  cf <- summary(m)$coefficients; rownames(cf) <- canon(rownames(cf)); list(est = cf[, 1], se = cf[, 2], ll = as.numeric(logLik(m)), df = attr(logLik(m), "df"))
}
res <- list(); lr <- list()
for (nm in names(forms)) {
  fits <- lapply(1:5, function(k) fitpv(forms[[nm]], k))
  terms <- intersect(canon(keyterms), names(fits[[1]]$est))
  for (t in terms) {
    q <- sapply(fits, function(x) x$est[[t]]); u <- sapply(fits, function(x) x$se[[t]]^2)
    Tv <- mean(u) + 1.2 * stats::var(q)
    res[[length(res) + 1]] <- data.frame(model = nm, term = t, est = mean(q), se = sqrt(Tv), z = mean(q) / sqrt(Tv))
  }
  lr[[nm]] <- sapply(fits, function(x) c(ll = x$ll, df = x$df))
}
out <- do.call(rbind, res)
# Likelihood-ratio tests, averaged over PVs (descriptive; not a formal MI pooling of LR tests)
lrt <- function(a, b) { d <- 2 * (lr[[b]]["ll", ] - lr[[a]]["ll", ]); df <- lr[[b]]["df", 1] - lr[[a]]["df", 1]
  data.frame(model = paste(b, "vs", a), term = sprintf("LR chi2 (df %d), mean over PVs", df), est = mean(d), se = NA,
             z = stats::pchisq(mean(d), df, lower.tail = FALSE)) }
out <- rbind(out, lrt("M1", "M2"), lrt("M1", "M3"))
names(out)[5] <- "z_or_p"
out$n_students <- nrow(D); out$n_schools <- length(unique(D$SCHID))
utils::write.csv(out, "results/b/x/g04_design_2026-11-23.csv", row.names = FALSE)
print(out[, 1:5], row.names = FALSE, digits = 3)
