# Mplus–WeMix cross-check (check E3)

Built by `R/b_05_wemix_crosscheck.R` on 2026-11-23. B1 and B2 on complete cases; digital and print reading × ICT resources and ICT use × 5 PVs. WeMix 4.0.4, conditional weights as given (C2); Mplus scale Y = PV/10; Mplus values at printed precision.

| Quantity | Compared | Within tolerance | Largest |difference| | SEs within 10% (fixed effects) |
|---|---|---|---|---|
| fixed | 460 | 459 | 0.021 | 460 of 460 (max 0.07) |
| sigma2_tau00 | 80 | 74 | 0.098 |  |
| tau11_tau01 | 40 | 24 | 0.164 |  |

Tolerances (spec section 9): fixed effects |Δ| ≤ 0.05 × SE; σ², τ00 within 2%; τ11, τ01 within 10% (or |Δ| ≤ 0.05 when below 0.5 on this scale); SEs within 10%.

## Verdict on γ11 (B2 only; pooled one-sided p, H1 rule p < .025)

| Outcome, ICT | WeMix p | Mplus p | Same verdict |
|---|---|---|---|
| CRE res | 0.903 | 0.899 | TRUE |
| CRE use | 0.815 | 0.815 | TRUE |
| REA res | 0.905 | 0.902 | TRUE |
| REA use | 0.864 | 0.863 | TRUE |

Rows outside tolerance are listed in `results/b/b05_crosscheck.csv` (`pass_est`, `pass_se`). Per spec, Mplus stays primary and any gap is a reported deviation.
