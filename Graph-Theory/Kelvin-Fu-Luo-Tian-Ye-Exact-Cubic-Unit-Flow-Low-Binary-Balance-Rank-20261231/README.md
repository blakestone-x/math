# Exact low balance-rank thresholds for cubic unit flows

Extension of Fu–Luo–Tian–Ye [arXiv:2612.47485v1](https://arxiv.org/abs/2612.47485v1).

- **Every real norm:** binary balance rank at most 3 of a cubic unit flow forces 3-edge-colorability, equivalently nowhere-zero 4-flow. The usual real rank bound implies this binary bound.
- **Every ℓp, 1 ≤ p ≤ ∞, dimension ≥3:** converse, with real balance rank at most 3.
- **Strictly convex norm:** binary balance rank at most 2 forces bipartiteness; rank-one converse in dimension ≥2.
- **Endpoint ℓ1 and ℓ∞ norms, dimension ≥2:** any graph with a nowhere-zero 4-flow admits a unit flow of real balance rank ≤2. The forward implication is source prior.

For strict ℓp and ambient dimension ≥3, the minimum balance rank of a nonempty cubic graph is exactly 1 if bipartite, 3 if 3-edge-colorable but nonbipartite, otherwise at least 4 or no unit flow.

This is a low **balance rank** characterization, not the rank of vector coordinates, and not a solution of Jain's unrestricted conjecture. The proof is exact, using support-triple geometry and their binary affine coset.

[PDF](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](verification.md)

Author proof and two independent cold mathematical audits passed. An independent exact finite support-enumeration supplement found zero failures across all relevant cases. No absolute novelty or external acceptance claim.

**[Arbitrary-norm binary rank-four signed Fano lift](Arbitrary-Norm-Binary-Rank-Four-Signed-Fano-Lift/README.md)** extends the threshold for cubic four-flows from rank three to four, with an elementary classification proof and independent exact checkers. The previously proved exact strict-convex rank thresholds remain valid.

**Sharp thresholds:** [Elementary arbitrary-norm and strict-convexity classification](Sharp-Balance-Rank-Thresholds-Arbitrary-And-Strict-Convex/): exact thresholds four and five for both binary and real balance rank, with sharp Petersen witnesses.
