# Report 1b: power for the cross-level interaction (Phase B)

Built by `R/b_02_power_mplus.R` on 2026-11-23. Spec: `docs/spec_phase_b.md`, section 8. Mplus Monte Carlo, unweighted. Replications per cell, as found in the Mplus outputs: requested 1000; completed 1000–1000.

**No outcome data are used.** The design uses only the number of students per school in the ICT resources sample (`res_fiml`, from `R/b_01`); every population value is assumed (spec section 8).

## Design

- 139 schools, 4460 students (students per school 14–40), OTL missing completely at random for 33% of students (FIML).
- Standardized outcome (total variance 1); SES a student z-score (between-school share .25); ICT a school z-score correlated .30 with school-mean SES.
- Within: SES slope .20 or .30 with a random slope (SD .05 or .10); OTL slope .15. Between: school-mean SES .50; the four other controls, as one composite, explain 10% of the intercept variance; ICT main effect 0; γ12 = 0.
- γ11 is in outcome SDs per SD of SES per SD of ICT. H1's decision rule is z > 1.96 (spec section 7), whose power is Mplus's two-sided count (`% Sig Coeff`). The one-sided α = .05 values come from the replications' mean and SD (normal approximation) and understate the false-positive rate when the SEs are too small.

## Power for γ11 (B2, one-sided α = .05)

| ICC | SES slope | slope SD | γ11 = 0.00 | γ11 = 0.02 | γ11 = 0.04 | γ11 = 0.06 | γ11 = 0.08 | γ11 = 0.10 |
|---|---|---|---|---|---|---|---|---|
| 0.20 | 0.20 | 0.05 | 0.05 | 0.33 | 0.78 | 0.98 | 1.00 | 1.00 |
| 0.20 | 0.20 | 0.10 | 0.05 | 0.29 | 0.70 | 0.95 | 1.00 | 1.00 |
| 0.20 | 0.30 | 0.05 | 0.05 | 0.34 | 0.80 | 0.98 | 1.00 | 1.00 |
| 0.20 | 0.30 | 0.10 | 0.05 | 0.30 | 0.72 | 0.95 | 1.00 | 1.00 |
| 0.24 | 0.20 | 0.05 | 0.05 | 0.34 | 0.80 | 0.98 | 1.00 | 1.00 |
| 0.24 | 0.20 | 0.10 | 0.05 | 0.30 | 0.72 | 0.95 | 1.00 | 1.00 |
| 0.24 | 0.30 | 0.05 | 0.05 | 0.35 | 0.81 | 0.98 | 1.00 | 1.00 |
| 0.24 | 0.30 | 0.10 | 0.05 | 0.31 | 0.74 | 0.96 | 1.00 | 1.00 |
| 0.30 | 0.20 | 0.05 | 0.05 | 0.36 | 0.82 | 0.99 | 1.00 | 1.00 |
| 0.30 | 0.20 | 0.10 | 0.05 | 0.31 | 0.74 | 0.96 | 1.00 | 1.00 |
| 0.30 | 0.30 | 0.05 | 0.05 | 0.37 | 0.84 | 0.99 | 1.00 | 1.00 |
| 0.30 | 0.30 | 0.10 | 0.05 | 0.32 | 0.76 | 0.97 | 1.00 | 1.00 |

## Minimum detectable γ11 (power ≥ .80)

| ICC | SES slope | slope SD | Two-sided false-positive count (γ11 = 0) | 95% coverage (γ11 = 0) | MDE, H1 rule z > 1.96 | MDE, one-sided α = .05 (approx.) |
|---|---|---|---|---|---|---|
| 0.20 | 0.20 | 0.05 | 0.072 | 0.928 | 0.049 | 0.042 |
| 0.20 | 0.20 | 0.10 | 0.076 | 0.924 | 0.053 | 0.048 |
| 0.20 | 0.30 | 0.05 | 0.071 | 0.929 | 0.048 | 0.040 |
| 0.20 | 0.30 | 0.10 | 0.077 | 0.923 | 0.052 | 0.047 |
| 0.24 | 0.20 | 0.05 | 0.070 | 0.930 | 0.048 | 0.040 |
| 0.24 | 0.20 | 0.10 | 0.077 | 0.923 | 0.052 | 0.047 |
| 0.24 | 0.30 | 0.05 | 0.070 | 0.930 | 0.047 | 0.039 |
| 0.24 | 0.30 | 0.10 | 0.075 | 0.925 | 0.051 | 0.046 |
| 0.30 | 0.20 | 0.05 | 0.071 | 0.929 | 0.046 | 0.039 |
| 0.30 | 0.20 | 0.10 | 0.074 | 0.926 | 0.051 | 0.045 |
| 0.30 | 0.30 | 0.05 | 0.072 | 0.928 | 0.044 | 0.038 |
| 0.30 | 0.30 | 0.10 | 0.074 | 0.926 | 0.050 | 0.044 |

## H2: Δ = γ11(digital) − γ11(print), joint model (one-sided α = .05)

Within-school residual r of the two outcomes .85; between-school r of intercepts .90 and of slopes .50; ICC .24; SES slope .20; no OTL in this model.

| slope SD | Δ | Power (one-sided) | Two-sided count | Replications completed |
|---|---|---|---|---|
| 0.05 | 0.00 | 0.05 | 0.05 | 1000 |
| 0.05 | 0.02 | 0.66 | 0.54 | 1000 |
| 0.05 | 0.04 | 0.99 | 0.98 | 1000 |
| 0.05 | 0.06 | 1.00 | 1.00 | 1000 |
| 0.10 | 0.00 | 0.05 | 0.05 | 1000 |
| 0.10 | 0.02 | 0.49 | 0.38 | 1000 |
| 0.10 | 0.04 | 0.94 | 0.89 | 1000 |
| 0.10 | 0.06 | 1.00 | 1.00 | 1000 |

## For the reports

- Report the MDE under H1's rule (z > 1.96) for ICC .24, slope .20 and slope SD .05 as the primary value, and the range across the variants.
- A non-significant H1 with γ11 below the MDE is inconclusive, not evidence of no moderation (spec section 7).
