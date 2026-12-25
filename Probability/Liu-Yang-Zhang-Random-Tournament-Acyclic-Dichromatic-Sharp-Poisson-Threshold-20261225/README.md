# Sharp acyclic dicolouring threshold in random tournaments

**Status:** two fresh independent cold mathematical audits passed, including exact finite overlap regressions. Not externally peer-reviewed or Lean-verified. Priority provisional.

For the uniform random tournament, maximum acyclic dicolouring deficit has the sharp logarithmic and log-log terms, deterministic concentration on two consecutive integers at the stated center, and an exact Poisson threshold survival law in terms of the acyclic matching mean. The earlier Liu–Yang–Zhang one-sided random bound and profile-count correction are credited. This determines the true typical-random scale, not the worst-case tournament extremal Problem 25.

- [Paper PDF](paper.pdf) · [Exact audited manuscript](manuscript.md) · [PDF renderer](render_pdf.py)
- [Cold audit 1](audit-predual.md) · [Cold audit 2, exact finite overlap regressions](audit-recovery4.md)
- [Earlier random-tournament result](https://arxiv.org/abs/2609.22931)

The proof controls overlapping matching events using block likelihood L² bounds and near-identical matching penalties; it transfers the matching count to the coloring deficit and applies Chen–Stein in the bounded-mean window. Direct additional Poisson-prior search found no matching work, provisionally.
