# Rank 30, ordinary order 24: complete analytic closure

Let K be a simple connected bridgeless cubic ordinary seed on 24 vertices of girth at least six. Mark seventeen distinct edges and subdivide each once to obtain U, with 41 vertices and 53 edges. Then U has a fourteen-edge acyclic matching. The other triangle-free girths are covered by the earlier square and pentagon switches; a decorated six-cycle without an internal mark is covered by the established hexagon transfer and rank-28 witness, as summarized in the [order-28 closure](../rank30-o28-complete/README.md). The three new manuscripts assume decorated girth at least seven.

The matching deficiency d is odd and at most five. For completeness, by Tutte–Berge it is the maximum of o(U−S)−|S|, where o counts odd components. For nonempty S each proper odd component has a boundary of at least two, since U is bridgeless. A boundary-two component must contain a subdividing unit: a proper nonempty ordinary shore would have at least three ordinary cut links, and a component with all ordinary vertices and no units would have all 34 marked half-edges on its boundary. Thus at most seventeen odd components have boundary two. Summing all odd component boundaries gives 3o(U−S)−17≤3|S|. For empty S the deficiency expression is one, since U is connected and odd. Therefore it suffices to consider d=1,3,5.

| Maximum matching class | Proof |
|:--|:--|
| Deficiency 1, either kind of exposed vertex | [Near-perfect quotients](near-perfect.md) |
| Deficiency 3, some maximum exposes an ordinary vertex | [Alternating clean reductions](deficiency-three.md) |
| Deficiency 3, no maximum exposes an ordinary vertex | [Excess-three marked-shore proof](deficiency-five.md#the-excess-three-marked-shore-lemma-d5t2-and-d3t0) |
| Deficiency 5, all branches | [Clean reductions and dense marked shores](deficiency-five.md) |

No full matching or marking enumeration is used. In the rank-30 line-graph signature program, with the earlier [order-26](../rank30-o26-complete/README.md) and [order-28](../rank30-o28-complete/README.md) closures, the remaining upper-bound frontier is only the higher-girth ordinary order 22. This is not yet an unrestricted rank-30 upper bound.
