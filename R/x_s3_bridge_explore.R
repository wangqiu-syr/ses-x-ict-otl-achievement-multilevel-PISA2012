# Exploratory (not part of the frozen plan, not a deviation): ingredients for choosing the bridge term in S3
# option 1 (A = leave out, B = SESB x ICTR observed, C = SESB x eta latent). Uses only the school-level ICT items,
# SES, and the B2 pooled estimates already in results/b/b03_pooled.csv. No new outcome model is fitted.
# Needs: the .sav and data/derived/ from R/b_01; R packages haven, lavaan, lme4.
# Run from the repository root: Rscript R/x_s3_bridge_explore.R   -> results/b/x/s3_bridge_numbers_2026-11-23.csv
suppressPackageStartupMessages({ library(haven); library(lavaan); library(lme4) })
source(file.path("R", "b_measures.R"))
sav <- "data/raw/pisa2012/user_sav/US_PISA_2012_STSCH.sav"

d <- read_sav(sav)
sid <- suppressWarnings(as.integer(as.character(d$SCHOOLID)))
if (anyNA(sid)) sid <- match(as.character(d$SCHOOLID), unique(as.character(d$SCHOOLID)))
it <- b_ict_items(d); it$SCHID <- sid
it <- it[!duplicated(it$SCHID), c("SCHID", "ICTRES_COMP", "ICTRES_NET", "ICTRES_SOFT")]
names(it)[2:4] <- c("IRC1", "IRC2", "IRC3")

A <- utils::read.csv("data/derived/b_res_fiml.csv")               # H1 analysis file (139 schools)
S <- A[!duplicated(A$SCHID), c("SCHID", "W2", "SESB", "OTLB", "ICTR", "PRIV", "TCSH", "DISC", "COGA")]
S <- merge(S, it, by = "SCHID"); stopifnot(nrow(S) == 139, !anyNA(S[, c("IRC1", "IRC2", "IRC3")]))

wcor <- function(x, y, w) { mx <- wmean(x, w); my <- wmean(y, w)
  sum(w * (x - mx) * (y - my)) / sqrt(sum(w * (x - mx)^2) * sum(w * (y - my)^2)) }
out <- list(); put <- function(k, v) out[[k]] <<- v

# 1. One-factor CFA of the 3 items (school level), weighted by W2 and unweighted
cfa1 <- function(wt) {
  f <- cfa("eta =~ IRC1 + IRC2 + IRC3", data = S, std.lv = TRUE, estimator = "MLR",
           sampling.weights = if (wt) "W2" else NULL)
  pe <- parameterEstimates(f); l <- pe$est[pe$op == "=~"]; th <- pe$est[pe$op == "~~" & pe$lhs != "eta" & pe$lhs == pe$rhs]
  c(lambda = l, theta = th, omega = sum(l)^2 / (sum(l)^2 + sum(th)), converged = lavInspect(f, "converged"))
}
cw <- cfa1(TRUE); cu <- cfa1(FALSE)
for (n in names(cw)) { put(paste0("cfa_w_", n), cw[[n]]); put(paste0("cfa_unw_", n), cu[[n]]) }
r_items <- cor(S[, c("IRC1", "IRC2", "IRC3")])
put("r_IRC1_IRC2", r_items[1, 2]); put("r_IRC1_IRC3", r_items[1, 3]); put("r_IRC2_IRC3", r_items[2, 3])
k <- 3; put("alpha_unw", k / (k - 1) * (1 - sum(diag(cov(S[, c("IRC1", "IRC2", "IRC3")]))) / sum(cov(S[, c("IRC1", "IRC2", "IRC3")]))))

# 2. Reliability of ICTR net of SESB (slope equation: s ON ICT SESB) and net of all intercept-equation predictors
rho <- cw[["omega"]]
r <- wcor(S$ICTR, S$SESB, S$W2); put("r_ICTR_SESB", r)
rho_xz <- (rho - r^2) / (1 - r^2); put("rho_x_given_SESB", rho_xz)
cc <- stats::complete.cases(S[, c("ICTR", "SESB", "OTLB", "PRIV", "TCSH", "DISC", "COGA")])
R2 <- summary(lm(ICTR ~ SESB + OTLB + PRIV + TCSH + DISC + COGA, data = S[cc, ], weights = W2))$r.squared
put("R2_ICTR_on_L2", R2); put("rho_x_given_L2", (rho - R2) / (1 - R2))

# 3. Reliability of the school-mean SES (SESB) from the unweighted ICC of SES and the cluster sizes
st <- A[!is.na(A$SESW), ]; st$SES <- st$SESW + st$SESB
m0 <- lmer(SES ~ 1 + (1 | SCHID), data = st, REML = TRUE); vc <- as.data.frame(VarCorr(m0))$vcov
icc <- vc[1] / sum(vc); nbar <- mean(table(st$SCHID)); rho_s <- nbar * icc / (1 + (nbar - 1) * icc)
put("ICC_SES", icc); put("n_bar", nbar); put("rho_SESB", rho_s)

# 4. Reliability of the bridge product (Bohrnstedt & Marwell 1978, centred, bivariate normal)
put("rho_product_B_SESB_x_ICTR", (rho_s * rho + r^2) / (1 + r^2))
put("rho_product_if_SESB_perfect", (1 * rho + r^2) / (1 + r^2))

# 5. Back-of-envelope corrections of the B2 pooled estimates (digital reading, ICT resources)
b2 <- utils::read.csv("results/b/b03_pooled.csv"); b2 <- b2[b2$model == "b2" & b2$outcome == "CRE" & b2$ict == "res", ]
g <- function(q, c) b2[b2$quantity == q, c]
put("B2_gamma11", g("gamma11_ICTxSESW", "est")); put("B2_gamma11_se", g("gamma11_ICTxSESW", "se"))
put("B2_gamma04", g("gamma04_SESBxICT", "est")); put("B2_gamma04_se", g("gamma04_SESBxICT", "se"))
put("A_gamma11_approx", g("gamma11_ICTxSESW", "est") / rho_xz); put("A_gamma11_se_approx", g("gamma11_ICTxSESW", "se") / rho_xz)
put("C_gamma04_approx", g("gamma04_SESBxICT", "est") / out$rho_product_B_SESB_x_ICTR)

res <- data.frame(quantity = names(out), value = round(unlist(out), 4))
utils::write.csv(res, "results/b/x/s3_bridge_numbers_2026-11-23.csv", row.names = FALSE)
print(res, row.names = FALSE)
