# Threshold-two Hexasort is NP-complete on planar bipartite subcubic graphs

[Manuscript PDF](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](VERIFICATION.md) · [Checker](verify.py) · [Output](checker.log)

Both Empty and Fitting Hexasort are NP-complete at the smallest nontrivial clearing threshold, 2, with every stack height 1, even on connected planar bipartite graphs of maximum degree 3 and arbitrarily large fixed girth. The paired-prefix instance is exactly equivalent to a spanning tree with one even-degree vertex; the proof transfers Munaro's existing restricted spanning-tree hardness and the original authors' Empty-to-Fitting transfer.

This answers the constant-threshold decision-complexity question in [Klocker–Fink, FUN 2026 §4](https://doi.org/10.4230/LIPIcs.FUN.2026.26). It does not resolve their separate constant-color-count question. The public Reduction Research threshold-two challenge asks for a particular SAT search-recovery reduction; this manuscript supplies the decision hardness result, not that exact reduction.

Internally independently audited, exact finite diagnostic, not external peer review or absolute priority guarantee.
