# Verification record (30 December 2026)

## Exact scope

This companion gives an explicit family with exact lifetime for every t≥1 and m≥0; its periods are all distinct. The family implies a superexponential lower bound for the critical horizon f(k), not an exact value of f(k). A separate, all-input sorted-suffix argument improves the general upper bound to double exponential. These bounds remain far apart. The source question about whether f(k)/2^k is bounded is answered negatively, but the broader exact-growth question remains open.

## Independent mathematics

Two fresh independent mathematical reconstructions passed both the 13,331-byte frozen lower theorem and the 3,604-byte frozen upper theorem. In particular:

- Padded finite windows give exact lifetime L+R−1; thus old-hole indexing is bi-infinite for any partial schedule of a verified team.
- The abstract U and T conditions need no physical state correspondence. U assigns a potential on each actual schedule; T requires only exact template lengths and arbitrary matching concatenability.
- Tensor lifting c_i=L(b_i−1)+R+1 correctly enforces compressed gaps and simultaneously permits every tight-template seam when L≥2R+1. Combined potential p+Lq is injective in the two labels; cardinalities multiply, range is R+LS.
- Amplification uses at most M consecutive filled old holes (strict potential increase); ordered chain uses exactly M, and seam length 2L−R≥L+1.
- Tensor-period and amplification-period families are distinct across all stages. Nearest-integer t optimizes tm≥k²/20−5/4.
- The sorted suffix upper proof applies to every prefix/suffix decomposition with empty-prefix f(0)=1. If p_j>r f(j−1), at most r suffix marks are possible; all end runs are included. Otherwise the product-state bound yields k! times the product of earlier critical horizons. The logarithmic recurrence gives the safe constant 7.

## Reproducible finite diagnostics

Run Python 3 (standard library only):

```sh
python verify_tensor.py
```

The exact script instantiates and checks every template and every three-label seam for (t,m)=(1,0),(2,0),(2,1),(2,2),(3,0). It checks the exact period counts, distinctness, lengths, all internal agent gaps, all agents occurring in each word, and each seam. The five exact lifetime outputs are 34, 1190, 5814, 28934, and 40494. The counts of templates are 4,16,16,16,64 and of pair joins are 8,64,64,64,512. It also checks the integer quadratic rounding bound for k=10 through 1000. These are finite diagnostics only, **not** exhaustive global upper or lifetime proofs; the abstract induction and suffix argument prove all parameter values.

The seed recurrence and the four exact seed templates are in the immutable [prior publication](https://github.com/blakestone-x/math/tree/3060808b7615d98d0bdb820f87117d25a4d5641e/Combinatorics/Jalan-PinwheelCovering-ExactTriplingCriticalHorizons-20261230) and independently replayed: 674 reachable states, 203 post-hole states, busy DAG longest path 34, and 23,069 exact potential inequalities. No duplicated seed binaries or new claims of those numerical observations.

## Attribution and priority

Actual source Jalan arXiv:2612.45509v1, Definition 2.1, Lemma 2.3, Theorem 3.1, Theorem 3.5, Lemma 6.1 and Section 8 Problem 2 were checked. The source compression identity, finite-state certificate, ruler lower bound, largest-period lemma and original upper bound are credited. Independently verified earlier five-agent seed and tripling theorem are credited at immutable commit 3060808b7615d98d0bdb820f87117d25a4d5641e. The new construction is the tensor product and amplification by the resulting potential alphabet size. The suffix-cap recurrence is a prior-derived extension of the original largest-period bound. Focused recent/historical and direct registry screening did not identify these stronger statements; priority remains provisional. No Lean formalization of the full theorem or external expert acceptance is asserted.

## Build

Two final clean LaTeX passes; no errors/overfull lines; five PDF pages rendered and visually checked.
