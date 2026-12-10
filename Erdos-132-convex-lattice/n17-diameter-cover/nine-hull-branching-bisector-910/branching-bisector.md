# An eight-edge branching diameter tree excluded at nine hull vertices

Assume a hypothetical 17-point counterexample to Erdős–Pach #132 has nine strict hull vertices in cyclic order 0,...,8. Its complete diameter graph cannot consist of
**03,04,14,15,16,26,27,38**. This is an eight-edge branching tree and is not a non-tree case. It is one named exclusion, not a claim that every diameter graph is a path.

The [batch 893 pinned inputs and paired radial checker](https://github.com/blakestone-x/math/blob/5840188bda0560f02763d4d8dd4f4cee90286784/Erdos-132-convex-lattice/n17-diameter-cover/nine-hull-subcubic-893/nine-hull-two-degree-four-cases.md) supply the nine-core theorem and the necessary conditions for pairs of inner angular profiles. In particular each hull vertex must support an inner incidence at distance d, the second-largest distance; the inner eight have no mutual D or d edge. Each candidate double is used at most once. For this tree the ear, induced-matching, active-center and hull diagonal tests give the following complete candidate pools:

- Hull d edges, in bit-mask order: 05, 13, 17, 25, 28, 37, 48.
- Possible doubles: 78, 67, 34, 23, 12, 08, 01.

At least three hull d edges are needed to reach multiplicity 18. For each actual-candidate d subset the checker tests all selected-double subsets. A component with neither a hull D nor d chord must have a singleton: otherwise its k hull vertices can replace their k−1 inner double neighbors and give an independent nine. At most one component is chorded, as verified for each selection separately. Thus all eight sites are on the boundary in known cyclic order, and exactly one singleton is attached in each unchorded component. Every choice of these locations is enumerated.

**First stage.** Across 99 hull d masks, test all 8,768 hull t masks from the necessary pairwise hull pool (t is the third-largest distance), all 2,425 d attachment lists accumulated across d masks, and all optimistic angular profiles. The 1,320 single-site passing masks give 12,924 coupled instances. Earlier two-circle pruning uses only exact radius assignments. A partial inner t-edge set must sit in one of the 120 maximal meet-or-cross cliques of the 28 chords on eight convex sites; any forced edges must be in the clique. This bounds possible completions without assuming a whole clique is present. Exactly one coupled instance survives 1,891,207 search nodes and 4,432 complete leaves. Its hull d mask is 115. The checker regenerates the entire mask list and asserts the sole passing d mask, not just the number of survivors.

**New signed perpendicular-bisector test.** Suppose two distinct sites P,Q satisfy PA=PB and QA=QB for distinct A,B; the two common radii need not be equal to each other. Put AB horizontally with A on the left and positive heights to its left as an oriented line (above it). In coordinates A=(-L/2,0), B=(L/2,0), P=(0,h), Q=(0,k). The signs of h,k are the orientations of ABP,ABQ. If the signs differ, sign(k−h) is the sign of their difference in the order -1,0,+1. If they are equal and nonzero, the sign is sign(h) times sign(QA−PA); equal radii on the same side force P=Q and are impossible. Two zero heights are also impossible. Thus sign(k−h) is determined. The signs of PQA and PQB must be sign(k−h) and its opposite.

There are two further exact tests for any other site H. Write orientation signs with the stated order. First, subtract squared distances:

    (QH² + PA²) − (PH² + QA²) = −2(k−h) H_y.

When the sorted pair of assigned distance ranks on one side componentwise dominates the sorted pair on the other side, its sign or equality is determined. Comparisons of two unspecified lower distances are skipped. Check the determined sign against minus sign(k−h) times the orientation of ABH. Second, the perpendicular bisector is the line PQ: sign(HA²−HB²) is minus sign(k−h) times the orientation of PQH. Use this only when at least one of HA,HB has an exact upper rank; if both lie in the unspecified lower range, do not compare them. These are necessary conditions for realized ray signs; they also handle collinearities. The ray test loops over every admissible signature of both inner profiles and all reversed possible joining directions, as before. It can choose different realizations for different pairs. **No common-signature or oriented-matroid assumption is needed for this exclusion.**

**Second stage.** Rerun every hull t subset and every attachment assignment for d mask 115 (not only the first-stage survivor). The 128 t masks and 53 d attachment lists yield 16 single-site passing masks and 304 coupled instances. All fail after the signed perpendicular-bisector check (50,374 nodes, 717 pre-bisector complete leaves). Therefore no case can supply 18 t pairs.

Run `node verify-branching-bisector.cjs`. The phases may instead be run with argument `baseline` or `bisector`. The separate positive-control checker tests the signed-bisector identities on 2,542 exact four-site certificates, including 30,214 projection comparisons and 47,552 side-sign comparisons, on grid, parabola and deliberately collinear samples. This numerical replay is a diagnostic, while the displayed identities prove the filter.

Run `node positive.cjs` for the exact positive controls.

## Shorter independent targeted check

[An arc lemma proof and alternate targeted checker](arc-filter.md) also exclude all 304 instances of the last mask without the general bisector-coupling test.
