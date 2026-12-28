# Balanced graphs: colorability, strict recognition and approximation hardness

Three scoped answers to [Hussain–Hassan Naqvi, arXiv:2402.06803v4](https://arxiv.org/abs/2402.06803) §9.

1. **OP1:** 3-coloring NP-complete for balanced graphs of average degree in [3,4); for every fixed upper bound >10/3, hardness already holds at a single rational average in (10/3,4), with max degree≤5. For each fixed bound <10/3, polynomial by the prior Kostochka–Yancey critical-graph edge bound. Exact endpoint 10/3 open. Diamond gadget explicit; connected input gives strict output, but no unsupported connected-source Karp reduction claimed.
2. **OP2:** one exact integer max flow plus SCC calculation decides strict balancedness; classical residual mincut lattice and fractional orientations credited. This is an elementary prior-derived recognition refinement.
3. **OP4:** full N^(1−ε) clique approximation hardness for every fixed ε>0 in connected N/2-regular graphs, hence strictly balanced. A linear-size two-layer regularization preserves clique value within factor2; exact-preservation and older source quadratic padding credited.

[Full proof](Proof.md) · [Prior audit](Audit-Prior.md) · [Director audit](Audit-Director.md). Two independent internal mathematical/source audits passed; direct WRS/Diderot find no exact match, historical priority provisional. Random graph OP3 separate candidate not included here; no external peer review or Lean claim.
