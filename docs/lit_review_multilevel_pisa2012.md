# Literature review: two-level analyses of PISA 2012, school-level predictors, ICT × SES, and methods for weighted multilevel models with plausible values

**Prepared for:** the two-level analysis (plan frozen at commit `b78a414`; not preregistered, decision of 2026-11-22) of US PISA 2012 (4,978 students in 162 schools). Confirmatory outcomes: print and digital reading. Focal test: whether school ICT moderates the within-school SES–achievement slope (a cross-level interaction).

**Searches:** 2026-11-21, by a research agent working through web search; edited by Code.

**How far to trust it:**
- **Sources:** every source exists, confirmed from publisher, DOI, ERIC, PubMed, CRAN or OECD records.
- **Findings:** full texts could not be opened from the cloud session (publisher hosts are blocked), so findings come from abstracts or catalogue records and are marked "per abstract".
- **"n.r."** means "not reported in the abstract", not "absent in the study".
- **Before anything is cited in the preregistration or the paper:** check the finding in the full text (spec check C4).

- **Update 2026-11-24:** the findings cited in Report 4 (sections 2 and 5) were checked against the full texts by the authors (check C4 done for Report 4). Other "per abstract" entries here are unchanged.

**What it means for the spec:** section 6. The proposals that change the spec are listed in `docs/spec_phase_b.md`, section 15.

---

## 1. Scope and search method

**Questions.** (Q1) How multilevel analyses of PISA 2012 were built: outcomes, number of levels, random slopes and cross-level interactions, centering, weights, plausible values (PVs) and software. US studies are flagged. (Q2) Which school-level (level-2) variables were significant. (Q3) What is known about ICT × SES interactions for reading and digital reading. (Q4) Methods references for weighted multilevel models with PVs.

**Tools and how sources were checked.**
- *Search.* The WebSearch tool (standard mode; extended mode twice when results were thin). About 75 queries were run. Examples: "PISA 2012 multilevel ICT school level digital reading achievement", "'digital reading' 'PISA 2012' multilevel OR hierarchical linear model school ICT socioeconomic", "PISA 2012 United States hierarchical linear model school-level variables", "PISA ICT moderates relationship socioeconomic status reading achievement", "school ICT resources cross-level interaction ESCS slope PISA", "PISA 2012 opportunity to learn multilevel", "multilevel analysis PISA 2012 school-level factors student-teacher ratio school size private", plus a title or DOI query for every reference in section 7.
- *PubMed.* PubMed records were used for Lüdtke et al. (2008, 2011), Mathieu et al. (2012), Arend and Schäfer (2019), Enders and Tofighi (2007) and Carle (2009). Their DOIs are given in section 7.
- *Limits on reading full texts.* Pages could not be opened directly. The WebFetch tool could not resolve `link.springer.com` or `largescaleassessmentsineducation.springeropen.com`, so no further hosts were tried, and no web-fetch subagent was available. Every source below was therefore confirmed from bibliographic records found through search: publisher pages, DOI and Crossref records, ERIC, RePEc/IDEAS, university repositories, CRAN and OECD iLibrary, or PubMed.
- *What that means for the content.* Nearly all statements about results come from abstracts or catalogue records and are marked "per abstract". A table cell reads **n.r.** ("not reported") when the abstract or record did not report that detail; it does not mean the study lacked it. No numbers were guessed. Where a DOI or page range could not be confirmed, the reference says so.

**Inclusion.** PISA 2012 studies were prioritised. Studies of 2000–2009 or 2015–2018 data are included only where they bear directly on Q2 or Q3, and are labelled as adjacent cycles. Sources that could not be confirmed were dropped: Naumann and Sälzer (2017) on German PISA 2012 digital reading, Bulut and Cutumisu (2018), Huang and Sebastian (2015), and a Chiu (2015) *Teachers College Record* article.

---

## 2. Model structures in multilevel studies of PISA 2012 (and adjacent cycles)

Key: **US** = US data; **n.r.** = not reported in the abstract or record seen (it does not mean absent); "adj." = adjacent cycle. Each "Study" entry gives a short title of the paper or record, then the citation.

| Study | Country / sample | Outcome | Levels | Random slopes / cross-level | Centering | Weights | PVs | Software |
|---|---|---|---|---|---|---|---|---|
| WeMix vignette, "Introduction to mixed effects models with WeMix" (Bailey et al., CRAN) — **US** | US PISA 2012; 3,136 students in 157 schools after deleting incomplete cases | Math | 2 (students, schools) | Random slope for ESCS, specified as uncorrelated with the intercept: `(1|schoolid)+(0+escs|schoolid)` | n.r. | `W_FSTUWT` (level 1) and `W_FSCHWT` (level 2). WeMix treats both as unconditional weights by default (`cWeights = FALSE`) | n.r. in example | WeMix, checked against Stata `mixed`/GLLAMM, SAS, HLM and Mplus. HLM normalises weights, so it fits a related but different model |
| Rabe-Hesketh & Skrondal (2006), multilevel modelling of complex survey data, JRSS-A — **US**, adj. (PISA 2000) | US PISA 2000 | Reading proficiency (binary) | 2 | n.r. | n.r. | Inverse-probability weights at both levels (pseudo-maximum likelihood, PML); scaling discussed | n.r. | Stata gllamm |
| H. Huang (2015), persistence, learning time and the SES gap, EPAA — **US** | US PISA 2012 | Achievement; SES gap (domain n.r. in abstract) | 2-level HLM (plus ANOVA) | n.r. | n.r. | n.r. | n.r. | n.r. |
| [Author not confirmed] (2021), "Teacher instructional practices and student mathematics achievement," *JERAP* 11(1) — **US** | US PISA 2012, N = 7,429 students in 240 schools (per abstract). This is larger than the core sample of 4,978 in 162 schools; the file may include state samples, so check | Math | 2-level HLM | Slope of instructional practices varied significantly across schools | n.r. | n.r. | n.r. | n.r. |
| Schmidt, Burroughs, Zoido & Houang (2015), OTL, SES and inequality, *Educational Researcher* — includes **US** | 62 countries, >300,000 students | Math literacy | "Multiple methods", within and between schools | n.r. | n.r. | n.r. | n.r. | n.r. |
| Schmidt, Zoido & Cogan (2014), *Schooling Matters*, OECD Working Paper 95 | PISA 2012 countries | Paper-based math and the computer-based assessment (CBA) | Country, school and student levels | n.r. | n.r. | n.r. | n.r. | n.r. |
| Wang, Liu & Leung (2022), disciplinary climate and OTL, *SESI* 33(3) | 63 systems | Math | Doubly latent multilevel SEM (students, schools) | n.r. | Latent (doubly latent) aggregation of student reports to school level | n.r. | n.r. | n.r. |
| Caro, Lenkeit & Kyriakides (2016), teaching strategies, *Studies in Educational Evaluation* | PISA 2012 systems | Math | Multilevel; the number of levels is n.r. in the abstract | Teaching strategy × student SES and × school disciplinary climate; curvilinear terms | n.r. | n.r. | n.r. | n.r. |
| Karakolidis, Pitsia & Emvalotis (2016), Greek math achievement, *IJER* | Greece | Math | 2 | n.r. | n.r. | n.r. | n.r. | n.r. |
| Lazarević & Orlić (2018), Serbian math literacy, *Psihologija* | Serbia, 4,684 students | Math | 2 | Some school variables moderate student-level relationships (cross-level) | n.r. | n.r. | n.r. | n.r. |
| Tan & Hew (2017), IT and educational equity, *Educational Studies* | 22 developed economies (confirmed in full text, 2026-11-24); 144,395 students in 7,308 schools | Math | HLM | Interactions: home IT × home background; school IT shortage × shortage of qualified teachers | n.r. | n.r. | n.r. | n.r. |
| Tan & Hew (2019), digital divides in Confucian-heritage systems, *IJSME* | 7 East Asian systems; 38,157 students in 1,030 schools (per author slides) | Math | n.r. | n.r. | n.r. | n.r. | n.r. | n.r. |
| Eickelmann, Gerick & Koop (2017), ICT in math lessons, *EAIT* | International comparison; 24,579 students in 1,263 schools | Math | Multilevel regression plus multilevel path model | School-level ICT factors (IT equipment, leadership, school goals, teacher attitudes) | n.r. | n.r. | n.r. | n.r. |
| Petko, Cantieni & Prasse (2017), quality of educational technology, *JECR* | Several countries | PISA 2012 test scores | n.r. | n.r. | n.r. | n.r. | n.r. | n.r. |
| Skryabin et al. (2015), national ICT development and use, *C&E* | Several countries (PISA 2012 plus TIMSS/PIRLS 2011) | Reading, math, science | HLM (country, student) | n.r. | n.r. | n.r. | n.r. | n.r. |
| Zhang & Liu (2016), ICT use over time, *EJMSTE* | PISA 2000–2012, several countries | Math, science | 3-level HLM | n.r. | n.r. | n.r. | n.r. | n.r. |
| Courtney et al. (2022), ICT across four PISA cycles, *LSAE* | PISA 2009, 2012, 2015 and 2018 | Math, science | 3-level HLM (student, school, country) | n.r. | n.r. | n.r. | n.r. | n.r. |
| Rasmusson (2016), adj. (PISA 2009) | Sweden, Norway | Print and digital reading | Multilevel SEM | n.r. | n.r. | n.r. | n.r. | n.r. |
| Hu, Gong, Lai & Leung (2018), adj. (PISA 2015) | 44 countries; 305,414 students in 11,075 schools | Math, reading, science | 3-level HLM | n.r. | n.r. | n.r. | n.r. | n.r. |
| Ghimire & Regmi (2025), adj. (PISA 2018) | 79 countries, N = 612,004 | Reading | HLM | Cross-level interactions between home ICT access and school or country resources | n.r. | n.r. | n.r. | n.r. |

**What the pattern shows (Q1).**
- *Structure.* Single-country PISA 2012 studies are mostly two-level (students in schools). Multi-country studies are usually three-level, or two-level with country at the top.
- *Random slopes and cross-level interactions are uncommon.* Studies that test them include Caro et al. (2016), on teaching × SES and × disciplinary climate, and Lazarević and Orlić (2018). Tan and Hew (2017) tested interactions, but whether these were cross-level is n.r. Among US PISA 2012 studies, only the JERAP study (random slopes of instructional practice) and the WeMix vignette (random ESCS slope) report random slopes.
- *Methods reporting is thin.* Abstracts rarely report centering, weight scaling or PV pooling, so none of these can be called the standard practice from this evidence.
- *Digital reading.* No verified PISA 2012 multilevel study of digital reading was found for the US.

---

## 3. Significant level-2 (school) variables

The table lists significant and non-significant findings. "Sig. +/–" means statistically significant positive or negative, per abstract unless stated otherwise. US results are marked **US**. The PISA 2012 names in column 2 are the usual index names and must be checked against the PISA 2012 school codebook (`PISA12_sch_codebook.pdf`, OECD) before use.

| Variable | PISA 2012 index or item (confirm in codebook) | Direction | Significant in which studies (outcome, country) | Notes |
|---|---|---|---|---|
| School-mean SES (compositional effect) | School mean of ESCS, or of the study's SES composite | + | Karakolidis et al. 2016 (math, Greece): individual and school ESCS both significant. Schmidt et al. 2015 (math, 62 countries incl. **US**): SES–OTL–literacy relations hold "both within and between schools". **US**: JERAP 2021 enters school-mean SES as a control (direction n.r.). Ma 2021 (adj. 2018, 47 countries): high-SES schools show more ICT use for schoolwork and more digital competence, a gap that persists after school resources are controlled | Manifest school means with about 30 students per school can bias the contextual effect, usually upward ("phantom effects": Televantou et al. 2015; Lüdtke et al. 2008, 2011). Latent aggregation should at least be a sensitivity analysis |
| School-mean OTL | School means of EXPUREM, EXAPPLM, FAMCONC (and ST73–76 items) | + | Wang, Liu & Leung 2022 (math, 63 systems): school-level OTL is reliable and positive, and mediates disciplinary climate. Schmidt, Zoido & Cogan 2014: OTL is related to performance at country, school and student levels, including the CBA | **Validity caveat**: Yang Hansen & Strietholt 2018 report that PISA OTL items load on two dimensions, OTL and math self-concept, which can inflate OTL–SES mediation claims |
| Disciplinary climate | School mean of DISCLIMA (student-reported) | + | Wang et al. 2022 (math, 63 systems): positive at school level. Lazarević & Orlić 2018 (math, Serbia): "favourable disciplinary climate" important. Sortkær & Reimer 2018 (math, Nordic): significant association, stronger for boys. Caro et al. 2016 (math): cognitive activation pays off more in schools with a positive climate (moderator) | Evidence is mostly for math. No verified reading or US estimate was found |
| Teacher shortage / staffing | TCSHORT; math-teacher sufficiency items | – for shortage | Lazarević & Orlić 2018 (math, Serbia): "sufficient number of math teachers" important. Tan & Hew 2017 (math, 22 economies): school IT shortage *accentuated* the negative effect of a shortage of qualified teachers (interaction) | Tan & Hew is an interaction finding, not a clean main effect |
| School IT / resource shortage | Principal shortage items; SCMATEDU (composite that includes computer, internet and software items) | Mixed | Tan & Hew 2017 (math, 22 developed economies): **sig. –** main effect of school IT shortage. Tan & Hew 2019 (math, 7 East Asian systems): school IT resources "did not contribute" (per author slides; secondhand). Shin, Slater & Backhoff 2013 (adj. 2009; reading; Korea, Mexico, **US**): negative link between achievement and lack of resources | SCMATEDU includes the ICT items, so do not enter SCMATEDU alongside an ICT shortage scale (collinearity) |
| ICT availability or use (school-level) | RATCMP15, COMPWEB; aggregates of ICT use | Mixed | Zhang & Liu 2016 (math and science, PISA 2000–2012, 3-level): school-level ICT variables positive after GDP, school type and ICT investment. Courtney et al. 2022 (math and science, 2009–2018): more ICT availability and use inside and outside school is negatively associated. Skryabin et al. 2015: national ICT development positive. OECD 2015: moderate school use associated with "somewhat better" outcomes, very frequent use with worse outcomes | Direction depends on whether availability or use is measured and on the cycle. Nonlinear patterns, with moderate use best and heavy use worst, recur (OECD 2015) |
| School type (public/private) | SCHLTYPE / SC01 | n.r. | **US**: JERAP 2021 uses it as a level-2 control (sig. n.r.). Zhang & Liu 2016 use it as a control. Rasmusson 2016 (adj. 2009, Sweden/Norway): school type influenced overall reading more than the digital-reading-specific factor | Few US private schools in a 162-school sample; expect low power |
| Teacher instructional practices (school-level) | Aggregated teaching-practice indices | + | **US** JERAP 2021 (math): significant after student SES, sex, school-mean SES and public/private; slopes vary across schools | Single US study; author not confirmed |
| Principal leadership, use of test results, autonomy | Leadership indices; RESPRES/RESPCUR | + (test use) | Shin, Slater & Backhoff 2013 (adj. 2009; reading; Korea, Mexico, **US**): testing to improve instruction positively related in all three countries | No verified PISA 2012 multilevel estimate |
| School location / urbanicity | SC03 | — | No verified PISA 2012 multilevel estimate found. OECD 2013 Vol. IV analyses resources by location (descriptive) | Treat as a sensitivity control |
| School size; student–teacher ratio; class size | SCHSIZE; STRATIO; CLSIZE | — | No verified PISA 2012 multilevel estimate found in this search | — |
| Teacher–student relations; ability grouping; academic selectivity | STUDREL; ABGMATH; selectivity item | — | No verified PISA 2012 multilevel estimate found. OECD 2013 Vol. IV covers these at the school and system level | — |

**Synthesis: robust candidates for level-2 controls.**
1. **School-mean SES/ESCS.** This is required. It is the most consistently significant level-2 variable, and the within-school SES slope cannot be interpreted without it (it separates within- from between-school SES effects). Use latent aggregation, or report manifest versus latent as a sensitivity analysis (Lüdtke et al. 2008, 2011; Televantou et al. 2015).
2. **School-mean OTL** (EXPUREM, EXAPPLM, FAMCONC aggregates). This is supported at school level by Wang et al. (2022) and Schmidt et al. (2014), but carries the validity caveat (Yang Hansen & Strietholt, 2018). Its role is to keep school ICT from standing in for curriculum exposure.
3. **School-mean disciplinary climate (DISCLIMA)** is a plausible control or sensitivity variable. The evidence is consistent but mostly for math.
4. **School type and teacher shortage (TCSHORT)** are reasonable low-cost controls. The evidence is thinner, and US cells are small.
5. **School size, location, student–teacher ratio, autonomy, ability grouping and selectivity** have no verified PISA 2012 multilevel support from this search. Keep them out of the primary model, or use them only in sensitivity models, given that each level-2 covariate costs degrees of freedom with 162 schools.

---

## 4. ICT × SES evidence

**What is known.**
- *SES gradients exist in ICT use and digital skills.* OECD (2015), using PISA 2012, reports that a digital divide in *how* students use technology persists by SES even where access is near-universal. Advantaged students are more likely to search for information or read news online.
- *Print skills matter more than access.* OECD (2015) concludes that ensuring every child reaches a baseline level of proficiency in reading and mathematics "will do more to create equal opportunities in a digital world" than expanding or subsidising access to devices. Wording is per OECD-derived press text; the foreword holds the exact phrasing.
- *School use is curvilinear.* Per OECD (2015) as summarised in press coverage, moderate computer use at school goes with "somewhat better" outcomes, and very frequent use with markedly worse outcomes after accounting for social background.
- **US.** Per press summaries of OECD (2015), US students did better in digital reading than OECD students with similar print-reading scores.
- *PISA 2009 groundwork.* OECD (2011, Vol. VI) devotes chapters to the digital divide by SES and to the student and school factors linked to digital reading, including school SES. Findings are per the chapter descriptions; the full-text estimates were not seen.
- *ICT literacy.* A meta-analysis (Scherer & Siddiq, 2019) finds that SES–ICT literacy correlations exist but are weaker than SES correlations in math and reading, and vary by SES measure and type of assessment.
- *Digital-specific reading.* Rasmusson (2016; PISA 2009, Sweden/Norway) found that the digital-reading-specific factor, net of overall reading, was *less* tied to cultural and economic capital.

**Moderation actually tested (direction).**

| Study | Data | Moderator × SES | Level | Direction (per abstract) |
|---|---|---|---|---|
| Tan & Hew 2017 | PISA 2012 math, 22 economies | Home IT access × home background | Student (within HLM) | **Compensatory**: students with fewer home academic and cultural resources were more affected by IT access than advantaged peers. The study also found a negative main effect of school IT shortage |
| Xiao & Hu 2019 | PISA, mainland China (cycle n.r. in record) | ICT use for schoolwork, and for leisure, × SES | Single-level moderated regression | **Compensatory**: high ICT use narrows the SES gap in reading |
| Ghimire & Regmi 2025 | PISA 2018 reading, 79 countries | Home tech access × school/country tech resources | Cross-level | **Compensatory**: home access more strongly associated with reading in technology-poor schools. This is not an SES-slope test per se |
| Biagi & Loi 2012 (JRC) | PISA 2009 | ICT use × socioeconomic background | n.r. | No strong evidence that ICT use reinforces existing socioeconomic differences |
| Ma 2021 | PISA 2018, 47 countries | School SES → ICT use for schoolwork and competence | School level | **Amplifying** (second-level divide): gaps between high- and low-SES schools persist after school resources are controlled |
| Caro et al. 2016 | PISA 2012 math | Teaching strategy × SES (not ICT) | Cross-level | Cognitive activation more strongly related to performance for advantaged students. A methods template for an instruction × SES interaction |

**Gaps.**
1. No verified study tests **principal-reported school ICT resources or shortage as a moderator of the within-school SES slope** for PISA 2012 **digital reading** or print reading, in any country. None was found for the **US**.
2. The likely direction is genuinely open, with support on both sides:
   - *compensatory*: Tan & Hew 2017; Xiao & Hu 2019; Ghimire & Regmi 2025; Biagi & Loi 2012;
   - *amplifying, via unequal use*: Ma 2021; the OECD (2015) use divide.
   A two-sided confirmatory test is justified.
3. Main effects of school ICT on achievement are often null or negative: Courtney et al. 2022; Petko et al. 2017 (quality of use matters more than quantity); Tan & Hew 2019; OECD 2015. Small or null moderation should therefore be expected and powered for.
4. Most evidence is for math. Evidence for reading or digital reading is sparse (Rasmusson 2016; Xiao & Hu 2019; Ghimire & Regmi 2025).

---

## 5. Methodological guidance relevant to the design

**Sampling weights in two-level models.**
- *Estimator.* Multilevel pseudo-maximum likelihood (PML/MPML) with weights at each stage (Pfeffermann et al., 1998; Asparouhov, 2006; Rabe-Hesketh & Skrondal, 2006).
- *When weights matter most.* Ignoring weights at either level can bias estimates (Asparouhov, 2006, per Mplus notes). Bias appears with informative designs when level-1 samples per cluster are small (Pfeffermann et al., 1998). Caution is needed with level-1 weights and small clusters (Rabe-Hesketh & Skrondal, 2006, which uses *US PISA 2000*).
- *Scaling.* Scale level-1 weights (Pfeffermann et al., 1998; Carle, 2009). Unscaled weights changed some estimates significantly in TIMSS data (Laukaityte & Wiberg, 2018).
- **Mplus.** Within-level scaling is set with `WTSCALE` (`UNSCALED`, `CLUSTER`, `ECLUSTER`) and between-level scaling with `BWTSCALE` (`UNSCALED`, `SAMPLE`) (Mplus User's Guide, ch. 9). Asparouhov's scaling note reports that `ECLUSTER` generally gives somewhat more accurate variance and covariance estimates than the default `CLUSTER`.
- **WeMix** expects *unconditional* (total) level-1 weights by default (`cWeights = FALSE`). Its vignette fits US PISA 2012 with `W_FSTUWT` and `W_FSCHWT`.
- **Make the two programs fit the same model.** Mplus's `WEIGHT` under `TYPE = TWOLEVEL` should be the level-1 weight *conditional on school selection* (`W_FSTUWT / W_FSCHWT`). This was inferred from the Mplus documentation and not re-read in full text, so confirm it in User's Guide ch. 9. The spec should state which weight goes to which program.
- **A competing recommendation.** Mang et al. (2021; PISA 2015 sampling structures; nine weighting schemes) recommend using *only level-2 (final school) weights* as the most favourable option because it is simple to implement. Shen & Konstantopoulos (2022) give practical guidance, and a 2024 *LSAE* paper (seen only through search snippets) notes that the evidence on whether weights matter is mixed.
- **Implication.** Preregister one primary weighting scheme plus sensitivity analyses: both levels scaled; school weights only; unweighted.

**Plausible values.**
- Estimate the model once per PV and pool with Rubin's rules (Rubin, 1987). Never average PVs before analysis: PVs are not individual scores, and shortcuts such as averaging bias estimates (von Davier, Gonzalez & Mislevy, 2009). See also Rutkowski et al. (2010) and Laukaityte & Wiberg (2017, which compares PV strategies in multilevel models).
- **R.** Huang (2024) provides functions extending WeMix to pool PVs automatically for weighted multilevel models.
- **Mplus.** The PV data sets can be supplied as `TYPE = IMPUTATION`.

**Centering, and level-2 aggregates of level-1 variables.**
- To estimate a *pure within-school* SES slope and its cross-level moderation, centre SES within school (CWC) and enter the school mean at level 2. Both Enders & Tofighi (2007) and Aguinis et al. (2013) treat centering as a key decision for cross-level interactions (topics per abstracts). Grand-mean centring would mix within- and between-school SES in the slope.
- *Manifest school means* computed from about 30 sampled students per school (with a sampling ratio well below 100%) can bias contextual effects and understate their standard errors. The multilevel latent covariate approach corrects for this (Lüdtke et al., 2008).
- When level-2 information is limited (few schools, low ICC), *partial* correction can outperform full correction (Lüdtke et al., 2011).
- Phantom compositional effects arise when measurement error is ignored (Televantou et al., 2015).

**Random slopes.** Models with a cross-level interaction should always include a random slope for the level-1 variable in that interaction. Omitting it gives severely anti-conservative inference. In the authors' applications, adding the slope cut the interaction's |t| by 42% on average (Heisig & Schaeffer, 2019).

**Power for cross-level interactions.**
- Power depends mainly on the size of the cross-level interaction, the SD of the level-1 slopes, and the sample sizes at both levels (Mathieu et al., 2012, which provides a Monte Carlo tool).
- Small level-2 direct or cross-level interaction effects "cannot be detected with up to 200 clusters". With level-1 samples up to 30 and up to 200 clusters, medium and large fixed effects can be detected (Arend & Schäfer, 2019, with SIMR simulation code).
- Level-2 sample size is the main constraint; variance components need more groups than fixed effects (Maas & Hox, 2005).
- **For this design** (162 schools, about 31 students per school): the focal interaction is likely to be adequately powered only for medium or larger effects. Preregister a minimum detectable effect from simulation, using US PISA ICCs and an assumed slope variance.

---

## 6. Implications for the spec

**Candidate level-2 controls (primary model).**
- School-mean SES, built the same way as the level-1 composite, plus school-mean ESCS in the ESCS version.
- School means of the OTL indices (EXPUREM, EXAPPLM, FAMCONC).
- School type (public/private).
- Optionally teacher shortage (TCSHORT).

Keep DISCLIMA (school mean), location, school size and student–teacher ratio for sensitivity models. Do not enter SCMATEDU together with the ICT-shortage moderator, because SCMATEDU contains the ICT items.

**Model-structure choices supported by the literature.**
- Two levels, students in schools, matching single-country PISA 2012 practice (section 2).
- A random SES slope that is always estimated, whether or not its variance is significant (Heisig & Schaeffer, 2019).
- Level-1 SES centred within school, with the school mean at level 2 (Enders & Tofighi, 2007; Aguinis et al., 2013). Latent aggregation as a preregistered sensitivity check, natural in Mplus TWOLEVEL (Lüdtke et al., 2008, 2011).
- 5 PVs pooled with Rubin's rules (von Davier et al., 2009; Rubin, 1987). In R, use WeMix with Huang (2024)-style pooling.
- MLR with weights at both levels, matching the spec, is defensible (Asparouhov, 2006; Rabe-Hesketh & Skrondal, 2006).

**Choices the literature challenges or that need adding.**
1. **Weights.** Mang et al. (2021) favour school weights only. Add school-weights-only and unweighted runs as sensitivity analyses, and state the Mplus `WTSCALE`/`BWTSCALE` settings and the WeMix `cWeights` setting.
2. **Competing moderator.** School ICT is likely to correlate with school SES (Ma, 2021). Consider adding *school-mean SES × student SES* (and school-mean OTL × student SES) as competing cross-level interactions, so the ICT × SES estimate is not a disguised composition × SES effect. This is a recommendation drawn from the evidence, not a published PISA 2012 practice.
3. **Power.** Small cross-level effects are probably undetectable with 162 schools (Arend & Schäfer, 2019; Mathieu et al., 2012). Report a minimum detectable effect, frame null results accordingly, and consider equivalence bounds.
4. **Two-sided hypothesis.** The prior evidence supports both compensatory and amplifying directions (section 4).
5. **OTL validity.** FAMCONC and the ST61-type OTL items may partly capture self-concept (Yang Hansen & Strietholt, 2018). Treat OTL as a covariate with that caveat, and consider a sensitivity analysis without FAMCONC.
6. **Digital reading.** OECD (2015) and Rasmusson (2016) suggest SES gaps in digital reading are largely carried by print reading. An exploratory model of digital reading net of print reading would show whether ICT moderation is specific to digital reading.
7. **Nonlinearity.** School ICT use shows curvilinear associations (OECD, 2015; Courtney et al., 2022). Pre-specify whether a quadratic ICT term is exploratory.

**Open points from the search, as of 2026-11-21.**
- (a) **Answered (check C1, `docs/check_c1_cba.md`):** the computer-based PVs exist for all 4,978 US students, but only 2,572 sat the computer test. About 2,406 students' digital reading PVs are imputed.
- (b) **Answered (Phase A data audit, item C):** the US did not administer the ICT familiarity questionnaire (IC01–IC11, USEMATH and USESCH are empty). School ICT can come only from the principal's questionnaire (SC13, SC14).
- (c) **Open:** the exact item and index names for SC13/SC14, RATCMP15, COMPWEB, SCMATEDU, TCSHORT, SCHLTYPE and DISCLIMA. Check them against the file in `R/b_01`.
- (d) **Open, but not a concern for our file:** the JERAP study's N = 7,429 in 240 schools differs from the 4,978 in 162 in the OECD international file used here (the count OECD reports for the US). The JERAP sample probably comes from another file, such as one with the US state samples.

---

## 7. References (APA 7)

For every entry, existence and the bibliographic details shown were confirmed from a publisher, DOI or Crossref record, journal page, ERIC, RePEc, repository, OECD iLibrary, CRAN or PubMed record. Notes flag details that could not be confirmed.

**Methods**

- Aguinis, H., Gottfredson, R. K., & Culpepper, S. A. (2013). Best-practice recommendations for estimating cross-level interaction effects using multilevel modeling. *Journal of Management, 39*(6), 1490–1528. https://doi.org/10.1177/0149206313478188
- Arend, M. G., & Schäfer, T. (2019). Statistical power in two-level models: A tutorial based on Monte Carlo simulation. *Psychological Methods, 24*(1), 1–19. https://doi.org/10.1037/met0000195 (PubMed record)
- Asparouhov, T. (2006). General multi-level modeling with sampling weights. *Communications in Statistics—Theory and Methods, 35*(3), 439–460. https://doi.org/10.1080/03610920500476598
- Asparouhov, T. (n.d.). *Scaling of sampling weights for two level models in Mplus 4.2* [Technical note]. Muthén & Muthén. https://www.statmodel.com/download/Scaling3.pdf
- Bailey, P., Webb, B., Kelley, C., Nguyen, T., Huo, H., & Sikali, E. (2023). *WeMix: Weighted mixed-effects models using multilevel pseudo maximum likelihood estimation* (R package version 4.0.3) [Computer software]. CRAN. https://cran.r-project.org/package=WeMix (author roles as listed on CRAN; vignette "Introduction to Mixed Effects Models With WeMix" uses US PISA 2012)
- Carle, A. C. (2009). Fitting multilevel models in complex survey data with design weights: Recommendations. *BMC Medical Research Methodology, 9*, 49. https://doi.org/10.1186/1471-2288-9-49 (PubMed record)
- Enders, C. K., & Tofighi, D. (2007). Centering predictor variables in cross-sectional multilevel models: A new look at an old issue. *Psychological Methods, 12*(2), 121–138. https://doi.org/10.1037/1082-989X.12.2.121 (PubMed record)
- Heisig, J. P., & Schaeffer, M. (2019). Why you should always include a random slope for the lower-level variable involved in a cross-level interaction. *European Sociological Review, 35*(2), 258–279. https://doi.org/10.1093/esr/jcy053
- Huang, F. L. (2024). Using plausible values when fitting multilevel models with large-scale assessment data using R. *Large-scale Assessments in Education*. https://doi.org/10.1186/s40536-024-00192-0 (volume 12, article 7, as given in CRAN documentation for the MLMusingR package; not confirmed on the publisher page)
- Laukaityte, I., & Wiberg, M. (2017). Using plausible values in secondary analysis in large-scale assessments. *Communications in Statistics—Theory and Methods, 46*(22), 11341–11357. https://doi.org/10.1080/03610926.2016.1267764
- Laukaityte, I., & Wiberg, M. (2018). Importance of sampling weights in multilevel modeling of international large-scale assessment data. *Communications in Statistics—Theory and Methods, 47*(20), 4991–5012. https://doi.org/10.1080/03610926.2017.1383429
- Lüdtke, O., Marsh, H. W., Robitzsch, A., & Trautwein, U. (2011). A 2 × 2 taxonomy of multilevel latent contextual models: Accuracy–bias trade-offs in full and partial error correction models. *Psychological Methods, 16*(4), 444–467. https://doi.org/10.1037/a0024376 (PubMed record)
- Lüdtke, O., Marsh, H. W., Robitzsch, A., Trautwein, U., Asparouhov, T., & Muthén, B. (2008). The multilevel latent covariate model: A new, more reliable approach to group-level effects in contextual studies. *Psychological Methods, 13*(3), 203–229. https://doi.org/10.1037/a0012869 (PubMed record)
- Maas, C. J. M., & Hox, J. J. (2005). Sufficient sample sizes for multilevel modeling. *Methodology, 1*(3), 86–92. https://doi.org/10.1027/1614-2241.1.3.86
- Mang, J., Küchenhoff, H., Meinck, S., & Prenzel, M. (2021). Sampling weights in multilevel modelling: An investigation using PISA sampling structures. *Large-scale Assessments in Education, 9*, Article 6. https://doi.org/10.1186/s40536-021-00099-0
- Mathieu, J. E., Aguinis, H., Culpepper, S. A., & Chen, G. (2012). Understanding and estimating the power to detect cross-level interaction effects in multilevel modeling. *Journal of Applied Psychology, 97*(5), 951–966. https://doi.org/10.1037/a0028380 (PubMed record)
- Muthén, L. K., & Muthén, B. O. (n.d.). *Mplus user's guide*, Chapter 9: Examples: Multilevel modeling with complex survey data. Muthén & Muthén. https://www.statmodel.com/download/usersguide/Chapter9.pdf
- Pfeffermann, D., Skinner, C. J., Holmes, D. J., Goldstein, H., & Rasbash, J. (1998). Weighting for unequal selection probabilities in multilevel models. *Journal of the Royal Statistical Society: Series B, 60*(1), 23–40. https://doi.org/10.1111/1467-9868.00106
- Rabe-Hesketh, S., & Skrondal, A. (2006). Multilevel modelling of complex survey data. *Journal of the Royal Statistical Society: Series A, 169*(4), 805–827. https://doi.org/10.1111/j.1467-985X.2006.00426.x
- Rubin, D. B. (1987). *Multiple imputation for nonresponse in surveys*. Wiley. https://doi.org/10.1002/9780470316696
- Rutkowski, L., Gonzalez, E., Joncas, M., & von Davier, M. (2010). International large-scale assessment data: Issues in secondary analysis and reporting. *Educational Researcher, 39*(2), 142–151. https://doi.org/10.3102/0013189X10363170
- Shen, T., & Konstantopoulos, S. (2022). Incorporating complex sampling weights in multilevel analyses of education data. *Practical Assessment, Research & Evaluation, 27*, Article 13. https://doi.org/10.7275/ptkw-5816
- Televantou, I., Marsh, H. W., Kyriakides, L., Nagengast, B., Fletcher, J., & Malmberg, L.-E. (2015). Phantom effects in school composition research: Consequences of failure to control biases due to measurement error in traditional multilevel models. *School Effectiveness and School Improvement, 26*(1), 75–101. https://doi.org/10.1080/09243453.2013.871302
- von Davier, M., Gonzalez, E., & Mislevy, R. J. (2009). What are plausible values and why are they useful? In M. von Davier & D. Hastedt (Eds.), *IERI monograph series: Issues and methodologies in large-scale assessments* (Vol. 2, pp. 9–36). IEA-ETS Research Institute. https://ierinstitute.org/fileadmin/Documents/IERI_Monograph/Volume_2/IERI_Monograph_Volume_02_Chapter_01.pdf

**OECD reports and data documentation**

- OECD. (2011). *PISA 2009 results: Students on line: Digital technologies and performance (Volume VI)*. OECD Publishing. https://doi.org/10.1787/9789264112995-en
- OECD. (2013a). *PISA 2012 results: Excellence through equity: Giving every student the chance to succeed (Volume II)*. OECD Publishing. https://doi.org/10.1787/9789264201132-en
- OECD. (2013b). *PISA 2012 results: What makes schools successful? Resources, policies and practices (Volume IV)*. OECD Publishing. https://doi.org/10.1787/9789264201156-en
- OECD. (2014). *PISA 2012 technical report*. OECD Publishing. https://www.oecd-ilibrary.org/education/pisa-2012-technical-report_6341a959-en (school questionnaire codebook: https://t4.oecd.org/pisa/pisaproducts/PISA12_sch_codebook.pdf)
- OECD. (2015). *Students, computers and learning: Making the connection*. OECD Publishing. https://doi.org/10.1787/9789264239555-en
- Schmidt, W. H., Zoido, P., & Cogan, L. (2014). *Schooling matters: Opportunity to learn in PISA 2012* (OECD Education Working Papers No. 95). OECD Publishing. https://doi.org/10.1787/5k3v0hldmchl-en

**Empirical studies**

- Osborne, M. C. (2021). Teacher instructional practices and student mathematics achievement. *Journal of Educational Research and Practice, 11*(1), 25 (author and article number confirmed by the authors, 2026-11-24). https://scholarworks.waldenu.edu/jerap/vol11/iss1/25 (ERIC EJ1339402; the byline was not visible in search results. One search result suggested M. C. Osborne, which is unverified)
- Biagi, F., & Loi, M. (2012). *ICT and learning: Results from PISA 2009* (JRC Scientific and Policy Reports, EUR 25581 EN). European Commission Joint Research Centre. https://publications.jrc.ec.europa.eu/repository/bitstream/JRC76061/lbna25581enn.pdf (title and finding per search snippets of the JRC repository)
- Caro, D. H., Lenkeit, J., & Kyriakides, L. (2016). Teaching strategies and differential effectiveness across learning contexts: Evidence from PISA 2012. *Studies in Educational Evaluation, 49*, 30–41. https://doi.org/10.1016/j.stueduc.2016.03.005 (some listings give a different author order)
- Courtney, M., Karakus, M., Ersozlu, Z., & Nurumov, K. (2022). The influence of ICT use and related attitudes on students' math and science performance: Multilevel analyses of the last decade's PISA surveys. *Large-scale Assessments in Education, 10*, Article 8. https://doi.org/10.1186/s40536-022-00128-6
- Eickelmann, B., Gerick, J., & Koop, C. (2017). ICT use in mathematics lessons and the mathematics achievement of secondary school students by international comparison: Which role do school level factors play? *Education and Information Technologies, 22*(4), 1527–1551. https://doi.org/10.1007/s10639-016-9498-5
- Ghimire, N., & Regmi, S. (2025). ICT access and inequality in global reading achievement: Cross-level interactions and compensatory effects in PISA 2018. *Journal of Education and Training Studies, 13*(3), 33–52. https://doi.org/10.11114/jets.v13i3.7619
- Hu, X., Gong, Y., Lai, C., & Leung, F. K. S. (2018). The relationship between ICT and student literacy in mathematics, reading, and science across 44 countries: A multilevel analysis. *Computers & Education, 125*, 1–13. http://hdl.handle.net/10722/260621 (DOI not confirmed in search; HKU repository record)
- Huang, H. (2015). Can students themselves narrow the socioeconomic-status-based achievement gap through their own persistence and learning time? *Education Policy Analysis Archives, 23*(108). https://doi.org/10.14507/epaa.v23.1977
- Karakolidis, A., Pitsia, V., & Emvalotis, A. (2016). Examining students' achievement in mathematics: A multilevel analysis of the Programme for International Student Assessment (PISA) 2012 data for Greece. *International Journal of Educational Research, 79*, 106–115. https://doi.org/10.1016/j.ijer.2016.05.013
- Lazarević, L. B., & Orlić, A. (2018). PISA 2012 mathematics literacy in Serbia: A multilevel analysis of students and schools. *Psihologija, 51*(4), 413–432. https://doi.org/10.2298/PSI170817017L
- Ma, J. K.-H. (2021). The digital divide at school and at home: A comparison between schools by socioeconomic level across 47 countries. *International Journal of Comparative Sociology, 62*(2), 115–140. https://doi.org/10.1177/00207152211023540
- Petko, D., Cantieni, A., & Prasse, D. (2017). Perceived quality of educational technology matters: A secondary analysis of students' ICT use, ICT-related attitudes, and PISA 2012 test scores. *Journal of Educational Computing Research, 54*(8), 1070–1091. https://eric.ed.gov/?id=EJ1121674 (DOI not confirmed in search)
- Rasmusson, M. A. (2016). A multilevel analysis of Swedish and Norwegian students' overall and digital reading performance with a focus on equity aspects of education. *Large-scale Assessments in Education, 4*, Article 3. https://doi.org/10.1186/s40536-016-0021-7
- Scherer, R., & Siddiq, F. (2019). The relation between students' socioeconomic status and ICT literacy: Findings from a meta-analysis. *Computers & Education, 138*, 13–32. https://doi.org/10.1016/j.compedu.2019.04.011
- Schmidt, W. H., Burroughs, N. A., Zoido, P., & Houang, R. T. (2015). The role of schooling in perpetuating educational inequality: An international perspective. *Educational Researcher, 44*(7), 371–386. https://eric.ed.gov/?id=EJ1077924 (DOI not confirmed in search)
- Shin, [initials not confirmed], Slater, C. L., & Backhoff, E. (2013). Principal perceptions and student achievement in reading in Korea, Mexico, and the United States: Educational leadership, school autonomy, and use of test results. *Educational Administration Quarterly, 49*(3), 489–527. https://eric.ed.gov/?id=EJ1015004 (DOI not confirmed)
- Skryabin, M., Zhang, J., Liu, L., & Zhang, D. (2015). How the ICT development level and usage influence student achievement in reading, mathematics, and science. *Computers & Education, 85*, 49–58. https://doi.org/10.1016/j.compedu.2015.02.004
- Sortkær, B., & Reimer, D. (2018). Classroom disciplinary climate of schools and gender: Evidence from the Nordic countries. *School Effectiveness and School Improvement, 29*(4). https://doi.org/10.1080/09243453.2018.1460382 (pages not confirmed; DOI as it appears in a publisher URL in the search results)
- Tan, C. Y., & Hew, K. F. (2017). Information technology, mathematics achievement and educational equity in developed economies. *Educational Studies, 43*(4), 371–390. https://doi.org/10.1080/03055698.2016.1277137
- Tan, C. Y., & Hew, K. F. (2019). The impact of digital divides on student mathematics achievement in Confucian heritage cultures: A critical examination using PISA 2012 data. *International Journal of Science and Mathematics Education, 17*(6), 1213–1232. (DOI not confirmed in search; details per author's slide deck and citing reference lists)
- Wang, F., Liu, Y., & Leung, S. O. (2022). Disciplinary climate, opportunity to learn, and mathematics achievement: An analysis using doubly latent multilevel structural equation modeling. *School Effectiveness and School Improvement, 33*(3), 393–414. https://doi.org/10.1080/09243453.2022.2043393 (pages from the authors, 2026-11-24)
- Xiao, Y., & Hu, J. (2019). The moderation examination of ICT use on the association between Chinese mainland students' socioeconomic status and reading achievement. *International Journal of Emerging Technologies in Learning, 14*(15), 107–120. https://doi.org/10.3991/ijet.v14i15.10494
- Yang Hansen, K., & Strietholt, R. (2018). Does schooling actually perpetuate educational inequality in mathematics performance? A validity question on the measures of opportunity to learn in PISA. *ZDM Mathematics Education, 50*(4), 643–658. https://doi.org/10.1007/s11858-018-0935-3
- Zhang, D., & Liu, L. (2016). How does ICT use influence students' achievements in math and science over time? Evidence from PISA 2000 to 2012. *Eurasia Journal of Mathematics, Science and Technology Education, 12*(9). https://www.ejmste.com/article/how-does-ict-use-influence-students-achievements-in-math-and-science-over-time-evidence-from-pisa-4610 (pages and DOI not confirmed: search results gave conflicting page or DOI mappings)

## 8. Added after the freeze (to read and verify before citing; not part of the frozen plan)

- **Madia, J. E., Gruijters, R. J., Raabe, I. J., & Hübner, N. (2025).** Growth mindset and socioeconomic inequality in academic achievement across seventy-three PISA countries. *npj Science of Learning, 10*(1), 81. https://doi.org/10.1038/s41539-025-00365-8 (PMID 41266385; open full text PMC12635329). Found by the user 2026-11-23; metadata and abstract from PubMed.
  - PISA 2022, 73 countries; a four-way decomposition (direct, mediated, interaction effects) of the SES effect on maths, reading and science scores, with growth mindset as moderator and mediator.
  - Finding (abstract): growth mindset mediates at most 2.9–3.2% of the total SES effect; it does not "temper" the effect of poverty.
  - **Full text read 2026-11-24 (PMC12635329, via the PubMed tools).** Model: **single-level**, pooled across 73 countries with country, gender and migration controls; VanderWeele's (2014) four-way decomposition (Stata `med4way`); **senate weights**; **first plausible value only**, standardized within country; SES = ESCS dichotomized at the country median; mindset dichotomized. Maths total SES effect −0.587 SD; pure indirect effect 2.9% (95% CI 2.7–3.0%), reading and science 3.2%; controlled direct effect ≈ 98%; mediated interaction ≈ −1.0%, overall proportion attributable to interaction −0.9%. The authors call their mediation estimates upper bounds (unconfoundedness, possible reverse causality).
  - **Used in Report 4, section 5.3:** a malleable factor that moves the SES gap far less than hoped, as context for H1's null; not comparable in size (single level, PV1, dichotomized SES). Its decomposition is suggested as a frame for reporting moderation and mediation together.
- **Full texts read 2026-11-24 (PDFs from the authors' Drive folder); the first three are cited in Report 4:**
  - Chiao, C., & Chiu, C.-H. (2018), *Asia-Pacific Education Researcher, 27*(2), 109–121, doi 10.1007/s40299-018-0370-9. PISA 2012, five East Asian systems, 31,161 students; student-reported home ICT use (ICT familiarity questionnaire, not given in the US) as a parallel mediator of SES → achievement; single-level SEM (AMOS, bootstrap); a "median proficiency level" across PVs instead of Rubin pooling; weights not mentioned. ICT use for information retrieval (indirect 0.007) and social interaction (0.023) widened the gap; for learning −0.006, n.s.; no regional-level mediation.
  - Chiu, M. M., & Chow, B. W.-Y. (2015), *Journal of Educational Psychology, 107*(1), 152–169, doi 10.1037/a0036897. PIRLS 2001, 141,019 fourth graders, 33 countries (the US and Morocco dropped for missing home questionnaires); multilevel (student, class, country). Classmates' family SES and home educational resources relate more to reading than classmates' past literacy or attitudes; high-SES classmates benefit high-SES students more (cf. γ12 > 0).
  - Petko, D., Cantieni, A., & Prasse, D. (2017), *JECR, 54*(8), 1070–1091, doi 10.1177/0735633116649373 (DOI printed on the 2016 preprint). PISA 2012, 39 countries with the ICT questionnaire (not the US); weighted country-wise regressions with 5 PVs and 80 BRR weights. School-use frequency negative in most countries; positive attitudes toward educational technology positive.
  - Bilican Demir, S., & Yildirim, O. (2020), *Education and Urban Society*, online first, doi 10.1177/0013124520928602. PISA 2015, Canada, 3,849 immigrant students; two-level HLM; ESCS has direct and indirect effects on science via science dispositions. Read but not cited (the authors, 2026-11-24: cite only the other three).
