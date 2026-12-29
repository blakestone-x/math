# Conflict-Free Edge Cut: no polynomial compression by vertex cover

Unless NP ⊆ coNP/poly, the unbounded-size existence problem CF-Cut parameterized by primary vertex-cover number has no polynomial compression (hence no polynomial kernel). This holds on connected bipartite primary graphs even when all conflict components have at most six vertices and maximum degree three.

This answers the literal Section 6 open question of Das–Jacob–Kumar–Majumdar arXiv:2610.06185v1. Their previous no-compression theorem is for Min-CF-Cut only. The known FPT result for CF-Cut by primary vertex cover is compatible with the lower bound.

The proof constructs a CNF-SAT instance with an explicitly supplied cover of size n+2, then uses a logarithmic OR selector and the Bodlaender–Jansen–Kratsch cross-composition theorem.

- manuscript.pdf / manuscript.tex: proof
- verify.js / verification.json: finite explicit cut enumeration
- VERIFICATION.md: audit and priority scope

No claim for matching/bipartite conflict graphs, unconditional separation, or first generic NP-hardness.

