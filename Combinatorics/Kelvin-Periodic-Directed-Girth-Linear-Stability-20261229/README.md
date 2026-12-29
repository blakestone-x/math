# Weighted directed girth in cyclic layers: rigidity and linear stability at twice the period

**Status:** complete weighted rigidity and optimal-order stability theorem for the stated periodic class, independently internally audited. General Caccetta–Häggkvist remains open.

[Standalone manuscript (PDF)](manuscript.pdf) · [LaTeX proof](manuscript.tex) · [Verification and primary sources](VERIFICATION.md)

A cyclically m-layered directed graph has arcs only from each layer to its successor. Assign positive vertex masses and assume every out-neighborhood has mass at least one. The recent weighted bipartite theorem of [Ai–Gutin–Hao–Liu, arXiv:2612.37087v1](https://arxiv.org/html/2612.37087v1) implies by projection that any pair of layers has total mass ≥2g/m, where g is directed girth, and total mass ≥g. This projection is a direct consequence of the source, not a new proof of the bipartite theorem.

For m≥3, if g≥2m and total mass W=2m, the graph must be a complete directed 2m-cycle blowup with each block of mass one. When W=2m+δ, sufficiently small δ≥0, there is a two-block-per-layer partition whose template has weighted arc edit distance O_m(δ) and block masses 1+O_m(δ); linear order is sharp. The paper gives explicit constants and an exact perturbation example. For every higher multiple r, equality W=rm and girth≥rm force an rm-cycle blowup if one layer contains at most r vertices (in particular if all vertices there have mass≥1). No general r≥3 equality classification or period-one claim is made. Compile twice with standard pdflatex and AMS/microtype.
