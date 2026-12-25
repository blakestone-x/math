# Gravier–Petiteau–Sivignon: deterministic polynomial-time arbitrary-parity acyclic orientations on subcubic graphs

**Status:** candidate complete resolution of the explicitly open cubic arbitrary-target deterministic complexity question. Two fresh deep mathematical audits passed, with independent exact regressions; not externally peer-reviewed or Lean-verified. Priority provisional (the recent dissertation was not fully inspected).

For every subcubic graph and any prescribed subset of odd-indegree vertices, decide and construct an acyclic orientation respecting that parity in deterministic polynomial time. The algorithm also works for maximum-degree-four graphs where every degree-four vertex is required to have odd indegree. It applies in particular to planar cubic graphs, without claiming the arbitrary planar case.

- [Paper PDF](paper.pdf) · [Exact audited manuscript](manuscript.md) · [PDF renderer](render_pdf.py)
- [Cold audit 1](audit-predual.md) · [Cold audit 2 and independent binary-potential checks](audit-recovery4.md)
- [Standalone exact checker](check.js) — director replay tested 29,316 graph/target instances
- [Original GPS paper](https://arxiv.org/abs/2504.20935v2)

The main step reduces the known dual-critical potential criterion to ordinary linear matroid parity over F₂ using the subcubic rank-two property. Szegedy, Király–Kisfaludi-Bak and Iwata–Kobayashi are credited; the candidate contribution is the deterministic arbitrary-target restricted-degree reduction.
