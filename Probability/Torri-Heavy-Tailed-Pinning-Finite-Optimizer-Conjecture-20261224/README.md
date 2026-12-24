# Finite optimizers for Torri's heavy-tailed pinning variational problem

**Status:** candidate research, two independent internal mathematical audits passed. Not peer-reviewed or Lean-formalized; research priority provisional.

Candidate complete affirmative answer to Torri 2016 §7: almost surely every optimizer at every finite inverse temperature selects finitely many points, all disorder/entropy exponents in (0,1). Stronger common finite atom pool for bounded temperature and all disorder subcollections; exact finite-prefix stabilization and finite breakpoints, no algorithmic certificate of cutoff. Source original continuum model/uniqueness credited.

- [Manuscript PDF](paper.pdf)
- [Exact audited source](paper.tex)
- [Audit 1](AUDIT-1.md)
- [Audit 2](AUDIT-2.md)
- [Exact UTF-8 hash clarification](HASH-CLARIFICATION.md). The initial hash calculation mis-encoded a single accented letter; actual SHA256 is 05ffcb025a61899a53b305b09d3921df18bb14400525e1db8bdeae94437c2771, source unchanged.

Reproduction: compile paper-layout.tex twice with pdfLaTeX; it differs from paper.tex only in layout. Verify file identities using SHA256SUMS.

- [Supplementary direct registry search](PRIOR-GATE.md), provisional priority.
