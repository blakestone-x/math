# Actual induced rectangular-grid k=10 nonshellability certificate in Lean

Exact module and independent standalone importer EXIT0 in fresh pinned Lean 4.30.0-rc1 objects, 38 standard-only axiom reports. Actual graph vertices Fin3×Fin4, finite connectivity using Relation.ReflTransGen, all two-vertex cuts exactly four pairs via explicit BFS certificates, general induced-subgraph link heredity of the necessary pure-facet ridge shelling condition, and its obstruction. The main proposition induced_3x4_not_shellable applies to any finite graph with that induced embedding, grid_at_least_3x4_k10_not_shellable to all m≥3,n≥4, explicitly including the 3×5, k=10 case. The all-k partial-end construction and topological non-Cohen–Macaulay theory remain in prose; this is not a formal theorem in a topology library beyond the stated necessary ridge criterion.

[Proof](GridCut.lean) · [Check](Check.lean) · [Pinned build](build.sh) · [Root replay](root-build.txt) · [Checksums](SHA256SUMS) · [Parent proof](../../Discrete-Mathematics/Bayer-Denker-Milutinovic-Sundaram-Xue-Grid-Cut-Complex-Conjecture5-9-Broad-NonShellability-20261226/README.md).

Set GRID_CUT_DEPS to pinned compiled dependency packages and LEAN_BIN to Lean 4.30.0-rc1.
