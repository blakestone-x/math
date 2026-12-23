# NP-hardness of single-machine scheduling for every fixed rational concave-power completion cost

**Result:** for every fixed rational exponent 0 < β < 1, computing an optimal permutation for the objective Σ w_j C_j^β is NP-hard under polynomial-time recovery reductions; threshold decision is NP-hard under a deterministic many-one reduction. All jobs have positive integer processing times and weights, are initially available, and have no precedence constraints. Rational calibration weights are scaled to positive integer weights.

The reduction from Subset Sum forces a prefix job, then encodes the subset before a separator. A matched quadrature correction makes the ordinary-job ordering error smaller than the cost separation for an incorrect integer subset sum. Exact rational arithmetic and root-interval bisection give polynomial binary input and threshold encodings. The reduction uses binary magnitudes (strong NP-hardness is not asserted); no NP-membership or NP-completeness claim for the real-valued threshold language, no result for irrational β or convex β > 1.

This addresses the rational concave half of the complexity question posed in Bansal–Dürr–Thang–Vásquez (2017), §2, and ORdős Problem 136. It complements [the separate resolution of their Local–Global Conjecture 1](https://github.com/blakestone-x/math/blob/b41df0fe8e48f6104ff68f3f78f6f78243a1959b/Optimization/Bansal-Durr-Thang-Vasquez-Local-Global-Conjecture-Concave-Power-1408/README.md), which gives ordering structure, not complexity.

- [Paper (PDF)](paper.pdf)
- [LaTeX source](paper.tex)
- [Independent mathematical audit](audit-math.md)
- [Independent complementary audit](audit-applied.md)
- [Prior art and scope](PRIOR-ART.md)
- [Exact interval replay checker](check.py) and [recorded result](replay.txt)
- [SHA-256 checksums](SHA256SUMS)

Two independent internal mathematical cold audits passed on the exact final manuscript. Supplementary exact replay uses arbitrary precision integers and rationals, no floating point roots: all 31,104 full permutations checked across 108 instances, 67 positive and 41 negative, over nine fixed rational exponents. This is a finite backstop, not a replacement for the general proof. No peer-review acceptance or formal Lean certification is asserted; novelty search remains provisional.
