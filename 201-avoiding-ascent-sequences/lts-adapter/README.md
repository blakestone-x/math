# A202062: exact Left to Solve theorem

This adapter proves the exact type of `OMA.S_arxiv_2109_09928.main` for [Left to Solve arxiv-2109.09928](https://lefttosolve.com/p/arxiv-2109.09928). The standalone solver counts reverse chronological lists; the site counts bounded letter functions. `CanonicalCount.lean` proves equality of these genuine counts for every length by a bijection that preserves the ascent and avoidance predicates. `FinalSolution.lean` applies the recurrence and initials to the site’s count.

Obtain the public upstream source at [Git blob a9540f4c](https://api.github.com/repos/lefttosolve2/open-math-agents/git/blobs/a9540f4cb2fde6930c9b3472a31cb94572088a93), saving the decoded file bytes (GitHub's API returns base64 by default). The replay verifies the blob hash, then narrows only the import from `Mathlib` to `Mathlib.Data.Set.Card` in a temporary copy. The upstream definitions and theorem type are unchanged. The final proof uses only the placeholder’s type, not its proof, and does not depend on `sorryAx`.

## Replay locally

| Lean | Matching Mathlib commit |
|---|---|
| 4.24.0 | [f897ebcf72cd16f89ab4577d0c826cd14afaafc7](https://github.com/leanprover-community/mathlib4/tree/f897ebcf72cd16f89ab4577d0c826cd14afaafc7) |
| 4.33.1 | [0df444a360eaa60ab8c11dca51a86af692955474](https://github.com/leanprover-community/mathlib4/tree/0df444a360eaa60ab8c11dca51a86af692955474) |

With the selected version of Lean in PATH, run the following from this directory, substituting the matching Mathlib checkout path:

```sh
(cd /path/to/mathlib4 && lake exe cache get Mathlib/Data/Set/Card.lean)
MATHLIB_LEAN_PATH="$(cd /path/to/mathlib4 && lake env printenv LEAN_PATH)" bash replay.sh /absolute/path/to/arxiv-2109.09928.lean
```

The script builds the standalone proof from source in scratch space, never modifying the original 4.24.0 sources. For Lean 4.33.1, it applies [the compatibility patch](lean-4.33.1-compat.patch) to a scratch copy of those sources and selects the corresponding list adapter. The expected final report is:

```text
'OMA.solution' depends on axioms: [propext, Classical.choice, Quot.sound]
```

This is a local replay of the exact theorem type. It is not a run of the Left to Solve intake checker, a verification of its full `import Mathlib` configuration, or a claim of external acceptance. It proves the recurrence and initials, not the original paper’s coefficient asymptotics.
