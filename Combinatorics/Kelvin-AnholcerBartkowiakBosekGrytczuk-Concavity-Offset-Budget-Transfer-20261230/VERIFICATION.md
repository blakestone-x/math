# Verification

**Two independent nonauthor analytical reviews: PASS**, December 30, 2026.

Both reviewers independently checked the cap representation, flat-score count condition in both directions, worst retained target set under score ties, constant-shift defect identity, additional retained-rank bounds, short cap plateau deficiency, all zero-budget and empty cases, and the same-family minimization. The varying-offset and all-fixed-offset square-root consequences were checked against the primary latest versions. One reviewer separately inspected the exact C++ rank-sequence dynamic program. Neither independently executed the author diagnostic before the analytical review; numerical tests are not needed by the proof.

Primary sources: [arXiv:2612.45489v1](https://arxiv.org/html/2612.45489v1) Theorem 4.2 cap decomposition, Lemma 4.1 pair ranking reduction, Theorem 6.4 upper construction, and Section 9. [arXiv:2612.02800v3](https://arxiv.org/html/2612.02800v3) Theorem 3.5 positive-Borda lower bound. The earlier ratio-bounded length-spectrum theorem addresses a separate scoring class. Fixed-Borda results are not claimed as new. The open convergence/value and singleton questions remain outside scope.

Diagnostic: `g++ -O3 -std=c++17 checker.cpp -o checker && ./checker`. Exact author execution of every word of length 0 through 10 over two compared agents and one outsider symbol, with both arc directions and 12 offset values (integer quarter scoring). Results: 88,573 words; 2,486,814 cap rank DPs; 6,908,694 ordered offset comparison checks; all PASS. Maximum observed budget gap on this finite grid is 3, not a sharpness claim. Checker SHA-256 ac6be8bf323437a8c61ee41d1c63c5bbc56880e7f9f1c3903b5bb09b67a97382.

pdfLaTeX compiled twice successfully, 3 pages, no unresolved references or overfull-box warnings. Root rebuilt PDF SHA-256 a8773a7c1317fccfc32bcdeb5aef36d5e1021652825f7f203630f622af51d219.

Internal analytical review is not external peer review. Priority remains provisional. No Lean proof is claimed.

Root independently compiled and executed the C++ checker, reproducing all 88,573 words, 2,486,814 cap DPs and 6,908,694 exact transfer checks. Actual output retained in checker.log, source SHA-256 ac6be8bf323437a8c61ee41d1c63c5bbc56880e7f9f1c3903b5bb09b67a97382. Root rebuilt three-page PDF visually inspected.
