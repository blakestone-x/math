# Adaptive exact Laplace identification of metric Kirchhoff graph response classes

[Standalone paper (PDF)](manuscript.pdf) · [LaTeX source](manuscript.tex)

**Status:** Complete mathematical adaptive algorithm and proof under stated bounded-topology assumptions; checked by two independent cold audits and the research director. Not formally verified or externally peer-reviewed; historical priority remains provisional.

For connected finite metric Kirchhoff multigraphs of at most E reduced edges, all degree-one vertices labeled boundary, zero potentials and arbitrary positive lengths, at most E+1 adaptively chosen positive integer multiples of a fixed Laplace scale identify the full response class. Each next frequency uses only prior exact observations, preserving the true graph among all feasible semialgebraic candidate sets. The nonconstant analytic strata lose a dimension at every round; one last frequency distinguishes the finitely many remaining response classes.

This is an adaptive source-specific extension of [Kaplun's](https://arxiv.org/abs/2612.40971v1) bounded-topology problem and our [nonadaptive companion](../Kaplun-KirchhoffGraphs-FiniteLaplace-PolyhedralIsoresponse-20261229/README.md). Classical scattering, Sontag identification, semialgebraic geometry and adjacent adaptive linear-system results are credited. Effective selection requires exact ordered-real coefficient access; no bound on chosen frequency indices, no proof of optimality, no noisy or physical-time sampling claim, and no uniqueness assertion for arbitrary response classes. Developed with substantial AI assistance.

PDF SHA-256: 0d83e437ea66d74c5b3a52f400a4614b7d3dd30998b6a35dff48db64b8f70494.
