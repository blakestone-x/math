# A smaller counterexample and a bound for every large degree

23 December 2026 · [Two-page brief](brief.pdf) · [Research notes and priority](decisions.md) · [Lean transcript](verification.txt)

| Problem | Result | Status |
| --- | --- | --- |
| [Sun’s disjoint cosets conjecture](cosets/README.md) | 49 left cosets in order 288. Every pair of indices has gcd 48. The product construction gives $48t+1$ cosets in order $288t$ for every $t\ge1$. | **LEAN-VERIFIED** |
| [Undirected circulants of diameter two](circulants/README.md) | For every rational $c<65/162$, all sufficiently large degrees $D$ admit order $>cD^2$. A separate theorem characterizes a strict improvement by a finite certificate. | **LEAN-VERIFIED** |

The coset count was 73 in the [previous release](../2026-12-23-frontiers/README.md). The previous Lean bound for circulants was $2/5$ on an unbounded sequence of degrees. The new proof gives a larger coefficient and covers both parities at every sufficiently large degree. Previous informal arguments retain their original labels. This work does not establish the least possible counterexample, the optimal circulant coefficient or priority.

## Reproduce

From this directory in a checkout of the repository, with Elan, Git and Python 3 available, run

```sh
./verify.sh
(cd cosets && python3 -B verify49.py && python3 -B audit49.py | cmp - audit49.txt)
python3 -B circulants/pilot.py | cmp - circulants/pilot.txt
```

[verify.sh](verify.sh) uses Lean 4.36.0 and checks the pinned Mathlib revision. It can fetch Mathlib and its cache, or take the absolute path to an existing checkout as its first argument. A second argument of `cosets` or `circulants` selects one proof. The full run compiles 29 files into a fresh directory, including 13 earlier modules from [the first release](../2026-12-23/circulants/) and [the second](../2026-12-23-frontiers/circulants/lean/). Keep these directories together. The theorem dependency reports use only `propext`, `Classical.choice` and `Quot.sound`. No proof placeholders, added axioms or native decision procedures are used.

The Python checks are supplementary. The [table generator](cosets/lean/generate.py) recreates Groups.lean and Blocks.lean from [the witness](cosets/win). The [brief source](brief.py) documents its font and ReportLab requirements.

**Structural follow-up:** [New exact order-288 minimum for the specified 6/3/2/1 pattern in groups admitting S4 quotient](../Sun-Quotient-Structural-Minima-0403-0424/README.md). This matches the 49-coset witness here but does not establish global smallest counterexample. The original Lean-certified witness is unchanged.

**New global exact-pattern theorem:** [Order 288 is sharp over all finite groups for the 6/3/2/1 coset partition](../Sun-Global-Exact-Coset-Trade-Minimum-0430/README.md), as opposed to the earlier S4 quotient restriction. Other coset size patterns remain open; the original 49 witness is unchanged.
