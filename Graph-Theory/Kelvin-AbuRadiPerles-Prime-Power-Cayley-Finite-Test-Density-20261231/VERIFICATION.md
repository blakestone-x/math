# Verification and prior-art record

Two nonauthor analytic audits independently reconstructed the truncated Magnus expansion, finite quotient and local-test lifting proof, upper-cone equivalence and strict density corollary. Both passed. The theorem is analytic; no finite enumeration is used as evidence for these unbounded results, and no Lean or external review is claimed.

## Exact checked mechanisms

- In characteristic p, each grouped syllable x^a has first nonconstant Magnus term of degree p^{v_p(|a|)} and coefficient a/p^{v_p(|a|)} modulo p, including negative powers. The maximal-run monomial has a unique contributing choice; its degree is no greater than the reduced word length. Thus the kernel excludes all nontrivial words of length at most L. This is NOT a claim of pairwise injectivity of the radius-L word ball.
- Product with prescribed upper group and image subgroup preserve the short-word kernel guarantee and the required group class. No loop can be introduced.
- For any connected test component rooted at identity, spanning-tree representatives have free length at most 2(h−1); every edge relation has length at most 4h−2. Disconnected and singleton components work independently.
- Upper-cone characterization follows by simultaneous finite-test approximation and the older universal free Cayley property.
- Strict density requires the given upper endpoint to be equivalent to a Cayley graph over the specified group class. Welzl interpolation first; the finite vertex-transitive core has no cut vertex. The source's injectivity-and-block obstruction is reused. No claim for arbitrary finite upper graphs.

## Exact source and overlap gate

[Abu Radi–Perles arXiv:2612.48928v1](https://arxiv.org/html/2612.48928v1), Theorem 1.5, Claim 3.2 (universal free Cayley graph), local lifting preceding Claim 2.7, Claim 2.7 (core no-cut obstruction), Proposition 1.2 and Corollary 1.3. Welzl theorem is source Theorem 1.4; [Tardif 1999](https://doi.org/10.1023/A:1018676120085) predates source for both vertex-transitive endpoints. Truncated Magnus expansion and residual p-finiteness of free groups are classical; [Wilkes arXiv:1810.13222](https://arxiv.org/abs/1810.13222) credits the latter.

Live repository recheck on immutable f82ed9d7e3582886423fddcd72d4bec6a6e059d9 identified existing stronger work:

- [Vertex-transitive interpolation between arbitrary finite graphs](https://github.com/blakestone-x/math/tree/f82ed9d7e3582886423fddcd72d4bec6a6e059d9/Graph-Theory/AbuRadiPerles-VertexTransitiveInterpolation-BalancedLawAndFiniteInfiniteSeparation-20261231)
- [Critical sources and finite–infinite transitive interpolation](https://github.com/blakestone-x/math/tree/f82ed9d7e3582886423fddcd72d4bec6a6e059d9/Graph-Theory/AbuRadiPerles-VertexCriticalSource-ExactOrbitSeparation-20261231)

Accordingly, this paper does not claim arbitrary-upper balanced-law criteria, infinite support pruning, simple graph finite/infinite separation or orbit classification. The initial independent rediscovery of these ideas and a smaller finite/infinite witness are archived privately as corroboration only. The current paper's prime-power quotient restriction, finite-test equivalence, upper-cone independence of prime and closed-class density were found distinct by the independent priority review. Search exact source and p-group phrases, recent 90 days and older literature, found source and classical relevant residual-finiteness mechanisms but no same scoped theorem. Priority remains provisional.
