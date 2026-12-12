# Fathom proof batch · 2026-12-08 · 21 UTC label

These scoped results continue [batch 20](Fathom-proof-batch-2026-12-08-20utc.md).

| Result | Proof and verification |
| --- | --- |
| Erdős–Pach #132, eight anchors in one regular-polygon coset with all its chord lengths realized | [Proof](../Erdos-132-grid/eight-periodic-single-coset.md), [exact checker](../Erdos-132-grid/verify_eight_periodic_single_coset.py). Any planar extension to at least 17 points with at most eight distances is the regular 17-gon. Multiple angular cosets and aperiodic cores are outside this theorem. |
| Every residual rank-16 central unit graph with girth at least five **and** a 2-factor has the required seven-edge acyclic matching | [Proof and five checkers](../Line-graph-signature/rank-sixteen-six-pair-factors.md), completing the [previous seven-pair cases](../Line-graph-signature/rank-sixteen-seven-pair-factors.md). The remaining unrestricted cases include girth four and graphs with no 2-factor. |
| Lean verification of the weighted dyadic logarithm kernel | [Proof map and replay](../Franel-dyadic-transfer/weighted-log-kernel.md), [power sums](../Franel-dyadic-transfer/WeightedPowerSums.lean), [completed reciprocal sums](../Franel-dyadic-transfer/ReciprocalSums.lean), [logarithm](../Franel-dyadic-transfer/LogKernel.lean). The exact completed Taylor evaluation and weighted divisibility hold for all parameters in the stated range; the exponential and mixed product steps remain open in Lean. |
