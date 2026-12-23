# An order dichotomy for the actual circulant TSP edge-length polytope

**Status:** Internally audited mathematical proof; not external peer review, not formal verification; novelty/priority provisional.

The edge-length polytope EL(n) is the convex hull of edge-length count vectors of actual Hamiltonian cycles on n cyclically arranged vertices. This result completes an **asymptotic growth dichotomy by order**, building on Gutekunst's known exact polynomial counts for primes and odd prime squares.

For every other sufficiently large order n, the number v(n) of vertices satisfies a uniform lower bound exp(c (log n)^2), with normalized lower limit at least 1/(φ^4 log(3+2√2)). In particular odd prime cubes and higher prime powers, odd semiprimes with distinct primes, odd composites with three or more prime factors, and every even-order sequence are covered. The isolated order n=4 does not affect the asymptotic statement.

The central new construction exposes a minimum-cross-connector face, prescribes one connector length shared across all cosets, and uses a short signed-relation condition to force distinct internal defect counts. The theorem counts actual vertices, not merely tours or feasible count vectors; it does not imply optimization hardness or give an asymptotically matching upper bound.

- [Manuscript PDF](paper.pdf)
- [TeX source](paper.tex)
- [Prior-art search and limitations](PRIOR-ART.md)
- [Independent internal audit receipts](COLD-AUDIT.md)
- [Revision record](REVISION.md)
- [File checksums](SHA256SUMS)

Companion results: [all even orders](../Circulant-TSP-Superpolynomial-Actual-Vertex-Counts-All-Even-Orders-0907), [odd coprime factors](../Circulant-TSP-Odd-Coprime-Factor-Actual-Vertex-Lower-Bounds-0911).

Primary source: Gutekunst, [arXiv:2506.10758v1](https://arxiv.org/abs/2506.10758), [DOI:10.1016/j.dam.2025.06.013](https://doi.org/10.1016/j.dam.2025.06.013).

Rebuild with pdflatex -interaction=nonstopmode -halt-on-error paper.tex twice. Verify checksums with sha256sum -c SHA256SUMS.

## Computational supplement

The independent checker tests a smaller-prime-factor variant of the same lifting mechanism, including shared-factor examples, and explicitly checks coefficient patterns. It is not a proof of the asymptotic theorem, which is established analytically in the manuscript. Reproduce with python3 check.py; compare replay.txt.

## Immutable companion proofs

Both companion papers are pinned at repository commit `30c4a4b3bb2797639a08c9d3d3f6e5fb4f3feaeb`:
- [Every even order](https://github.com/blakestone-x/math/tree/30c4a4b3bb2797639a08c9d3d3f6e5fb4f3feaeb/Optimization/Circulant-TSP-Superpolynomial-Actual-Vertex-Counts-All-Even-Orders-0907)
- [Odd coprime factors](https://github.com/blakestone-x/math/tree/30c4a4b3bb2797639a08c9d3d3f6e5fb4f3feaeb/Optimization/Circulant-TSP-Odd-Coprime-Factor-Actual-Vertex-Lower-Bounds-0911)
