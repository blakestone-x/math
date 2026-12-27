# Deterministic PTAS for maximum signed shoelace area and fixed-rank skew tour costs

**Status:** two independent mathematical/source audits, priority provisional. For every fixed ordinary matrix rank and ε>0, a deterministic polynomial-time rational algorithm achieves at least (1−ε) of the optimal signed skew-symmetric Hamilton-tour weight. Consequently all rational planar maximum winding-weighted shoelace area instances admit a PTAS, including arbitrary cocircular inputs. The actual source's vague approximation hardness conjecture is answered in the standard PTAS sense; exact optimization is separately shown strongly NP-complete below. Signed objective and no arbitrary-rank claim. Classical assignment, rank and patching tools credited.

[Proof](Proof.md) · [Audit A](Audit-A.md) · [Audit B](Audit-B.md) · [Source](https://jeffe.cs.illinois.edu/teaching/compgeom/hw/s26-hw2.pdf#page=5)

## Exact complexity: full planar class

[Strong NP-completeness and no FPTAS](Exact-Strong-NP-Completeness-No-FPTAS.md) via four rotated clusters encoding induced grid Hamilton cycles. Strong even with bounded integer coordinates, optional generic perturbation with inverse polynomial precision. [Audit A](Exact-Audit-A.md) · [Audit B](Exact-Audit-B.md). Together with signed PTAS, exact strongly NP-hard and PTAS exists, no FPTAS unless P=NP. Arbitrary cocircular exact complexity remains open; simple polygons are a different problem.

## General directed signed fixed-rank costs

[Deterministic differential PTAS](All-Signed-Fixed-Rank-Differential-PTAS.md) for arbitrary rational directed matrix rank fixed, max/min error at most ε times attainable Hamilton tour range. Nonnegative maximum multiplicative PTAS, skew previous recovered. [Audit A](Differential-Audit-A.md) · [Audit B](Differential-Audit-B.md). Assignment range ≤3072 Hamilton range for n≥512 all ranks, then finite-rank multiscale patch; not unrestricted-rank approximation or ordinary signed multiplicative claim.

[Actual CompassTour Lean55](Formal-CompassTour/) formalizes the finite threshold equivalence in both directions with integer signed-area determinants and grid unit successors. Independent exact-root replay; complexity class and PTAS prose.

[Actual DirectedGauge Lean31](Formal-DirectedGauge/) independently replayed for two-dual budget, finite loopless centering and grouped matching correction. Full general differential PTAS proof remains prose.
