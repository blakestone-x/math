# Smooth Riemannian rigidity in Lp integrals of trees

[Read the paper (PDF)](manuscript.pdf) · [TeX source](manuscript.tex) · [Exact rational checker](check_exact.py)

For every $1<p<\infty$, a smooth Riemannian manifold is locally isometrically embeddable into an $L_p$ integral of real trees exactly when it is locally flat. It suffices that all finite subsets of a neighborhood embed into finite $L_p$ products. A complete connected smooth Riemannian manifold satisfies the global conditions exactly when it is Euclidean, without any curvature-sign assumption.

Seven explicit points in a hyperbolic equilateral triangle obstruct such embeddings for every fixed $p$ at all sufficiently small side lengths. For $p=2$, the concrete side length $\operatorname{arcosh}2$ is also certified by exact rational arithmetic.

The proof uses Lytchak's local affine-seminorm theorem. Thurston's original question, Monod's continuum finite-product obstruction and Petrunin's earlier nonsmooth finite examples are credited. The new scope is the smooth classification and hyperbolic finite witness, not the first general CAT(0) counterexample. Robertson's classical Crofton formula explains the $p=1$ boundary.

[Lean proof of the explicit seven-point metric obstruction (76 declarations)](Lean/TreeSeven/README.md). The formal proof constructs the actual hyperboloid metric and seven distinct points; no assumed numerical distance matrix remains.
