# The two assertions of Reznick's lattice-width conjecture (2006)

[Paper (PDF)](manuscript.pdf) · [LaTeX](manuscript.tex) · [Exact checker](check.cpp) · [Checker output](check.log)

**The width inequality is true; the intermediate-plane assertion is false.**

For a clean lattice tetrahedron with $k$ interior lattice points, the lattice width is at most $k+1$. The proof combines the recent Liu–Tang–Tao–Zhang three-dimensional volume bound, the range-norm Minkowski inequality, and Blanco–Santos's small-size width classification. A separate exact-integer certificate reproduces all small positive cases.

The tetrahedron $\operatorname{conv}(0,e_1,e_2,(3,5,23))$ has width three and precisely two interior lattice points, $(1,1,4)$ and $(1,2,7)$. In the minimizing $x$ direction the strictly intermediate plane $x=2$ contains none. Reznick already recorded this tetrahedron and its width; the missing plane disproves his second assertion. The paper also gives a three-point counterexample.

Source: [Bruce Reznick, Clean Lattice Tetrahedra, Conjecture 17](https://arxiv.org/abs/math/0606227). Scope is the source's **clean tetrahedra**, not arbitrary non-clean lattice tetrahedra.

[Lean proof of explicit negative witnesses and conditional large-k width bound (65 declarations)](Lean/Reznick/README.md), including actual real convex hull, topological frontier, interior integer lattice points, and minimum over integer linear functionals. The large-k width endpoint assumes the cited volume inequality; the small-k classification and volume theorem are prose inputs.
