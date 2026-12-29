# Complete continuous graph half-ball coloring: smallest counterexample and sharp asymptotic

**Status:** independent internally hard-audited complete negative answer to Grigoriev–Faulkner arXiv:2501.14554v2 §3.3 conjecture χ_{1/2}(K_n)=ceil(n/2), plus exact asymptotic leading constant. No external peer review; priority provisional.

- [K11 exact smallest counterexample](Exact-K11-Counterexample/README.md): χ_{1/2}(K11)=5, not6, with rational explicit 50-ball cover and exact lower bound. Equality with conjecture holds n=2…10, so this is the first failure. [Lean finite witness and counting](Exact-K11-Counterexample/Lean/K11Balls/README.md); Python and independent exact metric replay.
- [Sharp asymptotic](Sharp-Asymptotic/README.md): χ_{1/2}(K_n)=(√2−1)n+O(1), using universal oriented-host forest lower bound and Edmonds matroid union for a split graph with designated leaf edges. No exact finite all-n assertion.

The source uses closed radius-1/2 metric graph balls whose touching counts as intersection, not Euclidean ball coloring. The original even upper construction is credited and our explicit odd upper independently justified; classical matroid union/arboricity are prior. No general planar upper bound claim.

**Planar lower companion:** [all maximal planar triangulations with n≥5 require at least three half-ball colors; exact octahedral example](Planar-Triangulations/README.md). No general planar upper.
**Asymptotic finite algebra:** [density, rank-incidence and coefficient Lean core](Sharp-Asymptotic/Lean/CompleteContinuous/README.md).

**All graphs and all fixed radii:** [universal optimal factor-three ordinary/continuous comparison, complexity and exact transition at radius half](All-Graphs-All-Fixed-Radii-Complexity/README.md), with actual grid inequalities Lean-verified. General planar upper not asserted.

**Exact sharp comparison family:** [χ_half=c and χ=3c−2 for every c≥4](Exact-Comparison-Sharp-Family/README.md), actual palette/Hall condition Lean core.
