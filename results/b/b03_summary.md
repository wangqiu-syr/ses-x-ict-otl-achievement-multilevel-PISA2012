# Phase B results so far: B0, B1, B2 (part of Report 3)

Built by `R/b_03_models_mplus.R` on 2026-11-24. The analysis plan was fixed in `docs/spec_phase_b.md` and frozen at commit `b78a414` before any model was fitted. **Phase B is not preregistered.**

Mplus runs: 180. Passed check E1 (normal termination; no SE, positive-definiteness or saddle-point warning): 174 at the first attempt, 6 after a retry (spec section 9, E1/E2: tighter convergence criteria; then τ01 fixed to 0), 0 failed and are left out of pooling.
Pooled cells with fewer than 5 PVs are flagged with their m in `results/b/b03_pooled.csv`.

Estimates are pooled over the 5 PVs (Rubin's rules, Barnard–Rubin df). Coefficients are in PISA points per SD of the predictor; `std` divides by the outcome's weighted US SD.

## H1: ICT resources × student SES, digital reading (B2)

- γ11 = -0.50 PISA points (SE 1.44; std -0.006), df 105, one-sided p = 0.6362. **H1 is not supported** (rule: one-sided p < .025, spec section 7).
- H2 (digital vs. print, joint model B2-J) is tested only if H1 is supported; B2-J is the next script.

## γ11 across outcomes and ICT measures (H3, exploratory; BH over 12 tests)

| Outcome | ICT | γ11 (points) | SE | std | df | p (two-sided) | BH q | FMI |
|---|---|---|---|---|---|---|---|---|
| digital reading | res | -0.50 | 1.44 | -0.006 | 105 | 0.728 | 0.999 | 0.09 |
| print reading | res | -0.69 | 1.55 | -0.008 | 68 | 0.656 | 0.999 | 0.17 |
| mathematics | res | -0.92 | 1.67 | -0.010 | 41 | 0.585 | 0.999 | 0.27 |
| science | res | -0.30 | 1.93 | -0.003 | 29 | 0.876 | 0.999 | 0.35 |
| computer-based mathematics | res | -0.88 | 1.50 | -0.010 | 96 | 0.561 | 0.999 | 0.10 |
| problem solving | res | -0.42 | 1.81 | -0.004 | 22 | 0.820 | 0.999 | 0.42 |
| digital reading | use | 0.51 | 1.51 | 0.006 | 85 | 0.735 | 0.999 | 0.14 |
| print reading | use | -0.09 | 1.73 | -0.001 | 52 | 0.959 | 0.999 | 0.23 |
| mathematics | use | -0.42 | 1.35 | -0.005 | 124 | 0.756 | 0.999 | 0.05 |
| science | use | -0.08 | 1.56 | -0.001 | 60 | 0.958 | 0.999 | 0.20 |
| computer-based mathematics | use | 0.00 | 1.63 | 0.000 | 93 | 0.999 | 0.999 | 0.12 |
| problem solving | use | 0.82 | 1.96 | 0.009 | 80 | 0.675 | 0.999 | 0.15 |

## ICC per outcome (B0)

| Outcome | ICT file | ICC |
|---|---|---|
| digital reading | res | 0.411 |
| print reading | res | 0.250 |
| mathematics | res | 0.217 |
| science | res | 0.221 |
| computer-based mathematics | res | 0.322 |
| problem solving | res | 0.307 |
| digital reading | use | 0.402 |
| print reading | use | 0.245 |
| mathematics | use | 0.217 |
| science | use | 0.219 |
| computer-based mathematics | use | 0.326 |
| problem solving | use | 0.304 |

## Bridge estimate γ04 (school-mean SES × ICT on mean achievement; reported, not tested) and slope variance τ11

| Outcome | ICT | γ04 (points) | SE | τ11 (points²) |
|---|---|---|---|---|
| digital reading | res | 1.72 | 6.63 | 18.10 |
| print reading | res | 2.36 | 4.08 | 16.34 |
| mathematics | res | 6.37 | 5.31 | 15.32 |
| science | res | 3.67 | 5.64 | 23.08 |
| computer-based mathematics | res | 6.73 | 6.34 | 26.24 |
| problem solving | res | 8.72 | 9.64 | 7.84 |
| digital reading | use | 8.33 | 8.79 | 19.70 |
| print reading | use | -4.65 | 5.26 | 14.58 |
| mathematics | use | -3.69 | 5.92 | 16.12 |
| science | use | -2.53 | 5.69 | 24.98 |
| computer-based mathematics | use | -2.13 | 7.76 | 25.10 |
| problem solving | use | -0.68 | 8.66 | 6.96 |

Every pooled quantity is in `results/b/b03_pooled.csv`; every parameter of every run is in `results/b/b03_estimates.csv`.
