> **Not used (2026-11-22):** the authors decided not to preregister. This file is kept as a record of the analysis plan at commit `b78a414`.

# OSF registration checklist (Phase B)

Prepared 2026-11-21; updated the same day for OSF's from-scratch registration route (OSF no longer requires a project). The materials are in the zip `osf_phaseB_materials.zip`, built from this repo. osf.io could not be opened from the cloud session, so button labels may differ slightly.

## Before you start
- [x] **Author list:** Qiu Wang and Yue Zhang, in that order (confirmed 2026-11-21).
- [ ] **Yue Zhang** has read the preregistration and agrees to be listed.
- [ ] **Nothing fitted:** no model of an outcome has been fitted to the data. This is the integrity statement.

## 1. Start a registration from scratch (OSF Registries, no project needed)
OSF's help pages, found by search on 2026-11-21, describe starting a registration without a project ([Start a Registration](https://help.osf.io/article/162-start-a-registration)).
- [ ] At osf.io, open **Registries** and click **Add New**.
- [ ] Step 1, "Do you have content for registration in an existing OSF project?": answer **No**.
- [ ] Pick the **secondary data preregistration** template (van den Akker et al., 2021), then click **Create Draft**. The draft saves as you go ([Manage Draft Registrations](https://help.osf.io/article/160-edit-a-draft-registration)).
- [ ] **Contributors:** add Yue Zhang in the draft's contributors step. Registrations with several admins may need every admin's approval.

## 2. Fill the form, attaching files inside the draft
In a from-scratch registration, documents are attached in the draft itself as you fill it in. There is no project storage to freeze. The GitHub repo is private, so the files attached here are the public record of the design and code.

- [ ] Paste each answer from `01_prereg_osf_paste.txt`. Its `---` headings match the question topics:
  - title, authors, research questions, hypotheses;
  - dataset, availability, access, download date, data collection, codebooks;
  - manipulated variables, measured variables;
  - prior publications, prior knowledge;
  - statistical models, effect size, statistical power, inference criteria, data exclusion, missing data, outliers;
  - estimation checks, sensitivity analyses, exploratory analyses, deviations;
  - statement of integrity.
- [ ] If a question doesn't match a heading, paste its exact wording into the chat and Code will write the answer.
- [ ] **Attach files** wherever the form offers an upload:
  - with the statistical models: `03_spec_phase_b.md` and `05_b2_mplus_model.png`;
  - with the power analysis: `07_report1b_power.md`;
  - with the variables or data description: `06_report1a_data.md`;
  - if there is a general files or supplementary step: the whole `osf_phaseB_materials.zip`, which holds everything, including the code and the 80 Mplus inputs.
- [ ] **Do not attach any data file** (`.sav`, `data/derived/`). The PISA data are OECD's and are not needed.

| File | What it is |
|---|---|
| `00_README_registration_steps.md` | This checklist |
| `01_prereg_osf_paste.txt` | **The text to paste into the OSF form** |
| `02_prereg_osf.md` | The same preregistration, formatted |
| `03_spec_phase_b.md` | The confirmed analysis spec |
| `04_phase_b_flowchart.png` | Design and procedure flow chart |
| `05_b2_mplus_model.png` | The focal model B2 as an Mplus diagram, with its syntax |
| `06_report1a_data.md` | Report 1a: data checks and samples (no outcome relationships) |
| `07_report1b_power.md` | Report 1b: Monte Carlo power, minimum detectable effects |
| `code/R/` | `b_measures.R`, `b_01_prepare_pisa2012.R`, `b_02_power_mplus.R` |
| `code/mplus_power_inputs/` | The 80 Mplus Monte Carlo inputs |
| `results/` | Data checks, sample sizes, variables, students per school, raw-file fingerprint, power results (CSV) |
| `background/` | Phase B outline and decision log, literature review, check C1 |

## 3. Before submitting
- [ ] **Read back the key numbers:**
  - H1 supported only if z > 1.96;
  - MDE γ11 = .048 (.044–.053); Δ = .028 / .034;
  - 139 schools / 4,460 students for ICT resources.
- [ ] **Visibility:** public now, or an embargo until the paper. OSF offers an embargo option; either is a valid preregistration.
- [ ] **Submit.** A registration cannot be deleted afterwards, only withdrawn.

## 4. After submitting
- [ ] Wait for approval by the project's admins, if several.
- [ ] Copy the registration's URL and DOI into the chat. They are then recorded in `docs/prereg_osf.md` and the README.
- [ ] Only then may models be fitted (the plan's rule at the time): rerun `R/b_01` on the laptop, then B0 (`R/b_03`).
