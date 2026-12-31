# Verification

**Internal mathematical status: two independent full PASS reviews.** The proof remains an independently audited preprint, not an externally accepted result.

## Independent reviews

Both reviewers separately reconstructed the proof, checked the original primary sources and examined all edge cases. The reviews used graded Tor exact sequences, not merely reproduction of the author's calculations.

| Component | Root independent review | Second cold independent review |
|---|---|---|
| Generator/relation one-step inclusion, cyclic quotient and Tor sequence | PASS | PASS |
| All fields, zero quotient, reverse moves, integer path and exact expectation | PASS | PASS |
| Sharp 2/s, 3/s monomial examples and signed finite constants | PASS | PASS |
| Thin staircase minimal tensor resolution and all positive-degree divergences | PASS | PASS |
| Signed measure opposite-parity separation | PASS | PASS |
| Exact high-dimensional finite-p signed Wasserstein matching and simple graph realization | PASS | PASS |

Specific checks included:
- Verifying each same-matrix presentation stays admissible along the min-generator/max-relation path, whose total integer displacement is exactly the original coordinate L1 displacement.
- Checking local changes using homogeneous Tor sequences in each multidegree, including Q = 0, R/(x), R/(x,y^m), and no assumptions on scalar matrix entries.
- Confirming exact disjoint Betti grade counts 1+2=3 and 2+1=3 in the sharp bipersistence examples.
- Independently deriving the staircase rank polynomial $(1+t)^{n-1}(1+Kt)$ and checking every positive homological degree 1,…,n.
- Checking the exact unsigned total rank $2^{n-1}(K+1)$, parity half-count $2^{n-2}(K+1)$, opposite-parity distance lower bound, and the matching obtained by toggling the thin-coordinate Koszul bit.
- Checking exact one-edge grade perturbation and the absence of spurious isolated auxiliary vertices in the reduced-H₀ graph construction.

There is no finite experimental assumption, simulated test or Lean certification in the theorem.

## Primary-source and scope checks

The source random-grid theorem is Feng–Wachira–Wei [arXiv:2612.47414v1](https://arxiv.org/html/2612.47414v1), especially Theorem 4.3, Theorem 4.7 (4/s), Theorem 4.8 and Corollary 4.9. The original upper bounds in degree zero and for signed measures in dimensions one and two are attributed to that source.

Oudot–Scoccola [arXiv:2112.11901v4](https://arxiv.org/html/2112.11901v4), Question 9.1, asks the finite- and infinite-exponent signed Betti matching comparison. The manuscript gives a negative answer in **every dimension at least three and every finite exponent**, not in two parameters for p > 1, and not for p = ∞. The existing bottleneck and one/two-dimensional signed 1-Wasserstein theorems are prior results. Their Definition 6.5 and Bjerkevik–Lesnick's compatible-presentation framework are used explicitly.

Targeted recent (rolling 90 days) and older literature searches and canonical repository checks did not locate an identical result. This is not exhaustive priority certification; unpublished or unindexed work may exist.

No external peer review, formal Lean proof, or publication acceptance is claimed.

