# Tapp grid MST incidence and triangular packet count: actual Lean core

Source: Kristopher Tapp, On the minimum spanning tree distribution in grids, arXiv:2401.17947v3, Theorem 1.1, Example 10.1, Question 11.1. The independently reviewed proposed proof is in Tapp-MinimumSpanningTreeDistribution-Grids-Question111-Full-DoubleSpiral-Centipede-Exact-GlobalMinimumDecayBase-OneQuarter-AllSparseBranchingLongCycleFamilies-Hall-TriangularBlocks-Review-20261229.md. Source's cut inequality and classical Hall theorem are explicitly prior; the finite rank count here is an actual machine-checked combinatorial component of that reviewed argument.

## Checked statements

* `saturated_matching`: arbitrary finite branch and chord types with a genuine incidence predicate, the exact left cut-budget inequality implies a chord-to-branch injective matching lying in the incidence relation. The proof takes the complement of the right neighborhood of each chord subset, proves the reverse Hall condition, and uses Mathlib's Hall theorem. `grid_saturated_matching` supplies the precise n²−1 and (n−1)² cardinalities and source boundary inequality 4(i+1) ≤ 2(i+k)+4n.
* `long_interval_reaches_end`: an interval containing the assigned position and longer than the block reaches one block end, in the exact sense of containing every position between the assigned edge and that boundary. `Reach` and `triangular_incidence` formalize the actual incidence restriction for a single direction and block, with monotone assigned positions, not a weight assumption. Reverse direction reindexes by Fin.rev.
* `packetA`, `packetB`: exact next-block construction on m ordered pairs, with p=floor(m/L)−1 truncated at zero. The A/B tags guarantee `packetLabel_injective` even when two packets use the same numerical index for different pair coordinates. All constraints within a selected packet follow from the triangular event. The count loss bound `group_packet_count` holds for every finite family of group sizes and L>0.
* `packet_rank_event_iff`: for every bijective assignment of strict ranks in Fin(2L) to the actual tagged A/B variables, all A ranks below all B ranks iff the lowest L labels are exactly the A labels. `rankSubsets_card` counts the possible lowest-label sets using central binomial coefficients. `lowLabelFiberEquiv` explicitly constructs the uniform relabeling bijection between every equal-cardinality pair of label subsets; this is not an assumption of equal fibers. `packet_rank_exact_count` partitions all rank permutations by their lower-label set and proves choose(2L,L) times the exact favorable-order count equals the exact total-order count. `packet_joint_exact_count` proves the product identity for independent rank-order packet coordinates. `triangular_packet_ranks` transfers the actual triangular weight comparisons to every consistent selected rank order.

The scope is the source's finite Hall/packet and rank-counting mechanism, not a formal proof of the entire probabilistic asymptotic theorem. In particular the lattice component-boundary derivation of the cut inequality, the actual graph-theoretic path decomposition and extraction of ordered groups, iid continuous random weights inducing independent uniform rank orders, and Stirling/limit steps remain the mathematical manuscript's prose. The exact finite rank product is checked without a probability-space model or hidden uniformity premise. No claim of independently reviewed external priority.

## Replay

Use Lean 4.30.0-rc1, commit 714601baf118066cbf3f282361339c6d06665b2a; Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. The wrapper checks all nine dependency git pins and uses their already-built Lean library cache directories. Save exact source as GridMSTPackets.lean, importer as Check.lean, wrapper as build.sh in one directory, then run:

```sh
GRIDMSTPACKETS_DEPS=/path/to/pinned/.lake/packages LEAN_BIN=/path/to/lean-4.30.0-rc1/bin/lean bash build.sh
```

Fresh author module and standalone importer both EXIT0, object /tmp/grid-mst-packets-build.cg5bqS. 36 distinct axiom reports in module and again in importer, 72 total; 23 have all three standard axioms, 10 propext + Quot.sound, one propext only, two axiom-free. No warnings, errors, admissions or custom axioms. Actual build checks all declarations including definitions. Author GridMSTPackets.log SHA256 24a3ae0dbf6aac2fa7d11e6a94612f6eebf203373783ab4c09912f000dbc18da; Check.log SHA256 ef650dfadaca67b3fd57166bc6c8423a8d3f7aabb89b616d48ad0923bbb7a7a8. Root independent replay pending.

Exact SHA256: GridMSTPackets.lean 1312183b8af239aa77776427d7499c72afa7e5a24f5bf03ae0726186d59d8e50 (18494 B); Check.lean 3bfcc68a2f31771ee3699cc6c37711583f0ede3d4240c2ea950822ad30fed157 (3089 B); build.sh 3f25e77f0217335d19b15d19fe12916b479bdf6400fe68147e0c5a16100664b6 (1645 B).

Root independent fresh source and importer replay passed: 72 axiom reports (46 full standard, 20 propext and Quot.sound, 2 propext, 4 axiom-free), no warnings/errors. [Replay log](root-replay.log), SHA256 `be694668ff039d34de5f97f331847efa831ba1fb1201864ec5f7c4ee44598812`.
