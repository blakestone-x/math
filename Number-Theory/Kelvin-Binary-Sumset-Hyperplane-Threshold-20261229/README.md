# Sharp hyperplane threshold and extremal stability for binary sumsets

**Status:** two independent internal proof audits passed. Priority provisional; no external peer review.

For m=2 floor(n/2), exact strict density threshold is T_m=1/2−binom(m,m/2)/2^(m+1), guaranteeing a linear hyperplane in A+A (sharp even for affine hyperplanes). This determines the exact constant in Sanders' codimension-one regime. Every extremizer is affinely equivalent to a radius-(m/2−1) Hamming ball times at most one free binary coordinate; small deletions within the explicit stability window preserve the full sumset. A wider missing-direction rigidity consequence is included, with Geelen's circuit and fibre structure credited.

[Proof](manuscript.md) · [PDF](manuscript.pdf) · [LaTeX](manuscript.tex)

Run `node verify.js` to repeat exact exhaustive enumeration of 65,805 small sets and explicit witnesses in dimensions 2–14. Auditors independently obtained the folded-cube bound and alternate diameter proof, verified the primary Frankl stability statement, and checked exact spectra and Hamming-ball intersections. Classical results of Sanders/Green–Ruzsa, Cvetković/Godsil, Geelen, Kleitman and Frankl are credited. No claim to solve the general higher-codimension Green question. PDF produced by ReportLab/Matplotlib; standalone LaTeX generated using Pandoc, not compiled in this environment.
