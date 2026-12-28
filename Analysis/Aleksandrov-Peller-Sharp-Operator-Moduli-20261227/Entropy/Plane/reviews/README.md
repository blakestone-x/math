# Internal reviews and derivations

**28 December 2026** · [Current proof](../paper.pdf)

These are internal research-agent reports. They preserve differences between earlier approaches. No outside mathematician has certified these arguments.

1. [Planar audit](planar-audit.md) began from the finite statement before inspecting the proposed proof. It examines the planar argument, including restrictions on multiplicities. [Planar path draft](planar-paths.tex) and [derivation](path-planar.md) use an earlier construction.
2. [Two balanced](balanced-planar.md) [derivations](planar-balance.md) and [another binary draft](planar-allbinary.tex) record alternatives. The final proof uses equal masses after pruning.
3. [Matrix recursion](planar-filter.md) develops the passage from two coordinates to arbitrary fixed dimension. The [adversarial review](general-audit.md) checks this change separately, including the singular cases, order of products, affine remainders, missing success events, binary invariant and compact transfer. The final proof uses a determinant bound instead of John's theorem and includes a stronger pointwise contraction estimate.
4. [Prior results](planar-prior.md) distinguishes ordinary normal perturbations from unrestricted commutators. [Transfer review](tuple-schatten-audit.md) independently checks the rank, scale, Schatten and approximation arguments assuming the finite theorem. The latter two reports check the precise weak type input against the published paper. The estimates in the cited theorems themselves are taken as known.

The source search has gaps, particularly older literature. The reports found no counterexample to the stated claims. They cannot establish priority or rule out a shared mathematical error.

## Extension to trace norms and the planar questions

* [Finite lower test](trace-lower-audit.md), [first rotating-tree proof](trace-tree.md), [tree audit](trace-tree-audit.md), [uniform Schatten audit](trace-uniform-audit.md) and [correction review](trace-final-audit.md) cover the chain and variation estimates. **Correction** to an early draft of (15) — the sum is $\epsilon/p$ and yields the bound $4\epsilon$ on the weighted squared defect. The manuscript and the [Lean proof](../formal/PolarLoss.lean) use the corrected normalization.
* [Prescribed distance](trace-distance-audit.md) and [infinite spectra](trace-infinite-audit.md) check the extension to finite distance budgets. In §12 the packing parameter is now $R=P^{1/(4d)}$. Only the final test size has to fit $N$. Capping $R$ by $N$ before selecting a nearly collinear chain gives an unnecessary loss.
* [Initial attack](plane-classes-attack.md) tests the proposed separation before proof review. [Detailed review](plane-classes-review.md) and [independent audit](plane-classes-audit.md) examine the full-plane construction, including singular polar factors, varying directions, mixed exits and the passage to arbitrary spectra. [Prior work](plane-classes-prior.md) records the first literature search.
* [Cutoff argument](plane-cutoff-audit.md) and [consequences](plane-consequences-audit.md) check the finite-test and compact-normal arguments and the simultaneous estimates for one function. [Reverse inclusion](plane-reverse-review.md) checks complete boundedness, trace duality, sharp Ky Fan estimates and the literature, including a 2005 precedent for the operator test. [Borel symbols](borel-review.md) gives a second route and the joint Gram factorization used in Theorem 16.
* [Quotient audit](quotient-audit.md) derives the direct trace test on line slices and checks both induced maps. [Ideal audit](GK-review.md) examines Problem 5.10, the spectral convention, minimal-ideal membership and the limits of the constants. Its optional argument for norms equivalent to operator norm is separate from the manuscript.

These reports were written at different stages. Theorem numbers, constants and descriptions of proposed improvements in the reports can predate the assembled paper. The scripts [rotating-check.py](rotating-check.py) and [trace-polar-audit.py](trace-polar-audit.py) run from [the parent verification script](../verify.py). They include floating point stress tests, distinguishable from the exact checks by the [transcript](../checks.txt).

## Follow-up on the trace exponent · 28 December 2026

[Initial lower-bound investigation](lower-cycle.md) gives the Walsh realization and first strategies. The obstruction at its end is overcome by the [Bellman proof](lower-cycle-bellman.md). The [adversarial review](bellman-review.md) checks the nonaccumulating envelope gap and adds a sharp upper theorem for the scalar model. [Matrix recovery investigation](channel-cycle.md) records a stronger weighted polar error and examples obstructing simple power estimates. These are research notes following the manuscript.
