---
title: "Do school ICT resources bend the within-school socioeconomic gradient? A two-level test with US PISA 2012"
subtitle: "EdArXiv preprint, version 1.0.0"
author: "Qiu Wang (Syracuse University, ORCID 0000-0003-1635-8050) and Yue Zhang (Google, ORCID 0000-0002-9070-9990)"
date: "November 2026"
---

<!-- Report 4 of Phase B = the EdArXiv preprint, version 1.0.0. Every number is taken from the committed result files
     (results/b/*.csv; Report 3 = results/b/summary.md); the equivalence test and SE check of section 4.1 (deviation 8)
     are computed from results/b/b03_pooled.csv; the severity values are confidence levels of bounds already reported.
     Wording rule: Phase B is NOT preregistered. The plan was frozen at commit b78a414 (docs/frozen_plan/). -->

Text and figures: CC BY 4.0. Code: MIT. The repository's README explains how to reproduce the reported numbers; software versions are only partly recorded (see "Data, code and reproducibility").

## Abstract

**Background.** A school-level analysis of these US PISA 2012 data (Phase A) suggested, though not robustly, that school information and communication technology (ICT) resources steepen the relation between students' socioeconomic status (SES) and digital reading. Whether this holds *within* schools needs a two-level test.

**Methods.** 4,460 students in 139 schools. A weighted two-level model let the within-school SES slope vary across schools and predicted it from principal-reported ICT resources (the cross-level interaction γ11), with school controls and five plausible values pooled. The analysis plan was frozen before any model was fitted; the study was not preregistered.

**Results.** The within-school SES gap was 16.4 PISA points per SD of SES. One SD more ICT resources was associated with a change of −0.5 points in this gap (95% CI −3.4 to 2.4; one-sided p = .64), so the pre-specified hypothesis was not supported. In post hoc analyses, the interval excluded the smallest moderation the design had 80% power to detect (4.3 points), and γ11 was statistically equivalent to zero at bounds of ±17.6% of the SES slope or wider. The null held across 14 sensitivity analyses, including students whose digital reading was measured rather than imputed, although that interval was wider.

**Conclusion.** Within US schools in 2012, principal-reported ICT resources were not associated with the SES gradient in digital reading. Whether they relate to it between schools remains open.

## 1. Introduction

Schools differ in the computers, connectivity and software they can offer, and students differ in the digital resources they bring from home. Two opposite expectations follow. On a *compensatory* view, school ICT gives students from poorer homes access they lack elsewhere, so the SES gradient should be flatter where school ICT is better. On an *amplifying* view, students from richer homes are better placed to use what the school offers, so the gradient should be steeper (Ma, 2021; OECD, 2015). PISA 2012 suits the question for the United States: it assessed digital reading on computer (for a subsample of students; section 3.2) alongside print reading, and principals reported how far shortages of computers, internet access and software hindered instruction.

Throughout, **SES** is students' socioeconomic status and **ICT** is information and communication technology. The **SES gradient** (or SES gap) means the slope of achievement on student SES, in PISA points per SD of SES. School ICT is measured by principals' reports of how far shortages of ICT hinder instruction, reversed (section 3.3); "ICT resources" below always means this measure.

**The signal (Phase A).** This study is the second phase of a project. The first phase, Phase A (Wang & Zhang, 2026), compared TIMSS 2011 and PISA 2012; its PISA 2012 part used the same US file as this study and worked at the school level, with unweighted PLS-SEM models of school means (96 models). For digital reading, the school-level SES × ICT resources path was .11–.13 (p = .02–.05) with an SES composite, but .08–.10 (n.s.) with ESCS, and no estimate survived a correction for testing many coefficients across the 96 models (Benjamini–Hochberg false discovery rate correction; every adjusted p-value, or q, was .36 or larger). The sign followed the kind of ICT: positive for resources and negative for use, in all 24 cells of each. The result was suggestive and consistent with the amplifying view, but it was neither robust nor at the level where the question lives.

**Why a second phase.** A school-level interaction compares schools with one another. It cannot say whether, inside a school, students from richer and poorer homes differ less (or more) when that school has better ICT. That is a cross-level question, whether a school characteristic is related to a within-school slope, and it needs a two-level model with a random slope for the student-level variable (Heisig & Schaeffer, 2019).

**Interpreting a null result.** Two things that bear on a null result were fixed before any model was fitted: the decision rule for H1 and the smallest moderation the design could detect with 80% power. Three further tools were added after the results were known. The first is an *equivalence test*, which asks not whether an effect differs from zero but whether it is smaller than a bound that matters; it is carried out as two one-sided tests (TOST; Schuirmann, 1987; Lakens, 2017). The second is a 10% inflation of the standard error. The third is Mayo's (2018) severity reasoning. All three are reported separately, as post hoc interpretation (sections 4.1 and 5.2).

**Hypotheses.** Model B2 (section 3.4) lets the within-school SES slope differ between schools (a *random slope*) and predicts it from school ICT; γ11, the coefficient of this *cross-level interaction* ICT × within-school SES, is the change in the SES slope per SD of ICT. H1 and H2 were the pre-specified tests. The sensitivity analyses S1–S12 were also in the plan (S3 and S10 as modified, deviations 3 and 4). H3 and the bridge estimate γ04 are exploratory.

- **H1 (pre-specified, one-sided):** for digital reading, principal-reported ICT resources (fewer shortages) steepen the within-school SES slope (γ11 > 0).
- **H2 (pre-specified, one-sided):** the moderation is larger for digital than for print reading (Δ = γ11(digital) − γ11(print) > 0).
- **H3 (exploratory, two-sided):** the sign of γ11 depends on the kind of ICT (positive for resources, negative for use) across six outcomes.
- **Bridge estimate (reported, not tested):** γ04, the between-school interaction of ICT with school-mean SES, the two-level counterpart of Phase A's estimate.

**Why H1 is one-sided.** The literature supports both directions, but the pre-specified question was whether Phase A's positive school-level estimate for ICT resources reappears within schools; only that direction was the claim to test. The one-sided test cannot detect a compensatory moderation, so we also report two-sided p-values and an equivalence test, which bounds the estimate in both directions (section 4.1).

**What this test is and is not.** H1 is a pre-specified test of a *new* estimate: the within-school slope, which Phase A averaged away. No student-level outcome model had been fitted to these data before the plan was frozen. The test uses the same students, schools and ICT measure whose school-level results prompted it, so it is not an independent replication; the frozen plan itself says H1 is not an independent test.

## 2. Background

**Multilevel analyses of PISA 2012.** Single-country analyses of PISA 2012 are mostly two-level (students in schools). Random slopes and cross-level interactions are uncommon (Caro et al., 2016; Lazarević & Orlić, 2018). Among the US PISA 2012 studies found in our search (below), random slopes appear only in a study of instructional practice (Osborne, 2021) and in the WeMix package's worked example (Bailey et al., 2023). We found no multilevel study of US digital reading in PISA 2012.

**School-level predictors.** The most consistent school-level predictor is school-mean SES, the compositional effect (Karakolidis et al., 2016; Schmidt et al., 2015). School-mean opportunity to learn (OTL) also predicts achievement (Schmidt et al., 2014; Wang et al., 2022), with the caveat that PISA's OTL items partly capture mathematics self-concept (Yang Hansen & Strietholt, 2018). Disciplinary climate, school type and teacher shortage have thinner but consistent support (Caro et al., 2016; Lazarević & Orlić, 2018; Sortkær & Reimer, 2018; Tan & Hew, 2017). Composition can also change the SES slope itself: in data from the Progress in International Reading Literacy Study (PIRLS) 2001 in many countries, classmates' family SES and home educational resources were more strongly related to fourth graders' reading than classmates' past literacy or attitudes, and high-SES classmates benefited high-SES students more than low-SES students (Chiu & Chow, 2015).

**ICT and the SES gradient.** Main effects of school ICT on achievement are often null or negative, and the pattern depends on whether access or use is measured (Courtney et al., 2022; OECD, 2015). In PISA 2012 data from 39 countries, the frequency of ICT use at school was negatively related to achievement in most countries, whereas students' positive attitudes toward educational technology were positively related, suggesting that the quality rather than the quantity of use matters (Petko et al., 2017). Evidence for the compensatory view comes mostly from *home* access or student *use*: home ICT access in 22 economies (Tan & Hew, 2017), ICT use in mainland China (Xiao & Hu, 2019) and home access in technology-poor schools in PISA 2018 (Ghimire & Regmi, 2025). Evidence for the amplifying view is a "second-level" divide in how ICT is used across schools of different SES (Ma, 2021), and, in PISA 2012 data from five East Asian systems, a small part of the SES–achievement relation running through students' home ICT use for information retrieval and social interaction, which widened the gap, while ICT use for learning did not mediate it (Chiao & Chiu, 2018). That study models ICT use as a mediator of SES in a single-level structural equation model, not school ICT as a moderator of the SES slope. Rasmusson (2016) found that the part of digital reading not explained by print reading was *less* tied to family background. Ghimire and Regmi (2025), whose title mentions cross-level interactions, pair student ICT variables (home access, competence, interest) with school ICT indices; their methods do not model SES or an SES slope. Our literature search (about 75 general web-search queries, not a database search, combining terms such as "PISA 2012", "multilevel" or "hierarchical linear model", "cross-level interaction", "ESCS slope", "school ICT resources", "digital reading" and "socioeconomic"; every source confirmed from publisher, DOI, ERIC or OECD records; full record in `docs/lit_review_multilevel_pisa2012.md` of the replication package) found no study that tests principal-reported school ICT resources as a moderator of the within-school SES slope for digital or print reading, and we are not aware of one, although a web search can miss studies (section 5.5).

## 3. Methods

### 3.1 Analysis plan, freeze and deviations

The analysis plan, confirmed by the authors, fixed the hypotheses, measures, models, weights, pooling, decision rules, power analysis, acceptance criteria and sensitivity analyses. The data preparation and the power simulation, neither of which fits an outcome model, were run first, because the power simulation needs the school sizes. The plan was then frozen in a git commit (`b78a414`) before any outcome model was fitted (Figure 1); the replication package holds the frozen plan, its checksums and the commit history in `docs/frozen_plan/` (see "Data, code and reproducibility"). The frozen plan said the study would be registered on OSF before the first model run (its decision 1). Before any outcome model was fitted, we chose not to register and instead to publish the plan with checksums and every deviation (Appendix C, row 0). The commit record documents this order (timeline in Appendix C). The only reason recorded at the time was the authors' decision; the rationale that registration would add little, because we had already seen Phase A's school-level results on these students, was written afterwards.

Besides the decision not to register (row 0), ten deviations from the frozen plan are logged with dates and reasons (Appendix C). Six were decided, wholly or in part, after the H1 result was known (3, 4, 7, 8, 9b and 10); all six concern sensitivity, exploratory or post hoc analyses, or how a null is interpreted, and cannot change the H1 decision.

![Figure 1. Design and procedure, in the order of the commit record. The analysis plan was frozen (commit b78a414) before any outcome model was fitted; the plan's registration step was dropped (not registered; Appendix C, row 0). Steps added after the H1 result are marked post hoc or exploratory. Model B2 is shown in Figure 2.](figures/fig1_flowchart.png){width=75%}

### 3.2 Data

The data are the PISA 2012 US student and school files (OECD, 2014): 4,978 students in 162 schools, the same file as Phase A (checked by its SHA-256 checksum, a digital fingerprint of the file). All 11 hard checks in the plan's data checks D0–D7 passed (three of the eight checks have several parts), including weighted national means of 481.4 (mathematics), 497.6 (print reading) and 511.2 (digital reading). The school inclusion rule reproduces Phase A's samples. The ICT resources sample used for H1 and H2 has **139 schools and 4,460 students** (14–40 students per school); the ICT use sample has 146 schools.

Achievement is given as five *plausible values* (PISA's multiply-imputed achievement scores; von Davier et al., 2009). Digital reading plausible values exist for every student, but only 2,572 students sat the computer-based test. For the other 2,406 (48%) the values are imputed from PISA's *conditioning model* (the background model used to generate plausible values) alone. The technical report describes this model (OECD, 2014, Ch. 9). If it omits the ICT × SES interaction, as is likely for a school-level rating, the interaction is biased toward zero for these students. Sensitivity analysis S7 therefore refits the H1 model on the computer-test takers only (2,270 students in the 139 H1 schools), and we report it beside the primary estimate (section 4.1).

### 3.3 Measures

- **Student level.**
  - *SES:* a composite of books at home, parents' highest education and home possessions (weighted z-scores, mean of at least 2 of 3, re-standardized), built exactly as in Phase A. S1 uses PISA's ESCS instead.
  - *OTL:* familiarity with mathematics concepts (FAMCONC, corrected for overclaiming). PISA 2012's opportunity-to-learn items concern mathematics, the main domain of that cycle; there is no reading-specific OTL measure, so FAMCONC is a proxy for general exposure to academic content and serves here as a control. It is missing for about a third of students by PISA's rotated design. S4 uses the alternatives `OTL_PT`, EXPUREM and EXAPPLM, and S5 drops OTL altogether, which leaves the H1 conclusion unchanged (γ11 = −1.27, SE 1.48; Table S2).
- **Outcomes.** Five plausible values each of digital and print reading (H1 and H2), and of mathematics, science, computer-based mathematics and problem solving (exploratory).
- **School ICT.**
  - *ICT resources* (H1, H2): the mean of three principal-reported items on whether shortages of computers, internet connectivity and software hinder instruction, reversed so that higher means fewer shortages. On the original 1–4 scale (4 = not at all), the school-weighted mean is 3.36 (SD 0.68), so most US schools report little hindrance; the index is skewed toward its ceiling, which limits how much variation in ICT shortages the test can use (section 5.5).
  - *ICT use* (H3): the mean of three items on the share of schoolwork that needs the internet.
  - Both are z-scored across the analysed schools (school-weighted).
- **School controls.** School-mean SES and OTL; private school; teacher shortage (TCSHORT); school means of disciplinary climate and cognitive activation, all chosen from the literature (section 2) before the freeze. S12 adds location, school size, student–teacher ratio and teacher–student relations.

### 3.4 Models

**Notation.** For student *i* in school *j*: $\mathrm{SES}_{w,ij} = \mathrm{SES}_{ij} - \mathrm{SES}_{b,j}$ and $\mathrm{OTL}_{w,ij} = \mathrm{OTL}_{ij} - \mathrm{OTL}_{b,j}$ are the within-school (group-mean-centred) SES and OTL (Enders & Tofighi, 2007); $\mathrm{SES}_{b,j}$ and $\mathrm{OTL}_{b,j}$ are the observed school means, grand-mean centred.

B0 is the null model. B1 adds the student and school predictors with a random intercept. **B2**, the focal model (Figure 2), adds a random slope on $\mathrm{SES}_w$ and models it at the school level:

$$Y_{ij} = \beta_{0j} + \beta_{1j}\,\mathrm{SES}_{w,ij} + \gamma_{20}\,\mathrm{OTL}_{w,ij} + e_{ij},\qquad \beta_{1j} = \gamma_{10} + \gamma_{11}\,\mathrm{ICT}_j + \gamma_{12}\,\mathrm{SES}_{b,j} + u_{1j}.$$

The within-school OTL is itself regressed on SES ($\mathrm{OTL}_{w,ij} = a_w\,\mathrm{SES}_{w,ij} + e^{O}_{ij}$). This brings OTL into the full-information likelihood, so that students without OTL stay in the analysis, and makes the within-school path SES → OTL → achievement explicit. At the school level, B2 enters $\mathrm{SES}_b$ and $\mathrm{OTL}_b$ as correlated predictors without a path between them; S3 and S3-ref add $\mathrm{OTL}_b$ = $a_b$ $\mathrm{SES}_b$ + …, which gives the between-school indirect effect (section 4.4) and leaves γ11 unchanged (S3-ref reproduces B2's −0.50).

γ11 is the hypothesis. γ12 ($\mathrm{SES}_b$ × $\mathrm{SES}_w$) is a control, so that γ11 does not pick up school SES composition: ICT resources and school SES are correlated. The intercept $\beta_{0j}$ depends on $\mathrm{SES}_b$, $\mathrm{OTL}_b$, ICT, the bridge term γ04 ($\mathrm{SES}_b$ × ICT) and the four controls, plus $u_{0j}$; $\mathrm{Cov}(u_{0j}, u_{1j})$ is free. The random slope is always estimated (Heisig & Schaeffer, 2019). H2 uses **B2-J**, a joint two-level model of print and digital reading in which each outcome has its own random intercept and slope, the random effects and residuals of the two outcomes are correlated, and Δ is a defined parameter.

![Figure 2. Model B2 in Mplus diagram conventions, with its syntax. Within level: $\mathrm{SES}_w$ predicts $\mathrm{OTL}_w$ ($a_w$), and both predict achievement; the SES slope s is random. Between level: s is regressed on ICT (γ11, H1) and school-mean SES (γ12); the intercept on school-mean SES, OTL, ICT, the bridge product and the controls. B2 has no school-level SES → OTL path; S3 and S3-ref add it.](figures/fig2_b2_model.png)

### 3.5 Weights, estimation and pooling

**Weights.** At level 1, each student is weighted by the conditional student weight `W_FSTUWT` / `W_FSCHWT`, scaled to the number of students in the school. At level 2, each school is weighted by the school weight `W_FSCHWT`, scaled to the number of schools (Asparouhov, 2006; Pfeffermann et al., 1998; Rabe-Hesketh & Skrondal, 2006; Rutkowski et al., 2010). The scaling is done once, and the same scaled weights go to both estimation programs. PISA's replicate weights are not used. Standard errors are robust (sandwich) errors, which allow for misspecified variances and for the clustering of students within schools; they capture the full first-stage clustering only if schools were the primary sampling units of the US 2012 sample, which we did not verify against the US technical documentation. The sampling strata are ignored, which typically overstates rather than understates sampling variance. A design-respecting check of γ11 with the replicate weights was not run (section 5.5).

**Estimation and convergence checks.** All reported models are two-level random-slope models estimated in Mplus 9.1 by robust maximum likelihood (MLR) with full information, so students without OTL stay in the analysis. A run counted as converged if it terminated normally without warnings about standard errors, non-positive-definite matrices or saddle points. A run that failed was refitted first with tighter convergence criteria and then, if needed, with τ01 (the intercept–slope covariance) fixed to 0. Simplifying the random part of a model in this way is common practice and costs little when the dropped term is near zero (Matuschek et al., 2017). Two plausible-value fits needed it: S7 and S4a each include one plausible value with τ01 fixed to 0, pooled with four in which it is free (deviation 9a). The primary H1 runs needed no retry. The plan also required the slope variance τ11, which measures how much the SES slope differs between schools, to be positive in every plausible value. This condition held. Estimated separately in each of the five plausible values, τ11 ranged from 9.6 to 25.6 points², and each estimate lay within about 1.1 SE of zero, so the slope variance is positive but small and imprecise.

**Pooling.** Each model is fitted once per plausible value and pooled by Rubin's (1987) rules (von Davier et al., 2009), with the Barnard and Rubin (1999) degrees of freedom based on the number of schools. For each estimate we report the fraction of missing information (FMI): the share of its sampling variance due to differences between the five plausible values, that is, to uncertainty about students' achievement rather than to sampling. A higher FMI means fewer degrees of freedom and wider intervals; below about .2 the plausible values agree closely.

**Cross-check with a second program.** The complete-case B1 and B2 models were refitted in R with WeMix (Bailey et al., 2023), and the WeMix estimates were compared with the Mplus estimates against tolerances set in the plan (section 4.6).

### 3.6 Hypothesis tests, power and decision rules

**H1** is supported only if z = γ̂11 / SE > 1.96, a one-sided test at α = .025. The plan first set one-sided α = .05; the authors changed it before the freeze, because the power simulation found the standard error of γ11 in B2 slightly too small (two-sided rejection at γ11 = 0 in 7.0–7.7% of replications instead of 5%; 95% coverage 92–93%). Under the z > 1.96 rule the simulated false-positive rate is .035–.039. The reported p-values and CIs use the t distribution with Barnard–Rubin degrees of freedom; for H1 the z and t versions give the same verdict.

**H2** is tested at one-sided α = .05 only if H1 is supported. This *fixed sequence* keeps the familywise error at .05 (Westfall & Krishen, 2001).

**H3** uses two-sided tests with Benjamini–Hochberg control (Benjamini & Hochberg, 1995; q = .05) over all 12 outcome × ICT cells, including the H1 cell. The sign pattern is reported as counts, without a test, because the outcomes are highly correlated.

**Power.** A Monte Carlo simulation in Mplus (1,000 replications per cell; the 139 observed school sizes; assumed population values; no outcome data) gave the **minimum detectable γ11, the smallest value with 80% power under H1's rule: 0.048 SD** (0.044–0.053 across 12 design variants; Arend & Schäfer, 2019; Mathieu et al., 2012). That is about 4.3 PISA points for digital reading (outcome SD 89.0). The minimum detectable Δ for H2 was about 0.028–0.034 SD, interpolated between the simulated values Δ = 0.02 and 0.04.

**Equivalence (post hoc; deviation 8).** The minimum detectable effect is a power benchmark, not a substantive bound. After the results, we added an equivalence test with two one-sided tests at α = .05 (TOST; Schuirmann, 1987; Lakens, 2017), equivalently by whether the 90% CI lies inside the bounds. Because no bound was fixed in advance, we lead with the *smallest bound the data can reject*, which needs no choice. We also show one illustrative bound, ±25% of the within-school SES slope per SD of ICT (±4.1 points, ±0.046 SD): one SD more ICT resources making the within-school SES gradient a quarter steeper or flatter. In PISA points, two students in the same school who are one SD above and one SD below the SES mean differ by about 33 points, and a quarter-steeper gradient would widen this gap by about 8 points per SD of ICT. As a benchmark, it is less than half the moderation by school-mean SES that the same model detects (γ12 = 10.4 points per SD of school-mean SES; section 4.1).

**Interpreting a null (post hoc; deviation 9b).** The plan said only that the 90% CI and the minimum detectable effect are reported and that a null at low power is inconclusive. After the results, we added a stricter interpretation rule: if the 95% CI excludes the minimum detectable effect, a moderation of that size is unlikely; a null whose interval includes it is inconclusive.

### 3.7 Probing the null: sensitivity and exploratory analyses

Fourteen sensitivity runs of the H1 cell vary the SES measure, the sample, the OTL measure, the controls, the weights, the outcome definition and the treatment of measurement error in ICT; Table S2 lists them (S1–S12, with three variants of S4), together with S3-ref, a reference run for S3 that is not counted among the 14 (section 4.4). S1 (ESCS) is also run for all 12 cells. None of them decides anything. Each targets one way in which a real moderation could have been missed or a null produced by the analysis rather than the data (Table 1).

**Table 1.** Alternative explanations for a null γ11 and the analysis that probes each (results in section 4).

| Alternative explanation | Probe | Section |
|---|---|---|
| The design was too weak to detect a moderation of interest | Minimum detectable effect (planned), compared with the 95% CI (post hoc); equivalence test with the smallest rejectable bound (post hoc) | 3.6, 4.1 |
| The standard error of γ11 is too small, so the tests are too lenient | 10% SE inflation (post hoc); z > 1.96 rule for H1 (planned) | 3.6, 4.1 |
| The moderation exists, but for another kind of ICT or another outcome | Two ICT measures × six outcomes (H3) | 4.3 |
| The SES or OTL measure is wrong | ESCS (S1); three other OTL measures (S4a–c); no OTL (S5) | 4.4 |
| Missing data or imputed digital reading values | Complete cases (S2); computer-test takers only (S7) | 4.4 |
| The weights | School weights only (S8; favoured by Mang et al., 2021); unweighted (S9) | 4.4 |
| Omitted school characteristics or competing moderators | No γ12 (S6); controls as slope moderators (S11); extra controls (S12); print reading as a covariate (S10; specification chosen after the H1 result, deviation 4) | 4.4 |
| Random error in the ICT measure attenuates γ11 | Latent ICT factor (S3; specification chosen after the H1 result, deviation 3) against its reference run (S3-ref) | 4.4 |
| The moderation lies between, not within, schools | Bridge estimate γ04, weighted and unweighted | 4.5 |
| The estimation program | Mplus–WeMix cross-check | 4.6 |

## 4. Results

All 180 B0–B2 runs and all 176 further runs converged (22 after a retry; two with τ01 fixed to 0, section 3.5), and every cell pooled five plausible values (Appendix A). The intraclass correlation of digital reading was .41, against .25 for print reading and .22 for mathematics. The higher value for digital reading may partly reflect the imputation of 48% of its values from the conditioning model (section 3.2); we did not compute the intraclass correlation among the computer-test takers, which would test this. Within schools, one SD of student SES went with 16.4 points of digital reading (SE 2.1) in B2.

### 4.1 H1: ICT resources × student SES, digital reading

**Table 2.** γ11 in B2, digital reading × ICT resources (5 PVs pooled). The 90% CI is the equivalence interval (section 3.6). The equivalence p reported in the text (.007) is the larger of the two one-sided p-values of the two one-sided tests.

| γ11 (points) | SE | std (SD) | df | one-sided p | two-sided p | 90% CI (points) | 95% CI (points) | 95% CI (SD) |
|---|---|---|---|---|---|---|---|---|
| −0.50 | 1.44 | −0.006 | 105 | .636 | .728 | −2.89 to 1.88 | −3.35 to 2.35 | −0.038 to 0.026 |

#### Pre-specified result

**H1 is not supported.** The estimate is small and negative, opposite to the hypothesis (z = −0.35, against the planned threshold z > 1.96). In relative terms, one SD more ICT resources goes with a change of −3% in the 16.4-point within-school SES slope (95% CI −20% to +14%). The planned benchmark, the minimum detectable effect, is 0.048 SD (4.3 points).

#### Post hoc interpretation

Everything in this subsection was added after the results were known (deviations 8, 9b and 10); none of it changes the H1 decision.

- **Against the minimum detectable effect.** The upper 95% limit, 0.026 SD (2.35 points), is about half the minimum detectable effect, so a positive moderation as large as the design could detect is unlikely.
- **Allowing for the too-small SE.** The simulation's rejection rate (7.0–7.7% at nominal 5%) implies the SE of γ11 is about 8–11% too small. With the SE inflated by 10%, the 95% CI is −3.64 to 2.63 points; the upper limit, 0.030 SD, is still below the minimum detectable effect. The 10% factor is a rough correction: it comes from an unweighted simulation under assumed population values and is applied here to a weighted robust-MLR standard error.
- **Equivalence (TOST).** The smallest symmetric bound the data can reject at α = .05 is ±2.89 points (17.6% of the within-school SES slope, 0.032 SD), or ±3.13 points (19%) with the SE inflated by 10%. Hence γ11 is statistically equivalent to zero at any bound of about a fifth of the slope or wider. At the illustrative bound of ±4.1 points (±25% of the slope; section 3.6), the 90% CI, −2.89 to 1.88 points, lies inside it (p = .007; p = .012 with the SE inflated by 10%). This bounds a compensatory moderation as well as an amplifying one.
- **Computer-test takers only (S7).** For the 2,270 students in the H1 schools whose digital reading was measured rather than imputed, γ11 = −1.01 points (SE 1.84, df 62; 95% CI −4.69 to 2.67 points, −0.053 to 0.030 SD). The upper limit is below the minimum detectable effect, but that benchmark was simulated for the full sample; the power simulation did not cover S7's smaller sample, whose minimum detectable effect would be larger. With about half the students, the interval is wider than in the full sample. The within-school SES slope in this subsample is 14.7 points (SE 2.7), so the ±4.1-point bound is 28% of it. On S7's own scale, γ11 is not equivalent to zero at ±25% of its slope (±3.68 points; p = .076); the smallest bound S7 can reject is ±4.08 points, 27.7% of its slope. Against the full-sample bound of ±4.1 points it only just passes (p = .049), but that bound is 28% of S7's own slope. S7 therefore gives the same null, with weaker equivalence and weaker detectability.

Section 5.2 interprets these intervals in terms of severity.

The other B2 parameter estimates are listed in Table S3. School-mean SES (41.5 points, SE 11.1) and school-mean OTL (93.7, SE 18.9) were the strongest school-level predictors; the within-school SES slope was steeper in higher-SES schools (γ12 = 10.4, SE 3.3; a control in the plan, so exploratory and uncorrected for multiplicity); and the slope variance τ11 was small and imprecise (18.1 points², SE 30.2). Its square root, 4.3 points (0.048 SD), lies at the low end of the slope SDs assumed in the power simulation (0.05 and 0.10 SD); in the 0.05-SD variants, the closest to it, the minimum detectable effect was 0.044–0.049 SD (0.048 SD in the primary variant), so the benchmark was computed under a slope variance close to the one observed. The slope SD and the minimum detectable effect happen to coincide numerically (both 0.048 SD), but they are different quantities: one is how much the SES slope varies between schools, the other the smallest ICT effect on that slope the design could detect. That the slope barely varies is itself a finding: within US schools the SES gradient is much the same from school to school, which leaves little for ICT, or any other school variable, to explain. Schools with more ICT resources had higher mean digital reading at average school SES (γ03 = 9.0 points per SD of ICT, SE 3.5; exploratory, uncorrected). This main effect, an association across schools, sits beside a null moderation within them.

### 4.2 H2: digital vs. print reading

Under the fixed sequence, H2 was **not tested**, because H1 was not supported. For completeness, in the joint model B2-J γ11 was −0.57 for digital and −0.61 for print reading, so Δ = 0.04 points (SE 0.79, df 52; 95% CI −1.54 to 1.63; the planned 90% CI, computed post hoc, −1.28 to 1.37; one-sided p = .48 had it been tested). These differ from the separate B2 estimates in Table S1 (−0.50 and −0.69), because B2-J estimates both outcomes together with correlated random effects and residuals; Δ is not the difference of the two separate B2 estimates.

### 4.3 H3: kind of ICT across six outcomes (exploratory)

None of the 12 γ11 estimates, including the H1 cell, was significant (all BH q = .999; Figure 3, Table S1). Every 95% CI lay within ±0.051 SD. For ICT resources, all 6 estimates were negative (−0.30 to −0.92 points). For ICT use, 2 were positive (0.51, 0.82), 3 negative (−0.08 to −0.42) and 1 was 0.00. The predicted pattern (resources positive, use negative) did not appear; the resources estimates lean slightly negative, but the six outcomes are highly correlated and the lean is not evidence.

![Figure 3. γ11 for six outcomes × two ICT measures, in outcome SD units, with 95% CIs. The shaded band, ±MDE, runs from minus to plus the minimum detectable effect (MDE = 0.048 SD, the smallest γ11 the design had 80% power to detect); it is a power benchmark for H1, not an equivalence region. The H1 cell (digital reading × ICT resources) is marked; the other 11 cells are exploratory. One interval (problem solving × ICT use) reaches 0.051 SD, past the band.](figures/fig3_gamma11_h3.png)

### 4.4 Sensitivity analyses: closing the alternative explanations

γ11 in the H1 cell stayed null in all 14 sensitivity runs (Figure 4, Table S2). The estimates ranged from −2.55 (S2, complete cases; SE 1.97) to 0.47 (S9, unweighted; SE 1.19), and every two-sided p was .20 or larger. No measure, sample, weighting scheme or set of controls in Table 1 turned up the moderation; only 2 of the 14 estimates were positive (S1, 0.38; S9, 0.47 points). The intervals are wider in some runs: with ESCS (S1), the upper 95% limit is 3.74 points (0.042 SD), close to the minimum detectable effect, so a moderation of that size is unlikely mainly on the strength of the primary run.

**Measurement error in ICT.** S3's specification was chosen after the H1 result (deviation 3). The ICT measure is three 4-point ratings from one principal per school, so random error in it could attenuate γ11 toward zero and hide a real moderation. S3 replaced the composite with a school-level latent factor of the three items. B2 also contains the *bridge term* γ04, the interaction of ICT with school-mean SES on a school's mean achievement (section 3.4); S3 modelled it as a latent interaction, estimated by numerical integration (Klein & Moosbrugger, 2000). A reference run (S3-ref) kept the same model and sample with the observed composite, so the difference isolates the correction. In both runs, the path SES → OTL is modelled at both levels (as in model B3 of the plan), which also yields the indirect effects below. The planned fully latent model could not be fitted under maximum likelihood, so three fallback options were compared after the H1 result, in exploratory unweighted complete-case fits that showed γ11 for each: option 1 (bridge term dropped) −0.43, option 2 (bridge term as an observed product, in a simplified single-level fit) +0.33 and option 3 (bridge term as a latent product) −0.50. Option 3 was chosen on structural grounds, because it keeps the whole of model B2; option 2, the only positive value, was not chosen. None of the three values is near the minimum detectable effect, so the conclusion holds whichever option is used (the three fits are listed under Table S2). S3 corrects only the unreliability of ICT; SES, OTL and the school means remain observed variables.

- The composite's reliability was ω = .79 (SE .07).
- The measurement-error correction moved γ11 from −0.50 (SE 1.44) to **−0.94 (SE 1.57, p = .55)**, in the same direction in all five plausible values. The upper 95% limit, 0.024 SD, stayed below the minimum detectable effect.
- Parameters not involving ICT were unchanged, as they should be (for example, the indirect effect of SES via OTL was 3.67 points in S3 and 3.68 in S3-ref).

Correcting for unreliability moves γ11 away from the hypothesized positive direction, so unreliability of the ICT measure does not explain the null. The correction does not address validity, that is, whether principals' ratings of "hindrance" reflect the ICT that students actually meet. We know of no study that validates this index against observed school ICT.

**Indirect effects.** These estimates are exploratory. Part of the SES gradient is statistically accounted for by opportunity to learn, mostly between schools. This is a decomposition of observational associations, not evidence of mediation, and OTL is a mathematics self-report used as a proxy for reading. The indirect effect of SES via OTL was 3.67 points per SD of student SES within schools (SE 0.72) and 54.7 points per SD of school-mean SES between schools (SE 14.6).

![Figure 4. γ11 in the H1 cell (digital reading × ICT resources) under the primary model B2, the 14 sensitivity runs and the S3 reference run (labels as in Table S2), with 95% CIs (points). The shaded band, ±MDE, runs from minus to plus the minimum detectable effect (MDE = 4.3 points, the smallest γ11 the design had 80% power to detect); it is a power benchmark, not an equivalence region. S3 and S10 use specifications chosen after the H1 result (deviations 3 and 4).](figures/fig4_sensitivity.png){width=88%}

### 4.5 Between-school moderation γ04 (exploratory; deviation 7)

γ04 is the interaction of ICT with school-mean SES on mean achievement, the counterpart of Phase A's school-level estimate. The plan reports it but does not test it, and the power analysis did not cover it. The weighted–unweighted contrast and the design check below were added after the results were known; no decision rests on them, and no p-value here is corrected for multiplicity.

- **Weighted (the analysis model).** γ04 was small and imprecise in all 12 cells (−4.65 to 8.72 points, every |z| < 1.2). In the H1 cell it was 1.72 (SE 6.63; 95% CI −11.4 to 14.9), and 2.95 (SE 6.60) with the latent ICT factor. The weighted sensitivity runs of that cell gave −0.96 to 7.47 (every |z| < 1.1).
- **Unweighted (S9).** γ04 was 8.99 (SE 4.36; 95% CI 0.4 to 17.6; z = 2.06, uncorrected). This value lies inside the weighted 95% CI, so the weighted and unweighted estimates are not clearly different, although overlap of this kind is not a formal test of their difference.
- **A design check.** In unweighted models of the complete cases, fitted with lme4 in R (2,824 students in 135 schools: the complete-case file of 2,841 students in 136 schools, less one school of 17 students with no school size), adding urbanicity and school size (model M1) left γ04 at 8.93, against 9.02 without them (M0, the B2 model). Letting γ04 depend on the log school weight (M2) gave −2.51 (SE 5.29) at the average weight, with a weight × bridge interaction of −12.5 (SE 5.7, z ≈ −2.2); letting the weight interact with every term (M3) gave −2.42 (SE 5.31). Adding the log weight and its interactions amounts to a DuMouchel–Duncan-type test of whether the weights are informative for the model (DuMouchel & Duncan, 1983). The models were fitted by maximum likelihood rather than restricted maximum likelihood (REML), because likelihood-ratio tests of fixed effects are not valid under REML (Pinheiro & Bates, 2000). Averaged over the five plausible values, the likelihood-ratio statistic was χ²(4) = 29.8 for M2 against M1 and χ²(7) = 35.3 for M3 against M1 (both approximately p < .001). Averaging overstates the evidence somewhat; the formally pooled test (D2; Li et al., 1991) needs the five separate statistics and was not computed, but with χ² near 30 on 4 df the conclusion is unlikely to depend on it. The weights are informative for this model, both for the school intercept (log weight −19.8 points, SE 5.7) and for γ04.
- **Interpretation.** The unweighted value is consistent with informative sampling: it appears to be carried by schools with small weights, which are over-represented in the sample. This rests on post hoc checks of one unweighted, complete-case model, so it is a hypothesis about the gap, not an established explanation. The weighted estimate remains the planned population estimate, and it is imprecise.

![Figure 5. γ04 (school-mean SES × ICT resources) for digital reading, with 95% CIs (points): the primary weighted B2 estimate, the weighted sensitivity runs (Mplus), S9 unweighted (Mplus), and the design-check models M0–M3 (unweighted lme4 on complete cases; section 4.5). All exploratory; the design check is post hoc (deviation 7).](figures/fig5_gamma04.png){width=88%}

### 4.6 Mplus–WeMix cross-check

On complete cases (B1 and B2, 40 Mplus runs), 459 of 460 fixed effects agreed within the preset tolerance (the exception was γ12, $\mathrm{SES}_b$ × $\mathrm{SES}_w$, in one run, where the difference of 0.020 exceeded the tolerance of 0.019). All 460 standard errors agreed within 10% (largest gap 7%), and every γ11 verdict was identical. Two variance components missed their tolerances (deviation 6): the slope variance τ11, near zero and barely identified, in 16 of 20 B2 runs (WeMix smaller), and the intercept variance τ00 for print reading in B1, off by 2.5–3.8% against a 2% tolerance. Every such gap was at most a quarter of Mplus's standard error.

## 5. Discussion

### 5.1 School ICT resources did not bend the within-school SES gradient

This study looked for the Phase A signal within schools and did not find it. Within US schools in 2012, the SES gradient in digital reading was not steeper or flatter where principals reported fewer ICT shortages, and the pre-specified test of H1 failed by a wide margin. The result held for the students who sat the computer-based test, under other SES and OTL measures or no OTL, with complete cases, school weights only or no weights, with additional controls and competing moderators, in a second estimation program and with ICT corrected for measurement error. These analyses re-use the same students and are not 25 independent failures to find an effect; each closes one alternative explanation for the null (Table 1).

The null is in line with the wider evidence on school ICT. Across PISA cycles, school ICT has weak or inconsistent associations with achievement, and the pattern depends on whether access or use is measured (Courtney et al., 2022; OECD, 2015; Petko et al., 2017). The OECD's (2015) own conclusion from PISA 2012 is that, for equity in a digital world, basic reading and mathematics proficiency matter more than access to devices. Studies that do find a compensatory pattern mostly concern *home* access or student *use* (Ghimire & Regmi, 2025; Tan & Hew, 2017; Xiao & Hu, 2019), and evidence for the amplifying view concerns how ICT is used rather than whether a school has it (Chiao & Chiu, 2018; Ma, 2021). For principal-reported school provision, our equivalence test bounds both directions, so the data support neither account.

A second finding helps explain the first. The SES slope itself varied little between schools (τ11 = 18.1 points², SD 4.3 points, barely distinguishable from zero): within US schools in 2012, the SES gradient was much the same everywhere. A cross-level interaction can only explain slope variance that exists, and power to detect one falls with the slope variance (Mathieu et al., 2012). Much of the SES–achievement association lies between schools rather than within them, as meta-analytic evidence also shows (Sirin, 2005); here, school-mean SES and school-mean OTL were the strongest school-level predictors. Achievement depends on many student, family and school sources at once, so a single school resource was always unlikely to reshape the within-school gradient on its own; the near-constant slope makes that concrete.

### 5.2 How strong is the evidence of no moderation?

We interpret the null with Mayo's (2018) severity reasoning, a framing adopted while writing this report, after the results were known. It adds no new evidence, because each severity value is the confidence level of a one-sided confidence bound, and the plan already required those intervals. In Mayo's sense, data are good evidence for a claim only if the claim passed a test that would very probably have found it false, were it false. After a null, the claim at issue is that the moderation is small, and it passes severely if a larger moderation would very probably have produced a larger estimate than the one observed.

Two features of the pre-specified design carry this interpretation: the decision rule set before any model was fitted, and the power simulation, which fixed in advance the smallest moderation the design would detect with 80% power (0.048 SD; Arend & Schäfer, 2019). One post hoc analysis adds to it: the equivalence test, which bounds the estimate in both directions (Lakens, 2017). On this interpretation, a moderation of at least 0.048 SD would very probably have produced a larger estimate than the one observed (severity .999, or .998 with the SE inflated by 10%). An amplifying moderation larger than about 2.4 points per SD of ICT resources, the upper 95% limit, is unlikely (severity .975, or .96 with the SE inflated), and the equivalence test makes a moderation larger than about a fifth of the SES slope unlikely in either direction. For S7 alone the bound is wider, about 28% of its slope, and its interval can be compared only with the full-sample minimum detectable effect. None of this shows that school ICT is unrelated to the SES gradient in other countries, later cycles or between schools.

### 5.3 From a school-level signal to a within-school test

The two phases follow a familiar sequence: an exploratory analysis suggests a pattern, and a separate analysis, planned before it is run, tests it (Tukey, 1980). The value of the second step depends on fixing its hypotheses and decision rules before the data can shape them (Nosek et al., 2018; Wagenmakers et al., 2012). This study did that, but on the same students, so it tests a new estimate rather than replicating the old one (section 1).

The two phases also answer different questions. Phase A estimated a school-level SES × ICT resources association with unweighted PLS-SEM on school means and found it positive for digital reading, though not robust. This study separates the two levels that a school-level analysis mixes:

- **Within schools (γ11),** no moderation was found, and a moderation larger than ±25% of the SES slope (our post hoc bound) is unlikely.
- **Between schools (γ04),** the weighted estimate is small but imprecise (95% CI −11 to 15 points), so it neither confirms nor rules out Phase A's pattern. A larger, nominally significant value appears without weights, and post hoc checks suggest that it is carried by over-represented, low-weight schools.

Because Phase A's models were unweighted, part of its signal may reflect which schools PISA sampled more densely; this study did not test that directly. Together, the two phases give no support for the idea that principal-reported ICT resources were related to the SES gradient within US schools in 2012; between schools, the question stays open.

### 5.4 What does shape the SES gradient in these schools?

If school ICT does not bend the within-school gradient, the exploratory estimates point to school composition and opportunity to learn. The within-school SES slope was steeper in higher-SES schools (γ12 = 10.4 points per SD of school-mean SES; a control, so exploratory), which is consistent with the finding that high-SES classmates benefit high-SES students more (Chiu & Chow, 2015), although that study concerns classmates of fourth graders in PIRLS, while γ12 is a school-level composition term for 15-year-olds. Much of the between-school SES gradient is statistically accounted for by opportunity to learn (S3 indirect effects, exploratory), which agrees with Schmidt et al. (2015) and, like their work, is subject to the caveat that PISA's OTL items partly capture mathematics self-concept (Yang Hansen & Strietholt, 2018). School ICT resources had a positive main effect between schools (γ03, exploratory; section 4.1), beside the null moderation within them. These are associations in observational data, but they suggest where the SES–OTL–achievement relation in US schools is worth examining next.

### 5.5 Limitations

**Measurement and data.**

1. **The ICT measure.** Three principal ratings of whether shortages *hinder instruction*; S3 corrects their random error, not their validity. A principal's sense of hindrance is not the same as the devices, connectivity and software that students actually use, and it may reflect expectations as much as provision. Most schools report little hindrance (mean 3.36 on a 1–4 scale), so the index is skewed toward its ceiling, which narrows what the null can say about schools facing real shortages; we did not report the share of schools at the ceiling or the index's correlation with school-mean SES. The US did not administer PISA's student ICT questionnaire, so there is no second source, and school ICT has changed greatly since 2012.
2. **Digital reading imputation.** About half the students' digital reading values (2,406 of 4,978) come from the conditioning model alone, which would bias an omitted interaction toward zero (OECD, 2014, Ch. 9). S7 (computer-test takers only) gives the same null, with a wider interval and a weaker equivalence bound (section 4.1). The higher intraclass correlation of digital reading (.41, against .25 for print) may reflect this imputation; we did not compute the intraclass correlation among computer-test takers, which would test this.
3. **Design-based inference.** Neither the replicate weights nor the strata were used. Standard errors are robust errors clustered on schools, and the simulation showed γ11's SE slightly too small (addressed by the stricter H1 rule and the post hoc 10% check, itself a rough correction from an unweighted simulation). No design-respecting check with the replicate weights was run. For the post hoc interpretations to fail, the SE of γ11 would have to grow by about half. Equivalence at ±25% holds up to an SE about 1.5 times the robust SE of 1.44 (2.17), and the exclusion of the minimum detectable effect up to about 1.7 times (2.41). The H1 decision cannot change (z = −0.35).

**Design and inference.**

4. **One country, one cycle, no independent test.** H1 was tested on the same students whose school-level results prompted it. "Robust" means robust across specifications on these data, not replicated.
5. **Observed school means.** $\mathrm{SES}_b$ is the observed mean of a median of 33 students per school, but $\mathrm{OTL}_b$, because OTL is missing by design for about a third of students, rests on a median of 21 (range 10–28), so it is the less reliable of the two, although it carries the largest school-level coefficient. Latent centring under a random slope would need a Bayesian estimator (rejected, deviation 3), so contextual effects may be slightly biased (Lüdtke et al., 2008); γ11 is a within-school term and less exposed.
6. **Observational data.** γ11 is an association. Schools with better ICT resources differ in many ways that the controls only partly capture, so "moderation" here is statistical, not causal.

**Transparency.**

7. **Not preregistered.** The frozen plan said the study would be registered; we decided not to (Appendix C, row 0). The plan was frozen in a git commit controlled by the authors, weaker evidence of timing than a registry. Six of the ten deviations, including the equivalence bound and the interpretation of a null against the minimum detectable effect, were decided wholly or in part after the H1 result; all concern sensitivity, exploratory or post hoc analyses, or how a null is interpreted.
8. **Planned quantities computed late or not at all.** The plan asked for pseudo-R² at each level, confidence intervals for the slope variance τ11 and a 90% CI for Δ (deviation 9d). Two were computed post hoc for this report from the pooled estimates: the 90% CI for Δ is −1.28 to 1.37 points (section 4.2), and a Wald 95% CI for τ11 is 0 to 78.0 points² (the lower limit, −41.8, truncated at zero; a Wald interval is crude for a variance near zero). Pseudo-R² was not computed; it would not change any decision.
9. **Literature search.** The claim that no earlier study tested this moderation rests on a documented web search, not a database search (section 2).

## 6. Conclusion and future work

Within US schools in PISA 2012, principal-reported ICT resources were not associated with the SES gradient in digital reading. The pre-specified test of H1 was not supported, and post hoc bounds make a moderation larger than about a fifth of the SES slope unlikely. The SES gradient itself varied little from school to school, leaving little for any school resource to explain. Phase A's school-level pattern is not mirrored by a within-school moderation; between schools, the weighted estimate is too imprecise to settle the question, which remains open.

Three next steps follow. First, an independent test on the other PISA 2012 countries that ran the computer-based assessment, combined in a random-effects meta-analysis, would replicate rather than re-test. Second, later PISA cycles with student-reported ICT access and use would allow a preregistered study, informed by this one, of the ICT that students actually meet. Third, measures of school ICT that do not rely on one principal's rating would address the validity question that S3 could not.

## Data, code and reproducibility

- **Data.** The PISA 2012 data are © OECD and are not redistributed. `data/README.md` gives the source file and its SHA-256, which `R/b_01` checks.
- **Plan.** The analysis plan (`docs/spec_phase_b.md`, also restated in a secondary-data template, `docs/prereg_osf.md`; not registered, although the frozen plan provided for registration) is frozen at commit `b78a414`. The public repository starts from a fresh history; to check the freeze, `docs/frozen_plan/` holds the plan files as at `b78a414` with their checksums and a git bundle of the history up to the first outcome-model script (28 commits): the freeze `b78a414`, which has no outcome-model script, then the decision not to register (`992bb69`) and the first model script (`0287f16`), with no model output. Git dates are set by the authors and are not an independent timestamp; the date of the Zenodo deposit is the only external timestamp of the plan and code. Deviations: `results/b/deviations.md`.
- **Reports.** Data checks (`results/b/b_01_data.md`), power simulation (`results/b/b_02_power.md`), full results (`results/b/summary.md`) and this report (`report/report.md`). Measurement error in ICT: `docs/measurement_error_ict.md`. Literature review: `docs/lit_review_multilevel_pisa2012.md`.
- **Code and outputs.** R scripts (`R/b_01`–`R/b_06`, `R/x_g04_design.R`), Mplus inputs and outputs (`mplus/`), pooled results (`results/b/b03_pooled.csv`, `b04_pooled.csv`), the cross-check (`results/b/b05_crosscheck.csv`) and tests (`tests/`), in the public repository https://github.com/wangqiu-syr/ses-x-ict-otl-achievement-multilevel-PISA2012, release v1.0.0, archived on Zenodo: [DOI TO BE FILLED IN AT DEPOSIT, BEFORE POSTING].
- **Software.** Mplus 9.1 for all reported models, run on the authors' laptop and driven from R there; the final data preparation (`R/b_01`) also ran there. The laptop's R, recorded on that machine after the runs (in a later run log on the same day as the last of them), was R 4.5.1 (ucrt); it may not be the exact version used for every run. The WeMix cross-check (WeMix 4.0.4) and the lme4 design check of section 4.5 ran in temporary cloud sessions; their machines no longer exist, and the cloud image's R, read when this report was finalised, is R 4.3.3 (haven 2.5.4), which this report's tests and PDF build also used. The pooling arithmetic does not depend on the R version. There is no `renv.lock` (deviation 9f), so a rerun may differ in the last digits.

## References

- Arend, M. G., & Schäfer, T. (2019). Statistical power in two-level models: A tutorial based on Monte Carlo simulation. *Psychological Methods, 24*(1), 1–19. https://doi.org/10.1037/met0000195
- Asparouhov, T. (2006). General multi-level modeling with sampling weights. *Communications in Statistics—Theory and Methods, 35*(3), 439–460. https://doi.org/10.1080/03610920500476598
- Bailey, P., Webb, B., Kelley, C., Nguyen, T., Huo, H., & Sikali, E. (2023). *WeMix: Weighted mixed-effects models using multilevel pseudo maximum likelihood estimation* (R package version 4.0.4). https://cran.r-project.org/package=WeMix
- Barnard, J., & Rubin, D. B. (1999). Small-sample degrees of freedom with multiple imputation. *Biometrika, 86*(4), 948–955. https://doi.org/10.1093/biomet/86.4.948
- Benjamini, Y., & Hochberg, Y. (1995). Controlling the false discovery rate: A practical and powerful approach to multiple testing. *Journal of the Royal Statistical Society: Series B, 57*(1), 289–300. https://doi.org/10.1111/j.2517-6161.1995.tb02031.x
- Caro, D. H., Lenkeit, J., & Kyriakides, L. (2016). Teaching strategies and differential effectiveness across learning contexts: Evidence from PISA 2012. *Studies in Educational Evaluation, 49*, 30–41. https://doi.org/10.1016/j.stueduc.2016.03.005
- Chiao, C., & Chiu, C.-H. (2018). The mediating effect of ICT usage on the relationship between students' socioeconomic status and achievement. *The Asia-Pacific Education Researcher, 27*(2), 109–121. https://doi.org/10.1007/s40299-018-0370-9
- Chiu, M. M., & Chow, B. W.-Y. (2015). Classmate characteristics and student achievement in 33 countries: Classmates' past achievement, family socioeconomic status, educational resources, and attitudes toward reading. *Journal of Educational Psychology, 107*(1), 152–169. https://doi.org/10.1037/a0036897
- Courtney, M., Karakus, M., Ersozlu, Z., & Nurumov, K. (2022). The influence of ICT use and related attitudes on students' math and science performance: Multilevel analyses of the last decade's PISA surveys. *Large-scale Assessments in Education, 10*, Article 8. https://doi.org/10.1186/s40536-022-00128-6
- DuMouchel, W. H., & Duncan, G. J. (1983). Using sample survey weights in multiple regression analyses of stratified samples. *Journal of the American Statistical Association, 78*(383), 535–543. https://doi.org/10.1080/01621459.1983.10478006
- Enders, C. K., & Tofighi, D. (2007). Centering predictor variables in cross-sectional multilevel models: A new look at an old issue. *Psychological Methods, 12*(2), 121–138. https://doi.org/10.1037/1082-989X.12.2.121
- Ghimire, N., & Regmi, S. (2025). ICT access and inequality in global reading achievement: Cross-level interactions and compensatory effects in PISA 2018. *Journal of Education and Training Studies, 13*(3), 33–52. https://doi.org/10.11114/jets.v13i3.7619
- Heisig, J. P., & Schaeffer, M. (2019). Why you should always include a random slope for the lower-level variable involved in a cross-level interaction. *European Sociological Review, 35*(2), 258–279. https://doi.org/10.1093/esr/jcy053
- Karakolidis, A., Pitsia, V., & Emvalotis, A. (2016). Examining students' achievement in mathematics: A multilevel analysis of the Programme for International Student Assessment (PISA) 2012 data for Greece. *International Journal of Educational Research, 79*, 106–115. https://doi.org/10.1016/j.ijer.2016.05.013
- Klein, A., & Moosbrugger, H. (2000). Maximum likelihood estimation of latent interaction effects with the LMS method. *Psychometrika, 65*(4), 457–474. https://doi.org/10.1007/BF02296338
- Lakens, D. (2017). Equivalence tests: A practical primer for t tests, correlations, and meta-analyses. *Social Psychological and Personality Science, 8*(4), 355–362. https://doi.org/10.1177/1948550617697177
- Lazarević, L. B., & Orlić, A. (2018). PISA 2012 mathematics literacy in Serbia: A multilevel analysis of students and schools. *Psihologija, 51*(4), 413–432. https://doi.org/10.2298/PSI170817017L
- Li, K. H., Meng, X.-L., Raghunathan, T. E., & Rubin, D. B. (1991). Significance levels from repeated p-values with multiply-imputed data. *Statistica Sinica, 1*(1), 65–92.
- Lüdtke, O., Marsh, H. W., Robitzsch, A., Trautwein, U., Asparouhov, T., & Muthén, B. (2008). The multilevel latent covariate model: A new, more reliable approach to group-level effects in contextual studies. *Psychological Methods, 13*(3), 203–229. https://doi.org/10.1037/a0012869
- Ma, J. K.-H. (2021). The digital divide at school and at home: A comparison between schools by socioeconomic level across 47 countries. *International Journal of Comparative Sociology, 62*(2), 115–140. https://doi.org/10.1177/00207152211023540
- Mang, J., Küchenhoff, H., Meinck, S., & Prenzel, M. (2021). Sampling weights in multilevel modelling: An investigation using PISA sampling structures. *Large-scale Assessments in Education, 9*, Article 6. https://doi.org/10.1186/s40536-021-00099-0
- Mathieu, J. E., Aguinis, H., Culpepper, S. A., & Chen, G. (2012). Understanding and estimating the power to detect cross-level interaction effects in multilevel modeling. *Journal of Applied Psychology, 97*(5), 951–966. https://doi.org/10.1037/a0028380
- Matuschek, H., Kliegl, R., Vasishth, S., Baayen, H., & Bates, D. (2017). Balancing Type I error and power in linear mixed models. *Journal of Memory and Language, 94*, 305–315. https://doi.org/10.1016/j.jml.2017.01.001
- Mayo, D. G. (2018). *Statistical inference as severe testing: How to get beyond the statistics wars*. Cambridge University Press. https://doi.org/10.1017/9781107286184
- Nosek, B. A., Ebersole, C. R., DeHaven, A. C., & Mellor, D. T. (2018). The preregistration revolution. *Proceedings of the National Academy of Sciences, 115*(11), 2600–2606. https://doi.org/10.1073/pnas.1708274114
- OECD. (2014). *PISA 2012 technical report*. OECD Publishing.
- OECD. (2015). *Students, computers and learning: Making the connection*. OECD Publishing. https://doi.org/10.1787/9789264239555-en
- Osborne, M. C. (2021). Teacher instructional practices and student mathematics achievement. *Journal of Educational Research and Practice, 11*(1), 345–358 (Article 25). https://scholarworks.waldenu.edu/jerap/vol11/iss1/25
- Petko, D., Cantieni, A., & Prasse, D. (2017). Perceived quality of educational technology matters: A secondary analysis of students' ICT use, ICT-related attitudes, and PISA 2012 test scores. *Journal of Educational Computing Research, 54*(8), 1070–1091. https://doi.org/10.1177/0735633116649373
- Pfeffermann, D., Skinner, C. J., Holmes, D. J., Goldstein, H., & Rasbash, J. (1998). Weighting for unequal selection probabilities in multilevel models. *Journal of the Royal Statistical Society: Series B, 60*(1), 23–40. https://doi.org/10.1111/1467-9868.00106
- Pinheiro, J. C., & Bates, D. M. (2000). *Mixed-effects models in S and S-PLUS*. Springer. https://doi.org/10.1007/b98882
- Rabe-Hesketh, S., & Skrondal, A. (2006). Multilevel modelling of complex survey data. *Journal of the Royal Statistical Society: Series A, 169*(4), 805–827. https://doi.org/10.1111/j.1467-985X.2006.00426.x
- Rasmusson, M. A. (2016). A multilevel analysis of Swedish and Norwegian students' overall and digital reading performance with a focus on equity aspects of education. *Large-scale Assessments in Education, 4*, Article 3. https://doi.org/10.1186/s40536-016-0021-7
- Rubin, D. B. (1987). *Multiple imputation for nonresponse in surveys*. Wiley. https://doi.org/10.1002/9780470316696
- Rutkowski, L., Gonzalez, E., Joncas, M., & von Davier, M. (2010). International large-scale assessment data: Issues in secondary analysis and reporting. *Educational Researcher, 39*(2), 142–151. https://doi.org/10.3102/0013189X10363170
- Schmidt, W. H., Burroughs, N. A., Zoido, P., & Houang, R. T. (2015). The role of schooling in perpetuating educational inequality: An international perspective. *Educational Researcher, 44*(7), 371–386. https://doi.org/10.3102/0013189X15603982
- Schmidt, W. H., Zoido, P., & Cogan, L. (2014). *Schooling matters: Opportunity to learn in PISA 2012* (OECD Education Working Papers No. 95). OECD Publishing. https://doi.org/10.1787/5k3v0hldmchl-en
- Schuirmann, D. J. (1987). A comparison of the two one-sided tests procedure and the power approach for assessing the equivalence of average bioavailability. *Journal of Pharmacokinetics and Biopharmaceutics, 15*(6), 657–680. https://doi.org/10.1007/BF01068419
- Sirin, S. R. (2005). Socioeconomic status and academic achievement: A meta-analytic review of research. *Review of Educational Research, 75*(3), 417–453. https://doi.org/10.3102/00346543075003417
- Sortkær, B., & Reimer, D. (2018). Classroom disciplinary climate of schools and gender: Evidence from the Nordic countries. *School Effectiveness and School Improvement, 29*(4), 511–528. https://doi.org/10.1080/09243453.2018.1460382
- Tan, C. Y., & Hew, K. F. (2017). Information technology, mathematics achievement and educational equity in developed economies. *Educational Studies, 43*(4), 371–390. https://doi.org/10.1080/03055698.2016.1277137
- Tukey, J. W. (1980). We need both exploratory and confirmatory. *The American Statistician, 34*(1), 23–25. https://doi.org/10.1080/00031305.1980.10482706
- von Davier, M., Gonzalez, E., & Mislevy, R. J. (2009). What are plausible values and why are they useful? *IERI Monograph Series: Issues and Methodologies in Large-Scale Assessments, 2*, 9–36.
- Wagenmakers, E.-J., Wetzels, R., Borsboom, D., van der Maas, H. L. J., & Kievit, R. A. (2012). An agenda for purely confirmatory research. *Perspectives on Psychological Science, 7*(6), 632–638. https://doi.org/10.1177/1745691612463078
- Wang, F., Liu, Y., & Leung, S. O. (2022). Disciplinary climate, opportunity to learn, and mathematics achievement: An analysis using doubly latent multilevel structural equation modeling. *School Effectiveness and School Improvement, 33*(3), 393–414. https://doi.org/10.1080/09243453.2022.2043393
- Wang, Q., & Zhang, Y. (2026). *Opportunity to learn, socioeconomic status and school ICT in US achievement: From TIMSS 2011 to PISA 2012* (Version 0.1.0) [Computer software and report]. Zenodo. https://doi.org/10.5281/zenodo.24407221
- Westfall, P. H., & Krishen, A. (2001). Optimally weighted, fixed sequence and gatekeeper multiple testing procedures. *Journal of Statistical Planning and Inference, 99*(1), 25–40. https://doi.org/10.1016/S0378-3758(01)00077-5
- Xiao, Y., & Hu, J. (2019). The moderation examination of ICT use on the association between Chinese mainland students' socioeconomic status and reading achievement. *International Journal of Emerging Technologies in Learning, 14*(15), 107–120. https://doi.org/10.3991/ijet.v14i15.10494
- Yang Hansen, K., & Strietholt, R. (2018). Does schooling actually perpetuate educational inequality in mathematics performance? A validity question on the measures of opportunity to learn in PISA. *ZDM Mathematics Education, 50*(4), 643–658. https://doi.org/10.1007/s11858-018-0935-3

## Appendix A. Convergence

- B0–B2: 180 runs, all converged, 6 after a retry.
- B2-J, sensitivity and complete-case runs: 176 runs, all converged, 16 after a retry; two of these (S7 PV 3, S4a PV 5) with τ01 fixed to 0, each pooled with four plausible values in which τ01 is free. These include the 10 S3/S3-ref runs, one of which (S3-ref, PV 2) needed one retry.

## Appendix B. Supplementary tables S1–S3

**Table S1.** γ11 across six outcomes and two ICT measures (B2; H3 exploratory; BH over all 12 cells, including the H1 cell). FMI = fraction of missing information, the share of the sampling variance due to differences between the five plausible values (section 3.5).

| Outcome | ICT | γ11 (points) | SE | std | 95% CI (std) | df | p (two-sided) | BH q | FMI |
|---|---|---|---|---|---|---|---|---|---|
| digital reading | resources | −0.50 | 1.44 | −0.006 | −0.038 to 0.026 | 105 | .728 | .999 | .09 |
| print reading | resources | −0.69 | 1.55 | −0.008 | −0.041 to 0.026 | 68 | .656 | .999 | .17 |
| mathematics | resources | −0.92 | 1.67 | −0.010 | −0.048 to 0.027 | 41 | .585 | .999 | .27 |
| science | resources | −0.30 | 1.93 | −0.003 | −0.045 to 0.039 | 29 | .876 | .999 | .35 |
| computer-based mathematics | resources | −0.88 | 1.50 | −0.010 | −0.043 to 0.024 | 96 | .561 | .999 | .10 |
| problem solving | resources | −0.42 | 1.81 | −0.004 | −0.045 to 0.036 | 22 | .820 | .999 | .42 |
| digital reading | use | 0.51 | 1.51 | 0.006 | −0.028 to 0.040 | 85 | .735 | .999 | .14 |
| print reading | use | −0.09 | 1.73 | −0.001 | −0.039 to 0.037 | 52 | .959 | .999 | .23 |
| mathematics | use | −0.42 | 1.35 | −0.005 | −0.034 to 0.025 | 124 | .756 | .999 | .05 |
| science | use | −0.08 | 1.56 | −0.001 | −0.034 to 0.032 | 60 | .958 | .999 | .20 |
| computer-based mathematics | use | 0.00 | 1.63 | 0.000 | −0.037 to 0.037 | 93 | .999 | .999 | .12 |
| problem solving | use | 0.82 | 1.96 | 0.009 | −0.033 to 0.051 | 80 | .675 | .999 | .15 |

**Table S2.** γ11 in the H1 cell (digital reading × ICT resources) under the 14 sensitivity analyses and the S3 reference run (S3-ref). S3 and S10 use specifications chosen after the H1 result (deviations 3 and 4); S4a and S7 each include one plausible value with τ01 fixed to 0. S7 uses the 2,270 computer-test takers in the H1 schools. The three S3 options compared before S3 was specified (unweighted complete cases, exploratory) gave γ11 = −0.43 (SE 1.77) for option 1 (bridge term dropped), +0.33 (SE 1.83) for a single-level analogue of option 2 (observed product) and −0.50 (SE 1.78) for option 3 (latent product, the one used).

| Analysis | What changes | γ11 (points) | SE | df | p (two-sided) |
|---|---|---|---|---|---|
| B2 (primary) | — | −0.50 | 1.44 | 105 | .728 |
| S1 | ESCS instead of the SES composite | 0.38 | 1.65 | 32 | .819 |
| S2 | complete cases (students with OTL) | −2.55 | 1.97 | 79 | .201 |
| S3 | ICT as a latent factor of its 3 items (specification chosen after the H1 result; deviation 3) | −0.94 | 1.57 | 116 | .550 |
| S3-ref | S3's model with the observed ICT composite | −0.50 | 1.44 | 105 | .729 |
| S4a | OTL = `OTL_PT` | −1.38 | 1.49 | 110 | .358 |
| S4b | OTL = EXPUREM | −1.08 | 1.50 | 100 | .475 |
| S4c | OTL = EXAPPLM | −1.36 | 1.48 | 104 | .362 |
| S5 | no OTL | −1.27 | 1.48 | 105 | .395 |
| S6 | no γ12 control | −0.21 | 1.49 | 107 | .889 |
| S7 | computer-test takers only | −1.01 | 1.84 | 62 | .585 |
| S8 | school weights only | −0.57 | 1.46 | 100 | .699 |
| S9 | unweighted | 0.47 | 1.19 | 116 | .692 |
| S10 | print reading as a within-school covariate (specification chosen after the H1 result; deviation 4) | −0.10 | 0.71 | 86 | .890 |
| S11 | school controls also moderate the SES slope | −0.39 | 1.54 | 123 | .798 |
| S12 | extra controls (location, size, student–teacher ratio, teacher–student relations) | −0.54 | 1.43 | 101 | .706 |

**Table S3.** B2, digital reading × ICT resources: all pooled parameters (points; variances in points²). FMI = fraction of missing information (section 3.5).

| Parameter | Estimate | SE | df | FMI |
|---|---|---|---|---|
| γ10 within-school SES slope | 16.43 | 2.05 | 103 | .09 |
| γ20 within-school OTL | 25.85 | 2.09 | 84 | .13 |
| γ11 ICT × $\mathrm{SES}_w$ (H1) | −0.50 | 1.44 | 105 | .09 |
| γ12 $\mathrm{SES}_b$ × $\mathrm{SES}_w$ (control; exploratory) | 10.36 | 3.27 | 78 | .15 |
| γ01 school-mean SES | 41.46 | 11.09 | 99 | .10 |
| γ02 school-mean OTL | 93.66 | 18.92 | 123 | .04 |
| γ03 ICT resources (exploratory) | 9.01 | 3.49 | 82 | .14 |
| γ04 $\mathrm{SES}_b$ × ICT (bridge) | 1.72 | 6.63 | 115 | .06 |
| private school | −18.87 | 11.65 | 125 | .03 |
| teacher shortage | 3.75 | 3.69 | 111 | .07 |
| disciplinary climate (school mean) | −4.73 | 4.67 | 104 | .09 |
| cognitive activation (school mean) | −5.58 | 3.06 | 105 | .09 |
| τ00 intercept variance | 887.1 | 125.7 | 49 | .24 |
| τ11 slope variance | 18.1 | 30.2 | 106 | .08 |
| τ01 covariance | 100.0 | 55.7 | 38 | .29 |
| σ² residual variance | 4261.8 | 197.7 | 28 | .35 |

## Appendix C. Deviations from the frozen plan

Counted against the plan frozen at commit `b78a414`. Full entries, with the reasons, in `results/b/deviations.md`. Row 0 is the decision not to register; rows 1–10 are the ten deviations in the analysis; row 9 was found by a consistency check on 2026-11-28 and is split into its parts.

**Timeline of the freeze and of row 0 (commit record, UTC).** The plan was frozen at `b78a414` on 2026-11-21 22:50 UTC. The decision not to register was committed at 04:46 UTC on 2026-11-22 (23:46 on 2026-11-21 in New York; `992bb69`), and the first model-fitting script at 04:50 UTC (`0287f16`, Mplus inputs only), which was run afterwards. All three commits are in the git bundle in `docs/frozen_plan/`. Git dates are set by the authors and are not an independent timestamp.

| # | Date | What changed | Decided after the H1 result? |
|---|---|---|---|
| 0 | 2026-11-22 | Not registered on OSF (the frozen plan's decision 1 was to register before the first model run); the frozen plan is published with checksums instead | No: decided before any outcome model was fitted (by the commit record) |
| 1 | 2026-11-22 | Mplus estimates read from the output file, with the outcome scaled as PV/10 for precision (instead of from `SAVEDATA`) | No |
| 2 | 2026-11-22 | Weight-scaling tolerance set at Mplus's printed precision (follows from 1) | No |
| 3 | 2026-11-22, rev. 2026-11-23 | S3: latent ICT factor with observed school means and a latent bridge product; the planned full latent model was infeasible under ML | Yes (sensitivity) |
| 4 | 2026-11-22 | S10: print reading entered as a group-mean-centred within-school covariate | Yes (exploratory) |
| 5 | 2026-11-22 | ESCS (S1) for all 12 cells; S2–S12 for the H1 cell only | No |
| 6 | 2026-11-22, final 2026-11-23 | Mplus–WeMix tolerances missed for some variance components (τ11, τ00); reported, Mplus primary | No |
| 7 | 2026-11-23 | Exploratory section on γ04: weighted–unweighted contrast and design-variable check | Yes (exploratory) |
| 8 | 2026-11-24 | Post hoc equivalence test of γ11 (±25% of the within-school SES slope, with the smallest rejectable bound) and a 10% SE-inflation check, added after internal review | Yes (post hoc) |
| 9a | 2026-11-28 | Convergence retries with τ01 fixed to 0 in 2 non-H1 runs (S7 PV 3, S4a PV 5) were not logged at the time | No |
| 9b | 2026-11-28 | A null whose 95% CI excludes the minimum detectable effect is read as making that size unlikely; the plan did not say this (relabelled post hoc) | Yes (post hoc) |
| 9c | 2026-11-28 | S3 has no ICT → school-mean OTL path, which the plan's B3 had | No |
| 9d | 2026-11-28 | Pseudo-R² not computed; the CI for τ11 and the 90% CI for Δ computed only post hoc, for this report | No |
| 9e | 2026-11-28 | Pooling checked by a hand-computed unit test only, not against two other programs | No |
| 9f | 2026-11-28 | Only the Mplus and WeMix versions recorded; no R version and no `renv.lock` | No |
| 9g | 2026-11-28 | Results kept in one file per script, not in the two combined files the plan named; the cross-check pools with 120 complete-data degrees of freedom instead of J − q − 1 | No |
| 10 | 2026-11-29 | After an internal review of the preprint: S7's equivalence bound expressed relative to S7's own SES slope; the existing design-check fits read as a DuMouchel–Duncan-type test of informative weights; the three S3 option fits reported; the ±25% bound translated into points. All from existing outputs; no model refitted | Yes (post hoc) |
