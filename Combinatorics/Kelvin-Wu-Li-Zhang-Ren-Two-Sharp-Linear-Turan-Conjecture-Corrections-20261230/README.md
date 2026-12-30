# Two sharp linear Turán conjecture corrections

**Status:** independently audited corrections of both Wu–Li–Zhang–Ren Conjectures 5.1 and 5.2, with sharp bounds and equality classifications. External review and priority remain provisional.

[Six-page proof](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](AUDIT.md)

- **Conjecture 5.1:** for all r≥4, the corrected sharp coefficient is 2/r (not 3/(3r−5)). Extremal components are incidence duals of K_{r,r} or, for r even, equal C5 blow-ups with class size r/2. The r×r grid disproves the original estimate at infinitely many admissible orders.
- **Conjecture 5.2:** the corrected sharp 3-uniform coefficient is 1 (not 3/4). Equality exactly disjoint 15-point duad–syntheme generalized quadrangle components. For the corresponding r-uniform hammer configuration, the bound is 3n/r; equality is precisely incidence duals of GQ(2,r−1) when these exist.

[Original source, arXiv:2612.46824v1, Section 5](https://arxiv.org/html/2612.46824v1). The earlier proved 3-uniform results for the distinct configurations are unaffected. Classical grid, Brandstädt's prime graph classification, and generalized quadrangle existence and uniqueness credited. No arbitrary-n exact remainder or all-r attainment for the second bound.

Reproduce: `node check_templates.js`, `python check_templates_independent.py`, `node check_doily.js`. The first two independent exact enumerations agree on 27 prime graphs and three remaining weighted templates; the last checks the K6 doily. Build with pdflatex twice.
