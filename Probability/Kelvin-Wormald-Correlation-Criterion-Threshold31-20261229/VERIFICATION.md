# Verification receipt — 29 December 2026

Primary question: V. Harangi and K. Márton, *An excess of cycles in the random d-process*, [arXiv:2612.10804v1](https://arxiv.org/abs/2612.10804), 7 December 2026, §6; their Lemma 5.1 supplies d ≥ 31. The final rolling-90-day search (30 September–29 December 2026) and older alternate-term search found the exact criterion question in that source, and no matching general lower-degree exclusion in the screened literature or latest canonical repository. Standard Poincaré, ground-state, Cauchy, and Riccati methods are not novel in themselves. This search cannot establish priority.

## Independent internal checks

- Cold analytic reviewer reconstructed the variance identity, weighted Poincaré implication, differentiated equation, ground-state identity, comparison barrier and directed rational Taylor enclosure. All signs, endpoints, mean-zero and density arguments passed.
- Separate independent exact reviewer reconstructed the recurrence and replayed **all 12,000 steps across 29 degrees**, including exact rational parameter inequalities, sign tests, switch locations and infinite-tail initiation. Independent rational-arithmetic implementation checked 4,500 coefficient enclosures across 300 fixtures. No mismatch.
- Final standalone verifier executed locally using Node.js v24.24.0: `node --check verify.js` and `node verify.js`, exit 0. The exact stdout is retained. The closest case d=30 uses lambda = 13463/2500, with 13463² − 29·2500² = 2369 > 0; 1,200 steps and switch at 33.5.
- LaTeX compiled twice with pdfLaTeX; all eight pages rendered and inspected; no overfull or warning messages in the final log.

All mathematical conclusions are scoped to the correlation inequality, and are not a proof of lower-degree graph contiguity. This is an audited analytic proof with a reproducible exact arithmetic certificate, not a fully formalized Lean theorem or external peer review.
