# Critical Cauchy logarithmic transition for ladder costs in Lévy random media

**Independent internal mathematical proof audit passed, 23 December 2026.** The remaining Cauchy sharp-order gap is closed. Combined with the two pinned companion papers below, this determines the sharp tail order throughout the pure-power model with symmetric control index 0<beta≤2 and positive infinite-mean gap index 0<gamma<1.

Bianchi–Cristadoro–Pozzoli's [2025 paper](https://doi.org/10.1016/j.spa.2025.104666) left different upper and lower bounds for the Cauchy first-passage time and ladder length. We now prove matching two-sided orders, including a transition at gamma=1/2:

| Gap tail index gamma (Cauchy beta=1) | Tail order of either stopped cost |
| --- | --- |
| 0<gamma<1/2 | x^(-gamma/2) |
| gamma=1/2 | x^(-1/4) sqrt(log log x) |
| 1/2<gamma<1 | x^(-gamma/2) (log x)^(gamma−1/2) |

Each row means bounds above and below by strictly positive constant multiples of the displayed expression. In the first row only, we further prove actual equivalents to K x^(-gamma/2), with positive finite constants characterized by a stable entrance limit. The constants for length and continuous passage need not be asserted equal. At and above gamma=1/2 the sharp logarithmic **order** is established; precise equivalent constants remain unresolved.

The logarithmic transition comes from counting crossings of all bond levels, on bands geometrically spaced in logarithmic jump size. A neighborhood-occupation theorem bounds the number of bonds occupied in each band, and a pair-intersection bound controls concentration of crossings. Different bands are combined for the lower bound by disjoint crossing-count thresholds, not by pretending overlapping bonds or band events are independent. Below gamma=1/2 the small-jump fractional energy is summable, which permits the stable entrance-limit proof of the exact equivalent.

## Earlier related work

The fixed-level logarithmic-squared crossing limit for discrete Cauchy walks is due to Kesten (1963), as recalled by Pitman–Yor; their [1986 paper](https://doi.org/10.1214/aop/1176992437) also gives continuous Cauchy fixed-level crossing limits. These are prior and not claimed here. The new result is the integrated fractional crossing-energy transition and resulting stopped random-medium tail orders.

- [Sharp-order companion 0628, pinned](https://github.com/blakestone-x/math/tree/e4b83ad3f411e5ba4b500ecf94a3eb0e8d3d9c4f/Probability/Bianchi-Cristadoro-Pozzoli-Levy-Ladder-Cost-Tail-0628): matching strict-control-index power orders; earlier coarse Cauchy upper bound.
- [Regular-variation companion 0635, pinned](https://github.com/blakestone-x/math/tree/7bf993a59937c00c68cc7de0d9bc9719e792c407/Probability/Bianchi-Cristadoro-Pozzoli-Levy-Ladder-Cost-Regular-Variation-0635): actual equivalents for every beta in (0,1) or (1,2] including finite-variance control.

## Files
- [paper.pdf](paper.pdf): full proof.
- [paper.tex](paper.tex): exact TeX source.
- [AUDIT.md](AUDIT.md): independent internal mathematical review.
- [PRIOR-ART.md](PRIOR-ART.md): targeted source and novelty comparison.
- [SHA256SUMS](SHA256SUMS): integrity manifest.

Scope: annealed pure-power-normalized model, not arbitrary slowly varying normings, quenched analysis, or external peer-reviewed validation. This is a mathematical proof, not a physical experiment or Lean formalization.

