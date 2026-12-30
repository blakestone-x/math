# Fair rounding beyond bipartite matching and the linear obstruction for three matroids

The paper answers several questions in Balasubramanian–Kalyanasundaram–Velauthapillai, arXiv:2612.47190:
- General undirected loopless multigraph b-matchings: deterministic logarithmic color loss from the true convex hull, constant existential loss at most six, and polynomial promise gap-seven decision.
- Two strongly base-orderable matroids: constant existential color loss at most six.
- Three or more matroids: linear worst-case additive error even for three partition matroids, two unit-weight colors, and a point explicitly in the common-independent-set convex hull.

The midpoint method uses the source's fair independent set results and the Alishahi–Meunier path splitting theorem. It merges all pairs at a dyadic level jointly rather than independently. No polynomial-time constant-error search or general two-matroid error-one theorem is claimed.

- [Manuscript](manuscript.pdf)
- [TeX source](manuscript.tex)
- [Supporting records](VERIFICATION.md)

[Three-partition true-hull lower theorem in Lean](Lean/ThreeMatchings/README.md): actual Mathlib matroids, exact counting and convex-hull counterexample, with all 51 declarations replayed.
