# Exact first-return law for one-dimensional linearly edge-reinforced random walk

**Status:** complete mathematical proof, independently audited internally; external expert review and priority confirmation remain pending.

For the linearly edge-reinforced nearest-neighbor walk on the integer line, every edge begins with weight $a>0$ and receives one additional unit after each traversal. Let $T$ be the first return to the origin. We derive the explicit constant

$$C_a=\frac{\Gamma(a/2+1/2)^2}{\sqrt{\pi}(a/2)\Gamma(a/2)^2}.$$

Then $P(T\ge2n)\sim C_a n^{-1/2}$ and $P(T=2n)\sim (C_a/2)n^{-3/2}$. For every fixed integer $j\ge0$, the alternating forward differences have exact equivalents $C_a(1/2)_j n^{-1/2-j}$ for survival and $(C_a/2)(3/2)_j n^{-3/2-j}$ for point probabilities. All are nonnegative and decreasing. The constant increases strictly with reinforcement parameter $a$, approaches $1/\sqrt{\pi}$ as $a\to\infty$, and is asymptotic to $\sqrt{\pi}a/2$ as $a\downarrow0$.

The method uses the excursion's geometric branching representation, a stopped-population/perpetuity comparison, an exact inverse-beta perpetuity law and tilted branching limit, then reversible spectral complete monotonicity.

**Source and novelty boundary.** Basu–Dhar–Kozma–Velusamy [arXiv:2612.47168v1](https://arxiv.org/html/2612.47168v1), Theorem 1, proves survival of order $n^{-1/2}$ and distinguishes the local behavior observed in simulation. An earlier [ICTS talk](https://www.youtube.com/watch?v=TrT9KReKPrE) discusses first returns (an indexed summary reports the local exponent; full mathematical proof/transcript was not retrievable). Thus we do not claim novelty for the exponent itself. Earlier general branching tail results, including Afanasyev and Vatutin's stopping mechanism, classical beta-gamma identities and spectral passage arguments are credited. The precise contribution compared with the December preprint is the exact all-$a$ coefficient, the direct all-parameter proof and the entire finite-difference family.

See the manuscript for the proof and the verification record for internal checks. No higher-dimensional equivalent or external acceptance is claimed.


[Read the compiled proof (PDF)](manuscript.pdf).
