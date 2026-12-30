# Verification

**Scope:** complete all-time classification for m≤2d and phase restriction for m≤2d+1. General cubelike case remains open. No odd π/8 exclusion claimed at m=2d+1.

## Independent analytic review 1 — PASS

Reconstructed Fourier inversion and subset expansion, exact endpoint analysis at cos(2t)=0 and sin(2t)=0, shortened relation nullity, sparse basis exchange at m=2d+1, and equality of primal/dual basis families at m=2d. Verified binary normalization gives code self-duality, the parity wt/2 mod2 is linear on a self-dual code, and minimal-support decompositions force disjoint systematic rows and duplicate columns. Confirmed resulting full classification for m≤2d.

## Independent analytic review 2 — PASS

Independently checked all mathematical steps above from the primary source and the actual column-matrix formulas. Verified the proper annihilator condition, that the complement of a primal basis is an evaluation basis on the relation kernel, circuit sums in characteristic two, single replacement support of normalized columns, the character sum criterion and the simplicity contradiction. Confirmed that the odd π/8 question at m=2d+1 is not resolved.

## Exact finite diagnostics

Author-side exact JS replay across all spanning connection subsets with m≤2d+1 for d=1,2,3,4:
- Tested 1, 4, 92, 26,288 subsets respectively (26,385 total).
- Zero failures of minimum shortened relation nullity ≤1.
- Odd π/4 mixing: 1, 4, 56, 11,648 (11,709 total).
- Odd π/8 mixing: zero at these sizes.

These are connection-set counts, not counts up to graph isomorphism. Checker uses only XOR, binary rank, integer popcount and signed subset sums. No approximate arithmetic or Lean proof. Reviewers passed the analytic proof independently of these finite diagnostics.

## Source and prior art

Cao and Luo, arXiv:2612.46170v1, submitted 29 December 2026 08:13:24 UTC. Section 6 directly leaves the general cubelike root-of-unity conjecture open. Theorem 1.1 previously establishes algebraic-unit phases for normal integral Cayley graphs, while Theorems 1.2 and 1.3 settle regular bipartite and strongly regular special cases.

Cao, arXiv:1911.07495v9, Corollary 1, explicitly gives the Fourier phase autocorrelation criterion (equation (15)), and investigates fixed-time bent-function constructions. Godsil–Zhan, DOI 10.37236/6855, treats Cayley graph mixing and quotient codes including fixed-time examples. They and the fixed-time quadratic-code framework are credited.

Rolling 90-day and older searches for cubelike root-of-unity, sparse degree, relation-code nullity, and all-time classification did not locate the same degree theorem. Canonical main 6793d8c7d56d430ff3dcdf065e33fe49b6871f90 had no exact source-ID/title matches; broad semantic results concerned unrelated distance-spectrum and analysis works.

Two independent internal analytic PASS results; no external referee acceptance or definitive priority claim.

Release replay of retained diagnostic reproduced the reported counts; these are not additional independent fixture counts.
