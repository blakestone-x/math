# Chen Conjecture 4.2: exact prime-power thresholds for generalized Frobenius partitions modulo seven

**Status:** complete proof of stated conjecture and residue-class extension; independently audited twice, exact finite executable Sturm certificates. Priority provisional, no external peer review. AI-assisted.

[Chen arXiv:2612.44033v1 §4 Conjecture 4.2](https://arxiv.org/abs/2612.44033) asks whether, with k=2+7^{2m}, all canonical generalized Frobenius partition congruences modulo seven hold at prime-power exponent a exactly when a≥2m+1. We prove the equivalence for every positive integer m and all prescribed charges simultaneously, and extend to every positive k≡2+7^{2m} mod 7^{2m+1}. Two finite Sturm certificates establish modular Hecke and support identities; an all-m Frobenius transfer and weighted charge argument prove the exact threshold and lower failure. Exact certificate finite checks only up to proved Sturm bounds, not an unbounded extrapolation.

Source generating functions, charged projection and modular transfer, related generalized Frobenius partition results and classical Jacobi/eta quotient/Hecke/Sturm/Serre derivative theory credited. No claim that all individual β thresholds are the same, no other numbered conjectures or full Lean formalization.

[Five-page paper](manuscript.pdf) · [TeX](manuscript.tex) · [proof](proof.md) · [audit](audit.md) · [executable certificate](verify.py) · [receipt](verification.txt).

**Lean-checked finite structural/seed core:** [source and pinned replay](lean/README.md) (25 declarations, 50 standard-or-fewer reports). The modular-form and entire infinite-series argument remain prose-audited.
