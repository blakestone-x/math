# Exact unrestricted minimum coverable spacing of the honeycomb

**Full answer** to the honeycomb minimum-spacing problem in [Kittipassorn–Phetmak–Sriamorn Corollary D](https://arxiv.org/html/2611.16894v1): the smallest coverable nearest-neighbor spacing is exactly **2/9** for closed unit disks with pairwise disjoint interiors. The source's upper construction is credited; we eliminate both remaining open intervals, for arbitrary center sets and without periodicity assumptions.

The first exclusion follows from a Voronoi hole and the six nearby honeycomb points, via a circumcenter identity. The last uses a finite exact minimum-enclosing-circle reduction for any disk that covers at least 56 target points and a six-neighbor angular incompatibility contradiction. The source density argument then rules out a global cover.

- [Proof PDF](KPS-Honeycomb-Full-Minimum-Voronoi-and-Local-Obstruction-Review-0213.pdf) · [TeX](KPS-Honeycomb-Full-Minimum-Voronoi-and-Local-Obstruction-Review-0213.tex)
- [Independent cold audit](KPS-Honeycomb-Full-Minimum-Voronoi-and-Local-Obstruction-Cold-Audit-0213.md) · [additional root mathematical review](KPS-Honeycomb-Full-Minimum-Root-Review-0216.md)
- [Exact standard-library Python certificate](kps-honeycomb-full-minimum-last-window-certificate-0213.py) · [independent exact replay](independent-root-replay.txt). All 2,551 candidate circles and local incompatibility constraints pass; independent JS enumeration matched separately.
- [Companion exact triangular-lattice unrestricted minimum](../KPS-Unrestricted-Triangular-Lattice-Minimum-0206/README.md).

Internal mathematical and exact computational audits passed. Priority remains provisional; no external review or Lean formalization.
