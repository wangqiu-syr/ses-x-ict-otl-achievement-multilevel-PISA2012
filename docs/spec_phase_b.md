# Spec: Phase B, multilevel tests of SES × school ICT moderation (PISA 2012, US)

**Status:** **confirmed by the user on 2026-11-21; plan frozen at commit `b78a414`; no preregistration (decision 1 changed 2026-11-22)** (drafted 2026-11-20; decisions in section 0, confirmation record in section 15). No model has been fitted.
- Order from here (see the flow chart, `docs/figures/phase_b_flowchart.png`):
  1. checks C1–C4 (section 11);
  2. data preparation, `R/b_01` (no outcome model);
  3. the power simulation (section 8), which uses the school sizes from `R/b_01` but no outcome;
  4. Report 1 (data and power), then the OSF preregistration (Report 2), with the minimum detectable effect; register it;
  5. B0, then the other models; Reports 3 and 4 (section 14).
- **Who runs what (user, 2026-11-21):** Code writes the R scripts and Mplus inputs; the user runs them on the laptop and returns the outputs.

Source: `from_code/phase_b_plan.md`. Phase A: `wangqiu-syr/ses-olt-achievement-TIMSS2011vsPISA2012`, report v0.1.0 (10.5281/zenodo.24407221).

## 0. Decisions

| # | Decision | Adopted | By |
|---|---|---|---|
| 1 | Preregister | **No** (the user, 2026-11-22; changed from yes). The analysis plan is frozen at commit `b78a414`, before any model was fitted, and the reports say so. They do not call the study preregistered. | user |
| 2 | Outcomes | **Confirmatory (H1, H2):** digital reading (`CREA`) and print reading (`READ`). **Exploratory (H3):** mathematics, science, computer-based mathematics and problem solving. | user |
| 3 | Missing OTL | **Primary:** FIML in Mplus. **Mplus–WeMix cross-check:** both programs fitted on complete cases. | user |
| 4 | SES | **Primary:** the SES composite. **Sensitivity:** ESCS. | user |
| 5 | Repo name | `ses-olt-achivement-multilevel-PISA2012` (renamed by the user, 2026-11-21). | user |
| 6 | Independent test | **No.** US PISA 2012 data only (section 10). | user |

## 1. What is already known about these data

The template asks for this, and it limits what the US test can show.
- **Same file as Phase A:** `US_PISA_2012_STSCH.sav`, 4,978 students in 162 schools.
- **Phase A results the authors have seen:** every result of the 96 school-level PLS-SEM models.
  - **Digital reading:** the school-level SES × ICT resources path was .11–.13 (p = .02–.05) with the SES composite, and .08–.10 (n.s.) with ESCS. BH q ≥ .36.
  - **Print reading:** .08–.11, n.s.
  - **Sign pattern:** the sign followed the kind of ICT: positive for resources in 24 of 24 cells, negative for use in 24 of 24.
  - **Data facts:** math ICC = .24 (A2 audit); r(PV1READ, PV1CREA) = .86 at student level.
- **Not yet seen:** no student-level or two-level model of an achievement outcome on SES, OTL or ICT has been fitted to these data. So no within-school SES slope and no cross-level term has been seen. Confirmed by the user, 2026-11-21.
- **What follows:**
  - H1 uses within-school SES variation, which Phase A averaged away. It is therefore not the same estimate as Phase A's.
  - But it uses the same schools, the same ICT measure and a hypothesis prompted by these data, so it is not an independent test.
  - There is no independent test (decision 6; section 10).

## 2. Hypotheses

Notation: model B2 (section 4); γ11 is the coefficient of ICT_j × SES_w,ij, the cross-level interaction.

- **H1 (confirmatory, directional):** for digital reading, school ICT resources steepen the within-school SES slope: γ11 > 0.
  - Primary specification: B2, ICT resources, SES composite, OTL = FAMCONC, FIML, weighted, pooled over 5 PVs.
- **H2 (confirmatory, directional):** the cross-level interaction is larger for digital than for print reading: Δ = γ11(CREA) − γ11(READ) > 0.
  - Tested in the joint model B2-J (section 4), same primary specification.
- **H3 (exploratory, two-sided):** the sign of γ11 depends on the kind of ICT, positive for resources and negative for use, across the six outcomes.
- **Bridge estimate (reported, not tested):** γ04, the school-mean SES × ICT term on the intercept in B2.
  - It is the two-level counterpart of Phase A's school-level estimate.
  - It is not a hypothesis, because it re-estimates Phase A's finding on the same schools.
  - It is reported next to γ11, because a between-school and a within-school interaction can differ, even in sign.

## 3. Data and measures

### 3.1 Data
- **File:** `data/raw/pisa2012/user_sav/US_PISA_2012_STSCH.sav`. SHA-256 `b95b4160…fcc818`, as in Phase A (check D0).
- **Computer-based subsample (check C1, [docs/check_c1_cba.md](check_c1_cba.md)):** the `CREA`, `CMAT` and `CPRO` PVs are present for all 4,978 students, but only 2,572 have a computer-based form (`FORMID`). So about 2,406 students' digital reading PVs come from PISA's conditioning model alone.
  - It matters for H1 and H2: an interaction missing from the conditioning model is biased toward zero for imputed students.
  - Not yet confirmed from the Technical Report: what the conditioning model contains, and the weights for the computer-based subsample.

### 3.2 Level 1 (students)
All measures are built by `R/b_measures.R`, which is copied unchanged from Phase A's `R/a2_01_prepare_pisa2012.R` (`f30a883`).

| Construct | Variable | Construction |
|---|---|---|
| SES, primary | `SES` | Weighted (`W_FSTUWT`) z-scores of ST28Q01 (books), HISCED and HOMEPOS. Mean of the available parts if ≥ 2 of 3, then re-standardized. |
| SES, sensitivity | `ESCS` | The PISA index, as is. |
| OTL, primary | `OTL` | FAMCONC: familiarity with math concepts (ST62), corrected for overclaiming. Missing for about 1/3 of students by design (rotated questionnaire). |
| OTL, sensitivity | `OTL_PT`, `EXPUREM`, `EXAPPLM` | OTL_PT: ST73–76 reversed, mean of ≥ 6 of 8 items. EXPUREM and EXAPPLM: the PISA indices (ST61). |
| Outcomes | PV1–PV5 of `CREA`, `READ` (confirmatory); `MATH`, `SCIE`, `CMAT`, `CPRO` (exploratory) | Analysed as PV/100, for numerical stability. Unstandardized results are reported in PISA points (× 100). |

FAMCONC and the other OTL measures are mathematics OTL. For reading, they are a stated proxy, as in Phase A.

### 3.3 Level 2 (schools)
| Construct | Variable | Construction |
|---|---|---|
| ICT resources (H1, H2) | `ICTRES` | Mean of SC14Q07–09 reversed (higher = fewer shortages). All 3 items are required. Then z-scored across the included schools, weighted by `W_FSCHWT`. RATCMP15 is not used, as in Phase A's Model 2. |
| ICT use (H3) | `ICTUSE` | Mean of SC13Q01–03 (share of schoolwork that needs the internet). All 3 items are required. z-scored the same way. |
| School-mean SES | `SES_b` | `W_FSTUWT`-weighted mean of `SES` over every student in the school with SES. Then grand-mean centred (`W_FSCHWT`-weighted). |
| School-mean OTL | `OTL_b` | The same, for `OTL`. |

### 3.4 Centring
- **Level 1:** SES and OTL are group-mean centred with the observed school means: SES_w,ij = SES_ij − SES_b,j (Enders & Tofighi, 2007). The same `SES_w` and `OTL_w` go to Mplus and to WeMix.
- **Latent centring** (Lüdtke et al., 2008) is used only in B3 and in sensitivity S3.
  - Observed means are biased when few students per school have OTL. S3 shows how much that matters.

### 3.5 Inclusion
- **Schools:** the Phase A rule, exactly as Phase A's `R/a2_01` applied it. A school needs:
  - ≥ 10 students with FAMCONC;
  - school means of SES, OTL, ESCS and the math PVs;
  - complete ICT items for the ICT measure in the model.
  - **For ICT resources, Phase A also required RATCMP15** to be present (its Model 2 file held RATCMP15, which was later dropped as an indicator). Keeping that condition reproduces the 139 schools. *Clarified 2026-11-21, while writing `R/b_01`; Report 1a gives the number of schools without the condition.*
  - This reproduces Phase A's samples: 146 schools for ICT use and 139 for ICT resources (check D4).
  - So the bridge estimate γ04 is comparable with Phase A.
- **Students, primary (FIML):** every student in an included school with non-missing `SES`. OTL may be missing.
- **Students, complete cases** (the cross-check, and S2): `OTL` is also non-missing.
- The numbers of students and schools are reported for every model (D6).

### 3.6 Level-2 controls
- **Decision (user, 2026-11-21):** add school type and the other school- and teacher-related variables, observed and latent, that the literature justifies.
- **Which variables:** the set below is Code's proposal, drawn from `docs/lit_review_multilevel_pisa2012.md` (section 3) and its rule: primary controls need PISA 2012 multilevel support; the rest go to sensitivity models, because each level-2 term costs degrees of freedom with about 140 schools. The user approved the set on 2026-11-21.
- **No teacher level:** PISA 2012 has no teacher questionnaire and no teacher identifier, so teachers cannot be a level. Teacher-related constructs enter in two ways:
  - principal reports about the staff;
  - students' reports about their mathematics teacher, averaged to the school. Such a mean describes the teaching students in that school get on average, not one teacher.
- **Names:** these are PISA 2012 index names. `R/b_01` checks that each is in the file (D7). A variable missing from the user's extract is added from the OECD school or student file on the laptop.

| Construct | PISA 2012 variable (source) | Construction | Role | Literature (per abstract) |
|---|---|---|---|---|
| School-mean SES, school-mean OTL | from `SES`, `OTL` (students) | Section 3.3 | Intercept; SES_b also in the slope equation (γ12) | Most consistent level-2 predictors (review section 3) |
| School type | `SCHLTYPE` (principal) | `PRIVATE` = 1 for private independent or government-dependent, 0 for public | Intercept | US PISA 2012: JERAP study (2021) as control; Zhang & Liu (2016); Rasmusson (2016) |
| Teacher shortage | `TCSHORT` (principal) | z-scored across included schools, weighted by `W_FSCHWT` | Intercept | Lazarević & Orlić (2018); Tan & Hew (2017) |
| Disciplinary climate | `DISCLIMA` (students, mathematics lessons) | `W_FSTUWT`-weighted school mean, then z-scored as above; latent in S3 | Intercept | Wang, Liu & Leung (2022); Sortkær & Reimer (2018); Caro et al. (2016); Lazarević & Orlić (2018) |
| Cognitive activation (teaching practice) | `COGACT` (students, about their mathematics teacher) | As `DISCLIMA` | Intercept; a competing slope moderator in S11 | Caro, Lenkeit & Kyriakides (2016), who find it relates more strongly to achievement for advantaged students; US PISA 2012: JERAP study (2021), instructional practices |
| **Sensitivity only (S12):** location; school size; student–teacher ratio; teacher–student relations | `SC03Q01` (city or large city vs. other); `SCHSIZE` (log); `STRATIO`; `STUDREL` (students, school mean) | z-scored as above | Intercept | No verified PISA 2012 multilevel estimate (review section 3) |

- **Excluded:**
  - `SCMATEDU` (quality of educational resources): it contains the computer, internet and software shortage items, so it would overlap with ICT resources;
  - `RATCMP15` and `COMPWEB`: ICT measures. RATCMP15 was dropped in Phase A.
- **The literature is mostly about mathematics.** For reading, these controls are justified as school context, not by reading-specific findings.
- **Missing control values:**
  - in the Mplus FIML models, a control with missing values is brought into the between-level model (its mean and variance estimated), so the school stays in. The Phase A school samples (D4) are kept;
  - in the complete-case cross-check, schools missing a control are dropped, in the data given to both programs;
  - D6 reports missing values per control and the number of private schools.
- **Degrees of freedom:** with about 139 schools, the intercept equation has 8 level-2 terms (SES_b, OTL_b, ICT, SES_b × ICT, PRIVATE, TCSHORT, DISCLIMA_b, COGACT_b) and the slope equation 2 (ICT, SES_b). That is about 14 schools per level-2 parameter.
- **Latent versions (S3, B3):**
  - latent aggregation (Lüdtke et al., 2008) of SES, OTL, DISCLIMA and COGACT;
  - ICT resources as a between-level factor with its 3 items as indicators. The random SES slope regressed on that factor gives γ11 corrected for measurement error in the ICT measure.
  - If the full latent model is infeasible, fall back in this order: (a) the latent ICT factor with observed school means; (b) drop S3. Log the reason.

## 4. Models

For each outcome and each ICT measure (use and resources, in separate models as in Phase A), and for each PV. Model B2 in Mplus's diagram conventions, with its syntax: `docs/figures/b2_mplus_model.png`.

- **B0, null model:** Y_ij = γ00 + u0j + e_ij.
  - Gives the ICC = τ00 / (τ00 + σ²) for each outcome.
- **B1, random intercept:**
  - Y_ij = γ00 + γ10·SES_w + γ20·OTL_w + γ01·SES_b + γ02·OTL_b + γ03·ICT + Σ γ0c·C_cj + u0j + e_ij, where C_cj are the level-2 controls of section 3.6 (PRIVATE, TCSHORT, DISCLIMA_b, COGACT_b).
- **B2, random SES slope with the cross-level interaction (the focal model):**
  - B1, plus a random slope u1j on SES_w, with Cov(u0j, u1j) free;
  - **γ11·ICT × SES_w:** the cross-level interaction (H1);
  - **γ12·SES_b × SES_w:** a control, so that γ11 is not school SES composition under another name. ICT resources correlate with school SES.
  - **γ04·SES_b × ICT:** the bridge term (section 2).
  - Written out: β1j = γ10 + γ11·ICT_j + γ12·SES_b,j + u1j.
- **B2-J, joint model for H2 (Mplus only):**
  - print and digital reading as two outcomes of one two-level model, using PV *k* of READ with PV *k* of CREA;
  - each outcome has its own B2 equation, with its own random intercept and SES slope;
  - the covariances of the four random effects and the level-1 residual covariance are free;
  - **Δ** = γ11(CREA) − γ11(READ) is defined in `MODEL CONSTRAINT` (`NEW`). It is pooled over PVs like any parameter.
  - If B2-J doesn't converge, the random-effect covariances across outcomes are fixed to 0, in this order: slope–slope, then intercept–slope. Any such fix is logged.
- **B3, two-level path model (Mplus, exploratory):**
  - SES → OTL → Y, within and between schools, with latent centring of SES and OTL. Between: ICT → OTL_b and ICT → Y_b;
  - indirect effects within and between, via `MODEL CONSTRAINT`;
  - the random SES slope regressed on ICT gives γ11 under latent centring (S3). With latent aggregation of the controls and a latent ICT factor (section 3.6), it also gives γ11 corrected for measurement error. This may need numerical integration. If it is infeasible, the fallback order of section 3.6 applies; if that fails too, B3 is fitted with a fixed slope and S3 is dropped, with the reason logged.

## 5. Weights

- **Level 2:** `W_FSCHWT`.
- **Level 1:** the conditional weight `W_FSTUWT / W_FSCHWT` (Rutkowski et al., 2010).
- **Scaling** (Asparouhov, 2006; Rabe-Hesketh & Skrondal, 2006):
  - level-1 weights are scaled to sum to the number of analysed students in each school (Mplus `WTSCALE = CLUSTER`);
  - level-2 weights are scaled to sum to the number of schools (Mplus `BWTSCALE = SAMPLE`).
- **One implementation for both programs:** the scaling is done once in R, on each analytic sample, and the scaled weights go to both programs.
  - Mplus gets them as `WTSCALE = UNSCALED; BWTSCALE = UNSCALED`.
  - WeMix gets them as conditional weights (`cWeights = TRUE`).
  - Check E4 confirms that this equals Mplus's own `CLUSTER`/`SAMPLE` scaling. Check C2 confirms how WeMix treats the weights it is given.
- **Replicate weights:** PISA's 80 Fay BRR replicate weights are not used. Standard errors are the robust (sandwich) errors of the weighted two-level model (Mplus MLR; WeMix robust). Stratification is ignored. This is a stated limitation.

## 6. Estimation

- **Mplus:** `TYPE = TWOLEVEL RANDOM; ESTIMATOR = MLR`.
  - FIML: the within part of OTL is brought into the model (its mean and variance are estimated), so students without OTL stay in the analysis.
  - Estimates are read from `SAVEDATA: RESULTS` in full precision, not from the `.out` file, which prints 3 decimals. The tolerances in section 9 need the extra digits.
- **WeMix:** `mix()`, ML with robust standard errors, on complete cases only.
- **Software versions** (Mplus, R, WeMix, MplusAutomation, mitools) are recorded in `results/b/` and in `renv.lock`.
- **Plausible values:**
  - each model is fitted once per PV (5 runs);
  - the runs are pooled in R with Rubin's rules: the mean of the estimates; T = W̄ + (1 + 1/M)·B;
  - degrees of freedom: Barnard and Rubin (1999), with complete-data df = J − q − 1, where J = schools and q = level-2 predictors in the model. The cross-level terms are informed by schools, not students;
  - the fraction of missing information is reported for every parameter;
  - one R pooling function serves both Mplus and WeMix output. Mplus `TYPE = IMPUTATION` serves as a check (E5).
- **Reported for every model:**
  - unstandardized estimates (PISA points);
  - standardized estimates: divided by the outcome's weighted US total SD (mean over PVs). ICT is a school z-score and SES a student z-score, so γ11 is in outcome SDs per SD of SES per SD of ICT;
  - τ00, τ11, τ01 and σ²;
  - pseudo-R² at each level, as the proportional reduction in variance against B0 (Raudenbush & Bryk, 2002). For the slope variance, B2 is compared with B2 without γ11 and γ12;
  - the fraction of missing information.

## 7. Tests and multiple-testing control

- **Family 1, confirmatory (US):** H1, then H2, in a fixed sequence (Westfall & Krishen, 2001).
  - **H1 is declared supported only if z > 1.96** (pooled one-sided p < .025; nominal one-sided α = .025). *Changed from one-sided α = .05 on 2026-11-21, before registration (the user's choice):* the power simulation (Report 1b, 1,000 replications per cell) found the standard error of γ11 in B2 slightly too small: at γ11 = 0 Mplus's two-sided test at .05 rejected in 7.0–7.7% of replications, and 95% intervals covered the true value in 92–93%. In the H2 joint model both were nominal (4.7–5.3%; 95%). Under the z > 1.96 rule the simulated false-positive rate for H1 is about .035–.039 (half the two-sided rate), safely under .05.
  - H2 is tested at one-sided α = .05 only if H1 is rejected.
  - This keeps the familywise error at .05 without splitting α.
  - The plan named BH. BH is kept for the exploratory family, where it fits better.
  - Only the primary specification decides.
  - Both 90% CIs (matching the one-sided test) and 95% CIs are reported.
- **Family 2, exploratory (H3):** γ11 for 6 outcomes × 2 ICT measures = 12 tests.
  - Two-sided tests, with BH at q = .05 within the family. Raw p and BH q are both reported.
  - The sign pattern (resources +, use −) is reported as counts, with no test. The outcomes are highly correlated, so a sign test would overstate the evidence.
- **Both SES measures:** every confirmatory and exploratory estimate is reported with the composite and with ESCS, side by side. ESCS doesn't decide anything. A change of sign or verdict is reported.
- **Reading the results:**
  - **H1 supported:** pooled one-sided p < .025 (z > 1.96) in the primary specification.
  - **Robust:** H1 supported, and γ11 also positive with ESCS (S1), and with complete cases (S2). With no independent test (section 10), this is robustness on these data, not replication.
  - **Not supported:** the 90% CI and the minimum detectable effect (section 8) are reported. A null result at low power is inconclusive, not evidence that there is no moderation.

## 8. Power (Monte Carlo, before any fitting)

- **Setup:** Mplus `MONTECARLO`, 1,000 replications of B2 for one outcome, unweighted.
- **Design:**
  - J = 139 schools, with the observed numbers of students per school in those schools (from `b_01`). This uses the sample's structure, not its outcomes;
  - OTL missing completely at random for 1/3 of students.
- **Population values:** all on the standardized outcome. They are assumed, not estimated from these data, so that no outcome model is seen before registration.
  - ICC .24 (the Phase A math audit), with .20 and .30 as variants;
  - within-school SES slope .20, with .30 as a variant;
  - OTL_w slope .15;
  - SES_b → intercept .50; the four other level-2 controls together explain a further 10% of the intercept variance;
  - random-slope SD 0.05 and 0.10;
  - γ11 ∈ {0, .02, .04, .06, .08, .10}. The γ11 = 0 cells check the Type I error rate.
- **H2:** B2-J, with the within-school residual correlation of the two outcomes at .85 (Phase A: r = .86 for PV1) and Δ ∈ {.02, .04, .06}.
- **Output:** the minimum detectable effect, i.e. the smallest γ11 with ≥ 80% power under H1's rule (z > 1.96, read from Mplus's two-sided count), and the smallest Δ with ≥ 80% power at one-sided α = .05, for each variant.
- **Further assumptions, fixed when `R/b_02` was written (2026-11-21):**
  - SES between-school share .25; OTL between-school share .15; within-school r(SES, OTL) .20; r(ICT, school-mean SES) .30;
  - the four other controls enter as one composite; the bridge product γ04 is not in the power model;
  - H2 model: no OTL; ICC .24 and SES slope .20 only; print γ11 = 0, so digital γ11 = Δ; between-school r of intercepts .90 and of slopes .50; Δ = 0 added as a Type I check;
  - one-sided power is computed from the replications' mean and SD (normal approximation). Mplus's own two-sided count (`% Sig Coeff`), which is conservative for a one-sided test, is reported beside it.
- **No decision depends on power.** The hypotheses are tested regardless. The minimum detectable effect goes into the preregistration so that a null can be read.

## 9. Acceptance criteria

**Data checks:** written to `results/b/b_01_checks.csv` and enforced by tests. "Hard" checks must pass.

| Check | Type | Rule |
|---|---|---|
| D0 | hard | SHA-256 of the `.sav` = Phase A's (`data/README.md`) |
| D1 | hard | 4,978 students, 162 schools |
| D2 | hard | Weighted means (mean over PVs) within ± 1 of the published US values: mathematics 481, print reading 498, digital reading 511 |
| D3 | hard | School variables are constant within each school |
| D4 | hard | The inclusion rule gives Phase A's school samples: 146 (ICT use) and 139 (ICT resources) |
| D5 | hard | School-level r(SES, ESCS) ≥ .90 |
| D7 | hard | Every variable named in sections 3.2–3.6 is in the file (or added from the OECD files) |
| D6 | report | Students and schools per model (FIML and complete cases); missing values per level-2 control; number of private schools; students per school behind each school mean; share with OTL per school (min, median, max); PV presence by `FORMID` (present/missing) and by `FORMID` value (C1; expected: PVs for all 4,978, `FORMID` for 2,572) |

**Estimation checks** (every model and every PV):
- **E1, convergence:**
  - Mplus terminates normally, without warnings that the standard errors may not be trustworthy or that a matrix is not positive definite. WeMix converges without warnings.
  - A PV that fails is refitted with other starting values. If it still fails, the model is reported as failed. No PV is dropped silently.
- **E2, random slope:** τ11 > 0 and not at a boundary, in all 5 PVs. If B2 doesn't converge:
  1. fix τ01 = 0;
  2. if it still fails, estimate γ11 with a fixed slope. Flag the H1 result in that case: omitting the random slope understates the SE of a cross-level interaction (Heisig & Schaeffer, 2019).

  Either step is logged as a deviation.
- **E3, Mplus–WeMix agreement:**
  - **Scope:** complete cases; B1 and B2; print and digital reading; both ICT measures; SES composite; each PV and pooled.
  - **Tolerances:**

| Quantity | Tolerance | Reason |
|---|---|---|
| Fixed effects γ | \|Δ\| ≤ 0.05 × SE (Mplus) | Same data, same scaled weights, same pseudo-likelihood: differences should come only from convergence criteria |
| SEs of fixed effects | ≤ 10% relative difference | Both are sandwich estimators, but small-sample factors and the handling of the variance parameters can differ |
| σ², τ00 | ≤ 2% relative difference | Well-identified variance components |
| τ11, τ01 | ≤ 10% relative difference, or \|Δ\| ≤ 0.0005 on the (PV/100)² scale when τ11 < 0.005 | The slope variance is small and near its boundary |
| Verdict on γ11 (one-sided p < .05), pooled | identical | The decision must not depend on the program |

  - **If a tolerance fails:** check the weights, convergence and starting values. Report the gap. The Mplus result stays primary. A failed check is a reported deviation, not a reason to change the model.
- **E4, weight scaling:** an Mplus run on raw conditional weights with `WTSCALE = CLUSTER; BWTSCALE = SAMPLE` reproduces the R-scaled run within \|Δ\| ≤ 1e-5 on every estimate (B1, digital reading, PV1).
- **E5, pooling:**
  - the R pooling function reproduces `mitools::MIcombine` on a test case;
  - it reproduces Mplus `TYPE = IMPUTATION` to Mplus's printed precision.

## 10. Independence (decision 6: no independent test)

- **Decision:** US PISA 2012 only (the user, 2026-11-21). No other country and no later cycle.
- **What the preregistration says:** H1 is tested on the same students whose school-level results prompted it, at a different level (within schools rather than between). It is therefore a confirmatory test of a new, within-school estimate, but not an independent replication.
- **What this changes in the report:**
  - "Robust" (section 7) means robust across specifications on these data, not replicated.
  - The bridge estimate γ04 is the only quantity that repeats a Phase A estimate, and it is not tested.
  - The discussion names an independent test (other PISA 2012 computer-based countries) as future work.

## 11. Checks to do before the preregistration

- **C1, computer-based subsample:** answered from the data on 2026-11-21 ([docs/check_c1_cba.md](check_c1_cba.md)): yes, about 2,406 students' digital reading PVs are imputed; `FORMID` flags the 2,572 who sat the computer test.
  - **Still open, needs the Technical Report:** the conditioning model's contents; the weights for the computer-based subsample; what a missing `FORMID` means; which forms include digital reading. `www.oecd.org` and `nces.ed.gov` are blocked in cloud sessions.
- **C2, WeMix weights:** check in the WeMix documentation whether `mix()` rescales conditional level-1 weights. **Resolved 2026-11-22** from the WeMix 4.0.4 source (`getWgtsC()` in `adaptiveQuad.R`): with `cWeights = TRUE` the weights are used as given, not rescaled. So WeMix gets the same R-scaled weights as Mplus.
  - If it rescales them with a different rule, amend section 5 before fitting, so that both programs use the same weights.
- **C3, Mplus feasibility:** check, on data from the power simulation, whether two features need numerical integration:
  - a random slope together with a FIML covariate (OTL_w);
  - a random slope on a latent covariate (B3).

  Record the run times.
- **C4, references:** verify the references below against the publishers before they go into the preregistration (Phase A's practice).

## 12. Sensitivity analyses (reported, not used for decisions)

- **S1:** ESCS instead of the SES composite.
- **S2:** complete cases (the cross-check fit).
- **S3:** latent centring (B3 with a random slope).
- **S4:** OTL_PT, EXPUREM or EXAPPLM instead of FAMCONC.
- **S5:** no OTL in the model.
- **S6:** B2 without the γ12 control.
- **S7:** digital reading models on students whose `FORMID` form includes digital reading (all `FORMID`-present students if the form map is unavailable), with level-1 weights rescaled within school on that subsample. The computer-based students are a random within-school subsample (C1).
- **S8 (user, 2026-11-21):** school weights only (`W_FSCHWT` at level 2, no level-1 weights), which Mang et al. (2021) found the most favourable option in PISA sampling structures.
- **S9 (user, 2026-11-21):** unweighted.
- **S10 (user, 2026-11-21), exploratory:** digital reading with print reading as a level-1 covariate, to see whether any ICT moderation is specific to digital reading (the literature suggests SES gaps in digital reading are largely carried by print reading).
- **S11:** B2 with every level-2 control of section 3.6 also in the slope equation (PRIVATE, TCSHORT, DISCLIMA_b, COGACT_b × SES_w), as competing moderators of the SES slope.
- **S12:** B2 with the sensitivity-only controls of section 3.6 added (location, school size, student–teacher ratio, teacher–student relations).

## 13. Deviations

*Since 2026-11-22 there is no preregistration. Deviations are counted against the frozen plan, commit `b78a414`.*

Any change after registration is logged in `results/b/deviations.md`, with the date, the reason and what it affects, and is reported in the paper.

## 14. Outputs

- **Mplus files:** inputs and outputs in `mplus/<step>/`. The `.dat` files are gitignored.
- **Scripts:** `R/b_01` to `R/b_0n` (see `R/README.md`).
- **Estimates:** `results/b/estimates.csv`, one row per estimate × PV and pooled. Key: `<model>_<outcome>_<ict>_<ses>_<sample>_<parameter>`. Columns: estimate, SE, df, p, CIs, FMI and program.
- **Cross-check:** `results/b/crosscheck_mplus_wemix.csv`.
- **Reports** (four, in order):
  1. **Data and power** (`results/b/b_01_data.md`, `results/b/b_02_power.md`): data checks D0–D7, samples, the minimum detectable effects. Written before registration; no outcome model.
  2. **OSF preregistration** (`docs/prereg_osf.md`, registered on OSF): the secondary-data template filled from this spec, with Report 1's minimum detectable effects.
  3. **Results** (`results/b/summary.md`): confirmatory H1 and H2 first, kept apart from everything exploratory (H3, B3, the bridge estimate, S1–S12); the Mplus–WeMix cross-check and the deviations log as appendices.
  4. **Study report** (`report/report.md`, with a PDF for a preprint, as in Phase A): question, literature, methods, results and discussion.

## 15. Confirmation record

All decisions and proposals in this spec were confirmed by the user on 2026-11-21:
- decisions 1–6 (section 0);
- that no student-level outcome model has been fitted to these data (section 1);
- one-sided H1 and H2, the fixed sequence H1 → H2, and BH (q = .05) for the exploratory family (section 7);
- the γ12 control and the γ04 bridge term (section 4);
- the measures and observed group-mean centring (sections 3.3–3.4), the inclusion rule (section 3.5) and the level-2 control set (section 3.6);
- the power-simulation values (section 8), and the acceptance criteria and Mplus–WeMix tolerances (section 9);
- sensitivity analyses S8–S12 (section 12);
- Code writes the inputs and the user runs them on the laptop.

Any later change is a deviation (section 13) once the preregistration is registered; before that, it is a dated edit of this spec.

## References (to verify, C4)

The studies cited in section 3.6 are listed, with DOIs, in `docs/lit_review_multilevel_pisa2012.md`, section 7.


- Asparouhov, T. (2006). General multi-level modeling with sampling weights. *Communications in Statistics: Theory and Methods, 35*(3), 439–460.
- Barnard, J., & Rubin, D. B. (1999). Small-sample degrees of freedom with multiple imputation. *Biometrika, 86*(4), 948–955.
- Benjamini, Y., & Hochberg, Y. (1995). Controlling the false discovery rate: A practical and powerful approach to multiple testing. *Journal of the Royal Statistical Society: Series B, 57*(1), 289–300.
- Enders, C. K., & Tofighi, D. (2007). Centering predictor variables in cross-sectional multilevel models: A new look at an old issue. *Psychological Methods, 12*(2), 121–138.
- Heisig, J. P., & Schaeffer, M. (2019). Why you should always include a random slope for the lower-level variable involved in a cross-level interaction. *European Sociological Review, 35*(2), 258–279.
- Lüdtke, O., Marsh, H. W., Robitzsch, A., Trautwein, U., Asparouhov, T., & Muthén, B. (2008). The multilevel latent covariate model. *Psychological Methods, 13*(3), 203–229.
- Rabe-Hesketh, S., & Skrondal, A. (2006). Multilevel modelling of complex survey data. *Journal of the Royal Statistical Society: Series A, 169*(4), 805–827.
- Raudenbush, S. W., & Bryk, A. S. (2002). *Hierarchical linear models* (2nd ed.). Sage.
- Rubin, D. B. (1987). *Multiple imputation for nonresponse in surveys*. Wiley.
- Rutkowski, L., Gonzalez, E., Joncas, M., & von Davier, M. (2010). International large-scale assessment data: Issues in secondary analysis and reporting. *Educational Researcher, 39*(2), 142–151.
- van den Akker, O. R., Weston, S., Campbell, L., et al. (2021). Preregistration of secondary data analysis: A template and tutorial. *Meta-Psychology, 5*.
- Westfall, P. H., & Krishen, A. (2001). Optimally weighted, fixed sequence and gatekeeper multiple testing procedures. *Journal of Statistical Planning and Inference, 99*(1), 25–40.
