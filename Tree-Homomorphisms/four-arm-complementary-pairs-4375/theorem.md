# The complete two-complementary-pair spider theorem (Dec 22 2026)

**Theorem.** Let m≥3 be odd. A spider whose four pendant chains have lengths
\[
e_1,\quad m-e_1,\quad e_2,\quad m-e_2,\qquad
2\le e_1\le e_2\le m-1,\quad e_1,e_2\text{ even},
\]
dominates the m-edge path in normalized homomorphism density on every finite nonempty host. In particular the source has exactly E=2m edges. Equivalently, every four-arm spider whose arms can be paired to sum m is covered, since each complementary pair has one even member. This is a complete actual family theorem, not a restriction to a certificate architecture, not a claim for all spiders at E=2m and not a universal linear threshold.

Primary reference Behague–Crudele–Noel–Simbaqueba arXiv:2305.16542v2 Lemma 2.6, https://arxiv.org/html/2305.16542v2. The folded formulation is repository batch 4281: use folded target levels 0,…,H=(m−1)/2 and one loop at H. Each folded map lifts in two ways to the original path 0,…,m, distinguished by phase of source bipartition, and fair choice yields equal loads for reflected edges. It suffices to achieve expected folded nonloop edge loads 4, loop load 2, nonnegative folded vertex charges at all positive levels, and charge at 0 at least −4. Charges mean original source degree minus two, summed at each target level. Indeed the incident edge load at positive levels, including twice the top loop, is 8, so occupancy is (8−charge)/2≤4; the bottom incident load is 4 and occupancy is at most4 if charge≥−4. Fair lifting divides folded occupancies by two and folded nonloop loads by two, with the loop becoming the middle original edge. This is exactly the uniform edge load E/m=2 and occupancy cap2 certificate.

In this spider the hub charge is +2, the four tips have charge −1, all other charges vanish. We describe one or two explicit folded maps. The phrase “spare pairs” means half the unused even number of traversals on an arm after its basic route. They can be inserted as immediate backtracks on any edge along that route. A closed arm whose basic route ends at its hub j can instead spend its spare pairs on an excursion j down by the number of pairs then immediately back to j, provided this stays nonnegative. Each such excursion adds one backtrack pair on each of its consecutive lower edges. We will allocate demanded extra backtrack pairs explicitly. Target nonloop edge indices are their smaller endpoints, 0,…,H−1.

## Equal pairs

If e_1=e_2, map both complementary pairs as full cycles in the folded-target quotient of Z/m. Choose cyclic hub phase −e_1. In each pair walk forward e_1 edges on the cycle on the even arm and backward m−e_1 edges on the odd arm. Both end at phase0 and fold to level0. The two opposite-direction routes cover each cycle edge once, so each pair gives 2 on each folded nonloop edge and1 on the top loop. All four leaves are at0 and hub at positive level, so bottom charge−4 and all other charges nonnegative. Done.

Now e_1<e_2. Put h=e_2/2.

## Useful pair-1 route whenever hub j is even and e_1≤2j

For any even j from 1 to H satisfying e_1≤2j, pair1 sends one tip to0 and the other tip to j, by either of these choices.
- e_1≥j: even arm to0 directly, with e_1−j spare traversals; odd arm closed at j via upward route to H, one traversal of top loop, down to j. Its basic length m−2j, leaving 2j−e_1 spare traversals.
- e_1≤j: odd arm to0 by going up to H, one top loop, then down to0. Basic length m−j, leaving j−e_1 spare traversals; even arm has trivial closed route at j and e_1 spare traversals.

In either choice all spare traversal counts are nonnegative even, total j; the closed arm's spare count is at most j. Before padding this pair contributes one crossing of every edge below j, two of every edge above j (indices≥j), and one top loop. Use the closed arm for the consecutive downward excursion of half its spare count, and pad the endpoint arm on its lower-edge route.

## Case h even (one deterministic map)

Take hub j=h, which is even and 1≤j≤H. Pair2: even arm of length2j goes directly down to0 leaving j spare traversals; odd arm length m−2j takes the exact closed route via one top loop and back to j. Pair1 uses the preceding route. Thus exactly two leaves are at0 and two at j; hub charge+2 cancels the latter leaves, bottom charge−2.

Before padding, each lower edge f<j is crossed twice, every upper edge f≥j four times, and the loop twice. Total spare pairs equal j (pair1 spare j traversals and pair2 spare j traversals). Demand one extra backtrack pair on every lower edge. Pair1's closed arm spends all its spare pairs in the downward excursion from j, using just a subset of these edges. Pair2's closed arm has no spare. Allocate the remaining demanded pairs between the two arms ending0 in their specified spare counts; each traverses every lower edge, so any allocation works. Exactly every edge attains its target load. This proves the theorem in this case.

## Case h odd and h<H (average two maps)

As e_1<e_2, h≥3. Let j_-=h−1, j_+=h+1; both are even, with 2≤j_-<j_+≤H, and e_1≤2h−2=2j_-.

For each of j=j_-,j_+ take hub at j and call the other even level k. Pair1 uses the even-hub route above, valid for both j. Pair2 even arm length 2h goes directly down to0 leaving 2h−j spare traversals. Pair2 odd arm length m−2h goes from j up to H, traverses the loop once, goes down to k. Its route length is m−j−k=m−2h exactly, so no spare. In each map, two leaves are at0, one at its own hub j, and one at the other hub k. Thus folded charges are −2 at bottom, +1 at j, −1 at k, zero elsewhere. Fairly average the two maps; all positive-level expected charges are zero.

Before padding, in either map lower edges with index f<j_- have load2; the two middle edges j_-≤f<j_+ have load3; upper edges f≥j_+ have load4; top loop has load2. To check the middle counts: in the j_- map the pair1 top route crosses them twice and pair2 odd route once. In the j_+ map the two endpoint arms cross them once each and pair2 odd route once. Each map has total spare traversals j+(2h−j)=2h, i.e. h spare pairs.

Demand the following additional backtrack counts:
- j_- map: one pair on every f<j_- and one additional pair on f=0 (h pairs total).
- j_+ map: one pair on every f<j_- except f=0, and one pair on each of the two middle edges (h pairs total).
All other demanded pairs are zero. Their mean adds two crossings per lower edge and one per middle edge, as required. Pair1's closed arm in either map has at most j/2 spare pairs; its downward excursion from j fits the demanded edges, since all edges directly below j other than possibly edge0 are demanded and j≥2. It never reaches edge0 (excursion length ≤j/2<j). Allocate each remaining demanded pair to one of the two arms ending0 using its specified spare count; both endpoint arms traverse all nonloop edges below their own hub, and all their demanded padding is below that hub. This makes the average exact. No top-loop padding is needed.

## Boundary case h=H odd (average two maps)

Now m=2H+1, e_2=2H, pair2 odd arm length1. Since e_1<e_2, H≥3. Let j_-=H−1 even, j_+=H odd. At j_- use pair1's even-hub route (e_1≤2H−2=2j_-), pair2 even arm directly down to0 (spare H+1 traversals) and its odd arm directly up to H (one step, no loop). Pair1's top route uses one loop. This map has total spare traversals 2H.

At hub H, pair2 even arm goes once over top loop then down to0 (length H+1, spare H−1); odd arm one step to H−1. For pair1:
- e_1≤H+1: odd arm directly down to0 (length H, spare H+1−e_1); even arm closed at H by two top-loop traversals (spare e_1−2).
- e_1>H+1: even arm to0 via one top loop then straight down (length H+1, spare e_1−H−1); odd arm closed at H via one top-loop traversal (spare 2H−e_1).
All spare counts are nonnegative even, and pair1 has H−1 spare traversals. Pair1's closed arm has at most H−1 spare traversals. This map has three top loops (one pair2 and two pair1) and total 2H−2 spare traversals.

Each map has leaf distribution two at0, one at its own hub, one at the other hub. Average charges cancel as in previous case. Before padding both maps have load2 on lower edges f<H−1 and load3 on the single middle edge f=H−1 (two downward/top routes plus pair2 length1 crossing). Their loop counts are1 and3, hence average2. Demand in j_- map one extra pair on every f<H−1 and an additional pair on f=0 (H pairs total); in H map one pair on every f<H−1 except f=0 and one pair on middle edge H−1 (H−1 pairs total). Their mean corrects every nonloop edge. Pair1 closed arm spends its spare pairs in consecutive downward excursion from own hub; its length ≤j_-/2 or (H−1)/2 respectively, so it stays in the demanded edges and never reaches edge0. Distribute remaining extra pairs over the two arms ending0, which traverse every demanded lower edge for their own map. This is exact and completes proof.

## Reproduction and scope

A deterministic/exactly two-map certificate is thus explicit for every parameter pair. The special odd-root boundary treatment is needed when e_2=m−1≡2 mod4; it does not assume a nonexistent level H+1. For fixed m, every arm length is at most m−1, all four original terminal chains may be short, and there are only four leaves. Prior 4147 needs E≥48m and aggregate reach ≥16m; prior 4239 requires E≥12(1+S)m; 4243 requires at least two bare terminal stems of length ≥m−1, which generic complementary pairs lack. Prior 4248 signed-depth one-sweep architecture has different layer profile guards. This theorem does not claim those other methods cannot ever cover selected instances.

No priority claim or external review. Independent cold audits reconstructed all parity, route and padding cases. Companion exact checker passed 22,612 profiles and 6,684,168 direct traversals; a separately authored cold replay passed all 73,150 even pair profiles for odd m=3..151, 24,728,956 traversals. The proof is constructive, not dependent on these finite tests.