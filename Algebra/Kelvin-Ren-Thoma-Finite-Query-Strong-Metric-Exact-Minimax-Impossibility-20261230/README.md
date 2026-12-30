# Thoma dust: exact finite-query impossibility in strong parameter metrics

For every finite deterministic query budget, even with perfect measurements and unrestricted adaptive selection, the minimax worst-case errors are exactly:

- Dust mass, absolute error: **1/2**
- Ordered row/column sequences, ℓ¹ error: **1**
- Ordered row/column sequences including dust, ℓ¹ error: **2**

The theorem applies to arbitrary cycle-length queries, entropy-curve samples, and arbitrary interleaving of those two types. It also holds under any bounded adversarial noise budget. For pure query models, the lower bounds need only row-only spectra with at most N+1 distinct positive sizes (multiplicities unrestricted); the mixed model has a larger explicit finite-position bound.

The proof constructs an exact common finite history between a small baseline spectrum and perturbed spectra hiding an almost unit mass in equal tiny rows. For mixed queries, a uniform Pfaffian zero bound guarantees a sufficiently large baseline with a full-rank observation Jacobian.

**Prior and scope.** [Ren, arXiv:2612.46390v1](https://arxiv.org/abs/2612.46390v1) proves sharp Wasserstein recovery and explicitly notes dust discontinuity. Ren's Lemma 4.3 and §4.3 already establish the entropy Jacobian, dual-minimum differentiation, and adaptive history freezing; these are credited. The new result is the exact hidden-mass construction and maximal minimax losses, including interleaving via the classical Khovanskii bound. This does not contradict the source's finite-position recovery thresholds or weak-topology rates.

No randomized-rule, whole-permutation multicycle query, infinite-observation result or absolute priority claim. No external peer-review or formal proof certification.

Files: `manuscript.tex`, `manuscript.pdf`, `VERIFICATION.md`.

