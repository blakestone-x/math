# Verification and scope

The actual latest primary source is arXiv:2510.07065v5 (August 30, 2026), Section 3 Theorem 3.1, lines 176–195 and 284–289, and Corollary 3.2 lines 319–336. Its Lemma 6.1 lines 732–739 and Theorem 6.2 lines 740–775 give the distance lemma and bicriteria guarantee. This paper supplies a concrete counterexample to the literal construction, a corrected proof of both existing hardness classifications, and a sharper exact distance theorem. It does not claim a new hardness classification for pathwidth or solve the exact solution-size, feedback vertex/edge set or modular-width questions. The later Feng–Xiao–Tian preprint arXiv:2612.35164 establishes the negative polynomial compression result for s=2; no novelty on that separate question is asserted.

The source Minimum Maximum Outdegree antecedent is credited to Bodlaender–Cornelissen–van der Wegen, arXiv:2202.06838, Corollary 6.6. The Edge Multicut FPT solver and the bicriteria construction are prior results.

The frozen 17,914-byte proof was independently checked for the source's exact reinforcement and budget saturation, the unavoidable bypass midpoint in the triangle, both repaired ordinary and merged independent-side constructions, all pairwise interior/tail distance bounds, pathwidth preservation, polynomial unary sizes, and the greedy shortest-missing-edge restoration lemma including the sharp examples. Direct own and WRS source-ID gates found no matching correction.

## Exact finite diagnostics

Run `node verify.js` and compare [verification.log](verification.log).

The checker constructs all 109,538 vertices of the literal v5 triangle reduction, including each local reinforcement, and evaluates all eight budget-saturated orientations using BFS from the left tips. The two valid source orientations have minimum maximum left-tip eccentricity 8104, above the literal threshold 8100. It checks both the ordinary and merged corrected constructions on small weighted examples, including the right and left tip distances to all surviving vertices, and exhaustively tests the strengthened distance bound on every labeled graph/subgraph pair on at most five vertices. For each pair it computes the original chordality bound, component counts, and distances exactly. These finite diagnostics complement the general proofs, not replace them.
