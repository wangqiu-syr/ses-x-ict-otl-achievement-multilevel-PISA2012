# Measurement error in the PISA 2012 ICT resources measure: why, how it was corrected, and what it changed

Phase B, sensitivity analysis S3 (deviation 3). Written 2026-11-24, after the S3 runs on the laptop (`mplus/b4/s3_*`, `s3r_*`; pooled in `results/b/b04_pooled.csv`). Background: `from_code/s3_math_2026-11-23.md`, `from_code/s3_bridge_ABC_2026-11-23.md`. Plan frozen at commit `b78a414`; not preregistered.

## 1. Why the ICT measure carries measurement error

**The measure.** ICT resources (`ICTR`, used for H1 and H2) is the mean of three items from the PISA 2012 school questionnaire, answered once per school by the principal: "Is your school's capacity to provide instruction hindered by any of the following?"

| Item | Content | Response | In the data |
|---|---|---|---|
| SC14Q07 | Shortage or inadequacy of computers for instruction | 1 not at all … 4 a lot | `IRC1` = 5 − item |
| SC14Q08 | Lack or inadequacy of Internet connectivity | same | `IRC2` |
| SC14Q09 | Shortage or inadequacy of computer software for instruction | same | `IRC3` |

All three are required; the mean is z-scored across the 139 schools of the H1 file (weighted by `W_FSCHWT`). Higher = fewer reported shortages.

**Sources of error.**
1. **Few, coarse items.** Three 4-point ratings; each answer mixes the school's true ICT provision with item-specific noise (how the principal reads "inadequacy", which item comes to mind).
2. **One informant.** A single principal per school: no averaging over raters, so rater idiosyncrasies stay in the score.
3. **Perception, not inventory.** The items ask whether shortages *hinder instruction*, which depends on expectations and plans as well as equipment. This is a validity issue (systematic error) and is *not* what the correction below fixes.

**Why it matters for H1.** ICT is the moderator of the SES slope. Random error in a predictor attenuates its coefficient toward zero. A null γ11 could therefore, in principle, be a real moderation hidden by an unreliable ICT measure. Spec section 3.6 planned a latent ICT factor for this reason (S3/B3).

## 2. The model: ICT as a latent factor at the school level

Notation: student *i*, school *j*; SESW = within-school SES (group-mean centred), SESB = school-mean SES; *s* = random SES slope.

**Measurement model (between level only, because the items are school constants):**

$$x_{kj} = \nu_k + \lambda_k\,\eta_j + \delta_{kj},\qquad \eta_j\sim N(0,1),\quad \delta_{kj}\sim N(0,\theta_k),\quad k = 1,2,3,$$

with $\delta_{kj}$ independent of each other, of $\eta_j$ and of the other predictors (classical test theory, congeneric items, loadings free). $\eta_j$ is "true" ICT resources on a z-scale; the observed composite is $\mathrm{ICTR}_j \propto \sum_k x_{kj}$.

**Reliability of the composite (McDonald's ω):**

$$\omega = \frac{(\sum_k\lambda_k)^2}{(\sum_k\lambda_k)^2 + \sum_k\theta_k}.$$

**Structural model (B2 with η in place of ICTR):**

$$Y_{ij} = Y^b_j + s_j\,\mathrm{SESW}_{ij} + b_w\,\mathrm{OTLW}_{ij} + e_{ij},\qquad \mathrm{OTLW}_{ij} = a_w\,\mathrm{SESW}_{ij} + e^O_{ij}$$

$$s_j = \gamma_{10} + \gamma_{11}\,\eta_j + \gamma_{12}\,\mathrm{SESB}_j + u_{1j}$$

$$Y^b_j = \gamma_{00} + \gamma_{01}\mathrm{SESB}_j + b_b\,\mathrm{OTLB}_j + \gamma_{03}\,\eta_j + \gamma_{04}\,(\mathrm{SESB}_j\,\eta_j) + \boldsymbol\gamma_{0c}'\mathbf C_j + u_{0j},\qquad \mathrm{OTLB}_j = a_b\,\mathrm{SESB}_j + \dots$$

γ11 (the H1 term) and γ04 (the bridge, ICT × school-mean SES) both use η, so both are corrected. The indirect effects $a_w b_w$ and $a_b b_b$ (SES → OTL → achievement) are defined in `MODEL CONSTRAINT`.

**Estimation (Mplus, `mplus/b4/s3_cre_res_pv*.inp`):** `TYPE = TWOLEVEL RANDOM; ESTIMATOR = MLR; ALGORITHM = INTEGRATION`, weights as B2 (`WEIGHT`, `BWEIGHT`, R-scaled). `ICTF BY IRC1* IRC2 IRC3; ICTF@1;` and the latent product `SXE | ICTF XWITH SESB;`. The product of a latent and an observed variable makes the likelihood non-normal in η, so Mplus integrates over η numerically (latent moderated structural equations; Klein & Moosbrugger, 2000), over **one** dimension. Five plausible values, pooled by Rubin's rules (Barnard–Rubin df).

**Reference run S3-ref:** the same model (same paths, same weights, same sample) with the observed `ICTR` and the observed product `SESB × ICTR`. So **S3 − S3-ref isolates the measurement-error correction**; nothing else differs.

## 3. How the correction works, and at which level

**Attenuation.** If ICT is measured with reliability ρ and enters a regression with other predictors **z**, the coefficient of the observed score is shrunk by the reliability *net of* **z**:

$$\gamma^{\text{obs}} \approx \rho_{x\mid z}\,\gamma,\qquad \rho_{x\mid z} = \frac{\rho - R^2_{x\cdot z}}{1 - R^2_{x\cdot z}},$$

where $R^2_{x\cdot z}$ is the share of ICT's variance explained by the other predictors. The factor model removes the error variance $\sum\theta_k$ from the predictor, which undoes the shrinkage. Because the uncertainty about η is carried into the model, the SE grows too: to a first approximation estimate and SE are both divided by $\rho_{x\mid z}$, so *z* barely changes. The correction answers "how large would γ11 be without random error in ICT", not "would H1 become significant".

**Values before the run** (139 schools; `from_code/s3_bridge_ABC_2026-11-23.md`): weighted loadings .52, .61, .68 (standardized), residual variances .54, .13, .20 (no Heywood case), **ω = .79**; r(ICTR, SESB) = .07; $\rho_{x\mid z}$ = .79 in the slope equation and .74 against all intercept predictors. Expected S3 γ11 ≈ −0.50 / .79 ≈ −0.64 (SE ≈ 1.8). For the product term (option B), reliability $(\rho_X\rho_Z + r^2)/(1+r^2)$ = .72 (Bohrnstedt & Marwell, 1978).

**What is corrected, and at which level.**

| Variable | Level | Error | Handled in Phase B? |
|---|---|---|---|
| ICT resources | 2 (school) | random item error, one principal | **Yes, S3** (latent factor; γ11, γ03, γ04 corrected) |
| ICT resources | 2 | validity: perceived "hindrance" vs actual provision | No (no second source in PISA 2012; RATCMP15 was dropped in Phase A) |
| Achievement | 1 (student) | test measurement error | Yes, by design: 5 plausible values, Rubin pooling (all models) |
| SES composite | 1 | error in books, HISCED, HOMEPOS | No (S1 swaps in ESCS; SES is not modelled as latent) |
| School-mean SES, OTL (SESB, OTLB) | 2 | sampling error of a mean of ~32 students | No; reliability of SESB ≈ .91 (ICC .25, n̄ 32). Latent centring (Lüdtke et al., 2008) would need the Bayes estimator under a random slope (rejected option 3, `from_code/s3_options_2026-11-23.md`) |

So S3 corrects one specific error: random error in the school-level moderator.

## 4. Results (digital reading × ICT resources; 5 PVs; all 10 runs pass check E1)

| Quantity | S3: latent ICT | S3-ref: observed ICT | Ratio |
|---|---|---|---|
| γ11 (points) | **−0.94** (SE 1.57, df 116, p = .55) | −0.50 (SE 1.44, df 105) | 1.88 |
| γ11, 95% CI (points) | −4.05 to 2.17 | −3.35 to 2.35 | |
| γ11, 95% CI (SD; SD 89.0) | −0.046 to **0.024** | −0.038 to 0.026 | |
| z | −0.60 | −0.35 | |
| γ04 bridge (points) | 2.95 (SE 6.60) | 1.71 (SE 6.63) | 1.72 |
| τ11 (points²) | 11.6 (SE 12.8) | 17.2 (SE 29.6) | |
| ω of ICT | **.79** (SE .07) | — | |
| Indirect SES → OTL → Y, within | 3.67 (SE 0.72) | 3.68 (SE 0.72) | |
| Indirect, between | 54.7 (SE 14.6) | 53.6 (SE 13.8) | |

Per plausible value, S3 − S3-ref for γ11 is −0.21, −0.61, −0.35, −0.44, −0.60 points: the shift is consistent in direction, not noise in one PV. Mplus's ω (.79) matches the cloud CFA (.79, weighted).

**Reading.**
- **The correction worked as a model**: it converged without fallback, ω agrees with the independent CFA, and the parts of the model that do not involve ICT (indirect effects, γ10) are unchanged, as they should be.
- **The estimate moved more than the simple formula predicted** (×1.88 vs ×1.27 = 1/.79) and the SE less (×1.09 vs ×1.27). Reasons: (a) the factor weights the items by their loadings and error variances (item 1, computers, is the noisiest), so η is not just a rescaled ICTR but a slightly different combination; (b) the formula is a first-order approximation; (c) the shift, −0.44 points, is about 0.3 SE, small against the estimate's uncertainty.
- **The direction is away from H1.** Correcting for error makes γ11 more negative, not positive. H1 predicted γ11 > 0.

## 5. Was it worth it?

**Practically: small gain, moderate cost.**
- No verdict changed. H1 stays unsupported; the upper 95% limit after correction (0.024 SD) is still below the minimum detectable effect (0.048 SD). The H3 and sensitivity pattern is unchanged.
- Costs: one extra data step (`IRC1–IRC3` in `R/b_01`), numerical integration, a modelling decision (options A/B/C) and a logged deviation (3). The run itself was cheap (10 runs, one overnight batch).

**Theoretically: worth it, because it closes an alternative explanation.**
- The obvious objection to a null moderation with a 3-item principal rating is attenuation. S3 shows that removing random error does not reveal a positive γ11; if anything, the corrected estimate is further from H1. The null is not an artefact of unreliability.
- It also corrects the bridge γ04 (1.71 → 2.95, still null weighted), which the exploratory γ04 section (deviation 7) can cite.
- **Limits.** The correction assumes classical, uncorrelated errors and congeneric items; with three indicators the factor model is just-identified (no fit test). It does not touch validity: if principals' "hindrance" ratings track something other than the ICT that students meet, no reliability correction can fix that. It corrects level-2 error in ICT only; SES error at level 1 and sampling error in school means remain (section 3).

**Wording for Reports 3 and 4.** "Treating ICT resources as a latent factor (ω = .79) to correct for measurement error changed γ11 from −0.50 to −0.94 points (SE 1.57); the correction moved the estimate away from the hypothesized positive direction, and the upper 95% limit (0.024 SD) remained below the minimum detectable effect. Unreliability of the ICT measure does not explain the null result." (Exploratory sensitivity analysis S3; deviation 3.)

## References (to verify, check C4)
- Bohrnstedt, G. W., & Marwell, G. (1978). The reliability of products of two random variables. *Sociological Methodology, 9*, 254–273.
- Klein, A., & Moosbrugger, H. (2000). Maximum likelihood estimation of latent interaction effects with the LMS method. *Psychometrika, 65*(4), 457–474.
- Lüdtke, O., Marsh, H. W., Robitzsch, A., Trautwein, U., Asparouhov, T., & Muthén, B. (2008). The multilevel latent covariate model. *Psychological Methods, 13*(3), 203–229.
- McDonald, R. P. (1999). *Test theory: A unified treatment*. Erlbaum.
