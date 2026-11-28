# Phase B outline: multilevel test of SES × school ICT (US PISA 2012)

**What this is:** one place for everything said about Phase B across the project's chats. Repeats are merged. Where chats disagreed, or a later decision replaced an earlier idea, both are shown, with the current position.
**Detail lives elsewhere:** `docs/spec_phase_b.md` is the analysis spec. This outline is the overview and the decision log.
**Status (2026-11-21):** spec confirmed. Nothing fitted.

**Sources:**
- five chat summaries the user pasted on 2026-11-21;
- `from_code/phase_b_plan.md`;
- Phase A's earlier brief, `from_code/phase_b_brief.md` (branch `claude/bold-gates-y7az9v` of the Phase A repo, superseded by the plan; read only for its note on `FORMID`);
- the user's decisions of 2026-11-20 and 2026-11-21.

![Phase B design and procedure](figures/phase_b_flowchart.png)

*Phase B design and procedure. Section numbers (§) refer to `docs/spec_phase_b.md`; the focal model inset shows the cross-level term γ<sub>11</sub> (H1) as the effect of school ICT on the random SES slope. Source: `figures/phase_b_flowchart.dot` (Graphviz).*

## 1. Purpose
- **The proper test of the SES × ICT moderation.**
  - Phase A, at school level (139–146 schools), found one lead: more ICT resources went with a steeper SES slope for digital reading (.11–.13).
  - It did not survive multiple-testing correction (BH q = .36), and it weakened with ESCS.
  - Power was about 25%. A school-level test would need about 510 schools (Phase A report §8.7).
  - Phase B moves the test to student level, as a cross-level interaction.
- **The student-level version of the Phase A model**, with weights and plausible values handled correctly.

## 2. Scope and data
- **Data:** US PISA 2012 only, 4,978 students in 162 schools; the same file as Phase A.
- **Earlier idea, now replaced:** use PISA 2015 or later, where every student tests on computer, so no digital score is imputed.
  - **Replaced by decision 6 (2026-11-21):** no other data.
  - The imputation problem is handled instead by a sensitivity analysis restricted to students who took the computer test (section 6).
- **TIMSS 2011, now out of this repo:** students within classes, with teacher computer use and OTL at class level, once the files arrive. The repo name (`…-PISA2012`) now excludes TIMSS. Where the TIMSS models go is open (section 9).

## 3. Hypotheses
Fixed in the spec before any fitting and frozen at commit `b78a414`; the reports state that the Phase A results had been seen. *(Originally "to be preregistered on OSF"; changed 2026-11-22: Phase B is not preregistered, decision 1.)*
- **H1 (confirmatory):** school ICT resources × student SES (group-mean centred) > 0 for digital reading.
- **H2 (confirmatory):** that interaction is larger for digital than for print reading.
- **H3 (exploratory, two-sided):** the sign depends on the kind of ICT: positive for resources, negative for use, across all six outcomes.
- **Earlier wording, open:** Phase A's moderation report suggested preregistering *both* directions, "resources amplify the SES slope, use flattens (compensates) it". The plan and spec make the use direction exploratory and two-sided. Section 9, item 3.
- **Added in the spec:** a "bridge" estimate, school-mean SES × ICT on mean achievement. It is the two-level counterpart of Phase A's school-level result, reported but not tested.

## 4. Model
- **Levels:** students (level 1) within schools (level 2).
- **Level 1:**
  - achievement = intercept + SES slope × student SES (centred on the school mean, with a random slope) + OTL;
  - in B3, also SES → OTL → achievement.
- **Level 2:**
  - school-mean SES, school-mean OTL and school ICT predict mean achievement (and mean OTL in B3);
  - ICT predicts the SES slope. That cross-level term is the test.
- **B2 as an Mplus diagram:** the random SES slope `s` is a latent school-level variable that school ICT predicts (γ11 = H1).

  ![Model B2 in Mplus terms](figures/b2_mplus_model.png)

- **Level-2 controls (2026-11-21):** school-mean SES and OTL, plus school type, teacher shortage, and school means of disciplinary climate and cognitive activation (spec section 3.6). Location, size, student–teacher ratio and teacher–student relations are sensitivity-only. Latent versions are in B3.
  - PISA 2012 has no teacher questionnaire or teacher ID, so teacher-related variables come from principal reports or student reports averaged to the school.
- **ICT measures:** resources (SC14, reversed) is confirmatory. Use (SC13) is exploratory, to see whether the sign flips as in Phase A. They are fitted in separate models.
- **Models,** for each outcome and ICT measure:
  - **B0:** null model, giving the ICC (math .24 in the Phase A audit);
  - **B1:** random intercept, with SES and OTL group-mean centred;
  - **B2:** random SES slope plus ICT × SES. The main test;
  - **B3:** two-level SEM, SES → OTL → achievement, within and between schools;
  - **H2:** print and digital reading in one model, testing the difference of the two cross-level terms (the spec defines it as a new parameter pooled over PVs).
- **OTL, how it evolved:**
  - chats ranged from "optionally + OTL" to "leave OTL out of the SES × ICT test";
  - **current (spec):** OTL in the primary model, mirroring Phase A, with "no OTL" as sensitivity S5. To confirm.
- **SES:** the composite is primary and ESCS the sensitivity. Both are always reported.
  - One early chat named ESCS as the centred level-1 SES. That was replaced by decision 4.

## 5. Estimation
- **Weights:**
  - level 2 = `W_FSCHWT`;
  - level 1 = `W_FSTUWT / W_FSCHWT`, scaled (Mplus `WTSCALE = CLUSTER`, `BWTSCALE = SAMPLE`; scaled once in R so that WeMix gets the same weights);
  - to confirm against the Technical Report.
- **Plausible values:** fit once per PV (5 times) and pool with Rubin's rules.
- **Missing OTL:** about a third of students lack it by design (rotated questionnaire forms).
  - Never drop incomplete cases in the primary analysis.
  - **Settled (decision 3):** FIML in Mplus is primary. For the Mplus–WeMix cross-check, both are fitted on complete cases. Multiple imputation is not used.
- **Software:** Mplus (called from R with MplusAutomation) is primary. R `WeMix` is the cross-check on B1 and B2, which must agree within the spec's tolerances.
  - Earlier chats left this open ("WeMix, Mplus, or both"); the plan settled it.
- **Multiple testing:**
  - earlier: BH across tests;
  - **current (spec):** a fixed sequence H1 → H2 for the confirmatory pair, and BH within the exploratory family. To confirm.
- **Power:** a Monte Carlo power simulation in Mplus before fitting. Its minimum detectable effect goes into the preregistration.

## 6. The computer-based test problem
- Not every student took the computer-based test. Their digital reading PVs are then drawn from PISA's conditioning model.
  - That model includes SES, but not a school-ICT × SES term.
  - So it could pull the SES slope, and the cross-level interaction, toward the conditioning model's values (Phase A report §8.4, point 6).
- **Counts, to reconcile:**
  - Phase A's earlier brief: `FORMID` (the computer-based form) is non-missing for 2,572 of 4,978 students, about 16 per school;
  - Phase A report: about 19 students per school were *sampled* for the computer test;
  - sampled vs. present may explain the gap.
- **Options discussed:** all students, or only those who took the computer test (n ≈ 2,572).
  - **Current (spec):** all students primary, computer-test takers only as sensitivity S7.
  - **C1 result (2026-11-21, [check_c1_cba.md](check_c1_cba.md)):** the digital reading PVs exist for all 4,978 students, but only 2,572 have a computer-test form. So about 2,406 students' scores are imputed. The 2,572 are most likely those who *sat* the test, out of about 3,114 sampled (19.2 per school). The conditioning model's contents and the weights still need the Technical Report.

## 7. Where it runs and the order of work
- **Where:** the user's laptop. Mplus is a local licence, and CRAN is blocked in cloud sessions. No validated Python option exists for this design.
- **How (settled 2026-11-21):** Code writes the R scripts and Mplus inputs; the user runs them on the laptop and returns the outputs.
- **Order** (the flow chart):
  1. spec (confirmed 2026-11-21);
  2. checks C1–C4;
  3. data preparation `R/b_01` (no outcome model);
  4. power simulation `R/b_02`;
  5. **Report 1**, data and power;
  6. **Report 2**, the OSF preregistration; register;
  7. B0, then B1–B3, H2 and the cross-check;
  8. **Report 3**, results;
  9. **Report 4**, the study report.
- **Earlier ordering, settled 2026-11-21 (proceed):** Phase B was to start "after the gate", a review of the A1 (TIMSS) and A2 (PISA) reports.
  - A1 still waits for the TIMSS files, and Phase B has started on PISA without it.
  - Phase A's planned `R/a2_07` (per-PV pooling and a weighted school-level run) was listed "before Phase B" and is not done. It is a Phase A task, in the Phase A repo.

## 8. Literature and documentation checks

**Literature review (2026-11-21):** [lit_review_multilevel_pisa2012.md](lit_review_multilevel_pisa2012.md), 54 verified sources. Findings are per abstract, because full texts were blocked.
- **Model structures:**
  - single-country PISA 2012 studies are mostly two-level;
  - random slopes and cross-level interactions are rare;
  - US multilevel work on PISA 2012 is thin (one EPAA study, one JERAP study, the WeMix vignette);
  - no US multilevel study of digital reading was found.
- **Significant level-2 variables:**
  - school-mean SES is the most consistent;
  - school-mean OTL and disciplinary climate are also supported, mostly for math. The OTL items may partly measure math self-concept;
  - school ICT is mixed: often null or negative, and curvilinear for use;
  - no verified PISA 2012 multilevel estimates were found for school size, location, student–teacher ratio, autonomy or ability grouping.
- **ICT × SES:**
  - no study tests school ICT as a moderator of the within-school SES slope for reading or digital reading;
  - prior evidence is mixed: mostly compensatory (ICT narrows gaps), with one amplifying finding.
- **Methods:** these support the spec:
  - always include the random slope;
  - centre within school, with a latent sensitivity analysis;
  - pool PVs with Rubin's rules;
  - simulate power for the cross-level term, which is weak at about 140 schools.

  Mang et al. (2021) favour school weights only, hence the proposed S8.
- **Proposals for the spec:** section 15, items 8–11 (direction of H1, more level-2 controls, weight sensitivity runs, digital reading net of print).

**Technical Report check (C1):** section 6 and [check_c1_cba.md](check_c1_cba.md).

## 9. Decision log

| # | Decision | Options raised in chats | Status |
|---|---|---|---|
| 1 | Preregister | yes / no | **Changed 2026-11-22: no.** The plan is frozen at commit `b78a414` before any fitting; the reports must not say "preregistered" (earlier: yes, OSF secondary-data template) |
| 2 | Outcomes | digital reading first; reading only; all six | **Settled:** H1 and H2 on digital and print reading; the other four exploratory (H3) |
| 3 | Missing OTL | FIML; MI; leave OTL out | **Settled:** FIML primary; complete cases for the cross-check |
| 4 | SES | ESCS; composite | **Settled:** composite primary, ESCS sensitivity |
| 5 | Repo | — | **Settled:** `ses-olt-achivement-multilevel-PISA2012` |
| 6 | Independent data | other PISA 2012 countries; PISA 2015+ | **Settled:** no; US PISA 2012 only |
| 7 | Software | WeMix; Mplus; both | **Settled (plan):** Mplus primary, WeMix cross-check |
| 8 | ICT in the cross-level term | use; resources; both | **Settled (hypotheses):** resources confirmatory, use exploratory, in separate models |
| 9 | Direction of the hypotheses | preregister "resources amplify" (H1) and "use flattens"; or two-sided | **Settled (2026-11-21):** H1 one-sided (positive). The use direction stays exploratory and two-sided in H3 |
| 10 | OTL in the focal model | include; optional; leave out | **Proposed:** include, with S5 without OTL |
| 11 | Digital reading sample | all students; computer-test takers only | **Proposed:** all primary, takers as S7; informed by C1 |
| 12 | How work runs on the laptop | local Claude Code; Code writes inputs | **Settled (2026-11-21):** Code writes the R scripts and Mplus inputs; the user runs them on the laptop |
| 13 | Gate before Phase B | review A1 and A2 first | **Settled (2026-11-21):** proceed with Phase B on PISA without waiting for A1 |
| 14 | Where TIMSS 2011 multilevel models go | this repo; another repo | **Deferred (2026-11-21):** decide later |
| 15 | Spec details (testing sequence, γ12 control, bridge term, centring, inclusion, power values, tolerances) | — | **Settled (2026-11-21):** spec confirmed (section 15) |
| 16 | Level-2 controls; weight sensitivity runs; digital reading net of print | from the literature review | **Settled (2026-11-21):** add school type and other literature-justified school- and teacher-related controls, observed and latent (the set in spec section 3.6, approved); S8 school weights only and S9 unweighted; S10 digital net of print |
| 17 | H1 decision rule | one-sided α = .05; stricter cut-off; rerun the simulation | **Settled (2026-11-21):** z > 1.96 (one-sided p < .025), because the power simulation showed the SE of γ11 slightly too small (two-sided false positives .070–.077, coverage .92–.93). MDE .048 |
