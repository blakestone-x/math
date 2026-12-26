# Four surrounding cops for generalized Petersen graphs

Complete candidate answer to Burgess et al., Question 1 (arXiv:1910.14200, DOI 10.1016/j.dam.2020.06.019): for every integer n>12 and k>1, 2k<n, the surrounding cop number of GP(n,k) is exactly 4. The prior upper bound is credited; the lower bound uses a finite modular-pattern reduction with exact local Hall-type and attractor checks. Caleb Jones's thesis ([Chapter 3 and Table 3.2](https://www.math.mun.ca/~dapike/publications/Theses/CalebJones_BSc.pdf)) reports finite evidence through n=20, not all parameters. The distinct containment-cop conjecture is not resolved.

- [Exact manuscript](manuscript.md) · [PDF](paper.pdf)
- [Standalone integer checker](certificate.js) · [Root replay](root-replay.txt)
- [Cold mathematical+checker audit](independent-audit.md) · [Second independent mathematical and checker audit](second-independent-audit.md) · [Independent forward attractor all 31 cases](forward-replay-audit.md)

Reproduce with `node certificate.js`. The certificate covers 2,279 representatives, 43 large patterns, 2,228 generic cases, and 31 exceptional parameter cases; proof reduces all remaining parameters. This is internally audited exact certificate, not Lean or external peer review. Priority provisional.
