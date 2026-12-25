# Complete exact and approximate greedy uniformity on tree and corona families

**Internally audited classification, priority provisional.** Every tree admits exact exponential-clock uniformity over maximal independent sets iff its diameter is at most three. For the pendant corona of any finite core, exact uniformity iff core is a disjoint union of cliques; approximate uniformity iff core is chordal. A nonchordal core has an explicit positive total-variation gap. Covers arbitrary positive rates, not equal-rate only; no general classification of every graph.

- [Manuscript](manuscript.md) ([PDF](paper.pdf))
- [Audited v2](v2-audited.md), [director audit](audit-director.md), [worker audit](audit-worker.md)
- [Exact rational checker](check.py), run `python check.py`. 1,735 tree cases and 1,024 corona cores pass.
- [SHA256SUMS](SHA256SUMS)

[Fairfax-Ball's 2026 source §6](https://arxiv.org/abs/2611.26675) and author repo special cases credited; Zixuan He's six-vertex enumeration is prior. The v3 change credits exact prior only, with checker path normalized to repo-relative in both public copies. Original audited proof math unchanged. No formal Lean or human peer review.
