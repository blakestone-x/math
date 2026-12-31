# Maximum directed graph frequency: strong NP-completeness

The exact complexity question in Shafipour, Khodabakhsh, Mateos and Nikolova's [A Directed Graph Fourier Transform with Spread Frequency Components](https://arxiv.org/abs/1804.03000) (IEEE TSP, 2019) is answered: threshold maximization of squared directed variation is strongly NP-complete, even for positively weighted complete bidirected graphs whose asymmetry consists only of disjoint unit directed triangles.

The triangle equality rays encode positive exact-one-in-three SAT. A nonnegative symmetric graph Laplacian imposes the homogeneous constraints. The quantitative argument excludes an FPTAS unless P=NP, while preserving the source's known 1/2 approximation.

- [Manuscript](manuscript.pdf)
- [Full proof](freeze.md)
- [Exact diagnostic](check.py) and [receipt](check.txt)
