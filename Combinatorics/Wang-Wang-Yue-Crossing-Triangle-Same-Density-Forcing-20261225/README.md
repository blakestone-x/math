# Crossing-triangle quasirandomness with prescribed edge density

**Status:** Two independent internal mathematical audits and separate exact polynomial-sign checker implementations passed. Historical priority provisional; not externally peer reviewed; the full graphon proof is not Lean certified. The critical unequal-diagonal algebra has an exact Lean verification independently reproduced from immutable public sources with the unmodified pinned wrapper.

The bare crossing-triangle question was answered negatively by Wang–Wang–Yue (arXiv:2610.28124, Proposition 1.7). Their explicit strengthened variant in §6.3 prescribing the same edge density is proved here for every p, using an at-most-four-type structural classification and exact unequal-diagonal inequalities. It applies to the corresponding finite graph quasirandomness test. No arbitrary graph-profile forcing claim.

- [Full proof](manuscript.md) · [PDF](paper.pdf)
- [First audit](independent-audit.md) · [Second audit](second-audit.md)
- Reproduce: `python sign-checker.py` (standard library) and `python independent-sympy-checker.py` (SymPy).
- [Formal component: exact unequal-diagonal row-balance algebra](formal/README.md)
- [Checksums](SHA256SUMS)
