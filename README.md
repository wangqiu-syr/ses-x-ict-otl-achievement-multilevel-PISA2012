# Do school ICT resources bend the within-school socioeconomic gradient? A two-level test with US PISA 2012

[Qiu Wang](https://orcid.org/0000-0003-1635-8050) (Syracuse University) and [Yue Zhang](https://orcid.org/0000-0002-9070-9990) (Google) · Version 1.0.0 · November 2026 · **[Read the report](report/report.md)** ([PDF](report/report.pdf))

Preprint: EdArXiv, DOI to be added after moderation. Software archive: Zenodo, DOI to be added after the release.

This repository is the replication package for the report, the second phase (Phase B) of a project. Phase A ([`wangqiu-syr/ses-olt-achievement-TIMSS2011vsPISA2012`](https://github.com/wangqiu-syr/ses-olt-achievement-TIMSS2011vsPISA2012); preprint [doi:10.35542/osf.io/xsv5g_v1](https://doi.org/10.35542/osf.io/xsv5g_v1); code [doi:10.5281/zenodo.24407221](https://doi.org/10.5281/zenodo.24407221)) found, at school level, a borderline sign that school ICT resources steepen the SES slope of digital reading. Phase B tests that moderation within schools, in two-level models of 4,460 US students in 139 schools.

## Key findings

- **H1 not supported.** The pre-specified cross-level interaction, school ICT resources × student SES on digital reading, is γ11 = −0.50 PISA points (SE 1.44; 95% CI −3.35 to 2.35; one-sided p = .64).
- **A bounded null (post hoc).** The 95% CI excludes the minimum detectable effect (4.3 points, 0.048 SD), and γ11 is statistically equivalent to zero at bounds of ±17.6% of the within-school SES slope or wider (at an illustrative ±25%, p = .007; deviation 8).
- **Robust across specifications.** All 12 γ11 estimates (6 outcomes × 2 ICT measures) are null, and so are 14 sensitivity runs: other SES and OTL measures, complete cases, other weights, extra controls, a latent ICT factor that corrects for measurement error, and the computer-test takers only (the same null, with a weaker bound). Mplus and WeMix agree.
- **The SES slope barely varies between schools,** which leaves little for any school resource to explain.
- **Phase A's school-level signal is not mirrored by a within-school moderation;** between schools, the weighted estimate is too imprecise to settle the question.

![Figure 1 of the report. Design and procedure, in the order of the commit record: data, power simulation, frozen plan (not registered), models, pre-specified tests, exploratory and sensitivity analyses, post hoc interpretation.](report/figures/fig1_flowchart.png)

## Products

| Product | What it is | File |
|---|---|---|
| Report 1 | Data checks (D0–D7) and power simulation (minimum detectable effects) | [results/b/b_01_data.md](results/b/b_01_data.md), [results/b/b_02_power.md](results/b/b_02_power.md) |
| Report 2 | Analysis plan, frozen at commit `b78a414` before any outcome model was fitted; **not preregistered** | [docs/prereg_osf.md](docs/prereg_osf.md) (spec: [docs/spec_phase_b.md](docs/spec_phase_b.md)); check the freeze: [docs/frozen_plan/](docs/frozen_plan/README.md) |
| Report 3 | Full results: pre-specified H1 and H2, exploratory H3, sensitivity, γ04, cross-check | [results/b/summary.md](results/b/summary.md) |
| Report 4 | **The study report (the EdArXiv preprint)** | [report/report.md](report/report.md), [report/report.pdf](report/report.pdf) |
| Deviations | The decision not to register (row 0) and ten deviations from the frozen plan, with dates and reasons | [results/b/deviations.md](results/b/deviations.md) |

## Repository layout

```
README.md        this file: the replication README
report/          Report 4, the study (the preprint)
  report.md        question, background, methods, results, discussion, references, appendices
  report.pdf       the same report as a PDF, built by pdf/build.sh
  figures/         Figures 1–5
  pdf/             build.sh and print.js (the PDF build)
docs/            spec (docs/spec_phase_b.md), frozen plan (Report 2), outline, literature review, notes; figures/
  frozen_plan/     the plan files as at commit b78a414, checksums, and a git bundle of the history up to the first outcome-model script
R/               scripts b_01 … b_06 (Phase B, in order), b_measures.R (Phase A's measures), x_* (exploratory checks); see R/README.md
mplus/           Mplus inputs (.inp) and outputs (.out), by step
results/b/       Reports 1 and 3, result files (estimates, pooled results, convergence, cross-check), figures, x/ (exploratory checks)
data/README.md   how to obtain the PISA file (the data are not in the repository)
tests/           testthat suite
CITATION.cff     how to cite (GitHub)
.zenodo.json     metadata for the Zenodo archive
LICENSE          MIT, for the code
LICENSE-report   CC BY 4.0, for the report text and figures
```

## Data availability

- The PISA 2012 data are © OECD, public, and used under the OECD's terms. They are **not** redistributed here and are not covered by this repository's licences.
- [data/README.md](data/README.md) says how to obtain and rebuild the US extract (4,978 students, 162 schools) and gives its SHA-256, which `R/b_01` checks.
- No student-level records are committed: `data/`, `*.sav` and Mplus `.dat` files are gitignored. Committed files hold school sizes, estimates and summaries only.

## Computational requirements

- **Mplus 9.1** (licence needed) for all outcome models and the power simulation; R calls it with `system2`.
- **R ≥ 4.3** with `haven`, `lme4` and `testthat`; `WeMix` (4.0.4) for the cross-check. The cloud sessions used R 4.3.3 (haven 2.5.4); the laptop's R version, which drove the Mplus runs, was not recorded. There is no `renv.lock`.
- Runtime on a laptop with 10+ cores: the power simulation (80 cells × 1,000 replications) takes hours; `b_03` (180 runs) and `b_04` (171 runs plus retries) under an hour each.

## Instructions to replicators

Run from the repository root, in order. Each script writes its outputs to `results/b/` (and Mplus files to `mplus/`).

1. Put the PISA file in `data/raw/pisa2012/user_sav/` ([data/README.md](data/README.md)).
2. `Rscript R/b_01_prepare_pisa2012.R` — analysis files and data checks (Report 1a).
3. `Rscript R/b_02_power_mplus.R` — power simulation (Report 1b).
4. `Rscript R/b_03_models_mplus.R` — B0, B1, B2 (H1, H3), with retries for runs that fail check E1.
5. `Rscript R/b_04_models_more.R` — B2-J (H2), sensitivity S1–S12, S3/S3-ref, complete-case runs.
6. `Rscript R/b_05_wemix_crosscheck.R` — WeMix fits and the Mplus–WeMix comparison.
7. `Rscript R/b_06_report3.R` — Report 3 and its figures.
8. `Rscript tests/testthat.R` — tests (688 pass without `data/derived/`).
9. `bash report/pdf/build.sh` — the report PDF (pandoc ≥ 3, Node with Playwright).

Steps 3–6 can be rerun from the committed Mplus outputs with `B02_ONLY=parse`, `B03_ONLY=parse`, `B04_ONLY=parse` and `B05_ONLY=compare`; parse mode for `b_03`/`b_04` needs `data/derived/` from step 2.

## How to cite

The report: Wang, Q., & Zhang, Y. (2026). *Do school ICT resources bend the within-school socioeconomic gradient? A two-level test with US PISA 2012* [Preprint]. EdArXiv. DOI to be added.

The code and results: Wang, Q., & Zhang, Y. (2026). *Do school ICT resources bend the within-school socioeconomic gradient? A two-level test with US PISA 2012* (Version 1.0.0) [Computer software and report]. Zenodo. DOI to be added.

## License

Code: MIT ([LICENSE](LICENSE)). Report text and figures: CC BY 4.0 ([LICENSE-report](LICENSE-report)). The PISA 2012 data are © OECD and are not redistributed here.
