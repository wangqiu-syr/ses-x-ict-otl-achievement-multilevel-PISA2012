# Check C1: are digital reading scores imputed for students who didn't sit the computer test?

Spec `docs/spec_phase_b.md`, section 11, C1. Done on 2026-11-21, in part: the Technical Report itself could not be opened (see "Access").

## Answer
**Confirmed on the file (2026-11-21, `R/b_01`, check D6, `results/b/b_01_data.md`):** `FORMID` is present for 2,572 students, and the 2,406 students without it have PVs for digital reading, computer-based mathematics and problem solving.

**Yes, for about half the US students.** This follows from two data checks made in Phase A on `US_PISA_2012_STSCH.sav`:
1. **Every student has digital reading scores:** the PVs for digital reading (`CREA`), computer-based mathematics (`CMAT`) and problem solving (`CPRO`) are present for all 4,978 students in the 162 schools (Phase A handoff, session 4, part 2, 2026-11-19).
2. **About half have a computer test form:** `FORMID` is non-missing for only 2,572 of the 4,978 (Phase A brief `from_code/phase_b_brief.md`, branch `claude/bold-gates-y7az9v`).
   - In OECD's codebook for the computer-based item file, `FORMID` is the "CBA Form ID" (form numbers such as 31, 32, 33). This was read from a search snippet, not from the codebook itself.

So about 2,406 students have digital reading PVs without having taken a computer-based form. Their PVs can only come from PISA's population (conditioning) model.

Even among the 2,572 who sat the computer test, each form covered only some domains: about 1,273 US students took problem solving (search snippet). So fewer than 2,572 have digital reading items of their own. The form-to-domain design table is in the Technical Report.

## Counts (search snippets, not verified verbatim)
- **The US computer-based sample** (NCES 2014-025, as summarised by search): "a subsample of 3,114 students (an average of 19.2 per school)" was sampled. 3,114 / 162 = 19.2, which matches Phase A's "about 19 per school".
- **Who sat the test:** 2,572 / 3,114 = 83%. So a non-missing `FORMID` most likely marks students who **sat** the computer test, and a missing one covers students not sampled (about 2,406) plus sampled students who did not sit (about 540).
  - NCES reports an unweighted computer-based response rate of "about 88 percent". The difference may be exclusions in its denominator.
- **Sampling design:** the US sampled 50 students per school, with up to 20 sub-sampled for the computer test (an OMB change memo says it was raised from 18 to 20).

## Not confirmed (needs the Technical Report)
1. **The conditioning model for the computer-based domains:** does it include the paper-based scores (likely, as for PISA's minor domains), background principal components, and a school-level term?
   - If it includes SES but no ICT × SES term, the imputed students' digital reading PVs pull γ11 toward zero. That is the bias the spec's sensitivity S7 addresses.
2. **Weights:** whether a separate weight exists for the computer-based subsample, or `W_FSTUWT` is intended.
3. **What a missing `FORMID` means:** not sampled, or sampled but absent.
4. **Which `FORMID` values include digital reading clusters.**

## Consequences for the spec (applied)
- **Section 3.1:** the imputation is now a data fact, not an inference.
- **S7, defined:** students whose `FORMID` form includes digital reading (or, if the form map stays unavailable, all `FORMID`-present students). Level-1 weights are rescaled within school on that subsample.
  - The computer-based students were a random within-school subsample, so within-school scaling keeps the level-1 weights valid, apart from nonresponse to the computer test. This is stated as an assumption until the weights question is answered.
- **D6:** `R/b_01` tabulates PV presence by `FORMID` (present/missing) and by `FORMID` value, to re-confirm the two Phase A facts on the file.

## Access
- **Blocked hosts:** `www.oecd.org` and `nces.ed.gov` don't resolve from this cloud session, for the container or for web fetches. Only search-result snippets were available.
- **To finish C1 with verbatim quotes, either:**
  - allow `www.oecd.org` and `nces.ed.gov` under Network access in the cloud environment's settings; or
  - open the documents on the laptop.

**Documents:**
- OECD (2014), *PISA 2012 Technical Report*: https://www.oecd.org/content/dam/oecd/en/about/programmes/edu/pisa/publications/technical-report/PISA-2012-technical-report-final.pdf (address found by search). Chapters: computer-based assessment design, sampling, weighting, and Chapter 9, "Scaling PISA cognitive data".
- NCES 2014-025, the US PISA 2012 data user's guide: https://nces.ed.gov/pubs2014/2014025.pdf. Table 18 (participation in the paper and computer assessments), and the text on weights.
- OECD, *CBA codebook for the scored cognitive item response data file* (PISA 2012 datasets page).
