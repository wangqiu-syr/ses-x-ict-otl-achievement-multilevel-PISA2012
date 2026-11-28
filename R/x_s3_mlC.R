# Exploratory (not part of the frozen plan, not a deviation, not S3): bridge option C, SESB x eta with eta the latent
# ICT resources factor, as a two-level random-slope model fitted by exact ML in R (cloud; no Mplus).
# Why exact: SESB is observed, so the latent product enters the mean linearly in eta (eta's coefficient for a student is
# g03 + g04*SESB_j + g11*SESW_ij). Given the observed predictors, (Y_j, items_j) is multivariate normal:
#   mean (a_j, nu),  cov [[Z T Z' + s2 I + b b', b lambda'], [lambda b', lambda lambda' + Theta]],  eta ~ N(0, 1),
# where a_j holds the terms without eta, b_j the eta coefficients, Z = [1, SESW]. No numerical integration is needed
# (Mplus uses integration because XWITH is general). Models (complete-case file, unweighted, 5 PVs, Rubin pooling):
#   obs : B2 with observed ICTR and the bridge SESB x ICTR (validated against lme4 ML),
#   A   : eta, no bridge;   C : eta with SESB x eta.
# SEs from the observed-information Hessian (ML, not MLR); unweighted, so compare with S9 rather than B2.
# Run from the repo root after R/b_01: Rscript R/x_s3_mlC.R  -> results/b/x/s3_mlC_2026-11-23.csv
suppressPackageStartupMessages(library(lme4))
D <- utils::read.csv("data/derived/b_res_cc.csv")
D <- D[order(D$SCHID), ]
ctl <- c("PRIV", "TCSH", "DISC", "COGA"); items <- c("IRC1", "IRC2", "IRC3")
stopifnot(!anyNA(D[, c("SESW", "SESB", "OTLW", "OTLB", "ICTR", ctl, items)]))
grp <- split(seq_len(nrow(D)), D$SCHID)
# Precomputed per-school pieces (speed): design for a (terms without eta), SESW, SESB, ICTR, items.
XA <- cbind(1, D$SESB, D$OTLB, as.matrix(D[, ctl]), D$SESW, D$SESB * D$SESW, D$OTLW)
SCH <- lapply(grp, function(ix) list(ix = ix, n = length(ix), XA = XA[ix, , drop = FALSE], sesw = D$SESW[ix], sesb = D$SESB[ix],
                                     ictr = D$ICTR[ix], x = unlist(D[ix[1], items]), z = cbind(1, D$SESW[ix])))

par_names <- function(model) c("g00", "g01_SESB", "g02_OTLB", paste0("g0c_", ctl), "g10", "g12_SESB", "g20_OTLW",
  "g03_ICT", "g11_ICT", if (model != "A") "g04_bridge", "lt00", "lt10", "lt11", "ls2",
  if (model != "obs") c(paste0("nu", 1:3), paste0("lam", 1:3), paste0("lth", 1:3)))

negll <- function(p, model, y) {
  names(p) <- par_names(model)
  L <- matrix(c(exp(p["lt00"]), p["lt10"], 0, exp(p["lt11"])), 2); Tm <- L %*% t(L); s2 <- exp(p["ls2"])
  g04 <- if (model == "A") 0 else p["g04_bridge"]
  if (model != "obs") { lam <- p[paste0("lam", 1:3)]; nu <- p[paste0("nu", 1:3)]; Th <- diag(exp(p[paste0("lth", 1:3)])) }
  ga <- p[c("g00", "g01_SESB", "g02_OTLB", paste0("g0c_", ctl), "g10", "g12_SESB", "g20_OTLW")]
  ll <- 0
  for (g in SCH) {
    n <- g$n; a <- drop(g$XA %*% ga)
    b <- p["g03_ICT"] + g04 * g$sesb + p["g11_ICT"] * g$sesw
    V <- g$z %*% Tm %*% t(g$z); diag(V) <- diag(V) + s2
    if (model == "obs") { S <- V; v <- y[g$ix] - a - b * g$ictr }
    else { S <- rbind(cbind(V + tcrossprod(b), tcrossprod(b, lam)), cbind(tcrossprod(lam, b), tcrossprod(lam) + Th))
           v <- c(y[g$ix] - a, g$x - nu) }
    R <- tryCatch(chol(S), error = function(e) NULL); if (is.null(R)) return(1e10)
    w <- backsolve(R, v, transpose = TRUE)
    ll <- ll - sum(log(diag(R))) - 0.5 * sum(w^2) - 0.5 * length(v) * log(2 * pi)
  }
  -ll
}

start <- function(model, y) {
  D$Y <- y; D$SBXI <- D$SESB * D$ICTR
  m <- lmer(Y ~ SESB + OTLB + PRIV + TCSH + DISC + COGA + SESW + SESW:SESB + OTLW + ICTR + SESW:ICTR + SBXI + (1 + SESW | SCHID),
            data = D, REML = FALSE, control = lmerControl(calc.derivs = FALSE))
  f <- fixef(m); vc <- VarCorr(m)$SCHID; Lc <- t(chol(vc + diag(1e-6, 2)))
  p <- c(f[c("(Intercept)", "SESB", "OTLB", ctl, "SESW", "SESB:SESW", "OTLW", "ICTR", "SESW:ICTR")], if (model != "A") f["SBXI"],
         log(Lc[1, 1]), Lc[2, 1], log(Lc[2, 2]), log(sigma(m)^2))
  if (model != "obs") { X <- D[!duplicated(D$SCHID), items]
    p <- c(p, colMeans(X), sqrt(diag(cov(X)) * .7), log(diag(cov(X)) * .3)) }
  list(p = unname(p), lmer = m)
}

fit <- function(model, k) {
  y <- D[[paste0("CRE", k)]] * 10                                   # PV/10 as in Mplus; reported in points
  s <- start(model, y)
  o <- optim(s$p, negll, model = model, y = y, method = "BFGS", control = list(maxit = 2000, reltol = 1e-12))
  H <- optimHess(o$par, negll, model = model, y = y); se <- sqrt(diag(solve(H)))
  out <- data.frame(model = model, k = k, param = par_names(model), est = o$par, se = se, conv = o$convergence, loglik = -o$value)
  if (model == "obs") out$lmer_loglik <- as.numeric(logLik(s$lmer))
  if (model != "obs") {                                              # omega of the factor
    p <- stats::setNames(o$par, par_names(model)); l <- p[paste0("lam", 1:3)]; th <- exp(p[paste0("lth", 1:3)])
    out <- rbind(out[, 1:7], data.frame(model = model, k = k, param = "omega", est = sum(l)^2 / (sum(l)^2 + sum(th)), se = NA,
                                         conv = o$convergence, loglik = -o$value)) }
  out
}

jobs <- expand.grid(k = 1:5, model = c("obs", "A", "C"), stringsAsFactors = FALSE)
all <- parallel::mclapply(seq_len(nrow(jobs)), function(i) fit(jobs$model[i], jobs$k[i]), mc.cores = parallel::detectCores())
res <- do.call(rbind, lapply(all, function(x) x[, 1:7]))
val <- all[[1]]; message(sprintf("Validation PV1: own ML loglik %.4f vs lme4 ML %.4f", val$loglik[1], val$lmer_loglik[1]))
key <- c("g11_ICT", "g04_bridge", "g03_ICT", "g12_SESB", "omega")
pool <- do.call(rbind, lapply(split(res[res$param %in% key, ], list(res$model[res$param %in% key], res$param[res$param %in% key]), drop = TRUE), function(r) {
  q <- mean(r$est); U <- mean(r$se^2); B <- stats::var(r$est); Tv <- U + 1.2 * B
  sc <- if (r$param[1] == "omega") 1 else 10
  data.frame(model = r$model[1], param = r$param[1], est_points = q * sc, se_points = sqrt(Tv) * sc, z = q / sqrt(Tv), all_converged = all(r$conv == 0)) }))
pool <- pool[order(pool$param, pool$model), ]
pool$validation <- sprintf("obs PV1: loglik %.3f (own) vs %.3f (lme4)", val$loglik[1], val$lmer_loglik[1])
utils::write.csv(pool, "results/b/x/s3_mlC_2026-11-23.csv", row.names = FALSE)
print(pool[, 1:6], row.names = FALSE, digits = 3)
