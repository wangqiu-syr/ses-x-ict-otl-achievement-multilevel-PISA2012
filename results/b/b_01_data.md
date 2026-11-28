# Report 1a: Phase B data preparation (US PISA 2012)

Built by `R/b_01_prepare_pisa2012.R` from `US_PISA_2012_STSCH.sav` on 2026-11-24. Spec: `docs/spec_phase_b.md` (sections 3, 5, 9).

**No outcome model and no relationship involving an outcome is computed in this step**, so it can run before the plan is frozen. The only outcome statistics are the weighted national means of check D2.

## Checks (spec section 9)

Hard checks passed: 11 of 11.

| Check | Type | Value | Expected | Pass |
|---|---|---|---|---|
| D0_sha256 | hard | b95b4160d190569961e8d98ebe8dcc8e6ee319fa7ea9532ee7d3de0138fcc818 | b95b4160d190569961e8d98ebe8dcc8e6ee319fa7ea9532ee7d3de0138fcc818 | TRUE |
| D1_n_students | hard | 4978 | 4978 | TRUE |
| D1_n_schools | hard | 162 | 162 | TRUE |
| D2_weighted_math_mean | hard | 481.37 | 481 +/- 1 | TRUE |
| D2_weighted_read_mean | hard | 497.58 | 498 +/- 1 | TRUE |
| D2_weighted_crea_mean | hard | 511.21 | 511 +/- 1 | TRUE |
| D3_school_vars_constant | hard | TRUE | TRUE | TRUE |
| D4_schools_ict_use | hard | 146 | 146 | TRUE |
| D4_schools_ict_resources | hard | 139 | 139 | TRUE |
| D5_r_SES_ESCS_school | hard | 0.972 | >= 0.90 | TRUE |
| D7_variables_present | hard | all | none missing | TRUE |
| D6_formid_present | report | 2572 | 2572 (Phase A brief) |  |
| D6_crea_pv_without_formid | report | 2406 | > 0 means imputed (C1) |  |
| D6_cmat_pv_without_formid | report | 2406 |  |  |
| D6_cpro_pv_without_formid | report | 2406 |  |  |
| D6_schools_resources_without_ratcmp15_rule | report | 147 |  |  |
| D6_private_schools_resources_fiml | report | 9 |  |  |
| D6_otl_share_per_school_min_median_max | report | 0.53 0.65 0.79 |  |  |
| D6_private_coding_rule | report | value labels |  |  |
| D6_urban_coding_rule | report | value labels |  |  |
| D6_missing_schools_resources_fiml_PRIV | report | 3 |  |  |
| D6_missing_schools_resources_fiml_TCSHORT | report | 0 |  |  |
| D6_missing_schools_resources_fiml_DISC_m | report | 0 |  |  |
| D6_missing_schools_resources_fiml_COGA_m | report | 0 |  |  |
| D6_missing_schools_resources_fiml_URBAN | report | 0 |  |  |
| D6_missing_schools_resources_fiml_SCHSIZE | report | 1 |  |  |
| D6_missing_schools_resources_fiml_STRATIO | report | 4 |  |  |
| D6_missing_schools_resources_fiml_STREL_m | report | 0 |  |  |

## Analysis files (spec 3.5)

`fiml` = primary (all students with SES in included schools; OTL may be missing). `cc` = complete cases (OTL present; schools with all four primary controls), for the Mplus–WeMix cross-check and S2. `cba` = students who sat the computer-based test (FORMID present), for S7. `escs` = students with ESCS, for S1.

| File | Schools | Students | Students per school (min / median / max) | Students with OTL | Private schools |
|---|---|---|---|---|---|
| b_res_fiml | 139 | 4460 | 14 / 33 / 40 | 2901 | 9 |
| b_res_cc | 136 | 2841 | 10 / 21 / 28 | 2841 | 9 |
| b_res_cba | 139 | 2270 | 6 / 17 / 20 | 1473 | 9 |
| b_res_escs | 139 | 4445 | 14 / 33 / 40 | 2893 | 9 |
| b_use_fiml | 146 | 4673 | 14 / 33 / 40 | 3040 | 9 |
| b_use_cc | 142 | 2955 | 10 / 21 / 28 | 2955 | 9 |
| b_use_cba | 146 | 2379 | 6 / 17 / 20 | 1546 | 9 |
| b_use_escs | 146 | 4657 | 14 / 33 / 40 | 3031 | 9 |

## Computer-based test and plausible values (check C1)

- FORMID is present for 2572 students (expected 2572 from Phase A's brief).

| Domain (PV1) | PVs among students with FORMID | PVs among students without FORMID |
|---|---|---|
| Digital reading | 2572 | 2406 |
| Computer-based math | 2572 | 2406 |
| Problem solving | 2572 | 2406 |

PVs among students without FORMID can only come from PISA's conditioning model (spec 3.1, `docs/check_c1_cba.md`).

## Level-2 variables, ICT resources sample (`res_fiml`, raw scale, W_FSCHWT-weighted across schools)

| Variable | Mean | SD | Schools with data |
|---|---|---|---|
| ICT resources (mean of 3 reversed SC14 items, 1-4) | 3.36 | 0.68 | 139 |
| ICT use (mean of 3 SC13 items, 1-5) | 2.41 | 0.72 | 139 |
| School-mean SES composite | 0.09 | 0.45 | 139 |
| School-mean OTL (FAMCONC) | -0.03 | 0.45 | 139 |
| Private (share) | 0.12 | 0.33 | 136 |
| Teacher shortage (TCSHORT) | -0.56 | 0.81 | 139 |
| School-mean disciplinary climate (DISCLIMA) | 0.09 | 0.34 | 139 |
| School-mean cognitive activation (COGACT) | 0.38 | 0.32 | 139 |
| City or large city (share) | 0.26 | 0.44 | 139 |
| School size (SCHSIZE) | 774.28 | 658.01 | 138 |
| Student-teacher ratio (STRATIO) | 16.66 | 9.36 | 135 |
| School-mean teacher-student relations (STUDREL) | 0.31 | 0.37 | 139 |

- Coding: private from SCHLTYPE by value labels; city from SC03Q01 by value labels.
- Students per school behind each school mean (min / median / max): SES 14 / 33 / 40; OTL 10 / 21 / 28; DISCLIMA 9 / 22 / 28; COGACT 9 / 22 / 28; STUDREL 9 / 21 / 27.
- Schools that would enter the ICT resources sample without Phase A's RATCMP15 requirement: 147 (the spec keeps Phase A's 139; spec 3.5).

## Files

- Analysis files: `data/derived/b_<ict>_<sample>.csv` (R, WeMix) and `data/derived/mplus/b_<ict>_<sample>.dat` with `_names.inp` (Mplus). Gitignored.
- Variables: `results/b/b_01_variables.csv`. Students per school: `results/b/b_01_cluster_sizes.csv` (input to `R/b_02`).
