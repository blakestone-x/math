# The atomless second-order tiling law at prime-power cardinalities

AI-assisted independent research manuscript. See [manuscript](manuscript.tex), [PDF](manuscript.pdf), and [verification](VERIFICATION.md).

## Exact result

For every fixed prime power (m=p^\alpha\ge5), the rescaled second-order probability error in the integer-tiling problem of Xu–Hu–Wang–Wang–Zhu is represented by a uniformly convergent positive-coefficient series on the common Haar (p)-adic endpoint:
[
Z(x)=\kappa\delta-H\sum_{k\ge1}b_k u_k(x)(1-u_k(x)),
\qquad b_k=p^{2k}(A_k-pA_{k+1})\ge0 .
]
The rational generating function for (A_k) is the first differing selected-digit distribution under independent geometric gaps. (b_k\) is eventually strictly positive and has geometric asymptotic with ratio (p^{2-(m-m/p)}). The limiting law is atomless and singular continuous, with perfect compact support of Hausdorff dimension at most (1/(m-m/p-2)\le1/2\). Exact nested intervals give a computable description of the entire support. The maximum is (\kappa\delta\) at (x=0) for all primes; if (p) is odd the minimum is rational and attained at (x=-1/2\). Binary **minimum** not evaluated in closed form. Dimension equality not asserted; no multivariate/multi-prime atomlessness claim or claim for (m=3,4\).

The proof retains dependencies of all nested digit prefixes: taking two independent selected labels only for the pair expectation, not assuming independent summands. The new coefficient positivity and tail bounds yield conditional interval exclusion for atomlessness, in one step for odd primes and two steps for binary.

## Source and prior attribution

- X. Xu, W. Hu, C. Wang, E. Wang, F. Zhu, [Exact Tiling Probabilities for Arbitrary Cardinalities](https://arxiv.org/abs/2612.30438), arXiv:2612.30438v1 (Dec 18 2026), [full text](https://arxiv.org/html/2612.30438v1): §8.2 Eq55 and Thm8.3 give the continuous limiting law, exact range and positive variance already; §12 line991 asks atomlessness and support, including one-prime nested-prefix issue.
- Same authors, [Exact Tiling Probabilities for Prime-Power and Two-Prime-Power Cardinalities](https://arxiv.org/abs/2612.28014), v1, [full text](https://arxiv.org/html/2612.28014v1): Thm1.1 and §3.1 Eq7 canonical prime-power count/total mass prior; Thm5.3 exact values at (x=0,1) and two subsequences prior, not global extrema. Thm1.5 treats critical (m=3,4) logarithmic normalization, excluded.
- Classical Newman prime-power tiling theorem, (p)-homogeneous trees (source cited structural theorem and earlier Hu–Wang–Wang–Zhu arXiv2611.22849 counts), and canonical mass normalization prior. No reliance on or certification of contested broader necessity of Coven–Meyerowitz (T2) for multiple distinct primes. No claim to have proved source transform anew.
- New exact scope: the positive separation digit series, atomlessness and singular support, quantitative upper Hausdorff dimension, constructive exact support cover, global maximum and odd-prime minimum.

## Verification and priority

Three internal analytic reviews independently checked the proof; exact diagnostic computations are described in [VERIFICATION.md](VERIFICATION.md). No external peer review or formal kernel verification is claimed. The priority search was last refreshed December 30, 2026 and was bounded, not a certification of priority. The source and companion remain at the cited versions.
