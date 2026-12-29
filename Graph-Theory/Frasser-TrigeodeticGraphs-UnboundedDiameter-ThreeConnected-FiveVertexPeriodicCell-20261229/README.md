# Frasser Question 3: three-connected trigeodetic graphs of unbounded diameter

Affirmative answer to Frasser arXiv:2612.35535v1 final Q(3) as stated: explicit simple graphs on 5n vertices for every n≥13, min degree and vertex connectivity exactly three, at most three shortest paths between any pair and exactly three for a witness pair, diameter ≥floor(n/2). The two directional potentials and rail uniqueness handle the infinite periodic lift; an exact 85-vertex local BFS certificate covers all short displacements. Examples are nonregular, and the question itself does not require regularity. Independent cold proofs and separate walk-DP/BFS replays. Direct rolling90d WRS and exact source gate no equivalent found, provisional.

[Standalone PDF](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Local exact checker](checker.py) · [Output](checker-output.txt)

PDF SHA-256: `c61c441dab24ff89a72a2d352c3119d53da0c7a018804d1f77d8a78261e90e52`.

Substantial AI assistance disclosed; no external peer review.


[Companion regular cubic trigeodetic and nonregular bigeodetic families](../Frasser-ThreeConnected-RegularCubic-Trigeodetic-and-BigeodeticGraphFamilies-20261229/README.md): stronger constructions in separate cases, both unbounded diameter.


**Lean-verified exact finite-window geodesic certificate.** [Formal proof](lean/README.md) on the literal 85-vertex graph checks all 225 local pairs, exact nine displacement max distance/count table and strict distance5 multiplicity3 witness. 24 declarations/48 reports in clean pinned author/director builds. Infinite lift, periodic quotient and connectivity arguments remain prose.
