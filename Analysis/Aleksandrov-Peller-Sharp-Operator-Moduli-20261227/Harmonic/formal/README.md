# Lean audit of the variation obstruction

**28 December 2026** · [Source](HarmonicBV.lean) · [Receipt](receipt.txt) · [Replay](check.sh) · [Manuscript](../paper.pdf)

The principal formal conclusion is `Packing.cauchy_variation_obstruction`. Suppose the real samples $u_n$ differ from $S_n$ by at most $1/(25n)$ eventually and the successive jumps of $S_n$ have absolute values $1/(n+1)$ eventually. Lean proves that $u_n$ cannot all equal a constant plus the integral of
$w/[d(d+\gamma t_n)]$ over a positive measure. The explicit hypotheses include decreasing nonnegative $t_n$, almost everywhere $d\ne0$, $|\gamma|\le1$, $|d+\gamma t_n|\ge t_n$, integrability of each weighted quotient and of $9|w|/|d|^2$.

The sample lemmas prove divergence by finite doubling blocks. The pole lemmas bound the summed absolute increments for one pole, telescope an explicit majorant, pass through the Bochner integral, and verify the geometric inequalities on the disk and line. The phase or sign of a pole can be included in $w$.

**Scope.** These are supporting results. The Poisson extension of a boundary representation, decomposition of a complex measure, approximation estimate for the particular analytic series, Schur bounds, Banach space quotients and harmonic extension theorems remain written arguments. In particular the audited theorem takes the numerical approximation and integrability conditions as hypotheses.

With Lean 4.37.1 on the path and a built Mathlib checkout at `58f6e1abecd1dd1ec62c854c5c1d0aa266502bcf`, run here

```bash
set -o pipefail
bash check.sh /path/to/mathlib4 | diff -u receipt.txt -
```

The script checks the revision and source hash via the transcript comparison, treats warnings as errors, checks the number of reports and scans for unfinished proofs. All 11 reports list only `propext`, `Classical.choice` and `Quot.sound`. Imports are Mathlib's basic complex analysis, Bochner integration, finite sums and ordered groups with tactics for linear arithmetic, polynomial identities, field simplification, positivity and numeric normalization.
