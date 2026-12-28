# Actual Lean formalization: OCT explicit product-list lower bound

The five proof modules and standalone importer were independently rebuilt against pinned Lean 4.30.0-rc1 and exact Mathlib/dependency commits. All 84 explicitly checked declarations gave 168 axiom reports, only propext, Classical.choice, Quot.sound or none, with no warnings, admissions or errors. Root replay SHA-256 `a1d99a126c365881e5bed96db34870f9e95251f0413c7c5f3a885da63f671e4e`.

- Literal finite prism-chain simple graph, exact size (4r+4)t, Mathlib connected and degree≤3.
- Actual Boolean deletion-coloring equivalent to induced graph `IsBipartite`; min OCT=2t, explicit aligned target assignments and mixed-column obstructions.
- Arbitrary indexed disjoint product factors representing real OCTs: each product covers at most one minimum target, so any covering list contains at least r^t=(N/(2k)−1)^(k/2) products, including compact format with no explicit factor cap. No uniform f(k)N^C explicit list bound.

Planarity/treewidth≤5 remain prose in the parent proof. FVS companion remains prose; this is not a decision or general compressed representation lower bound, and no abstract complexity-class formalization is claimed. See `actual_graph_lower`, `no_uniform_explicit_list_bound`.

## Build

Run `bash build.sh` with `LEAN_BIN` set to the pinned Lean binary and `CLONECHAIN_DEPS` set to a directory containing the nine pinned repositories and their compiled Lean dependencies (see pins in script). This copies only the proof source into a new object directory, builds five modules and checks a separate importer. Logs: [author](author-build.log), [independent replay](root-build.log).
