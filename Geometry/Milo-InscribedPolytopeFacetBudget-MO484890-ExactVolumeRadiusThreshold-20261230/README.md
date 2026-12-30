# The exact facet-budget threshold for inscribed polytope volume-radius

For the optimal normalized volume-radius of a polytope inside the Euclidean unit ball, convergence to one as dimension tends to infinity occurs **if and only if the number of facets divided by the dimension tends to infinity**.

The upper bound uses spherical caps and the vertex count; the construction uses balanced products of low-dimensional near-ball polytopes. It works even with an arbitrarily slowly superlinear number of facets, in particular n log n or n².

This answers [Tomer Milo's MathOverflow question 484890](https://mathoverflow.net/questions/484890) about polynomial and subexponential facet budgets. The statement is about the nth root of relative volume, not relative-volume or symmetric-difference approximation itself. The optimal quantitative rate remains open.

[Read the paper (PDF)](manuscript.pdf) · [TeX source](manuscript.tex)

[Lean finite geometry: actual vertex bound and block construction](Lean/FiniteGeometry/README.md)
