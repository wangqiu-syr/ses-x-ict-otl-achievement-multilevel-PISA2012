# Do school ICT resources bend the within-school socioeconomic gradient? A two-level test with US PISA 2012

Qiu Wang (Syracuse University) and Yue Zhang (Google) · Version 1.0.1 · November 2026 · [Read the report (PDF)](report/report.pdf)

The preprint posted on EdArXiv is `report/report.pdf` of release v1.0.0; later releases change only this README and the citation metadata.

Preprint: EdArXiv, DOI to be added after posting. Software archive: Zenodo, [doi:10.5281/zenodo.24665331](https://doi.org/10.5281/zenodo.24665331) (all versions; resolves to the latest). Release v1.0.0 alone: [doi:10.5281/zenodo.24665332](https://doi.org/10.5281/zenodo.24665332).

This repository is the replication package for the report, the second phase (Phase B) of a project. Phase A ([wangqiu-syr/ses-olt-achievement-TIMSS2011vsPISA2012](https://github.com/wangqiu-syr/ses-olt-achievement-TIMSS2011vsPISA2012); preprint [doi:10.35542/osf.io/xsv5g_v1](https://doi.org/10.35542/osf.io/xsv5g_v1); code [doi:10.5281/zenodo.24407221](https://doi.org/10.5281/zenodo.24407221)) found, at school level, a borderline sign that school ICT resources steepen the SES slope of digital reading. Phase B asks whether that moderation appears within schools, in two-level models of 4,460 US students in 139 schools.

![Figure 3 of the report: γ11 for six outcomes and two ICT measures, with 95% intervals. Shaded band: ±0.048 SD, the minimum detectable effect.](report/figures/fig3_gamma11_h3.png)

*Figure 3 of the report. The cross-level interaction ICT × within-school SES (γ11) for six achievement outcomes and two ICT measures (95% intervals, in outcome SDs). The shaded band is the minimum detectable effect, a power benchmark, not an equivalence region.*

## Key findings

- **H1 not supported.** The pre-specified cross-level interaction, principal-reported ICT resources (fewer shortages) × student SES on digital reading, is γ11 = −0.50 PISA points per SD of SES per SD of ICT (SE 1.44; 95% CI −3.35 to 2.35; one-sided p = .64). The within-school SES slope is 16.4 points per SD of SES. H2 was therefore not tested.
- **A bounded null (post hoc readings).** The 95% CI excludes the minimum detectable effect (4.3 points, 0.048 SD). γ11 is statistically equivalent to zero at any bound of ±17.6% of the within-school SES slope or wider (at an illustrative ±25%, p = .007). Both readings were chosen after the results (deviations 8 and 9b).
- **Robust across specifications.** All 12 γ11 estimates (6 outcomes × 2 ICT measures) are null, and so are 14 sensitivity runs: other SES and OTL measures, complete cases, other weights, extra controls, a latent ICT factor that corrects for measurement error, and the students who sat the computer-based test only (95% CI −4.69 to 2.67 points: the same null, with a wider interval and a weaker equivalence bound).
- **Estimation program.** Mplus and WeMix give the same γ11 verdict in every run; two variance components fall outside the preset tolerances (deviation 6).
- **The SES slope barely varies between schools** (slope variance 18.1 points², SE 30.2), which leaves little for any school resource to explain.
- **Phase A's between-school pattern is not resolved.** The weighted between-school estimate (γ04 = 1.72, 95% CI −11.4 to 14.9) is too imprecise to confirm or rule it out; the unweighted estimate is positive (8.99, z = 2.06, uncorrected).

## Study plan and status

![Figure 1 of the report: design and procedure, in the order of the commit record.](report/figures/fig1_flowchart.png)

*Figure 1 of the report. Design and procedure, in the order of the commit record: data, power simulation, the plan frozen before any outcome model was fitted (not registered), models, pre-specified tests, exploratory and sensitivity analyses, and post hoc interpretation.*

| Step | What | Status |
|---|---|---|
| Phase A | School-level PLS-SEM of TIMSS 2011 and PISA 2012 (96 models); the signal | Done (see the Phase A repository) |
| Plan | Hypotheses, measures, models, weights, decision rules, power analysis, frozen at commit b78a414 before any outcome model was fitted. **Not preregistered**: the frozen plan said it would be, and the authors decided, before any outcome model was fitted, not to (deviations row 0) | Done |
| Report 1 | Data checks and power simulation | Done |
| Models | B0–B2, B2-J, sensitivity S1–S12, Mplus–WeMix cross-check | Done |
| Reports 3 and 4 | Full results and the study report | Done |
| Release | Public repository and Zenodo release v1.0.0, whose `report/report.pdf` is the preprint posted on EdArXiv; the Zenodo DOI is then added to this README and `CITATION.cff` (v1.0.1) | Done |
| After posting | EdArXiv DOI added to this README and `CITATION.cff` (v1.0.2) | Planned |

**Hypotheses.** H1 (pre-specified, one-sided): ICT resources steepen the within-school SES slope of digital reading. H2 (pre-specified, one-sided, tested only if H1 is supported): the moderation is larger for digital than for print reading. H3 (exploratory): the sign of γ11 depends on the kind of ICT. The bridge estimate γ04 (between-school) is reported, not tested.

**What is and is not claimed.** The test uses the same students, schools and ICT measure whose school-level results prompted it, so it is not an independent replication. The study is not preregistered; everything decided after the results is labelled post hoc or exploratory in the report and in `results/b/deviations.md`. The severity reasoning (Mayo, 2018) used to interpret the null was adopted after the results were known.

## Figures

| Figure in the report | File | Made by |
|---|---|---|
| 1. Study flow chart | `report/figures/fig1_flowchart.png` | Graphviz, from `docs/figures/report_fig1_flowchart.dot` |
| 2. Model B2 in Mplus terms | `report/figures/fig2_b2_model.png` | Graphviz, from `docs/figures/b2_mplus_model.dot` |
| 3. γ11, six outcomes × two ICT measures | `report/figures/fig3_gamma11_h3.png` | `R/b_06_report3.R` |
| 4. γ11 in the sensitivity runs | `report/figures/fig4_sensitivity.png` | `R/b_06_report3.R` |
| 5. Between-school γ04, weighted and unweighted | `report/figures/fig5_gamma04.png` | `R/b_06_report3.R` |

`results/b/figures/` holds the same three R figures under Report 3's numbering (`fig1_gamma11_h3.png`, `fig2_sensitivity.png`, `fig3_gamma04.png` = report Figures 3, 4, 5).

![Figure 4 of the report: γ11 in the H1 cell under 14 sensitivity analyses.](report/figures/fig4_sensitivity.png)

*Figure 4 of the report. γ11 for digital reading × ICT resources under the primary model and the sensitivity analyses (95% intervals, in PISA points).*

## Products

| Product | What it is | File |
|---|---|---|
| Report 1 | Data checks (D0–D7) and power simulation (minimum detectable effects) | `results/b/b_01_data.md`, `results/b/b_02_power.md` |
| Report 2 | Analysis plan, frozen at commit b78a414 before any outcome model was fitted; not preregistered | `docs/spec_phase_b.md`, `docs/prereg_osf.md`; the freeze: `docs/frozen_plan/` |
| Report 3 | Full results: H1, H2, H3, sensitivity, γ04, cross-check | `results/b/summary.md` |
| Report 4 | The study report (the EdArXiv preprint) | `report/report.md`, `report/report.pdf` |
| Deviations | The decision not to register (row 0) and ten deviations from the frozen plan, with dates and reasons | `results/b/deviations.md` |
| Results files | Per-run and pooled estimates, convergence, cross-check | `results/b/*.csv` |
| Code | R scripts and Mplus inputs and outputs | `R/`, `mplus/` |

## Repository layout

```
README.md             this file
CITATION.cff          how to cite (GitHub)
.zenodo.json          metadata for the Zenodo archive
LICENSE               MIT, for the code
LICENSE-report        CC BY 4.0, for the report text and figures
report/               Report 4, the study (the preprint)
  report.md           question, background, methods, results, discussion, references, appendices
  report.pdf          the same report as a PDF, built by pdf/build.sh
  figures/            Figures 1-5
  pdf/                build.sh and print.js (the PDF build)
docs/                 the plan and its supporting notes
  spec_phase_b.md     the analysis plan (Report 2)
  frozen_plan/        the plan files as at commit b78a414, checksums, and a git bundle of the history
  prereg_osf.md       the plan restated in a secondary-data template (not registered)
  lit_review_multilevel_pisa2012.md, measurement_error_ict.md, phase_b_outline.md, check_c1_cba.md
  figures/            sources and renderings of the flow charts and model diagrams
R/                    scripts b_01 ... b_06 (in order), b_measures.R (Phase A's measures), x_* (exploratory checks); see R/README.md
mplus/                Mplus inputs (.inp) and outputs (.out), by step
results/b/            Reports 1 and 3, result files, figures, x/ (exploratory checks)
data/README.md        how to obtain the PISA file (the data are not in the repository)
tests/                testthat suite
```

## Check the freeze

The plan was frozen in a git commit controlled by the authors, which is weaker evidence of timing than a registry timestamp. To check it: `docs/frozen_plan/` holds the plan files as at commit b78a414 with their checksums, and a git bundle of the history up to the first outcome-model script, in which no outcome model has been fitted yet. `git clone docs/frozen_plan/<bundle> check` restores it. The date of the Zenodo deposit is the only external timestamp of the plan and code.

## Data availability and provenance statements

**Statement about rights.** The authors have legitimate access to and permission to use the data used in this report. The authors do not redistribute the data: the PISA files are public, and `data/README.md` says how to obtain them.

**License for data.** The PISA 2012 data are © OECD, public, and used under the OECD's terms. They are not covered by this repository's licences.

**Summary of availability.** All data are publicly available. No student-level records are committed: `data/`, `*.sav` and Mplus `.dat` files are gitignored. Committed files hold school sizes, estimates and summaries only.

**Data source.** PISA 2012, United States (OECD, 2014): the student questionnaire file merged with the school questionnaire file by school ID, 4,978 students in 162 schools. The ICT resources sample used for H1 and H2 has 4,460 students in 139 schools; the ICT use sample has 146 schools. `data/README.md` lists the variables, how to rebuild the extract, and the checks it must pass. The SHA-256 of the file used is in `results/b/data_manifest.csv`.

| Data file | Source | Provided |
|---|---|---|
| `data/raw/pisa2012/user_sav/US_PISA_2012_STSCH.sav` | OECD PISA 2012, US extract (4,978 students, 162 schools) | No; see `data/README.md` |
| `data/derived/` (analysis files) | `R/b_01_prepare_pisa2012.R` | No; rebuilt by step 2 below |
| `results/b/*.csv`, `mplus/` outputs | The scripts below | Yes |

## Computational requirements

- **Software.** Mplus 9.1 (licence needed) for all outcome models and the power simulation; R calls it with `system2`. R ≥ 4.3 with haven, lme4 and testthat; WeMix 4.0.4 for the cross-check; pandoc ≥ 3 and Node with Playwright for the PDF. The cloud sessions used R 4.3.3 (haven 2.5.4); the laptop, which drove the Mplus runs, had R 4.5.1 (ucrt), recorded on that machine after the runs. There is no `renv.lock`, so a rerun may differ in the last digits.
- **Controlled randomness.** The power simulation uses the Mplus Monte Carlo seed 20261121 (`R/b_02_power_mplus.R`). `R/x_g04_design.R` has no random element. Mplus estimation is deterministic given the data.
- **Runtime** on a laptop with 10+ cores: the power simulation (80 cells × 1,000 replications) takes hours; `b_03` (180 runs) and `b_04` (171 runs plus retries) under an hour each.
- **Storage.** The repository is about 25 MB; the PISA extract (`US_PISA_2012_STSCH.sav`) is 16.7 MB.

## Description of programs

| Program | What it does |
|---|---|
| `R/b_01_prepare_pisa2012.R` | Builds the analysis files; data checks D0–D7 (Report 1a) |
| `R/b_02_power_mplus.R` | Power simulation (Report 1b) |
| `R/b_03_models_mplus.R` | B0, B1, B2 for H1 and H3, with retries for runs that fail check E1 |
| `R/b_04_models_more.R` | B2-J (H2), sensitivity S1–S12, S3 and S3-ref, complete-case runs |
| `R/b_05_wemix_crosscheck.R` | WeMix fits and the Mplus–WeMix comparison |
| `R/b_06_report3.R` | Report 3 and its figures |
| `R/b_measures.R` | Measures, copied from Phase A |
| `R/x_*.R` | Exploratory checks (γ04 design check, S3 bridge options) |
| `R/b_prereg_paste.R` | Not used (the study was not registered); kept for the record |
| `report/pdf/build.sh` | Builds `report/report.pdf` from `report/report.md` |

## Instructions to replicators

Run from the repository root, in order. Each script writes its outputs to `results/b/` (and Mplus files to `mplus/`).

1. Put the PISA file in `data/raw/pisa2012/user_sav/` (see `data/README.md`).
2. `Rscript R/b_01_prepare_pisa2012.R`: analysis files and data checks.
3. `Rscript R/b_02_power_mplus.R`: power simulation.
4. `Rscript R/b_03_models_mplus.R`: B0, B1, B2.
5. `Rscript R/b_04_models_more.R`: B2-J, sensitivity, complete-case runs.
6. `Rscript R/b_05_wemix_crosscheck.R`: the Mplus–WeMix comparison.
7. `Rscript R/b_06_report3.R`: Report 3 and its figures.
8. `Rscript tests/testthat.R`: tests (688 pass without `data/derived/`).
9. `bash report/pdf/build.sh`: the report PDF.

Steps 3–6 can be rerun from the committed Mplus outputs with `B02_ONLY=parse`, `B03_ONLY=parse`, `B04_ONLY=parse` and `B05_ONLY=compare`; parse mode for `b_03` and `b_04` needs `data/derived/` from step 2.

## List of tables and programs

| Figure or table in the report | Program | Output file |
|---|---|---|
| Figures 1–2 | Graphviz | `report/figures/fig1_flowchart.png`, `fig2_b2_model.png` |
| Figures 3–5 | `R/b_06_report3.R` | `report/figures/fig3_gamma11_h3.png`, `fig4_sensitivity.png`, `fig5_gamma04.png` |
| Table 2 (H1) and Table S1 (H3) | `R/b_03_models_mplus.R` | `results/b/b03_pooled.csv` |
| Table S2 (sensitivity) | `R/b_04_models_more.R` | `results/b/b04_pooled.csv` |
| Table S3 (all B2 parameters) | `R/b_03_models_mplus.R` | `results/b/b03_pooled.csv` |
| Section 4.5 design check (M0–M3) | `R/x_g04_design.R` | `results/b/x/g04_design_2026-11-23.csv` |
| Section 4.6 cross-check | `R/b_05_wemix_crosscheck.R` | `results/b/b05_crosscheck.csv`, `b05_crosscheck.md` |
| Section 3.6 power | `R/b_02_power_mplus.R` | `results/b/b_02_power.csv`, `b_02_power.md` |

`results/README.md` explains the result files.

## Limitations

One country, one cycle, no independent test; not preregistered; one principal's three-item rating of ICT shortages; about half of the digital reading values are imputed by PISA's conditioning model; no replicate weights; an association, not a causal effect. Section 5.5 of the report has the full list.

## References

The report has the full reference list. The main methods sources are Mayo (2018) for severity, Heisig and Schaeffer (2019) for random slopes with cross-level interactions, Rubin (1987) and Barnard and Rubin (1999) for pooling plausible values, and Bailey et al. (2023) for WeMix.

## Acknowledgements

The data come from the OECD's Programme for International Student Assessment (PISA) 2012. The code and drafts of the report were written with assistance from Claude Code (Anthropic).

## How to cite

The report (preprint): Wang, Q., & Zhang, Y. (2026). *Do school ICT resources bend the within-school socioeconomic gradient? A two-level test with US PISA 2012* [Preprint]. EdArXiv. DOI to be added.

The code and results: Wang, Q., & Zhang, Y. (2026). *Do school ICT resources bend the within-school socioeconomic gradient? A two-level test with US PISA 2012* [Computer software and report]. Zenodo. https://doi.org/10.5281/zenodo.24665331

Please also cite Phase A: Wang, Q., & Zhang, Y. (2026). *Opportunity to learn, socioeconomic status and school ICT in US achievement: From TIMSS 2011 to PISA 2012* (Version 0.1.0) [Computer software and report]. Zenodo. https://doi.org/10.5281/zenodo.24407221

## Questions and issues

Please open a GitHub issue.

## License

Code: MIT (`LICENSE`). Report text and figures: CC BY 4.0 (`LICENSE-report`). The PISA 2012 data are © OECD and are not redistributed here.
