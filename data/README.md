# data/

Everything in this folder except this README is gitignored (see `/.gitignore`). Raw survey files are never committed: they are licensed by OECD (PISA) and IEA (TIMSS) and are too large for git.

## Expected layout

```
data/
  raw/
    pisa2012/
      user_sav/        US_PISA_2012_STSCH.sav, the authors' US extract (student file merged with school file)
    timss2011/         TIMSS 2011 Grade 8 files, later
  derived/             analysis files written by the R/ scripts (rebuildable): R/b_01 writes b_student.csv,
                       b_school.csv, b_<ict>_<sample>.csv and mplus/b_<ict>_<sample>.dat (+ _names.inp)
```

## The PISA 2012 file

`data/raw/pisa2012/user_sav/US_PISA_2012_STSCH.sav` is the file used in Phase A: a US extract of the PISA 2012 international database, the student questionnaire file merged with the school questionnaire file by `SCHOOLID`, with 4,978 students in 162 schools.

- **Check it is the Phase A file:** its SHA-256 must be `b95b4160d190569961e8d98ebe8dcc8e6ee319fa7ea9532ee7d3de0138fcc818` (16,711,410 bytes), as in Phase A's `results/a2/data_manifest.csv`. `R/b_01` checks this (spec section 9, D0).
- **To rebuild it:** download the PISA 2012 student and school questionnaire files from the OECD PISA 2012 database page, keep `CNT == "USA"`, merge school onto student records by `SCHOOLID` and save as SPSS. See the Phase A repository's `data/README.md`.

## On the laptop

Copy the file into `data/raw/pisa2012/user_sav/` in your clone. Nothing else is needed: scripts read it from there.
