# All three Wehrmann–Koster cylinder questions: complete actual-graph Lean proof

This seven-module package proves the exact efficient total k-domination classification, total-domatic number, and injective chromatic number on the actual canonical path-by-cycle Cartesian product for every m≥2,n≥3. These are the three cylinder graph questions identified in Section 6 of Wehrmann–Koster, "Efficient total domination and related invariants in torus graphs", Discrete Applied Mathematics 389 (2026), 106–118, DOI 10.1016/j.dam.2026.03.047. External novelty and acceptance are provisional.


**Independent cold public checkout reproduced successfully (27 December 2026).** [Full reproducibility receipt](Cold-Public-Replay.md) · [Minimal reproduction script](reproduce-cold.sh) · [Nine checked illustrative examples](Examples.lean) and [independent finite CSP example audit](Example-Audit.md). Fresh public proof checkout and fresh pinned Mathlib dependency checkout; all 3319 required files downloaded from the official cache anew, seven modules plus standalone importer passed with 236 distinct standard-only declarations. Not a public CI run or a full Mathlib source build.


## Exact theorem scope

1. `CylinderETD.actualCylinder_ETD_classification` proves the stated existence iff for finite subsets of actual graph vertices with exactly k neighbors in the subset at every vertex, all positive integer k. The graph is the pathGraph Cartesian product with a cycle represented on ZMod n; this canonical adjacency was proved explicitly.
2. `CylinderDomatic.total_domatic_exact` gives IsGreatest for natural numbers k admitting actual finite coupon colorings into Fin k. The value is 2 precisely for height 2 with 3 not dividing n, height 3 with neither 3 nor 4 dividing n, or height 4 with n=4 or8; value 3 otherwise. The upper bound is the boundary degree-three neighbor image count, lower two construction is actual row parity, and the complete three-coupon classification includes structural height-two, three, four obstructions, actual finite positive templates and arbitrary graph height/width concatenation.
3. `CylinderInjective.injective_chromatic_exact` gives IsLeast for natural numbers k admitting a coloring of actual graph vertices into Fin k which is injective on the open neighborhood of every vertex. For height 2 the value is 3 iff 3 divides n, else4. At height m≥3 put p=n/2 for even n and p=n for odd n (equivalently n/gcd(n,2)); the value is 4 iff p is even or m<p, else5. This is injective vertex coloring (distinct common-neighbor endpoints), not ordinary proper coloring or ordinary square coloring.

The third theorem is notably independent of any external Brooks or torus upper-bound theorem: the original prose proof cites their prior results, but this formal companion supplies actual constructive finite upper bounds. The 4-color core proves an iff for actual periodic king-strip constraints using square zero-sum in F₂², constancy of parallel differences, the cyclic sum constraint, exact finite step-alphabet obstruction, and a cyclic antiderivative with explicit recurrence. The graph bridge proves both directions directly using the additive double map and explicit odd/even circumference projections. For n≥5, a mod-five row pattern is constructed using cyclic horizontal increments 0 or1, with isolated zeros at indices 0,2,…,2(r−1), r=n mod5. The closed count is n−r, divisible by5. Row phase is 2; the two horizontal neighbor offsets are in {0,−1} and {0,1}, not both zero, and vertical offsets are ±2, hence all four are distinct mod5. For n=3, the explicit 6×3 cyclic-row table is kernel checked (18 positions); n=4 has the already proved four-color construction. Height2 with 3 not dividing n embeds into height3, where four colors suffice, and at 3|n the actual degree-three graph makes injection and coupons equivalent. No external graph-coloring theorem is assumed.

## Files and reproducibility

Seven exact modules (bytes; SHA256):
- CylinderETD.lean: 23645; 94bec8c6b11eae121dd588006195deac01016d4fa986dad09474309cdff2fea5
- CylinderETDGraph.lean: 9512; 93a907371e418649ce7b9dba27a35c408efe3010cf6742c519dbf78582448f05
- CylinderDomatic.lean: 22674; 0f9d9c74f9d9564085c186418c78f8b91d2d584aa87f74baf94a8e1c9e6491e6
- CylinderDomaticCompose.lean: 36489; 3924a838e6180d50795d00375197ea0e0bbe9dd13bbbcf9e091ac652fb47f056
- CylinderKing.lean: 17599; cd6fbde5ea57e4e03140dd6e7f1d8710cc10213c34bcbc53599d82721fc183b5
- CylinderInjectiveGraph.lean: 10809; 1309886554c512100bd09fa008e9c195c34b64cb7af5463e3ecbfa92194ea34c
- CylinderInjectiveMinimum.lean: 14566; b9bbd9f12015b813ca5e1de372489a58655138f6c50a6a2bce7dcf3c752209cd

Check.lean: 19624; ac9ada296761e62031e5550e5aee230e12129306fe842a9805cc79382cc74959. build.sh: 1753; a452741d2777b884ab484ac4d39e9ce1dadb143f40a12832f2e6d598f54f2733.

Run build.sh with LEAN_BIN pointing to Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a and CYLINDER_ETD_DEPS pointing to the precompiled mathlib and dependency checkouts with exact checked source pins. The script checks nine source revisions, then creates a fresh temp object directory, compiles all seven modules, and runs standalone Check.lean. This is not a from-source dependency rebuild or a public CI result.

Author exact axiom checks: original efficient total-domination and actual graph 64, height-four/positive templates 57, full total-domatic composition 55, king strip 26, graph bridge 11, final minimum 23, total 236 distinct declarations. New three modules author compiler exit0 sessions 82295,36065,45642; the second and third compile exact substantive code combined with antecedent source against the previously compiled graph/ETD/total-domatic exact objects. Fresh independent seven-module replay plus standalone importer subsequently passed: 472 axiom reports, 236 distinct, only the three standard Lean axioms or subsets, zero warnings/errors. See [Root-Replay.md](Root-Replay.md). No warnings, errors, sorry, native_decide, or new axioms in passed source; reports all confined to Lean standard propext, Classical.choice and Quot.sound (or subsets). 
