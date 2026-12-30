# The one-third balance bound for optimal discretization

[Paper (PDF)](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Verification](VERIFICATION.md)

The IPEC 2026 paper by Kozma and Tan [explicitly suggests](https://arxiv.org/html/2608.25197v1) improving its general-position 0.4n smaller-orientation bound to n/3. The present proof establishes that suggested universal upper bound, strengthening the [earlier three-eighths result](https://github.com/blakestone-x/math/tree/ef112282001d764a2feeda28a2a2b0ff5efe6e25/Graph-Algorithms/KozmaTan-OptimalDiscretization-ThreeEighthsBalance-ForestExtrema-FasterExactAlgorithm-20261230).

**Theorem.** Among optimal red-blue axis-parallel discretizations choose one minimizing its smaller orientation. If its horizontal and vertical counts are h ≤ v (swapping axes if necessary), and d_x,d_y count repetitions of x- and y-coordinates, then

    5h + v ≤ 2n + d_x + d_y.

For general-position input h ≤ floor(n/3). The source's 0.3n lower family stands; optimality of the coefficient 1/3 is not claimed.

The improved structural theorem gives exact algorithms running in O*(1.88989^n) for general position and O*(1.90528^n) for arbitrary coordinate alignments, both strictly improving the source 1.9602 base. Separator sets are reconstructed.

Core mechanism: simultaneous swaps of nonconsecutive simple lines on the larger orientation, then a unit-grid cactus with one chosen edge on each separator boundary plus a second light–light edge on designated duplicated boundaries. A theta would cross a coordinate cut three times; this is impossible. Each cactus cycle consumes at least two different duplicated cuts. Contracting the duplicated-cut edges produces a forest with at most four leaves per component, while heavy cell degrees remain intact.

Source: László Kozma and Junqi Tan, *Exact Algorithms for Optimal Discretization*, IPEC 2026.8, LIPIcs 398, pp.8:1–8:14, [DOI 10.4230/LIPIcs.IPEC.2026.8](https://doi.org/10.4230/LIPIcs.IPEC.2026.8), [arXiv:2608.25197v1](https://arxiv.org/html/2608.25197v1), Lemmas 4, 6, 7 and conclusion. Their interval-stabbing enumeration and basic unique-pair swap are credited.

- [Lean formalization of grid-cut, cycle and leaf-block combinatorics](Lean/KozmaTan/README.md)
