# Thick patterns characterize bounded mixed page number without a degree restriction

**Status:** exact manuscript passed two independent internal mathematical and source audits. Novelty remains provisional; no external peer review or Lean certification.

This answers Haun–Merker–Pupyrev's qualitative Open Problem 3 (STACS 2025; arXiv:2412.12786v2) for arbitrary ordered simple graphs. Excluding the two k-thick patterns bounds mixed page number by O(k^8 log k), independent of maximum degree, via an O(k^5) separated bipartite bound based on classical separated 2-interval transversals and a reconstruction of the source's credited stack-quotient hierarchy. Tardos's transversal theorem, Erdős–Szekeres, rank coloring, and original interval hierarchy are antecedents explicitly credited. The prescribed-order qualitative characterization is settled within the stated scope, not a fixed-page exact obstruction set or optimization over vertex orders.

[PDF](paper.pdf) | [audited LaTeX](paper.tex) | [prior-art scope](PRIOR-ART.md) | [audit 1](AUDIT-1.md) | [audit 2](AUDIT-2.md) | [supplementary replay](REPLAY.md) | [checksums](SHA256SUMS)

Build with `pdflatex -jobname=paper -interaction=nonstopmode -halt-on-error build-wrapper.tex` twice in an initialized TeX environment. The wrapper is layout-only, with the exact audited source unchanged.
