# Exponential truncation numbers for directed multiflows on bidirected 2-trees

Affirmatively answers the qualitative open question in [Debgupta–Skutella–Warode, arXiv:2611.12330v1 Appendix F, p31](https://arxiv.org/abs/2611.12330): the truncation number can grow exponentially in topology size. For every r≥2, a bidirected planar 2-tree with 3r+2 vertices, 12r+2 supply arcs, and 8r demand arcs admits strictly positive integral capacities and equal demands for which the first violated integer length inequality requires maximum coordinate exactly 2^(r−1). The topology-wide J is therefore at least 2^(r−1). Underlying supply maximum degree ≤8, combined treewidth ≤4. No fixed-commodity, acyclic, or exact J claim. Onaga–Kakusho conditions and Avis's overlapping metric mechanism explicitly credited.

[Standalone paper](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Checker](check.py) · [Verification](VERIFICATION.md)

AI-assisted independent research; internal hard audits passed, external review and historical priority remain provisional.


[Actual Lean directed truncation algebraic core](lean/README.md): 22 declarations, independent module/importer44 reports; global shortest-path gluing and J inference remain prose.


[Exact primitive-ray chamber characterization and sharp middle two/three phase](ExactChamberRaysAndLayerWidth/README.md): general exact J, binary sufficiency with two middle vertices, exponential bound on 3-layer DAG from Wang–Wein integer preserver prior.
