# Height-layer deletion identity for symmetric edge polytopes and regular matroids

**Status:** full answer to the identity and intended termwise properties in Codenotti–Riccardi–Venturello Conjecture 6.1, strengthened to a regular-matroid theorem. Independently reconstructed and cold-audited. Internal AI-assisted mathematics, not external peer review or Lean formalization. Priority remains provisional.

If a graph edge e is deleted without disconnecting a graph, the Ehrhart h* numerator changes by exactly

    h*(SEP(G)) − h*(SEP(G−e))
      = 2t Σ_s (h(Γ_s)−h(Γ_{s−1}))(1+t+...+t^(h_s−1)).

Here Γ_s is the complex of visible facets of the old polytope at lattice distance at least h_s from the missing signed edge vector (all triangulations unimodular). Each height-layer difference has nonnegative integer coefficients and is symmetric about (d−h_s−1)/2, d=|V|−1. The full shifted summand including 2t is symmetric about d/2. The printed source's unshifted center is off by one; its examples agree with the intended shifted center.

The proof extends to every full-row-rank positive-dimensional totally unimodular matrix A and new column e such that [A|e] is TU, for signed-column polytopes. This covers rank-preserving deletions from positive-rank regular matroids, including trivial loop/parallel additions; coloop deletions that change rank and arbitrary nonregular matroids are excluded.

Integral transportation gauges and lattice-line telescoping establish the identity; a half-open unimodular fan selects the height layers and proves termwise positivity and symmetry. The source's single-height case, known nonnegative decomposition, standard reflexivity/unimodularity and established half-open graph-polytope activity method are credited. This does **not** claim gamma-positivity (the broader conjecture is disproved by Ferroni), nor answer Question 6.4 on arbitrary triangulation shellability.

- [Integrated proof PDF](paper.pdf)
- [LaTeX source](paper.tex)
- [Prior art and scope](PRIOR-ART.md)
- [Independent exact manuscript audit](AUDIT.md)
- [Independent claim-first reconstruction](INDEPENDENT-RECONSTRUCTION.md)

The proof is analytical. Run [check.py](check.py) with Python 3 (standard library only); [replay.txt](replay.txt) records exact gauge-ball enumeration, dual-potential agreement, and height-layer positivity/symmetry/identity on small graphs and TU configurations, including a cographic K3,3 example. These checks are illustrative, not a prerequisite or an exhaustive substitute for the proof.
