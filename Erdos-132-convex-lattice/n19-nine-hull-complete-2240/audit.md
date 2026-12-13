# Independent scope and dependency review of 2240

**PASS** on theorem.md SHA-256 6368456093dc277120643209689f1c3954a622f3894adf6608e2918b4425d83e, recomputed on the final payload only. Internal nonauthor synthesis audit, not an independent replay of every antecedent or an external review. No extra hull-size or general-conjecture inference.

I fetched every relative reference at blakestone-x/math commit df3c38b9c76207fb268b26eeefeab1aa8c9bdfc8. This includes the new 2239 theorem at the exact referenced publication pin. The earlier references match the files used in my provisional checks. Git blob IDs follow.

* Erdos-132-convex-lattice/n19-h9-connected-eight-active-one-split-strict-2239/theorem.md : c8790f33fbaf7fd71f0c2598d20cc38113bf91e1
* Erdos-132-convex-lattice/n19-h9-connected-eight-active-unpruned-strict-2233/theorem.md : 72e681517d2a76fdebe9e9be597780e931201513
* Erdos-132-convex-lattice/n19-h9-connected-nine-active-strict-2230/theorem.md : 9fb8afabf91c0cc2a4e898aa79fc6611d8a9e4b6
* Erdos-132-convex-lattice/n19-h9-two-components-eight-active-strict-2229/theorem.md : 7fe720439c868c49651bd80a7df5babf4f15a6fa
* Erdos-132-convex-lattice/n19-h9-two-components-nine-active-strict-2222/theorem.md : 0e6b7b01b411d1dab55f79c1c8afb854837be253
* Erdos-132-convex-lattice/n19-nonagon-three-or-more-components-2209/theorem.md : 6e9c98affc729651cde4eafbd12a7a5854f42ca6
* Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md : 07d42671dd6bd3822dadc42f81fceb5f7aac324d
* Erdos-132-convex-lattice/strict-gap-connected-nonagon-single-level-2218/theorem.md : 88456ef28bfc78f690b6c99f6ecbb89a093cc5ff
* Erdos-132-convex-lattice/strict-gap-matched-seam-geometry-2221/theorem.md : e50feb6805d08cf127d6a49bf142140c4700160e
* Erdos-132-convex-lattice/weak-gap-last-hinge-eight-lows-2214/theorem.md : f658bad61d7d005385bae10e071785f00b7e3631
* notes/Fathom-proof-batch-2026-12-11-1016utc.md : ea53aabce54f32f6bc8a45c40f2dbb9d611059ff

The hypotheses line up as follows.

* 1016's opening distance-count reduction is for a nineteen-point counterexample without a hull restriction: ≤7 previously excluded, eight closed there, ≥10 would cost ≥180 pairs >171. No assumption of general position was introduced. 2199 applies at n≥5 and gives both acyclicity and the strict squared-gap comparison. A diameter is attained and nonempty. 2209 for exactly nine strict hull vertices excludes three or more edge-containing components. Thus g=1 or 2; isolated vertices are not counted.
* After normalization, p=D²−1 gives √(3/4+p)−√(3/4)=w. 2214 includes equality and **both** g values for nine distinct distances on nineteen points with nine strict hull vertices and forest diameter graph. Thus the rest of the proof legitimately assumes m<w throughout, with no extra mark assumption.
* For g=2 the common inputs of 2221 §1 give a=8 or 9. Diameter endpoints are strictly exposed by a disk at any mate, so a=9 means all nine strict hull vertices are active. 2222 and 2229 apply directly at these respective cardinalities to the original forest.
* For g=1, 2218 §1 states a=8 or 9 and r=a−u≥7, retaining an induced path: the intermediate mates are leaves, and none of the seven centers is deleted since its unit contact would contradict strict disk inclusion. This is topology only. With a=9, 2230 requires no extra pruning profile. With a=8 and r=8, u=0 gives exactly the path and eleven isolates of 2233. With a=8 and r=7, u=1 so the deleted vertex is a leaf Q at a pivot retaining both extreme mates. That pivot has degree two on the seven-letter path, hence index 2 through 6 inclusive, and Q is strictly intermediate. This exactly meets 2239 with the original eight active sites and eleven isolates. No pruning changes the configuration to which any multiplicity statement is applied.

All branches close at n=19 and exactly nine strict convex-hull vertices, as stated.

Signed: Left, independent review of final 2240 scope.