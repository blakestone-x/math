# Long discrepancy of modified characters: correction and exact growth formula

The published long-sum Theorem 1.8 and real-sign Corollaries 1.7 / 6.2 in Klurman–Mangerel–Teräväinen, [Mathematische Annalen 389 (2024), 2959–3008](https://link.springer.com/article/10.1007/s00208-023-02700-z), need two corrections.

1. Over F₃[t], take the nontrivial constant-residue character modulo t and set its modified value at t to +1. Every degree sum equals 1, so cumulative sums are N+1 although the polynomial in Theorem 1.8 has one simple root. The omitted pole comes from odd character parity.
2. Negative modified values at conductor primes of pairwise distinct 2-adic degree valuations may have bounded long discrepancy with arbitrarily many conductor primes.

The repaired theorem gives an exact pole-multiplicity criterion and bounded-gap sharp power growth, extending to all finite perturbations of a degree-twisted primitive Dirichlet character. It also identifies the lack of conductor-only uniformity for arbitrarily close modified phases.

[Manuscript PDF](manuscript.pdf) · [TeX](manuscript.tex) · [Exact checker](check.py) · [Output](check.log) · [Verification](VERIFICATION.md)

This is a correction to long discrepancy only. It does not address the source's short-interval or lexicographic theorems.
