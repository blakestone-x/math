# A three-eighths balance bound for optimal discretization

[Paper (PDF)](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Verification](VERIFICATION.md)

Kozma and Tan's [IPEC 2026 paper](https://doi.org/10.4230/LIPIcs.IPEC.2026.8) asks whether the smaller orientation count in a minimum red-blue axis-parallel discretization can be bounded more tightly than 0.4n, suggesting n/3. We improve the upper bound from 2n/5 to (3n−2)/8 in general position: a tighter partial answer, not the full n/3 bound.

**Theorem.** Let the input have n distinct planar points, colored red or blue, with coordinate degeneracies d_x = n − (# distinct x-coordinates), d_y analogously. Choose an optimal solution minimizing its smaller orientation count and name its counts h ≤ v, with axes swapped if needed. Then

    11h + 5v ≤ 6n + 3d_x + d_y − 4.

The resulting exact algorithm runs in O*(1.93783^n) in general position and O*(1.94531^n) with arbitrary coordinate alignment, improving the published 1.9602 base. It also reconstructs the separator lines.

The proof uses the source's strip accounting and interval-stabbing enumeration, strengthened by simultaneous safe swaps on the larger orientation and the observation that a unit-grid graph selecting exactly one edge per coordinate boundary is a forest with at most four leaves per component. Its leaves are unique directed coordinate extrema.

Source: László Kozma and Junqi Tan, *Exact algorithms for optimal discretization*, IPEC 2026, LIPIcs 398, 8:1–8:14; [arXiv:2608.25197v1](https://arxiv.org/html/2608.25197v1), Lemmas 4, 6, 7 and conclusion.


**Stronger result:** [full one-third balance by cactus contraction](../KozmaTan-OptimalDiscretization-FullOneThirdBalance-CactusContraction-20261230/README.md).
