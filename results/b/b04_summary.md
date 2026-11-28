# Phase B results: B2-J, B3 and sensitivity analyses (part of Report 3)

Built by `R/b_04_models_more.R` on 2026-11-24. Plan frozen at commit `b78a414`; **not preregistered**. Deviations: `results/b/deviations.md`.

Mplus runs: 176. Passed check E1 (normal termination; no SE, positive-definiteness or saddle-point warning): 160 at the first attempt, 16 after a retry (E1/E2: tighter convergence; then τ01 fixed to 0), 0 failed and are left out of pooling.
Pooled rows with fewer than 5 PVs show their m in `results/b/b04_pooled.csv`. S12: Mplus notes that STRAT (student–teacher ratio) has a z-score above 10 in one school; it is a sensitivity control and is kept, untrimmed (spec: no outlier removal).

## H2: digital vs. print reading (B2-J; reported, not tested, because H1 was not supported)

| Quantity | Estimate (points) | SE | df | p (two-sided) |
|---|---|---|---|---|
| delta | 0.04 | 0.79 | 52 | 0.956 |
| gamma11_digital | -0.57 | 1.42 | 109 | 0.691 |
| gamma11_print | -0.61 | 1.54 | 70 | 0.694 |

H2 was not tested because H1 was not supported (fixed sequence, spec section 7; the authors kept the plan on 2026-11-22). Δ = 0.04 points (95% CI -1.54 to 1.63); one-sided p = 0.48 had it been tested.

## Sensitivity of γ11 for the H1 cell (digital reading, ICT resources)

| Analysis | γ11 (points) | SE | df | p (two-sided) | FMI |
|---|---|---|---|---|---|
| S2 complete cases | -2.55 | 1.97 | 79 | 0.201 | 0.14 |
| S3/B3 ICT resources as a latent factor (bridge SESB × factor) | -0.94 | 1.57 | 116 | 0.550 | 0.06 |
| S3-ref: B2 with labelled paths (observed ICT and bridge) | -0.50 | 1.44 | 105 | 0.729 | 0.09 |
| S4 other OTL measure (optl) | -1.38 | 1.49 | 110 | 0.358 | 0.07 |
| S4 other OTL measure (exp) | -1.08 | 1.50 | 100 | 0.475 | 0.10 |
| S4 other OTL measure (exa) | -1.36 | 1.48 | 104 | 0.362 | 0.09 |
| S5 no OTL | -1.27 | 1.48 | 105 | 0.395 | 0.09 |
| S6 no γ12 | -0.21 | 1.49 | 107 | 0.889 | 0.08 |
| S7 computer-test takers only | -1.01 | 1.84 | 62 | 0.585 | 0.19 |
| S8 school weights only | -0.57 | 1.46 | 100 | 0.699 | 0.10 |
| S9 unweighted | 0.47 | 1.19 | 116 | 0.692 | 0.06 |
| S10 net of print reading (within schools) | -0.10 | 0.71 | 86 | 0.890 | 0.13 |
| S11 controls also moderate the slope | -0.39 | 1.54 | 123 | 0.798 | 0.04 |
| S12 extra controls | -0.54 | 1.43 | 101 | 0.706 | 0.09 |

## B3 indirect effects of SES via OTL (observed school means; exploratory) and the reliability of the ICT factor

- S3/B3 ICT resources as a latent factor (bridge SESB × factor), ind_within: 3.67 points (SE 0.72).
- S3/B3 ICT resources as a latent factor (bridge SESB × factor), ind_between: 54.69 points (SE 14.64).
- S3/B3 ICT resources as a latent factor (bridge SESB × factor), omega: 0.79 (SE 0.07).
- S3/B3 ICT resources as a latent factor (bridge SESB × factor), gamma04_bridge: 2.95 points (SE 6.60).
- S3-ref: B2 with labelled paths (observed ICT and bridge), ind_within: 3.68 points (SE 0.72).
- S3-ref: B2 with labelled paths (observed ICT and bridge), ind_between: 53.61 points (SE 13.83).
- S3-ref: B2 with labelled paths (observed ICT and bridge), gamma04_bridge: 1.71 points (SE 6.63).

## S1: ESCS instead of the SES composite, all 12 cells

| Cell | γ11 (points) | SE | p (two-sided) |
|---|---|---|---|
| cre_res | 0.38 | 1.65 | 0.819 |
| cre_use | 1.49 | 1.75 | 0.397 |
| rea_res | 0.98 | 1.73 | 0.577 |
| rea_use | 0.74 | 2.16 | 0.733 |
| mat_res | 0.64 | 1.87 | 0.735 |
| mat_use | 0.88 | 1.89 | 0.643 |
| sci_res | 1.13 | 2.20 | 0.614 |
| sci_use | 1.61 | 2.14 | 0.452 |
| cma_res | 0.80 | 1.56 | 0.610 |
| cma_use | 0.51 | 1.93 | 0.794 |
| cpr_res | 1.35 | 2.18 | 0.543 |
| cpr_use | 1.56 | 2.32 | 0.503 |

## Check E4 (weights): largest |difference| between Mplus's own scaling and the R-scaled B1 run: 0.000 (Mplus scale, printed precision .001)

The complete-case runs (`cc_*`) are the Mplus half of the Mplus–WeMix cross-check; `R/b_05` compares them with WeMix.
