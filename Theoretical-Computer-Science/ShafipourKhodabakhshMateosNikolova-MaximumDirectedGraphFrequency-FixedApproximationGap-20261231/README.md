# Maximum directed graph frequency: a fixed approximation gap

Following the [exact strong NP-completeness result](https://github.com/blakestone-x/math/tree/1c8e3a1f34cef79f29ac58dd34e0a4399ed96967/Theoretical-Computer-Science/ShafipourKhodabakhshMateosNikolova-MaximumDirectedGraphFrequency-StrongNPCompleteness-20261231) for Shafipour, Khodabakhsh, Mateos and Nikolova's [directed graph Fourier transform problem](https://arxiv.org/abs/1804.03000), this companion establishes a constant approximation gap and rules out a PTAS unless P=NP.

A doubled-coordinate Laplacian realizes bounded homogeneous penalties without a growing spectral offset. The reduction from Håstad's perfect-completeness gap-3SAT uses occurrence-wise Boolean triangle rays, normalized consistency and exact majority rounding. It distinguishes maximum directed frequency 1002 from values strictly below 1002 − 10⁻⁹, with bounded-magnitude rational adjacency weights.

- [Manuscript](manuscript.pdf)
- [Full proof](freeze.md)
- [Exact diagnostic](check.py) and [receipt](check.txt)

The source's best achievable constant approximation factor remains unresolved.
