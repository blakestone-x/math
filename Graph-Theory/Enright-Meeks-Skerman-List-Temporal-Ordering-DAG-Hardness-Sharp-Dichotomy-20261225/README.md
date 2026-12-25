# Enright–Meeks–Skerman: list-constrained temporal reachability on DAGs is NP-complete

**Status:** candidate full negative answer to the original DAG complexity question, two fresh cold mathematical audits passed plus independently reproduced exact tests. Not externally peer-reviewed or Lean-verified. Priority provisional.

In the singleton model with distinct permitted times, list-constrained min-max temporal reachability is NP-complete even for k=2, disjoint consistently directed paths of at most six arcs, list sizes at most three and each time appearing in at most three lists. With lists of size at most two, k=2 is polynomial-time decidable by 2-SAT even on arbitrary simple digraphs. Thus the two-versus-three list-size threshold is sharp in this setting.

- [Paper PDF](paper.pdf) · [Exact audited manuscript](manuscript.md) · [PDF renderer](render_pdf.py)
- [Cold audit 1](audit-predual.md) · [Cold audit 2 with independent SAT/MILP and directed-list regressions](audit-recovery4.md)
- [Standalone exact checker](check.py), run `python check.py`: director replay passed 101 exact cases
- [Original source, §4](https://arxiv.org/abs/1802.05905v4)
- [Separate positive FPT Conjecture 1 result](../Enright-Meeks-Skerman-Conjecture1-Temporal-Ordering-FPT-20261225/README.md)

The reduction uses bounded-occurrence SAT, anchor chains and clause-slot matching. Earlier scheduling results are credited; the hardness concerns specified arbitrary lists, not interval or unrestricted times.
