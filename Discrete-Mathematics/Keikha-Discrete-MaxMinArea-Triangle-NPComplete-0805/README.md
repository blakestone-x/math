# Discrete MaxMinArea for triangles is strongly NP-complete

**Status:** independently internally audited proof resolving the discrete triangle case of the 2021 Keikha–Löffler–Mohades conjecture. Priority provisional; not formal verification or external peer review.

Choose exactly one planar point from each specified finite set, then maximize the smallest area among all triples of selected points. We prove that deciding whether the maximum is positive is strongly NP-complete, even when each set has exactly two alternatives, all locations are distinct integer lattice points, and their coordinates have polynomially bounded magnitude. Equivalently the decision threshold can be fixed at 1/2. It is NP-hard to obtain any finite multiplicative approximation guarantee unless P=NP, because the reduction yields a zero-versus-positive objective gap.

The deterministic geometric reduction from 3-SAT constructs variable, occurrence, and consistency-helper colors so exactly the intended forbidden triples are collinear. It resolves the discrete triangle case, not arbitrary k>3 polygons.

[Paper PDF](paper.pdf) · [TeX](paper.tex) · [Cold audit](AUDIT.md) · [Prior work](PRIOR-ART.md) · [Checksums](SHA256SUMS)

Reproduction: run pdflatex paper.tex twice with standard TeX Live.
