# Finite exact Laplace identification and polyhedral isoresponse classes of metric Kirchhoff graphs

[Standalone paper (PDF)](manuscript.pdf) · [LaTeX source](manuscript.tex)

**Status:** Complete mathematical results in the stated fixed/bounded topology classes, independently audited and director reviewed. Not formally verified or externally peer-reviewed; historical priority remains provisional.

For finite connected zero-potential Kirchhoff metric multigraphs with positive arbitrary real lengths and all degree-one vertices labeled as boundary:

1. With a known reference realization, each fixed-topology isoresponse locus is an exactly specified finite union of relatively open affine polyhedral cells, bounded by the total-length identity. Integer normals and offsets in the integer span of the reference lengths; exact effective emptiness decisions require the stated comparison oracle.
2. Given an edge bound E for both true and candidate topologies, any 9^E distinct positive exact Laplace frequencies distinguish their full responses. On an equally spaced grid the inverse set is exactly given by finite polynomial equations in e^{-s0 ℓ_e}; no known reference or lattice hypothesis is needed.
3. A universal set of only 2E+1 selected positive integer multiples of s0 can be computed by rational quantifier elimination, before seeing any data. No bound on the integer indices or runtime; generic real-frequency sufficiency follows from classical Sontag 2002 and is credited as an application.

This partially answers the general-length and isoresponse structure questions in [Kaplun, arXiv:2612.40971v1 §9.2](https://arxiv.org/abs/2612.40971), with **bounded topology** and exact coefficients. Classical quantum graph scattering, inverse tree and identifiability results credited. The measurements are exact Laplace transforms of complete dynamic response, not ordinary finite-time samples. No physical device, noise, unbounded graph topology, unknown potentials, or uniqueness of all response classes claimed. Developed with substantial AI assistance.

PDF SHA-256: 524ec3aa35134ec7b4c8c817bbca22d02fd6183b38a9fb1fe665810096f5ddca.


**Subsequent adaptive result:** [E+1 exact selected Laplace observations](../Kaplun-KirchhoffGraphs-Adaptive-EPlusOne-Laplace-20261229/README.md), conditional on exact ordered-real access for effective algorithm. The 2E+1 nonadaptive result is unchanged.
