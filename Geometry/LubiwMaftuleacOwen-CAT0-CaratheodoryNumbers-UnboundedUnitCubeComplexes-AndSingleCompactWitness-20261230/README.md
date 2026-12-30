# Unbounded Carathéodory numbers in compact CAT(0) spaces and unit cube complexes

[Paper (PDF)](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Verification](VERIFICATION.md)

For every integer n≥2, a compact CAT(0) complex made entirely of unit squares has n distinct marked points and a point in their geodesic hull that requires every one of those generators. It is separated from the closed hull of every proper subset by at least 1/[√2(1+(n−1)√2)]. This strengthens the earlier four-point example of Lubiw–Maftuleac–Owen, arXiv:1603.00847v6, Figure 6.

A binary-tree construction also gives exact generation depth and examples in curvature bounded above by −1. A shrinking wedge yields one fixed compact two-dimensional CAT(0), or CAT(-1), space with unbounded Carathéodory number. The CAT(0) result extends to every higher dimension by products.

Together with the [sharp CAT(0) Radon and prime-power Tverberg threshold](https://github.com/blakestone-x/math/tree/396ca445b78dffd211906b42d0bbead23c73f75a), this exhibits finite universal Radon number but arbitrarily large necessary hull-generator support even in compact two-dimensional spaces. The smooth Cartan–Hadamard manifold problem is distinct and not claimed settled.

Adjacent recent prior: Zixuan He's [Finite attainment and linear skeleton termination in two-dimensional CAT(0) complexes](https://worldresearchstate.com/research/papers/WRS-P008999/v/1/paper.pdf) (Dec. 13, 2026) proves finite hull attainment and iteration bounds depending on input and cell count. It does not give a dimension-only bound on the number of distinct essential generators.

[Lean: compact comb, actual metric and essential marks (100 declarations)](Lean/Comb/README.md). The quantitative proper-subset hull obstruction and unit-square charts are formalized; CAT(0) curvature/dimension gluing and the single infinite compact wedge remain in the manuscript.
