# Schur-complement leverage and mixed replacements in the multiplicative Merino–Welsh problem

[Manuscript (PDF)](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Verification and prior art](VERIFICATION.md)

**Scope:** independently audited structural reductions and sufficient conditions, not a resolution of the general conjecture.

For a connected loopless bridgeless multigraph core, replace each edge by either a path or a parallel bundle, of arbitrary length or multiplicity at least two. Write the orientation/tree ratio as `rho = A C / tau^2`.

- A weighted Schur-complement leverage criterion guarantees strict decrease of the ratio on deleting a suitable independent-set vertex while preserving connectivity and bridgelessness.
- If a vertex cover has size a≥2 and its complement has at least ceil(13(a−1)/2) vertices, a suitable deletion always exists. A sharper real threshold appears in the manuscript.
- For simple cores with bounded cover size, sufficiently large independent complements satisfy the strict inequality. All mixed cores with m≥15(n−1) satisfy it.
- In the hypothetical minimum paired-counterexample setting, independent complements have size b<5(a−1), degree-three all-series vertices are excluded, and compressed multiplicity is at most two; the remaining double-series case is constrained but not eliminated.

The leverage argument works with replacements of size two, not just long replacements. The manuscript credits recent and earlier relevant work, records the failure of pure-type interpolation, and distinguishes all partial results from the unresolved general mixed case.

Status: internal independent mathematical audits and exact arithmetic checks; no formal proof-checker certification, external peer review, or first-priority claim.
