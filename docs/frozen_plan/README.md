# The frozen analysis plan (commit b78a414)

Phase B's analysis plan was frozen in the git commit `b78a414` (author and commit date 2026-11-21 22:50:54 UTC), before any outcome model was fitted. It was **not preregistered**. The public repository's git log starts fresh, so the commit is not in that log. This folder lets a reader check the freeze: its git bundle holds the first 28 commits of the authors' working history, up to the first outcome-model script (`0287f16`), including `b78a414`.

## Files

| File | What it is | SHA-256 | Git blob at `b78a414` |
|---|---|---|---|
| `spec_phase_b.md` | The spec, exactly as at `b78a414` | `787aa365aeaeffaedf41571e21a8e8637807492d6be037f2082ebe634f10a45f` | `8babeaeaf54569a7fb5da0c81047fd7584d9c93c` |
| `prereg_osf.md` | Report 2: the plan in a secondary-data template, exactly as at `b78a414` | `019a2a4055873e4879b4df49b0de435d50dbe63c1b89178e8cdea42686ffd1ae` | `ad5e481c0e9856e5aa39693e3eb05b2326a9ef5f` |
| `history_to_0287f16.bundle` | A git bundle of the project history up to `0287f16` (28 commits, 2026-11-20 to 2026-11-22 UTC): the 26 commits to the freeze `b78a414` (tag `plan_frozen`), then `992bb69` (the decision not to register, 2026-11-22 04:46 UTC) and `0287f16` (the first outcome-model script, `R/b_03`, 04:50 UTC; Mplus inputs only, no output) | `6aa066e9d5512334de2d7dfa32dbd8e6a1592f23144bab14ce5a9fcb78a3917d` | — |

`docs/spec_phase_b.md` and `docs/prereg_osf.md` in the repository are later versions (clarifications and a relabelled header); every change to the plan after `b78a414` is a deviation in `results/b/deviations.md`.

## How to check

```bash
git clone -b frozen docs/frozen_plan/history_to_0287f16.bundle frozen && cd frozen
git log --format='%h %aI %s' | head -4       # 0287f16, 992bb69, then b78a414 (times in UTC)
git show b78a414:docs/spec_phase_b.md | sha256sum   # matches the table
git ls-tree --name-only b78a414 R/            # b_01, b_02 and b_measures only: no outcome-model script yet
git show --stat 992bb69 | head -20            # the decision not to register, before any model script
git ls-tree -r --name-only 0287f16 mplus/ | grep -c '\.out$'   # 0: no model had been run
```

**Limit.** Git dates are set by the authors' machines; they are not an independent timestamp. Times are UTC: 2026-11-22 04:46 UTC is 2026-11-21 23:46 in New York. The commit hash proves the content of the plan and the order of the commits, not the date. The rest of the working history, after `0287f16`, is available to reviewers on request.
