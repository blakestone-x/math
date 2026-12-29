# True bit-polynomial constant approximation for preemptive span-budget throughput

For binary-encoded integer release dates, deadlines, work, gains and active-time budget K, with unlimited parallelism, we give a deterministic exact-budget 1/482 approximation with compact interval schedule and time polynomial in the input bit length. The source's constant approximation has pseudo-polynomial dependence on numerical K. The new method compresses elementary blocks and budget to O(n²), invokes the source short-job routine, lifts and repairs deficits in block counts, then recovers exact budget using a cyclic rank window. This is an algorithmic strengthening, not a literal separately named source question or finite-capacity theorem.

[PDF](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](VERIFICATION.md) · [Lean block rounding and cyclic recovery](Lean/README.md)

**Status:** dual independently internally audited proof; actual finite mathematical core (25 declarations) independently compiled, external algorithm/runtime remains prose. Not external peer review.
