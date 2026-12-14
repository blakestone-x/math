# 2744 — provenance, scope and reproduction

Checked 2026-12-14 UTC.

* [Beukers and Smyth, *Cyclotomic points on curves*, §4.1, p. 7](https://webhomes.maths.ed.ac.uk/~chris/preprints/beukers_smyth.pdf#page=7) is the non-elementary input. The theorem applies to complex Laurent coefficients, counts pairs of roots of unity, and includes the exceptional binomial factor. The ordinary Newton area here is 2; we use neither of their more specialized coefficient-field bounds.
* [2690, exact earlier repository theorem](https://github.com/blakestone-x/math/blob/bc48af137f4dd53a3a5c35feadc1f82ce986c8f3/Erdos-132-convex-lattice/sparse-regular-polygon-2690/theorem.md), SHA-256 d09c4169455f04d3596f0a7dd89103d5a88a0e1b98f2b40ba8cbc9f883cc4944. Section 1a already proves the 44-pair fact in deriving a bound on distinct common values. The present proof restates the short reduction to Beukers–Smyth and keeps the pair count, without using the odd-order argument. It changes how the angular records are selected and combined. The threshold 48 works without a parity restriction, and there is a simultaneous linear-in-n lower bound.
* [Erdős–Pach rare distances, December 2026 power-bound note, §1](https://itsdavis.com/solved-conjectures/results/erdos-132-rare-distances/rate/) supplies context on shell pairs and their distinct-distance overlaps for general angles. Its asymptotic result does not have the large rational-angle class hypothesis. No numerical bound from it is used here.

The comparison with 2690 is internal to this repository. No priority, optimal-constant, unrestricted solution, external peer review or formal-verification claim is made.

## Exact replay

With Python 3.10 or later, standard library only, from this directory run:

~~~sh
sha256sum -c 2744.sha256
python3 -IB verify.py > check.txt
cmp check.txt replay.txt
~~~

The proof-stage inequalities use exact fractions and closed, recursively bisected intervals. The two tails are bounds on entire ranges, not truncations to tested values of the number of classes or radii. A failed strict comparison with no assigned subdivision budget left aborts the check. No assertion is disabled in the given command. The separate finite controls use formal irrational coefficients paired with residues modulo 7; they illustrate equality in the angular count and check small row/column averages. They do not certify the geometry or the cyclotomic theorem.
