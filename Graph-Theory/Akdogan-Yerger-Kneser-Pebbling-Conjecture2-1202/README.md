# Exact upper bound for odd-graph pebbling

**Internally audited answer to Akdogan–Yerger Conjecture 2 (arXiv:2612.37687v1, §6)**. For every integer t≥55, n=binom(2t+1,t),

π(K(2t+1,t)) ≤ 0.045 n^1.09 (log₂ n)^0.545.

Using the existing generalized tree strategy of Adauto et al. (LATIN 2024), an exact weighted binomial convolution yields π≤(9/2)^t+1 for t≥7. A simple analytic bound handles t≥600, and exact integer arithmetic proves the 545 remaining instances t=55,…,599. This is the original explicit numerical upper-bound conjecture, not a proof that all odd graphs are Class 0, not their exact pebbling number, and not the separate linear-bound problem.

- [Proof PDF](paper.pdf) and [LaTeX source](paper.tex)
- [Python exact checker](check.py) and [JavaScript BigInt checker](check-independent.js)
- [Independent mathematical audit](AUDIT-MATHEMATICAL.md) and [second internal audit](AUDIT-INDEPENDENT.md)
- [Prior work and novelty limits](PRIOR-ART.md), [bibliography-only correction](EDITORIAL-DIFF.md), [checksums](SHA256SUMS)

Reproduce via `python3 check.py`; optional independent arithmetic `node check-independent.js`. Both use integer comparisons only and require no packages. Dual internal mathematical check completed, with independent exact parity replay; not external peer review or Lean formalization. Priority provisional.
