# Unbounded domination–packing ratios for rectangle and box intersection graphs

**Negative answers to both geometric graph-class questions posed by Bonamy–Csikós–Gujgiczer–Yuditsky (2025), and repeated by Dúcz–Gujgiczer (2026).**

We construct connected graphs represented by positive-area axis-parallel rectangles in the plane for which the ratio of the minimum dominating-set size to the maximum disjoint-closed-neighborhood packing size tends to infinity. The same holds for positive-volume axis-parallel boxes in three dimensions. For both classes the examples achieve ratios at least `2^{Ω(sqrt(log N))}` in terms of graph order `N`.

The key link is a coordinate-block transfer from rectangle Delaunay graphs with small independence number to rectangle intersection graphs with very large domination–packing ratio. Thin vertical strips control the packing among edge rectangles without dominating any original point square. A single extra-coordinate cap gives the simpler three-dimensional transfer.

- [Four-page paper](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Construction diagram](construction.pdf)
- [Integer-coordinate diagnostic](check.py) · [Source and verification notes](VERIFICATION.md) · [BibTeX references](references.bib)

Primary sources: [2025 open questions, Section 9](https://arxiv.org/html/2503.05562v1#S9) and [2026 reaffirmation, Section 6](https://arxiv.org/html/2602.18402v2#S6). The quantitative rate uses [Tomon's 2026 Delaunay independence theorem](https://arxiv.org/html/2609.01439v1), with the original Chen–Pach–Szegedy–Tardos theorem also credited.
