# Locating-dominating set: exact complexity by distance to cluster

**Status:** candidate full answer to the explicit CFMT Section 6 running-time question, two independent cold mathematical audits passed. The lower bound is conditional on ETH; novelty provisional, no external peer review or Lean formalization.

Parameter k is the minimum deletion distance to a cluster graph. A deterministic algorithm takes 2^(2^O(k)) polynomial time, and 2^(2^o(k)) polynomial time is excluded under ETH, even for supplied minimum independent modulator and residual cliques of size at most three. Reduction from 3-dimensional matching and exact dynamic program, with independent exhaustive finite checks. Earlier double-exponential kernel-size and related bounds are credited; not a practical algorithm claim.

- [Audited manuscript](manuscript.md)
- [PDF](paper.pdf)
- [Cold audit 1](audit-predual.md)
- [Cold audit 2](audit-recovery.md)
- Exact regressions: `python check.py`.
