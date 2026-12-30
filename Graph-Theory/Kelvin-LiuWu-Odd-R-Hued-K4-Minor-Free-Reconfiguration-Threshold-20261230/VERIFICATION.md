# Verification

Two independent nonauthor reviews reconstructed the entire family, width-two decomposition, degree counts and exact equivalence of r-hued/square colorings; independently verified the two closed-square-neighborhood identities, all hub–hub square edges, and full-palette freezing for hubs as well as internal vertices. Both confirmed source Theorem 1.5 supplies the matching upper and Question 1 is resolved negatively in every odd r≥5.

- `check.py`: author computes every literal square neighborhood by graph neighbor unions for ν=2..100, checks Δ=r, all square edges proper, all closed squares full-palette, vertex count. 99 instances, 30,888 vertices, 3,121,767 undirected square edges, PASS.
- `check-independent.js`: independent reconstruction and square-neighborhood union for ν=2..100, also checks exact hub/bundle square degree formulas and edge totals. Same 99 instances, 30,888 vertices and 3,121,767 square edges; checks overlap author fixtures, not added. PASS.
- `check-bfs.js`: second independent implementation uses breadth-first graph distances to depth two; ν=2..12, 11 instances, 528 vertices, 7,095 square edges and 528 closed-square palette checks. PASS.

Finite checks corroborate the proof; no mathematical conclusion rests on a finite scan.

Prior scope: direct primary arXiv:2612.46373v1, Theorem 1.5 and Section 5 Question 1. Lemma 4.2 and Proposition 2.3 yield the upper bound, while the source's sharp witness-degeneracy example only shows that a uniform witness degeneracy bound cannot improve. Classical frozen ordinary-coloring obstruction and static square chromatic thresholds (including Lih–Wang–Zhu and Song et al., source citations) are prior. Targeted rolling 90-day and older queries identified no exact matching frozen square family or odd threshold solution. Exact source-ID query at canonical main 26180c056c7a5427a04a3af859499a91e6989b20 returned zero immediately before packet freeze. Priority provisional, no external peer review or formalization claim.

LaTeX compiled twice, two pages, no warnings or overfull boxes, visually inspected.
Final integrating reviewer compiled TeX twice and inspected every rendered page. Root reran all three included exact checkers: 99 fixtures each for primary and independent (same 30,888 vertices and 3,121,767 square edges, not added), plus 11 BFS fixtures, 528 vertices and 7,095 edge checks. No proof-assistant or external referee acceptance is asserted.
