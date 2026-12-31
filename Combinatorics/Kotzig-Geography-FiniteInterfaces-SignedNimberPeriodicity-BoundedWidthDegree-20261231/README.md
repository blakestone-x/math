# Finite interfaces for geography nimbers

A finite boundary signature gives the exact Sprague–Grundy value of directed vertex geography under arbitrary compatible bounded-degree gluing, including residual excursions and later returns.

Two consequences:

- For every fixed finite **signed** Kotzig move set, the full starting nimber sequence is eventually periodic. The proof is effective and supplies explicit finite bounds.
- Exact geography nimbers are fixed-parameter tractable jointly in treewidth and maximum outdegree, including undirected bounded-degree graphs. This answers the bounded-degree case of Burke–Ferland–Teng's Open Question 7 (FOCS 2021); treewidth alone remains open.
- With arbitrary degree, the same method computes truncated nimbers in FPT time jointly in treewidth and the truncation threshold, hence exact nimbers in output-sensitive FPT time parameterized by treewidth and the actual nimber.

Positive-move periodicity (Liang 2026) and bounded-treewidth winner algorithms (Bodlaender 1993) are credited antecedents.

- [Manuscript](manuscript.pdf)
- [LaTeX](manuscript.tex)
- [Independent diagnostic](check.py), [output](check.log)
