# Rank-80 literal toolkit

Let Q be a nonempty connected simple triangle-free graph of maximum degree four, obtained by contracting a specified perfect matching in a simple subcubic graph L of girth at least seven. Put a = 4n(Q) − m(Q) − 1. All bounds below count acyclic matching edges in L, allowing a change of partners.

Use the [rank-76 literal table and score-aware block proof](../rank76-literal-131-136/README.md#strict-literal-factors-131-through-136), and [rank-78 scores at factors 135, 136 and 137](../rank78-literal-134-139/README.md#rank-78-toolkit-strict-literal-factors-134-through-139). The current estimates do not use the rank-78 order-sensitive factor-25 cap, the rank-78 new scores at 109 or 120, or the [uniform improved literal bound](../linear-high-order-bound/README.md).

## Common argument

Use the [earlier factor-split conventions](../rank70-literal-122-125/README.md#split-and-omission-conventions): a degree-four noncut peel preserves a, and a bridge splits a as x+y. In a bridgeless graph a degree-four cut vertex z has two links to each shore, with their factors adding to a−1. Restoring z on a shore raises its factor by two. If the two raw Shi–Xu ceilings both rise and the separated total was one short, their actual forests can be glued at z unless separate forests already suffice. Other unresolved cut rows omit one neighbor of z in a chosen shore and use z on the other. If the omitted neighbor has degree d there, the new factors add to A−3+d−k, where k=1 for d≤2 and k≤2 for d=3; at most one surviving contact to z allows both literal witnesses to glue. One of the two neighbors of z in a factor-14 order-five unicycle is on its cycle, and removing it leaves four pairs; for the only other factor-14 shape K3,3, the two neighbors are in the same part and removing that part's two vertices also leaves four. The factor-6 cut shore is a single edge, so two contacts to z would make a triangle. A singleton cut shore is impossible in a simple quotient.

The bridgeless subcubic step uses the existing positive-deficit block recurrence with earlier literal scores. At the tabulated exceptional orders use the [one-/two-low singleton-cross lemma](../rank72-literal-124-125/README.md#score-aware-block-cap-and-singleton-crosses) and its [three-low extension](../rank74-literal-127-129/README.md). Suppress the at most three degree-two vertices and select a high vertex from a suitable cactus leaf blob, avoiding affected endpoints. Delete its old pair and the old pair of its neighbor on the singleton literal incidence. The remaining quotient is connected of order n−2 and rank r−3. After taking the residual forest, introduce just the two crossing endpoints as a fresh match; it attaches at most once. A cubic input uses the same argument without any suppression. The cap tests and omission scans use only the earlier literal scores before inserting the score under proof.

## Smaller prerequisite upgrades

Factors 72, 83, 94 and 105 give respectively **21, 24, 27 and 30**. The only remaining bridge is (11,61) at factor 72. Omit the old mouth pair of each side, keeping three pairs on the square. The large-side reserve scan gives at least 17 across 165 exact factor decompositions of the remainder. Restoring the literal bridge mouths as a new pair gives 21; no subsequent bridge deficit remains.

The following ordered pairs are (A, B+2), where A omits one cut-neighbor and the opposite side B restores z. In each case the checker gives the two valid literal counts.

| Factor | Remaining cut repairs |
|---:|---|
| 72 | (11,62), (14,59), (21,52), (25,48), (43,30), (32,41) |
| 83 | (11,73), (14,70), (65,19), (21,63), (25,59), (32,52), (39,45) |
| 94 | (11,84), (14,81), (25,70), (65,30), (32,63), (43,52) |
| 105 | (11,95), (14,92), (25,81), (39,67), (43,63) |

The only remaining subcubic positions are (29,15), (33,16), (38,20), (42,21) in (n,r) notation, with one, three, zero, and two low vertices respectively. The singleton cross leaves (27,12), (31,13), (36,17), (40,18) with caps 7, 8, 10, 11; adding the crossing yields the four stated scores.

## Strict literal factors 138 through 142

Factors 138, 139, 140, 141 and 142 each give **39**. Beyond the ordinary bridge and cut estimates, only six cut rows at 138 remain: (11,128), (14,125), (120,19), (21,118), (25,114), (109,30), in the (A, B+2) notation above. They supply 3+36, 4+35, 33+6, 6+33, 7+32, and 30+9. There is no bridge exception.

The only remaining subcubic rows are (55,27) at factor 138, (56,29) at 139, and (56,28) at 140. These have three, zero, and two low vertices. The singleton cross leaves respectively (53,24), (54,26), and (54,25), whose omission caps are 15, 16 and 16. Thus the crossing gives 39 in each case. No special motif or case remains at 141 or 142.

Run `node verify.js | diff -u replay.txt -`. This checks bounded split and cap arithmetic; it enumerates no graph or marking layouts.
