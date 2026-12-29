# Complete graph truncations: recovery of every neighbor-degree profile and one-repeat cycle shapes

**Status:** two complete scoped theorems answering named source residual questions; two independent hard audits of each. No external peer review/full Lean formalization; novelty provisional.

[PDF](manuscript.pdf) · [Source](manuscript.tex) · [Audit](AUDIT.md)

Meng–Bian–Lin arXiv:2612.41696v1 §8 asks for degree-four neighbor profiles and cycle labels with one repeated degree. A determinant specialization recovers the multiset of all neighbor-degree profiles for every degree, not only degree four; unique factorization of normalized affine factors and known vertex counts recover full profiles. For cycles with exactly one repeated degree, cyclic positions at distance one or two are recoverable for all numerical choices. Separated positions have counterexamples for each positional shape by profile-preserving switches (not every numerical separated assignment asserted). Source determinant Eq25, distinct-label cycle result and switch Lem6.3 are essential prior. No all small subgraph census claim.

Five pages visually checked. SHA-256 source 131b3564c5029b0907f97a8d8bc345e5480f4a6056f59bc7173b5fafd011a601; PDF65231a16aabb7f7d51961a13148b6e9134f6af04001cdd3dc9e9edb6bbb2225d.

**Formal verification:** [actual bounded-vector profile polynomial injectivity and determinant limit in Lean](Lean/DegreeProfiles/README.md), 19 declarations; truncation reduction/cycle theorem prose.
