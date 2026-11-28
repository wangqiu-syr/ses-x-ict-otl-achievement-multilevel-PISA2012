# The frozen analysis plan (commit b78a414)

Phase B's analysis plan was frozen in the git commit `b78a414` (author and commit date 2026-11-21 22:50:54 UTC), before any outcome model was fitted. It was **not preregistered**. This public repository starts from a fresh history, so the commit is not in its log. This folder lets a reader check the freeze.

## Files

| File | What it is | SHA-256 | Git blob at `b78a414` |
|---|---|---|---|
| `spec_phase_b.md` | The spec, exactly as at `b78a414` | `787aa365aeaeffaedf41571e21a8e8637807492d6be037f2082ebe634f10a45f` | `8babeaeaf54569a7fb5da0c81047fd7584d9c93c` |
| `prereg_osf.md` | Report 2: the plan in a secondary-data template, exactly as at `b78a414` | `019a2a4055873e4879b4df49b0de435d50dbe63c1b89178e8cdea42686ffd1ae` | `ad5e481c0e9856e5aa39693e3eb05b2326a9ef5f` |
| `history_to_b78a414.bundle` | A git bundle of the project history up to `b78a414` (26 commits, 2026-11-20 to 2026-11-21) | `6fdbaf4fd822596517cb1f0117a7b37afe6010e9e09e6f2f222fedada05a35d8` | — |

`docs/spec_phase_b.md` and `docs/prereg_osf.md` in the repository are later versions (clarifications and a relabelled header); every change to the plan after `b78a414` is a deviation in `results/b/deviations.md`.

## How to check

```bash
git clone docs/frozen_plan/history_to_b78a414.bundle frozen && cd frozen
git log --format='%h %aI %s' | head          # the last commit is b78a414
git show b78a414:docs/spec_phase_b.md | sha256sum   # matches the table
ls R/                                          # b_01, b_02 and b_measures only: no outcome-model script (b_03-b_06) yet
```

**Limit.** Git dates are set by the authors' machines; they are not an independent timestamp. The commit hash proves the content of the plan and the order of the commits, not the date. The full working history is available to reviewers on request.
