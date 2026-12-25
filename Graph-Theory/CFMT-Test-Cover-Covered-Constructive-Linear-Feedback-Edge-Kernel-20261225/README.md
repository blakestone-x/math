# Constructive linear incidence-feedback-edge kernels for Test Cover and its covered variant

**Status:** candidate structural theorem; two fresh independent mathematical audits passed. The implementation is an exact regression checker, not an implemented full catalogue-saturation algorithm. No external peer review, Lean formalization or claim of first generic protrusion replacement.

The proof derives an O(r+1)-size equivalent ordinary set system for incidence graph feedback edge number r in two modes: Test Cover, in which one empty row is allowed, and covered Test Cover, which forbids empty rows. It handles disconnected forests and zero-boundary pieces exactly and preserves safe deduplication. The CFMT result for LDS and the generic Garnero–Paul–Sau–Thilikos framework are credited. No explicit numbered Test Cover feedback-edge conjecture is claimed. Subsequent direct WRS title/fulltext searches found no exact matching result (priority remains provisional).

- [Audited manuscript](manuscript.md)
- [PDF](paper.pdf)
- [Cold audit 1](audit-predual.md)
- [Cold audit 2](audit-recovery.md)
- Reproduce the finite regression with `python check.py`.
