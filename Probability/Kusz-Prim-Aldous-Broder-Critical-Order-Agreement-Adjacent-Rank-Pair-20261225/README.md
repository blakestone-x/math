# Kúsz Prim–Aldous–Broder algorithm order agreement: sharp critical bounds

**Status:** candidate independently audited companion to the n³ threshold theorem, two fresh cold audits passed. Novelty provisional; no external review or Lean verification.

A rank-pair swap involution gives a bounded-away-from-one upper probability at any bounded β/n³, complementing the earlier positive lower bound at β≥a n³. Multi-orientation averaging also supplies a self-contained small-ratio converse, while crediting Kúsz's prior result and swap argument. Combined, this makes algorithm agreement tend to one iff β/n³→∞ and tend to zero iff β/n³→0. It does not give an exact critical scaling function.

- [Audited manuscript](manuscript.md)
- [PDF](paper.pdf)
- [Cold mathematical audit 1](audit-predual.md)
- [Cold mathematical audit 2](audit-recovery.md)
- Exact orientation-involution checks: `python check.py`.
