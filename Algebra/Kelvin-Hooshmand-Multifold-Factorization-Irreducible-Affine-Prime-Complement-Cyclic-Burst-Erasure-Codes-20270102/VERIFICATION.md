# Verification receipt (January 2, 2027)

- Original frozen proof: 7,632 bytes. Root independently reconstructed the cycle-hyperplane lemma, coding application, distinct hyperplanes, reversal/grouping; primary Hollmann–Tolhuizen v1 Theorem 2.6 re-read directly. Odd independent cold FULL PASS: same proof and dual orbit companion; exact source directly verified. This is internal mathematical review, not Lean formalization or external review.
- Supplementary exact checker implemented independently using recursive P_{k,r} of Hollmann–Tolhuizen Definition 2.5, binary row rank, parity intersection and cyclic shifts. Python execution exit 0:
```
5 2 10
11 8 88
13 10 130
19 16 304
29 26 754
37 34 1258
53 50 2650
59 56 3304
61 58 3538
TOTAL 260 12036
```
The diagnostic proves nothing for primes not checked; the abstract argument handles every prime with the stated hypothesis.

## Source and prior-art checks
Direct primary source MO 518284 (Nov. 28, edited Dec. 8, 2026); Formal Conjectures Jan. 1 commit 04c5e43 (#12560). Kabenyuk arXiv:2102.08605v6 (Oct. 23, 2026) Lemma 6.6 pp. 19–20 gives p=5 explicitly, Lemma 7.2 pp. 22–23 all order-80 groups. McCulloch arXiv:2607.20569v5 (Dec. 31, 2026) §§3–4 subgroup-chain sufficient mechanism does not cover irreducible interior patterns: odd index must come last. Hollmann–Tolhuizen arXiv:0712.2182v1, §1 and Thm 2.6, direct PDF, proves optimal cyclic burst-erasure codes all finite fields/sizes. Rolling Oct. 4–Jan. 2 searches and older exact equivalent searches yielded adjacent prior, no identical family identified. Canonical repository all indexes and old archives checked at 87255ff6410b041a3cfae292d3f9ba95fb626012; exact refreshed main cc4c817e4bb851d3ce07da497f3b4a9b09bb7e03 comparison (5 new commits, 31 changed files) no overlapping target. External priority remains provisional.

Root independently reproduced the primary Hollmann–Tolhuizen source, theorem 2.6 and cyclic burst definition, and checked the proof of the hyperplane increments and coding application. Root built the exact mathematical manuscript in two clean pdfTeX/LaTeX passes; final four-page PDF has no warnings or box errors. Root reran the exact checker, log attached, and visually checked all pages.
