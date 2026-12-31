# The 1994 strong-equistability substitution conjecture is false

Mahadev, Peled and Sun conjectured in 1994 that strongly equistable graphs are closed under substitution. Here an infinite family disproves this, even for substituting K2 at a single vertex: the result is not even equistable.

The explicit counterexample starts with **44 vertices**, adds one adjacent true twin, and produces a 45-vertex graph with a seven-vertex nonstable set whose weight is forced to be one in every normal weighting.

The same seed also has nonequistable uniform clique blowups G[K_t] for every t≥2.

The mechanism is exact: a triangle-free attachment graph is strongly equistarable by a binary incidence-rowspace criterion; complementing its line graph transfers that property to the seed. After twin substitution, subtracting two groups of star equations produces the forbidden invariant.

- [Manuscript (PDF)](manuscript.pdf)
- [LaTeX source](manuscript.tex)
- [Exact rational certificate and independent exhaustive diagnostic](check.py)
- [Source and validation notes](VERIFICATION.md)
- [Bibliography](references.bib)

Source: [Mahadev–Peled–Sun (1994)](https://doi.org/10.1002/jgt.3190180307); their conjecture is explicitly restated in [Milanič–Trotignon, §6](https://arxiv.org/pdf/1407.1670#page=14). Their earlier equistarability framework and circulant example are credited. No minimum-order claim.
