# Preregistration (Report 2): School ICT and the within-school SES gradient in US digital and print reading, PISA 2012

**Status:** ready to register, 2026-11-21. Written from the confirmed spec (`docs/spec_phase_b.md`, confirmed 2026-11-21) and Report 1a (`results/b/b_01_data.md`). Not yet registered.

**How to use this draft:**
- **Template:** enter it into OSF's *Preregistration for secondary data analysis* template (van den Akker et al., 2021), part by part.
- **Item numbers:** this draft follows the template's parts and topics, but its item numbers could not be checked: osf.io and the template's pages are blocked from the cloud session. Match each section to the form's wording when pasting.
- **Placeholders:** none left (the author list was confirmed on 2026-11-21). The minimum detectable effects are filled in (Report 1b, full run, 2026-11-21).
- **Rule:** no outcome model is fitted before registration (`CLAUDE.md`).

---

## Part 1. Study information

### Title
School ICT and the within-school SES gradient in US digital and print reading: a preregistered two-level analysis of PISA 2012

### Authors
Qiu Wang (Syracuse University, ORCID 0000-0003-1635-8050) and Yue Zhang (Google, ORCID 0000-0002-9070-9990). Author list confirmed by Qiu Wang on 2026-11-21.

### Research questions
1. **RQ1:** Within US schools, is the association between students' socioeconomic status (SES) and digital reading achievement stronger in schools with more ICT resources?
2. **RQ2:** Is that moderation stronger for digital reading than for print reading?
3. **RQ3 (exploratory):** Does the direction of the moderation depend on the kind of school ICT (resources vs. use for schoolwork), across six achievement outcomes?

### Hypotheses
Notation: Y_ij = achievement of student i in school j; SES_w = student SES centred on the school mean; ICT_j = school ICT resources (z-score across schools). γ11 is the coefficient of the cross-level interaction ICT_j × SES_w, i.e. the effect of school ICT on the within-school SES slope (model B2, Part 5).

- **H1 (confirmatory, directional):** for digital reading, γ11 > 0. More school ICT resources go with a steeper within-school SES slope.
- **H2 (confirmatory, directional):** Δ = γ11(digital reading) − γ11(print reading) > 0.
- **H3 (exploratory, two-sided):** the sign of γ11 is positive for ICT resources and negative for ICT use, across the six outcomes.
- **Reported, not tested:** γ04, the school-mean SES × ICT term on mean achievement. It is the two-level counterpart of the school-level estimate that motivated H1 (Part 4), and is reported only to connect the two analyses.

**Rationale.**
- **Direction:** comes from the authors' earlier school-level analysis of the same data (Part 4).
- **Plausibility:** digital reading draws on ICT skills that advantaged students may be better placed to build where school ICT is plentiful.
- **Prior evidence is mixed** (a literature review, Part 4): several studies find ICT narrowing SES gaps, and one finds school SES widening gaps in ICT use.
- **No published study** has tested school ICT as a moderator of the within-school SES slope for PISA 2012 reading.

---

## Part 2. Data description

### Dataset
- **Source:** OECD Programme for International Student Assessment (PISA) 2012 international database. United States: the student questionnaire file merged with the school questionnaire file by `SCHOOLID`.
- **The authors' extract:** `US_PISA_2012_STSCH.sav`, 4,978 students in 162 schools, 16,711,410 bytes, SHA-256 `b95b4160d190569961e8d98ebe8dcc8e6ee319fa7ea9532ee7d3de0138fcc818`.

### Is the data openly available?
Yes. The PISA 2012 database is free to download from the OECD and is used under the OECD's terms. The data are not redistributed with this project.

### How can the data be accessed?
- Download the PISA 2012 student and school questionnaire data files from the OECD PISA 2012 database page.
- Keep `CNT == "USA"`, merge school records onto student records by `SCHOOLID`, and save as SPSS.
- Check the result against Report 1a: 4,978 students, 162 schools, weighted mathematics mean 481.37.

### Date of download
Before 2026-11-19, the date the extract was first used (Phase A's data manifest). The exact date of the OECD download was not recorded.

### Data collection procedures
- **Sampling:** PISA 2012 sampled 15-year-old students in two stages: schools with probability proportional to size, then students within schools. Final student and school weights (`W_FSTUWT`, `W_FSCHWT`) reflect the design and non-response (OECD, 2014).
- **Instruments:** students took paper-based tests (mathematics, reading, science) and a student questionnaire. Principals completed a school questionnaire.
- **Plausible values:** proficiency is given as 5 plausible values (PVs) per domain.
- **Computer-based assessment (CBA):** a random subsample of students in each participating school was also sampled for the computer-based test of digital reading, computer-based mathematics and problem solving.
  - In this file, 2,572 students have a CBA form (`FORMID`).
  - The other 2,406 students nevertheless have CBA plausible values. Those can only come from PISA's conditioning model (checked on the file, Report 1a). Part 5 states how this is handled.
- **No ICT familiarity questionnaire:** the US did not administer it in 2012, so school ICT comes only from the principal's questionnaire.

### Codebooks
OECD PISA 2012 codebooks for the student, school and CBA files, and the PISA 2012 Technical Report (OECD, 2014). The derived analysis variables are listed in `results/b/b_01_variables.csv`.

---

## Part 3. Variables

### Manipulated variables
None (observational survey data).

### Measured variables
All constructions are fixed in code: `R/b_measures.R`, copied unchanged from the authors' earlier analysis, and `R/b_01_prepare_pisa2012.R`.

| Role | Variable | Construction |
|---|---|---|
| Outcomes, confirmatory | Digital reading (`PV1CREA`–`PV5CREA`); print reading (`PV1READ`–`PV5READ`) | Analysed as PV/100; reported in PISA points |
| Outcomes, exploratory | Mathematics, science, computer-based mathematics, problem solving (5 PVs each) | As above |
| SES, primary (level 1) | SES composite | Weighted z-scores of books at home (ST28Q01), highest parental education (HISCED) and home possessions (HOMEPOS); mean of available parts if ≥ 2 of 3; re-standardized (weighted) |
| SES, sensitivity | ESCS | PISA index, as is |
| OTL, primary (level 1) | FAMCONC | Familiarity with mathematical concepts, corrected for overclaiming (a mathematics measure, used as a proxy for reading outcomes) |
| OTL, sensitivity | OTL_PT; EXPUREM; EXAPPLM | ST73–76 reversed, mean of ≥ 6 of 8 items; the PISA indices of experience with pure and applied mathematics tasks |
| Moderator, confirmatory (level 2) | ICT resources | Mean of SC14Q07–09 reversed (shortage of computers, internet, software; higher = fewer shortages); all 3 items required; z-scored across included schools (weighted by `W_FSCHWT`) |
| Moderator, exploratory | ICT use | Mean of SC13Q01–03 (share of schoolwork needing the internet); all 3 required; z-scored likewise |
| School composition | School-mean SES; school-mean OTL | `W_FSTUWT`-weighted means over all students in the school with data; grand-mean centred (weighted by `W_FSCHWT`) |
| Level-2 controls | Private school (SCHLTYPE); teacher shortage (TCSHORT); school means of disciplinary climate (DISCLIMA) and cognitive activation (COGACT) | Dummy; z-scores across included schools. PISA 2012 has no teacher questionnaire or teacher identifier, so teacher-related constructs are principal reports or student reports averaged to the school |
| Sensitivity controls | City or large city (SC03Q01); log school size (SCHSIZE); student–teacher ratio (STRATIO); school-mean teacher–student relations (STUDREL) | As above |
| Weights | Level 2: `W_FSCHWT`; level 1: `W_FSTUWT / W_FSCHWT` | Level-1 weights scaled to sum to the analysed students in each school; level-2 weights scaled to sum to the number of schools |
| CBA flag | `FORMID` present | Used in sensitivity analysis S7 |

**Centring:** student SES and OTL are centred on the observed school mean (group-mean centring). Latent centring is a sensitivity analysis.

**Unit of analysis:** students (level 1) nested in schools (level 2).

---

## Part 4. Knowledge of data

### Prior publications using these data
- **Phase A report:** Wang, Q., & Zhang, Y. (2026). *Opportunity to learn, socioeconomic status and school ICT in US achievement: from TIMSS 2011 to PISA 2012* (version 0.1.0). https://doi.org/10.5281/zenodo.24407221.
  - It analysed these data at school level (139–146 schools) with PLS-SEM.
- **OECD reports:** the OECD's PISA 2012 reports describe the US data.
- **Different data:** Zhang and Wang (2020), whose model Phase A adapted, used TIMSS 2011.

### Prior knowledge of the data
The authors have seen, from their earlier analysis of the same file (Phase A):
- **School-level (between-school) results of 96 PLS-SEM models:** 6 outcomes × 4 OTL measures × 2 ICT measures × 2 SES measures.
  - **Digital reading:** the school-mean SES × ICT resources interaction was .11–.13 (p = .02–.05) with the SES composite, and .08–.10 (n.s.) with ESCS. It did not survive Benjamini–Hochberg correction (q ≥ .36).
  - **Print reading:** .08–.11, n.s.
  - **Sign pattern:** positive for ICT resources in 24 of 24 cells, negative for ICT use in 24 of 24.
  - **H1's origin:** this result prompted H1. **H1 is therefore not an independent replication.** It tests a new, within-school quantity on the same students: the cross-level interaction uses within-school SES variation that the school-level analysis averaged away. No independent sample is used.
- **Descriptive facts:** the math ICC is .24 (Phase A data audit). r(PV1READ, PV1CREA) = .86 at student level.
- **Data preparation for this study (Report 1a), before registration:**
  - sample sizes and weighted national means (481.37, 497.58, 511.21);
  - school-level descriptives of the level-2 variables, and missing-value counts;
  - the count of CBA forms (2,572 of 4,978);
  - the analysis samples (139 schools and 4,460 students for ICT resources; 146 and 4,673 for ICT use).

  No relationship involving an outcome was computed.
- **Power simulation (Report 1b):** used only the number of students per school, with assumed population values.
- **Literature review:** carried out before registration (`docs/lit_review_multilevel_pisa2012.md`).
- **Statement:** neither author has fitted a student-level or two-level model of any outcome on SES, OTL or ICT to these data. No within-school SES slope and no cross-level interaction has been seen. (Confirmed by the authors, 2026-11-21.)

---

## Part 5. Analyses

### Statistical models
The models below are fitted for each outcome and each ICT measure (resources and use, in separate models), and for each of the 5 PVs.

- **B0 (null):** Y_ij = γ00 + u0j + e_ij. Gives the ICC.
- **B1 (random intercept):** Y_ij = γ00 + γ10·SES_w + γ20·OTL_w + γ01·SES_b + γ02·OTL_b + γ03·ICT + Σγ0c·C_cj + u0j + e_ij.
  - C = private, teacher shortage, disciplinary climate, cognitive activation.
- **B2 (focal):** B1, plus:
  - a random SES slope, β1j = γ10 + **γ11·ICT_j** + γ12·SES_b,j + u1j, with Cov(u0j, u1j) free;
  - γ12 (school-mean SES × SES_w) keeps γ11 from standing in for school SES composition;
  - the bridge term γ04·SES_b × ICT on the intercept.
- **B2-J (H2):** digital and print reading as two outcomes in one two-level model, PV *k* of each together.
  - Each outcome has its own B2 equation, random intercept and random SES slope.
  - The four random effects' covariances and the level-1 residual covariance are free.
  - Δ = γ11(digital) − γ11(print) is defined as a new parameter.
- **B3 (exploratory):** a two-level path model, SES → OTL → outcome within and between schools, with latent centring. It includes the random SES slope regressed on a latent ICT resources factor (its 3 items as indicators), which gives γ11 corrected for measurement error.

**Estimation:**
- **Software:** Mplus, `TYPE = TWOLEVEL RANDOM`, `ESTIMATOR = MLR` (robust standard errors), full-information maximum likelihood, weights at both levels. R `WeMix` serves as a cross-check.
- **PV pooling:** each PV is fitted separately and pooled with Rubin's rules, with Barnard–Rubin degrees of freedom; the complete-data df is the number of schools minus the level-2 predictors minus 1. The fraction of missing information is reported.
- **Replicate weights:** PISA's replicate weights are not used. This is a stated limitation.
- **Versions:** Mplus 9.1 was used for the power simulation. The versions of Mplus, R, WeMix and MplusAutomation used for the models are recorded with the results.

### Effect size
γ11 is reported in two forms:
- **Unstandardized:** PISA points per SD of student SES per SD of school ICT.
- **Standardized:** divided by the outcome's weighted US total SD.

Also reported, with 90% and 95% CIs:
- the random-slope variance;
- pseudo-R² at each level (proportional reduction in variance against B0);
- Δ for H2.

### Statistical power
- **Design:** Mplus Monte Carlo, 1,000 replications per cell, with the 139 schools' actual sizes (4,460 students). OTL is missing at random for 1/3 of students.
- **Population values (assumed):**
  - ICC .20, .24 or .30;
  - within-school SES slope .20 or .30, with random-slope SD .05 or .10;
  - OTL slope .15; school-mean SES .50;
  - the controls explain a further 10% of the intercept variance.
- **Replications:** 1,000 per cell, all completed (Report 1b, `results/b/b_02_power.md`).
- **Minimum detectable γ11** (80% power, H1's rule z > 1.96): **.048** for ICC .24, SES slope .20 and slope SD .05; .044–.053 across the 12 variants. Relative to an assumed SES slope of .20, a γ11 of .048 would make the slope about 24% steeper per SD of ICT resources.
- **Minimum detectable Δ** (80% power, one-sided α = .05): **.028** (slope SD .05) and .034 (slope SD .10).
- **Error rates in the simulation:** the power simulation (Report 1b, 1,000 replications per cell) found the standard error of γ11 in B2 slightly too small: at γ11 = 0 Mplus's two-sided test at .05 rejected in 7.0–7.7% of replications, and 95% intervals covered the true value in 92–93%. In the H2 joint model both were nominal (4.7–5.3%; 95%). H1's decision rule was therefore set to z > 1.96 (below); its simulated false-positive rate is about .035–.039.
- **No decision depends on power.** A null result for γ11 below the minimum detectable effect is inconclusive.

### Inference criteria
- **Confirmatory family:** H1 then H2, in a fixed sequence.
  - H1 is tested one-sided and declared supported only if z > 1.96 (one-sided p < .025), because the power simulation showed the SE of γ11 slightly too small (see Statistical power).
  - H2 is tested one-sided at α = .05 only if H1 is rejected; otherwise H2 is reported, not tested.
  - This keeps the familywise error at .05.
- **Primary specification:**
  - for H1: B2, ICT resources, SES composite, OTL = FAMCONC, FIML, weighted, pooled over 5 PVs;
  - for H2: B2-J with the same choices.
- **Exploratory family (H3):** γ11 for 6 outcomes × 2 ICT measures = 12 two-sided tests, with Benjamini–Hochberg control at q = .05. The sign pattern is reported as counts, without a test, because the outcomes are highly correlated.
- **Both SES measures:** every estimate is reported with the SES composite and with ESCS. ESCS decides nothing.
- **Reading the results:**
  - **H1 supported:** pooled one-sided p < .025 (z > 1.96) in the primary specification.
  - **Robust:** H1 is also positive with ESCS and with complete cases. This is robustness on these data, not replication.
  - **Not supported:** report the 90% CI and the minimum detectable effect.

### Data exclusion
- **Schools:** the earlier analysis's rule, so that the samples match it. A school needs:
  - ≥ 10 students with FAMCONC;
  - school means of SES, OTL, ESCS and the mathematics PVs;
  - complete ICT items. For ICT resources, `RATCMP15` must also be present, as in the earlier analysis.

  This gives 139 schools for ICT resources and 146 for ICT use (147 schools would qualify for ICT resources without the `RATCMP15` condition).
- **Students:** the primary sample is every student with SES in an included school (4,460 for ICT resources). No other exclusions.

### Missing data
- **OTL:** missing for about 1/3 of students by design (rotated questionnaire forms). It is handled by FIML in the primary analysis (2,901 of 4,460 students have FAMCONC).
- **Level-2 controls:** missing for few schools (school type: 3 of 139). Handled by FIML at level 2. The complete-case cross-check drops those schools (136 schools, 2,841 students).
- **CBA plausible values:** for the 2,406 students who did not sit the CBA, these come from PISA's conditioning model. That model may not include a school-ICT × SES term, which could bias γ11 toward zero for those students. Sensitivity analysis S7 refits digital reading on CBA takers only.

### Outliers
None removed. PVs are used as provided, and no variable is trimmed or winsorized.

### Estimation checks and fallbacks
- **Convergence:**
  - Mplus must terminate normally, with no warnings about untrustworthy standard errors or non-positive-definite matrices; WeMix must converge without warnings. All 5 PVs must pass.
  - A failing PV is refitted with other starting values. If it still fails, the model is reported as failed.
- **Random slope:**
  - if B2 does not converge, Cov(u0j, u1j) is fixed to 0 first;
  - if it still fails, γ11 is estimated with a fixed slope, and the H1 result is flagged, because omitting the random slope understates its SE (Heisig & Schaeffer, 2019).
  - In B2-J, cross-outcome random-effect covariances are fixed to 0 if needed (slope–slope first).
  - Every fallback is logged.
- **Mplus–WeMix cross-check:** complete cases; B1 and B2; print and digital reading; both ICT measures.
  - **Tolerances:**
    - fixed effects |Δ| ≤ 0.05 × SE;
    - SEs within 10%;
    - σ² and τ00 within 2%;
    - τ11 and τ01 within 10%, or |Δ| ≤ 0.0005 when τ11 < 0.005;
    - an identical H1 verdict.
  - **If a tolerance fails:** the gap is reported and Mplus remains primary.
- **Weights:** a run with Mplus's own scaling must reproduce the run with weights scaled in R.

### Sensitivity analyses (reported; none is used for the confirmatory decision)
- **S1:** ESCS instead of the SES composite.
- **S2:** complete cases.
- **S3:** latent centring and the latent ICT factor (B3).
- **S4:** OTL_PT, EXPUREM or EXAPPLM instead of FAMCONC.
- **S5:** no OTL.
- **S6:** no γ12.
- **S7:** CBA takers only (digital reading), with weights rescaled on that subsample.
- **S8:** school weights only.
- **S9:** unweighted.
- **S10:** digital reading with print reading as a level-1 covariate (exploratory).
- **S11:** every level-2 control also in the slope equation.
- **S12:** the sensitivity controls added.

### Exploratory analyses
- H3 and the sign pattern;
- B3 indirect effects, within and between schools;
- the bridge estimate γ04;
- the four exploratory outcomes;
- S10.

All are labelled exploratory in the report.

### Deviations
Any change after registration is logged with its date and reason in `results/b/deviations.md`, and is reported in the paper.

---

## Part 6. Statement of integrity
If the OSF form provides its own statement, use that. Otherwise: The authors confirm that:
- they filled out this preregistration to the best of their knowledge;
- they have not fitted the models described here, or any student-level model of the outcomes on SES, OTL or ICT, to these data;
- the prior knowledge listed in Part 4 is complete;
- no other preregistration exists for these hypotheses and data.

---

## References
- Barnard, J., & Rubin, D. B. (1999). Small-sample degrees of freedom with multiple imputation. *Biometrika, 86*(4), 948–955.
- Benjamini, Y., & Hochberg, Y. (1995). Controlling the false discovery rate: A practical and powerful approach to multiple testing. *Journal of the Royal Statistical Society: Series B, 57*(1), 289–300.
- Heisig, J. P., & Schaeffer, M. (2019). Why you should always include a random slope for the lower-level variable involved in a cross-level interaction. *European Sociological Review, 35*(2), 258–279.
- OECD. (2014). *PISA 2012 technical report*. OECD Publishing.
- Rubin, D. B. (1987). *Multiple imputation for nonresponse in surveys*. Wiley.
- van den Akker, O. R., Weston, S., Campbell, L., et al. (2021). Preregistration of secondary data analysis: A template and tutorial. *Meta-Psychology, 5*. https://doi.org/10.15626/MP.2020.2625
- Wang, Q., & Zhang, Y. (2026). *Opportunity to learn, socioeconomic status and school ICT in US achievement: from TIMSS 2011 to PISA 2012* (v0.1.0). Zenodo. https://doi.org/10.5281/zenodo.24407221
- Zhang, Y., & Wang, Q. (2020). Content learning opportunities, computer-based instruction, and students' mathematics and science achievement. *International Journal of Mathematical Education in Science and Technology*. https://doi.org/10.1080/0020739X.2020.1717659

The full design, with all other references, is in `docs/spec_phase_b.md` and `docs/lit_review_multilevel_pisa2012.md`.
