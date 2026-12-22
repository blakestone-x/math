# Complete connectedness classification of fixed-distance graphs on rational unit spheres

Let n≥1, q real, and let Γ_{n,q} have rational unit vectors in Q^n as vertices, with adjacency for squared Euclidean distance q. **The graph is connected exactly in the following cases:**

- q=4 and n=1;
- q rational with 0<q<4 and n≥6;
- q rational with 0<q<4, n=5, and v₂(q)≤1;
- q rational with 0<q<4, n=4, and v₂(q)=0.

This completes the connectedness status of the newly posted Yang–Lei–Dai paper [arXiv:2612.34316v1](https://arxiv.org/html/2612.34316v1), whose Theorem 1.2 gives the necessary valuation restrictions and the known dimensions n≤3 and n≥6 but does not cover sufficiency in dimensions four and five. We credit their existing exact edge-existence theorem, disconnection proofs, and endpoint classification; the new results prove both missing sufficiency directions. The n=4 proof invokes the established Margulis–Platonov theorem for quaternion norm-one groups, with explicit local filtration. The n=5 proof is elementary rational quaternion and three-square arithmetic, with exact dyadic scalar transitions.

## Detailed proofs
- [Dimension four connectivity](dimension-four.md): identify the sphere with SL₁(Hamilton)(Q), use the normal subgroup theorem and fill all local congruence grades using an odd reduced trace.
- [Dimension five connectivity](dimension-five.md): reduce to rational scalar slices via quaternion multiplication. A transition is available when the positive discriminant is a rational sum of three squares; control its dyadic squareclass and contract real scalar magnitudes, eventually reaching zero.
- [Exact number of components in dimension four](dimension-four-components.md) for all rational 0<q<4, including infeasible edge lengths (countably infinite isolates). In every edge-bearing case the index in the local norm-one group is finite, and explicit congruence formulas give the exact number. [A separate independent reconstruction](independent-component-reconstruction.md) agrees term-for-term.

Both connectivity proofs and both component-count reconstructions were independently internally cold audited; direct checks of the paper and Rapinchuk's primary theorem were performed December 22, 2026. Priority and external review remain provisional. No exact number of components asserted in dimension five for disconnected cases beyond the existing theorem of infinitely many components. No diameter or coloring results claimed.
