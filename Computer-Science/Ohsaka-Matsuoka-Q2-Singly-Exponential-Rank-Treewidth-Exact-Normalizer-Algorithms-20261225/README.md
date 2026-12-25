# Ohsaka–Matsuoka Q2: singly exponential exact rank and treewidth algorithms

**Status:** two independent cold mathematical audits passed, with exact rational/modular regression tests. Not externally peer-reviewed or Lean-verified. Priority provisional.

For products of rational principal minors of m matrices, let R be their total rank and w the union support graph's treewidth. Exact evaluation and all fixed-cardinality coefficients can be computed in time 4^R poly(input size) and 9^{m(w+1)} poly(input size), respectively, with weighted variants, nonsymmetric rational entries and exact conditional sampling when the weights are nonnegative. This reduces the prior superexponential parameter factors to singly exponential and answers the constructive part of §9 Q2 asking for more practical FPT methods without enumerating bijections.

- [Paper PDF](paper.pdf) · [Exact attribution-corrected v2](manuscript.md) · [Exact audited v1](v1-audited.md)
- [Cold audit 1 — independent branching-bag and rank tests](audit-taranenko.md) · [Cold audit 2](audit-predual.md)
- [Rebuild PDF from the exact Markdown](render_pdf.py)
- [Original Ohsaka–Matsuoka Q2](https://arxiv.org/abs/2111.14148)

Classical exterior algebra and the exact replicated Grassmann normalizer representation of Najafi–Ramezanpour–Rajabpour (arXiv:2403.09874, §IV) are prior. The distinct candidate contribution is the explicit rank and tree-decomposition algorithms and bit-complexity analysis. The v2 correction credits this earlier identity; mathematical arguments are unchanged. No claim of optimal base two, benchmarked practical speed, or algorithms for fractional exponents is made.
