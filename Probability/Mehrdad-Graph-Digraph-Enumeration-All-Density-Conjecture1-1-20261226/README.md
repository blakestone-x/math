# Mehrdad all-density graph/digraph enumeration: exact Conjecture 1.1 bound

**Status:** internally independently audited mathematical proof (two cold audits), exact current source and direct prior gate completed; priority provisional, 2026 companion preprints not located. No external peer review.

For a graphical nonnegative degree sequence, with G counting labelled simple graphs and D counting loopless labelled digraphs with both in/out degree equal to that sequence, and M half the degree sum,

G ≥ √D · [(1+2M/n)(1+4M/n)]^(−n) ≥ √D · exp(−4n log(2+M/n)).

This is the complete stated all-density inequality in arXiv:2611.02191v1 Conjecture 1.1, with constant 4 (not claimed optimal). A classical BEST last-exit count and final-component-local inverse count remove both logarithmic losses while crediting the source's trail bridge and odd-component switch. The source's conditional normalized cut convergence now follows in its stated strictly graphical regime for every diverging mean degree. Historical 2013/14 entropy and weighted-tree conjectures follow using source Proposition 2.15, explicitly credited as consequences, not separately novel resolutions; historical priority unresolved.

[Proof](manuscript.md) · [PDF](paper.pdf) · [Historical source attribution and consequences](historical-attribution.md) · [Independent audits](geometry-audit.md) and [prior/mathematical audit](prior-audit.md) · [Finite Lean inverse-counting component](formal-inverse-counting/README.md) · [Checksums](SHA256SUMS)
