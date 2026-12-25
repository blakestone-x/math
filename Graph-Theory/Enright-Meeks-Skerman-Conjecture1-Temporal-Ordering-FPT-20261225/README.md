# Enright–Meeks–Skerman Conjecture 1: temporal ordering is FPT by treewidth and reachability cap

**Status:** candidate full affirmative resolution of the original 2021 conjecture, two fresh independent mathematical audits passed. Exact checker and independent exhaustive regression tests passed. Not externally peer-reviewed or Lean-verified. Priority provisional.

Singleton Min-Max Reachability Temporal Ordering is fixed-parameter tractable by treewidth w and maximum temporal reachability k. The result also covers directed graphs (without an indegree bound) and connected overlapping nonsingleton edge classes with bounded multiplicity. Acyclic local comparisons extend to a global time order; an MSO bounded-witness encoding in a bounded-treewidth relational representation gives the FPT algorithm and a witness. The generalized class extension is for the stated strict simple-path model, not unrestricted unrelated classes.

- [Paper PDF](paper.pdf) · [Exact audited manuscript](manuscript.md) · [PDF renderer](render_pdf.py)
- [Cold audit 1](audit-taranenko.md) · [Cold audit 2](audit-recovery4.md)
- [Standalone exact small-case checker](check.py), run `python check.py` (200 seeded exhaustive cases passed); reviewers independently checked additional cases
- [Original Conjecture 1](https://arxiv.org/abs/1802.05905v4)

Prior temporal ordering observations and Courcelle's theorem are credited. The new bounded-treewidth representation and exact acyclic comparison encoding are the candidate contributions.
