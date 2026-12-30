# Complete existence classification for uniform adjacent-pair-shock reliability

This synthesis classifies **every feasible connected simple graph order and size** in Romero's adjacent-edge-pair shock model ([arXiv:2612.20479v1](https://arxiv.org/abs/2612.20479v1)). It complements the published proof of the almost-regularity conjecture by determining when a uniformly optimal graph actually exists.

Let c = m−n+1 be the corank and f = binom(n,2)−m the number of missing edges. The complete list of optimal isomorphism types is:

| Parameters | Uniformly optimal graphs |
|---|---|
| c=0 | Path |
| c=1 | Cycle |
| c=2 | All simple theta graphs of the prescribed order |
| c=3 | K4 with one edge subdivided by all n−4 added vertices |
| f=0 or 1 | Complete graph, or complete graph minus one edge |
| f=2, 4≤n≤8 | Complete graph minus two disjoint edges |
| n=6, m=9 | K3,3 |
| n=6, m=10 | K3,3 plus one within-part edge |
| n=6, m=11 | K3,3 plus one within-part edge in each part |
| All other feasible classes | No uniformly optimal graph |

The rows agree wherever they overlap. For each fixed p a pointwise maximizer still exists, even in the nonexistence classes.

The final order-eight, two-missing-edge comparison uses exhaustive exact Boolean Möbius inversion on both 26-edge graphs. Each checker computes all 134,217,728 masks (two sets of 2^26), yielding the same complete integer shock polynomials and the strict coefficient comparison. The finite calculation is not a sampling or floating-point argument.

## Files and dependencies

- [Manuscript](manuscript.pdf) and [LaTeX source](manuscript.tex).
- [Verification](VERIFICATION.md).
- [Author Python integer checker](n8-author-checker.py), [full output](n8-author-output.json).
- [Independent JavaScript Gray-code checker](n8-independent-checker.js), [full output](n8-independent-output.json).
- [Original series and corank-three classification](../README.md).
- [All-band almost-regularity theorem](../Final-Cubic-Floor-Complete-Conjecture/).
- [Corank-four complete envelope](../Corank-Four-Complete-Pointwise-Envelope/).
- [Sparse corank-five-and-higher nonexistence](../Sparse-Corank-Five-Uniform-Nonexistence/).
- [Near-zero floor-three and general capacity bounds](../Near-Zero-Nonexistence-Floor-Three-Capacity/).
- [Dense two-band nonexistence](../Dense-Two-Bands-Uniform-Nonexistence/).
- [Moderate-order explicit tree comparisons and small order-six exact certificates](../Fifteen-Small-Parameter-Gaps-And-N6-Optima/README.md).
- [Effective two-missing-edge reversal for every n≥9 and exact earlier orders](../Dense-Two-Missing-Edges-Fixed-Survival-Reversal/README.md).
- [General fixed-complement polynomial asymptotic](../Fixed-Complement-Exact-Polynomial-Asymptotic/README.md) (additional context, not needed for the finite classification).

Romero's Theorems 8 and 11 already classify coranks zero, one and two. Vasilev's 2026 cycle-power edge-isoperimetric theorem is credited in the earlier almost-regularity proof. The classification here concerns adjacent-pair shocks, not independent-edge failures. These are internally independently reviewed mathematical and exact computational results, not claims of external peer review or machine-formal proof.
