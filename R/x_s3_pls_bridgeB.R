# Exploratory (not part of the frozen plan, not a deviation, not S3): bridge option B in a PLS-SEM, as SmartPLS
# would fit it, on the H1 complete-case file (digital reading, ICT resources; PLS needs complete data).
#   - ICT resources: reflective block IRC1-IRC3 (Mode A), path weighting scheme; all other constructs single-item.
#   - Two-stage interaction approach (SmartPLS default): stage 1 = main-effects model -> ICT composite score;
#     stage 2 = weighted regression of Y (PISA points) on z-scored predictors plus the products
#     SESW x ICT (analogue of gamma11, fixed not random), SESW x SESB (gamma12) and SESB x ICT (bridge, option B).
#   - Weights: W_FSTUWT (= W1RAW * W2RAW). SEs: bootstrap of schools (B reps), pooled over 5 PVs (Rubin).
#   - rho_A (PLSc) of the ICT block is reported but is unstable here (weights driven by a weak ICT-outcome link;
#     it exceeded 1 in a test run), so the approximate disattenuation uses the CFA omega from R/x_s3_bridge_explore.R.
# Single level: no random slope, no tau11; the products are observed composites, so B's attenuation applies.
# Run from the repo root after R/b_01: Rscript R/x_s3_pls_bridgeB.R  -> results/b/x/s3_pls_bridgeB_2026-11-23.csv
set.seed(20261123)
B <- as.integer(Sys.getenv("PLS_B", "500"))
A <- utils::read.csv("data/derived/b_res_cc.csv")
A$W <- A$W1RAW * A$W2RAW
items <- c("IRC1", "IRC2", "IRC3"); single <- c("SESW", "SESB", "OTLW", "OTLB", "PRIV", "TCSH", "DISC", "COGA")
A <- A[stats::complete.cases(A[, c(items, single, "W")]), ]

wz <- function(x, w) { m <- sum(w * x) / sum(w); (x - m) / sqrt(sum(w * (x - m)^2) / sum(w)) }
wcor <- function(x, y, w) sum(w * wz(x, w) * wz(y, w)) / sum(w)

# Stage 1: PLS outer weights of the ICT block. Its only structural neighbour is Y (ICT -> Y), so under path
# weighting the inner proxy is sign(cor) * Y and Mode A weights are the item-proxy covariances; iterate to convergence.
pls_ict <- function(d, y) {
  X <- sapply(items, function(v) wz(d[[v]], d$W)); w <- rep(1, 3)
  for (it in 1:300) {
    f <- wz(drop(X %*% w), d$W); proxy <- sign(wcor(f, y, d$W)) * wz(y, d$W)
    wn <- colSums(d$W * X * proxy) / sum(d$W); wn <- wn / sqrt(drop(t(wn) %*% cov.wt(X, d$W)$cov %*% wn))
    if (max(abs(wn - w)) < 1e-7) break; w <- wn }
  S <- cov.wt(X, d$W, cor = TRUE)$cor
  rhoA <- drop((t(w) %*% w)^2 * (t(w) %*% (S - diag(diag(S))) %*% w) / (t(w) %*% (w %*% t(w) - diag(diag(w %*% t(w)))) %*% w))
  list(score = wz(drop(X %*% w), d$W), w = w, loadings = drop(cor(X, drop(X %*% w))), rhoA = rhoA)
}

fit <- function(d, k) {
  y <- d[[paste0("CRE", k)]] * 100                                  # PISA points
  ict <- pls_ict(d, y)
  Z <- data.frame(lapply(d[single], wz, w = d$W)); Z$ICT <- ict$score
  Z$SESWxICT <- Z$SESW * Z$ICT; Z$SESWxSESB <- Z$SESW * Z$SESB; Z$SESBxICT <- Z$SESB * Z$ICT   # unstandardized products
  b <- stats::coef(stats::lm(y ~ ., data = Z, weights = d$W))
  sdw <- sqrt(sum(d$W * (d$SESW - sum(d$W * d$SESW) / sum(d$W))^2) / sum(d$W))
  c(gamma11_points = unname(b["SESWxICT"]) / sdw,                   # points per SES unit per SD of ICT, as B2
    gamma04_bridge_std_points = unname(b["SESBxICT"]),               # points per SD(SESB) per SD(ICT)
    gamma03_ICT = unname(b["ICT"]), beta_SESWxICT_std = unname(b["SESWxICT"]) / sqrt(sum(d$W * (y - sum(d$W * y) / sum(d$W))^2) / sum(d$W)),
    rhoA = ict$rhoA, w1 = ict$w[1], w2 = ict$w[2], w3 = ict$w[3], l1 = ict$loadings[1], l2 = ict$loadings[2], l3 = ict$loadings[3])
}

schools <- unique(A$SCHID); idx <- split(seq_len(nrow(A)), A$SCHID)
res <- lapply(1:5, function(k) {
  est <- fit(A, k)
  boot <- t(replicate(B, { s <- sample(schools, replace = TRUE); d <- A[unlist(idx[as.character(s)]), ]; fit(d, k) }))
  list(est = est, se = apply(boot, 2, stats::sd))
})
E <- sapply(res, `[[`, "est"); S <- sapply(res, `[[`, "se")
qbar <- rowMeans(E); U <- rowMeans(S^2); Bv <- apply(E, 1, stats::var); Tv <- U + 1.2 * Bv
out <- data.frame(quantity = names(qbar), est = qbar, se = sqrt(Tv), z = qbar / sqrt(Tv), row.names = NULL)
g <- out[out$quantity == "gamma11_points", ]
nb <- utils::read.csv("results/b/x/s3_bridge_numbers_2026-11-23.csv"); r <- nb$value[nb$quantity == "rho_x_given_SESB"]
out <- rbind(out, data.frame(quantity = "gamma11_disattenuated_approx (/ rho_x_given_SESB, CFA omega)", est = g$est / r, se = g$se / r, z = g$z))
out$n_students <- nrow(A); out$n_schools <- length(schools); out$boot_reps <- B
utils::write.csv(out, "results/b/x/s3_pls_bridgeB_2026-11-23.csv", row.names = FALSE)
print(out[, 1:4], row.names = FALSE, digits = 3)
