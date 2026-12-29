# A single integer program requiring a doubly exponential periodic-convexity modulus

**Status:** Complete proof of the stated lower bound, including two independent internal mathematical audits; not externally peer-reviewed or fully Lean-formalized. Novelty provisional.

[Manuscript PDF](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Internal audit](AUDIT.md)

This answers a second explicit source question in Ligthart arXiv:2606.30330v2, Appendix A following Proposition 23: is a doubly exponential period in row count necessary even for one specific integer program? A single fixed family of matrices with 3n rows and 4n variables, coefficients bounded by 2 and zero objective, contains all binary selectors through the right-hand side. Every valid period must be divisible by each 1≤d≤2^n−1, so M≥lcm(1,…,2^n−1)=2^{2^{Ω(m)}} with m=3n. The bounded-variable version gives the same lower bound with its finite box fixed beforehand. The construction also transfers to inequality form. This is not a universal matching exponent claim.

The source's prior lower bounds for common periods over matrix classes and its distinct treedepth construction are credited. Direct primary and WRS, recent 90-day/24-month/historical equivalent-term and repository checks found no equivalent single-matrix lower bound as of December 29, 2026. No absolute priority claim.

Compile twice with pdfLaTeX. Source SHA-256 acff08c2f717083b17205d71246544ad62ffe08a9530977e560159b9f078c2a8; PDF SHA-256 48e661debe52f6610a1bbbf096ebda2f8f8cf33509385172c67c886c1ba7eb93. Three pages visually inspected.

## Formal verification (scoped)

[Lean proof and reproduction](Lean/SelectorPeriod/README.md). Literal fixed selector matrix, middle feasibility iff divisibility, all-d LCM period lower and fixed bounded box. 25 declarations; asymptotic LCM estimate and source value-function implication remain prose.
