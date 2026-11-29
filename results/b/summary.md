# Report 3: results (Phase B)

Built by `R/b_06_report3.R` on 2026-11-29 from the committed result files. The analysis plan (Report 2, `docs/prereg_osf.md`; spec `docs/spec_phase_b.md`) was frozen at commit `b78a414` before any model was fitted. **Phase B is not preregistered.** Changes since the freeze: 11 logged entries (row 0, the decision not to register, and the deviations), `results/b/deviations.md`.

## How to read this report

- **Units:** coefficients in PISA points per SD of the predictor (SES a student z-score, ICT a school z-score); `std` = points / the outcome's weighted US SD. γ11 in std units is outcome SDs per SD of SES per SD of ICT, the unit of the MDE.
- **Data:** primary H1 file 4,460 students in 139 schools (ICT resources sample), full information ML (FIML; students without OTL stay in); complete cases (S2): 2,841 students in 136 schools.
- **Weights:** primary weighted at both levels (conditional student weight, school weight; scaled). S8 school weights only, S9 unweighted. No replicate weights (robust SEs; a limitation).
- **Moderation terms:** γ11 = ICT × within-school SES (cross-level, level 2 × level 1; the hypothesis); γ12 = school-mean SES × within-school SES (control); γ04 = ICT × school-mean SES (between-school, level 2 × level 2; the bridge to Phase A).
- **Statistical significance:** H1 needs z > 1.96 (one-sided p < .025); H2 one-sided .05, only if H1 holds; H3 two-sided with BH (q = .05). Five plausible values pooled by Rubin's rules, Barnard–Rubin df.
- **Practical significance:** the minimum detectable γ11 (80% power, H1's rule) is 0.048 SD (0.044–0.053 across design variants), about 4.3 points for digital reading. The plan reports the MDE so that a null can be read; reading a null whose 95% CI excludes the MDE as evidence against a moderation of that size was added after the results (post hoc; deviation 9).

## Part A. Confirmatory

### H1: ICT resources × student SES, digital reading (B2)

| γ11 (points) | SE | std | df | one-sided p | 90% CI | 95% CI | 95% CI (std) |
|---|---|---|---|---|---|---|---|
| -0.50 | 1.44 | -0.006 | 105 | 0.636 | -2.89 to 1.88 | -3.35 to 2.35 | -0.038 to 0.026 |

**H1 is not supported.** The upper 95% limit (0.026 SD) is below the MDE (0.048 SD). Relative to the within-school SES slope in the same model (16.4 points per SD of SES), one SD more ICT resources changes the slope by -3% (95% CI -20% to 14%).

### H2: digital vs. print reading (B2-J)

Not tested, because H1 was not supported (fixed sequence, spec section 7). Reported: Δ = γ11(digital) − γ11(print) = 0.04 points (SE 0.79, df 52; 95% CI -1.54 to 1.63); one-sided p = 0.48 had it been tested.

## Part B. Exploratory

### H3: γ11 across six outcomes and two ICT measures (Figure 1)

| Outcome | ICT | γ11 (points) | SE | std | 95% CI (std) | df | p (two-sided) | BH q | FMI |
|---|---|---|---|---|---|---|---|---|---|
| digital reading | resources | -0.50 | 1.44 | -0.006 | -0.038 to 0.026 | 105 | 0.728 | 0.999 | 0.09 |
| print reading | resources | -0.69 | 1.55 | -0.008 | -0.041 to 0.026 | 68 | 0.656 | 0.999 | 0.17 |
| mathematics | resources | -0.92 | 1.67 | -0.010 | -0.048 to 0.027 | 41 | 0.585 | 0.999 | 0.27 |
| science | resources | -0.30 | 1.93 | -0.003 | -0.045 to 0.039 | 29 | 0.876 | 0.999 | 0.35 |
| computer-based mathematics | resources | -0.88 | 1.50 | -0.010 | -0.043 to 0.024 | 96 | 0.561 | 0.999 | 0.10 |
| problem solving | resources | -0.42 | 1.81 | -0.004 | -0.045 to 0.036 | 22 | 0.820 | 0.999 | 0.42 |
| digital reading | use | 0.51 | 1.51 | 0.006 | -0.028 to 0.040 | 85 | 0.735 | 0.999 | 0.14 |
| print reading | use | -0.09 | 1.73 | -0.001 | -0.039 to 0.037 | 52 | 0.959 | 0.999 | 0.23 |
| mathematics | use | -0.42 | 1.35 | -0.005 | -0.034 to 0.025 | 124 | 0.756 | 0.999 | 0.05 |
| science | use | -0.08 | 1.56 | -0.001 | -0.034 to 0.032 | 60 | 0.958 | 0.999 | 0.20 |
| computer-based mathematics | use | 0.00 | 1.63 | 0.000 | -0.037 to 0.037 | 93 | 0.999 | 0.999 | 0.12 |
| problem solving | use | 0.82 | 1.96 | 0.009 | -0.033 to 0.051 | 80 | 0.675 | 0.999 | 0.15 |

FMI = fraction of missing information: the share of the pooled sampling variance of γ11 that comes from the differences between the five plausible values (Rubin's rules; Barnard–Rubin df).

Sign pattern (counts at two decimals, not tested; spec section 7): resources 6 of 6 negative; use 2 positive, 3 negative, 1 at 0.00. None of the 12 (including the H1 cell) significant after BH (smallest q = 0.999). Every 95% CI lies inside ±0.051 SD.

![Figure 1](figures/fig1_gamma11_h3.png)

### Sensitivity of γ11, H1 cell (Figure 2)

| Analysis | γ11 (points) | SE | df | p (two-sided) |
|---|---|---|---|---|
| B2 (primary) | -0.50 | 1.44 | 105 | 0.728 |
| S1 ESCS instead of SES | 0.38 | 1.65 | 32 | 0.819 |
| S2 complete cases | -2.55 | 1.97 | 79 | 0.201 |
| S3 latent ICT factor (option C) | -0.94 | 1.57 | 116 | 0.550 |
| S3-ref observed ICT (B2 + paths) | -0.50 | 1.44 | 105 | 0.729 |
| S4a OTL = OTL_PT | -1.38 | 1.49 | 110 | 0.358 |
| S4b OTL = EXPUREM | -1.08 | 1.50 | 100 | 0.475 |
| S4c OTL = EXAPPLM | -1.36 | 1.48 | 104 | 0.362 |
| S5 no OTL | -1.27 | 1.48 | 105 | 0.395 |
| S6 no γ12 control | -0.21 | 1.49 | 107 | 0.889 |
| S7 computer-test takers only | -1.01 | 1.84 | 62 | 0.585 |
| S8 school weights only | -0.57 | 1.46 | 100 | 0.699 |
| S9 unweighted | 0.47 | 1.19 | 116 | 0.692 |
| S10 net of print reading | -0.10 | 0.71 | 86 | 0.890 |
| S11 controls also moderate the slope | -0.39 | 1.54 | 123 | 0.798 |
| S12 extra controls | -0.54 | 1.43 | 101 | 0.706 |

Weights (S8, S9), complete cases (S2), the SES measure (S1), OTL (S4, S5), the γ12 control (S6), the digital-test subsample (S7), print reading (S10) and further controls (S11, S12) leave γ11 null.
**S3 vs S3-ref (exploratory; deviation 3).** With ICT resources as a latent factor of its three items (ω = 0.79, SE 0.07), γ11 = -0.94 points (SE 1.57, p = 0.550); with the observed composite in the same model (S3-ref), -0.50 (SE 1.44). Correcting ICT for measurement error moves γ11 by -0.44 points, well inside its SE; H1's null stands. The bridge γ04: latent 2.95 (SE 6.60) vs observed 1.71 (SE 6.63).

**Indirect effects of SES via OTL (S3; observed centring):** within schools 3.67 points per SD of student SES (SE 0.72); between schools 54.69 points per SD of school-mean SES (SE 14.64). Part of the SES gap runs through opportunity to learn, mostly between schools. Not tested (exploratory).

![Figure 2](figures/fig2_sensitivity.png)

### Between-school moderation γ04 (exploratory; deviation 7; Figure 3)

γ04 is the interaction of ICT with school-mean SES on mean achievement. The plan keeps it in B2 as a control and lists it among the exploratory results; the weighted–unweighted contrast and the design check below were added after the results were known (deviation 7). No decision rests on them.

- **Weighted, 12 cells (B2; the analysis model):** -4.65 to 8.72 points, every |z| < 1.2; digital reading × resources 1.72 (SE 6.63; 95% CI -11.4 to 14.9). γ04 has no power analysis, so these weighted estimates are imprecise rather than evidence of no moderation.
- **Weighted sensitivity runs of that cell (S2–S12):** -0.96 to 7.47, every |z| < 1.1.
- **Unweighted (S9):** 8.99 (SE 4.36, df 125; 95% CI 0.4 to 17.6), z = 2.06, uncorrected and exploratory. It lies inside the weighted 95% CI, so the two are not clearly different.
- **A post hoc design check (unweighted lme4, complete cases, 2,824 students, 135 schools; `R/x_g04_design.R`):** adding urbanicity and school size leaves γ04 at 8.93; letting it depend on the log school weight gives -2.51 (SE 5.29) at the average weight, with weight × bridge -12.53 (SE 5.72). This is consistent with informative sampling (the unweighted value carried by over-represented, low-weight schools), but it rests on one post hoc check, so it is a hypothesis about the gap, not an established explanation. The weighted estimate remains the planned population estimate, and it is imprecise.

![Figure 3](figures/fig3_gamma04.png)

## Appendix A. Convergence (spec section 9, E1/E2)

- B0–B2 (`R/b_03`): 180 runs; 180 pass E1, 6 of them after a retry.
- B2-J, sensitivity, complete-case runs (`R/b_04`): 176 runs; 176 pass E1, 16 of them after a retry; failing or not yet run: none.

## Appendix B. Mplus–WeMix cross-check (E3; deviation 6)

Complete cases, B1 and B2, 40 Mplus runs vs WeMix: fixed effects 459 of 460 within tolerance; SEs within 10% in 460 of 460 (largest gap 7%). Variance components: see `results/b/b05_crosscheck.md`.

## Appendix C. Deviations

Counted against the plan frozen at commit `b78a414`. The full log, with dates and reasons, is `results/b/deviations.md`.

| # | Date | What changed | Decided after the H1 result? |
|---|---|---|---|
| 1 | 2026-11-22 | Mplus estimates read from the output file, with the outcome scaled as PV/10 for precision (instead of from `SAVEDATA`) | No |
| 2 | 2026-11-22 | Weight-scaling tolerance set at Mplus's printed precision (follows from 1) | No |
| 3 | 2026-11-22, rev. 2026-11-23 | S3: latent ICT factor with observed school means and a latent bridge product; the planned full latent model was infeasible under ML | Yes (sensitivity) |
| 4 | 2026-11-22 | S10: print reading entered as a group-mean-centred within-school covariate | Yes (exploratory) |
| 5 | 2026-11-22 | ESCS (S1) for all 12 cells; S2–S12 for the H1 cell only | No |
| 6 | 2026-11-22, final 2026-11-23 | Mplus–WeMix tolerances missed for some variance components (τ11, τ00); reported, Mplus primary | No |
| 7 | 2026-11-23 | Exploratory section on γ04: weighted–unweighted contrast and design-variable check | Yes (exploratory) |
| 8 | 2026-11-24 | Post hoc equivalence test of γ11 and a 10% SE-inflation check, added after internal review (reported in Report 4) | Yes (post hoc) |
| 9 | 2026-11-28 | Found by a consistency check of the reports against the frozen plan: convergence retries (τ01 = 0 in 2 non-H1 runs) not logged at the time; a null read against the MDE (relabelled post hoc); no ICT → OTL_b path in S3; pseudo-R², CIs for τ11 and a 90% CI for Δ not computed; pooling checked by a unit test only; versions partly recorded, no `renv.lock`; per-script result files | Part (b), the reading of a null (post hoc) |

Every pooled quantity: `results/b/b03_pooled.csv`, `results/b/b04_pooled.csv`.
