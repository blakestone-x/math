# Exact finite-mean criterion for positive speed on Galton–Watson trees

This answers Open Question 2 of Gantert, Müller, Popov and Vachkovskaia (2012), arXiv:1101.2769v2, §6. In their original no-leaves, finite supercritical offspring-mean model with conditionally independent positive finite degree-dependent conductances, infinite aggregate mean conductance implies quenched almost-sure zero speed, even if each degree-pair mean is finite. Combined with their finite-mean Theorems 4.1–4.2, this gives the exact criterion.

The proof cuts bounded-conductance edges between bounded-degree vertices so that retained clusters have integrable sizes at interfaces, then uses the infinite reversible environment measure and rerooting ergodicity to show that the asymptotic rate of interface costs is zero.

* Companion: [Open Question 1 counterexamples and acceleration](../Gantert-Muller-Popov-Vachkovskaia-Open1-Degree-Conductance-Speedup-1120/README.md).
* [Primary source](https://arxiv.org/abs/1101.2769).
* [Paper](paper.pdf), [LaTeX](paper.tex), [prior-art comparison](PRIOR-ART.md), [audit 1](AUDIT-1.md), [audit 2](AUDIT-2.md).

Two independent internal exact-source mathematical audits passed. These are not external peer review or formal Lean certification. The literature comparison is provisional. Scope excludes extinction-conditioned trees with leaves, infinite offspring mean, and general networks.

Verify with `sha256sum -c SHA256SUMS`; compile `pdflatex paper.tex` twice with standard amsmath/amsthm/geometry/hyperref.
