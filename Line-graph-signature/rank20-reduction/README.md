# Rank 20: analytic reduction to eight explicit short-seed orders

**Scoped result.** The lower construction gives (f(20)\ge10). Using the [exact rank-19 theorem and its stronger unit witness](../rank-nineteen-exact-max.md), the conjectured unrestricted upper bound at cyclomatic number 20 reduces to proving a **nine-edge acyclic matching** in every connected simple bridgeless cubic seed on ordinary order $O\in\{12,14,16,18,20,22,24,26\}$ after (19-O/2) distinct links are subdivided once. The proofs below close orders 12 and 14 as well. The unrestricted upper bound remains open in this packet.

Here (f(c)) is the maximum adjacency signature of the line graph over finite connected simple roots of cyclomatic number (c), as in [Paone–Paone Conjecture 5.4](https://aletheia-technologies.it/research/line-graph-signature-beyond-the-2-core/reader/). The [Paone amplifier theorem](https://aletheia-technologies.it/en/research/unbounded-signature-line-graphs/reader/) gives (F_9) on 86 vertices and 104 edges with inertia ((57,0,47)); hanging a square by a bridge gives 90 vertices, 109 edges and inertia ((59,1,49)) by the [even-rank attachment theorem](https://aletheia-technologies.it/research/line-graph-signature-beyond-the-2-core/reader/). This is rank 20 and signature 10. The supplied exact rational-inertia replay reproduces (59,1,49).

## Bridges

Use the same unrestricted [cubic branch relaxation and forest lemma](https://github.com/blakestone-x/math/blob/1dd26470ca6bd5836ef72b6b3bc01052a48efb1b/Line-graph-signature/forest-bounds.tex): for a connected simple original root of rank 20, any qualifying acyclic matching of size (h=9) in its cubic expansion (C) gives (s(L(G))\le20-1-9=10). This reduction retains arbitrary original trees, subdivisions and synthetic cubic-split incidences, and does not reverse the sufficient matching implication.

Any even/even bridge split has positive ranks summing to 20 and therefore gives (f(a)+f(b)=10) by the established smaller even exact values (at most 18) and the [bridge/one-vertex separator theorem](https://github.com/blakestone-x/math/blob/a51be32f81f76705ea09768b00d0631257b7f600/Line-graph-signature/separator-signatures.md), including a synthetic splitting edge. If no such split occurs, all bridge sides are odd by parity. If there is a non-loop bridge, remove all bridges to obtain their block tree. For a block of internal rank (p) and (t) incident ports, the (t) outgoing branch ranks are odd and sum to (20-p); thus (p+t) is even. In the direction of the far side of a fixed non-loop bridge one branch contains at least three cycles: under a cubic bridge split rank one means a singleton loop leaf by degree sum. Every other branch has at least one cycle. Therefore (2\le p+t\le18).

As in the [full rank-18 bridge reduction](https://github.com/blakestone-x/math/blob/d163ecdf574b3e57ea34b7449a6ac773568943ec/Line-graph-signature/rank-eighteen-reduction.md#cubic-expansions-with-a-non-loop-bridge), rank-zero singleton blocks have (p+t=3) and cannot occur. An old singleton loop block has (p+t=2) and needs no matched edge. In a nontrivial block every port is degree two, and a double at a port would force either a bridge inside that block or the whole two-vertex double block with (p+t=3), impossible. Complete each port by attaching a loop leaf. This gives cubic rank (r=p+t\in\{2,4,6,8,10,12,14,16,18\}) and only loop-leaf bridges. The actual witness theorems for [small even block ranks](https://github.com/blakestone-x/math/blob/66eddb1c5080dfebd45f3496e32ab6b7abe04995/Line-graph-signature/exact-rank-fourteen.md#the-block-matching-certificate), [rank 14](https://github.com/blakestone-x/math/blob/66eddb1c5080dfebd45f3496e32ab6b7abe04995/Line-graph-signature/rank14-loop-only.md), [rank 16](https://github.com/blakestone-x/math/blob/1dd26470ca6bd5836ef72b6b3bc01052a48efb1b/Line-graph-signature/rank-sixteen-exact-max.md) and the [constructive rank-18 unit branch](https://github.com/blakestone-x/math/blob/d163ecdf574b3e57ea34b7449a6ac773568943ec/Line-graph-signature/rank-eighteen-exact-max.md) give ((p+t-2)/2) acyclic qualifying matched edges and select no artificial loop vertices. For (b) blocks their sum is ((20+2(b-1)-2b)/2=9). The union induces a forest because no original bridge can lie on one of its cycles. **The scalar value (f(18)=9) alone would not close this bridge branch**; the stronger eight-edge witness is used.

## Loop-only unit graph and local reductions

If the bridges are all loop leaves (including none), the usual compression deletes loop vertices and contracts double pairs to produce a simple connected bridgeless subcubic (U) with degrees two and three. The [compression and matching lift](https://github.com/blakestone-x/math/blob/66eddb1c5080dfebd45f3496e32ab6b7abe04995/Line-graph-signature/exact-rank-fifteen.md#separator-reduction-and-the-central-graph) is unchanged: parallel links after compression would give a tiny whole component or a non-loop bridge, and the selected upstairs adjacency maps into the selected unit forest. For (O) ordinary and (R) unit vertices, (O+2R=38), so (R=19-O/2) and (|V(U)|=19+O/2). For (O=0), the 19-cycle has a nine-edge acyclic matching by pairing 18 consecutive vertices. For (O\ge28), its order is at least 33, and [Fürst–Rautenbach, Theorem 2](https://arxiv.org/pdf/1710.10076) gives $\lceil 33/4\rceil=9$ with none of the small exceptional components. Thus the high-order threshold is 28 ordinary vertices, not 26.

Otherwise suppress unit chains. The cubic seed is loopless, since a loop at an ordinary vertex would leave its third incidence a bridge. Whenever two consecutive units can be removed from a chain leaving simplicity, connectivity and bridgelessness are preserved, and fictitious rank drops by two to 18. Use its eight-edge witness. When undoing the reduction, replace a matched collapsed edge by the two outer edges of the restored three-edge path, or add its central edge if the collapsed edge was unmatched. This only subdivides a selected forest edge, attaches a path once, or inserts an isolated edge, giving nine. In the irremovable case single-link bundles have chain length zero or one; double-link bundles have lengths ((0,1),(0,2),(1,1)). Any greater length is removable, and a length-two chain can only be protected against zero by a zero companion. A triple bundle requires (O=2), would carry at most four units, and cannot accommodate (R=18). For (O=4,6,8), no triple exists and the total capacity is (3O/2<R).

Every remaining doubled-bundle type is handled by the [exact same rank-18 nonsimple local graph replacements](https://github.com/blakestone-x/math/blob/d163ecdf574b3e57ea34b7449a6ac773568943ec/Line-graph-signature/rank-eighteen-reduction.md#nonsimple-seeds). These proofs are matching transfers, independent of the old numerical target: the module has two ports, connected exterior, and distinct outside endpoints because (U) is bridgeless and much larger than the tiny isolated exceptions. The ((0,1))-triangle with nonadjacent exterior endpoints is replaced by an edge; if its exterior endpoints are adjacent, the prescribed five-vertex module instead becomes a one-unit path, so no parallel edge is introduced. The ((0,2)) and ((1,1)) modules likewise become one-unit paths. In every case the degree/order/rank changes lower fictitious rank by two, now from 20 to 18, preserving connectedness, simplicity and bridgelessness, and the explicit endpoint rules gain one matching edge on undoing the substitution. Thus rank-18's stronger eight-edge unit theorem, not its numerical signature alone, closes all nonsimple and long-chain branches.

## Exact remaining orders and the order-10 analytic closure

The reduction first leaves simple bridgeless short seeds at (O=10,12,14,16,18,20,22,24,26). For (O=10) there are 15 links and (R=14) marks, so exactly one link (ab) is unmarked. Delete it; bridgelessness gives a connected spanning subgraph using only marked links. Choose a spanning tree of that marked subgraph, rooted at (a). Match each of the nine nonroot ordinary vertices to the unit subdividing its tree edge to its parent. These nine matched units are distinct. The only unmarked direct adjacency meets the unselected root (a), and all other possible non-tree links are subdivided through unselected units. Therefore the selected endpoint graph is a subgraph of the subdivided tree and is a forest. There is no finite search at order 10.

The initial simple-short table (before any further port or motif filtering) is:

| Ordinary vertices (O) | Seed links | Distinct once-subdivided links | Target |
|---:|---:|---:|---|
| 12 | 18 | 13 | 9-edge acyclic matching |
| 14 | 21 | 12 | same |
| 16 | 24 | 11 | same |
| 18 | 27 | 10 | same |
| 20 | 30 | 9 | same |
| 22 | 33 | 8 | same |
| 24 | 36 | 7 | same |
| 26 | 39 | 6 | same |

The first exact replay below is ordinary order 12: the pinned [rank-18 low-order generator](https://github.com/blakestone-x/math/blob/d163ecdf574b3e57ea34b7449a6ac773568943ec/Line-graph-signature/rank-eighteen-reduction.md#exact-check-at-ordinary-orders-10-and-12) gives 85 unfiltered simple connected cubic isotypes. The conservative raw budget is (85\binom{18}{13}=728,280) marks (some seeds could be excluded by a proved separator; do not assume such a filter without documenting its adjacencies and caps). Its prior witness data used 11 marks and target eight, not 13 marks and target nine. No checked rank-18 count covers the new cases just because the underlying seed order is the same.

The already checked two-/three-port profile **lifts** have an ambient-rank-independent meaning when the local marking cap and interface hypotheses hold. Those with rank drop two can now use rank-18's eight-edge witness, and those with drop one can use the companion rank-19 **eight-edge unit** witness (not merely (f(19)=10)). But the old domain coverage at a given rank does not transfer automatically: the new (R) changes how many marked internal links a side can carry. For example at order 20 the 10+10 two-cut has nine marks overall; the older cap-three at order ten does not settle a 4/5 internal split. At order 26, the 12+14 two-cut can put three or more internal marks on the smaller side, beyond the older cap-two there, and a 13+13 three-cut can leave more than one mark on both sides against the older thirteen-side cap one. These are **gaps in reusing specific profiles**, not matching counterexamples. The remaining orders and any additional port-cap gaps are not settled here.

## Exact closure of orders 12 and 14

**Order 12.** The pinned breadth-first canonical generator returns 85 connected simple cubic seeds. Independent literal deletion excludes exactly four with a bridge. Every one of the 81 retained seeds has exactly `C(18,13)=8,568` markings. For all **694,008** masks the solver emits the 18 distinct endpoints of a nine-edge acyclic matching. The independent auditor builds the decorated graph from the input seed and mark mask, checks that the induced endpoint graph is a forest, then recovers a perfect matching by repeatedly pairing a leaf with its unique neighbor. It verifies all masks without relying on the solver's matching choices or forest components.

**Order 14.** The prior two-port certificates at the smaller 4- and 6-vertex shores cover every 2-edge cut at this order, using their full internal mark caps. In 3-edge-connected seeds, any marked triangle uses the prior triangle-port transfer with the stronger rank-18 witness. If a triangle is sterile, its neighbors are distinct by the diamond argument. Contract just that triangle to get a simple bridgeless order-12 core. Keep the 12 common marks, add one artificial spoke mark and use the just-proved order-12 nine-edge theorem. The [absorption lemma](../rank18-sterile-triangle-absorbs-spoke-subdivision.md) lifts the matching. In a remaining triangle-free 3-edge-connected seed, any nontrivial 3-edge cut has a 5- or 7-vertex smaller shore, covered by the full internal caps on those sides in the [portable port proofs](../rank-eighteen-port-refinement.md) now with the new eight-edge rank-18 input. Thus only triangle-free cyclically-four-edge-connected seeds remain.

The exact O14 census has 509 connected cubic simple seeds, 110 triangle-free and exactly **84** satisfying the remaining cut restrictions. Of these, nine have no square and 75 are square-bearing. An independent audit verifies exact seed membership, disjointness, and every literal deletion of one, two or three links for the retained rows. Each of the 84 seeds supplies `C(21,12)=293,930` masks. All **24,690,120** are covered, with no pentagon, square or other mark-pattern filtering within this residual. Both the direct solver and the independent leaf-pairing verifier completed each of eight fixed selectors with no unresolved case.

The unrestricted rank-20 upper bound is now reduced to exact ordinary orders **16, 18, 20, 22, 24 and 26**, with **11, 10, 9, 8, 7 and 6** marks respectively. No claim is made for their unresolved cases.

## Reproduce the low-order certificates

```sh
python3 verify_rank20_witness.py
g++ -std=c++20 -O3 -Wall -Wextra -pedantic verify_o12.cpp -o verify12
g++ -std=c++20 -O3 -Wall -Wextra -pedantic audit_o12.cpp -o audit12
./verify12
./audit12

g++ -std=c++20 -O3 -Wall -Wextra -pedantic verify_o14.cpp -o verify14
g++ -std=c++20 -O3 -Wall -Wextra -pedantic audit_o14.cpp -o audit14
for j in nosquare 0 1 2 3 4 5 6; do
  (ulimit -Sv 184320 -t 40; timeout -k 1 50 ./verify14 "$j")
  (ulimit -Sv 184320 -t 40; timeout -k 1 50 ./audit14 "$j")
done
sha256sum -c receipts-SHA.txt
python3 audit_o14_partition.py
```

The binary files are deterministic streams of 32-bit native endpoint masks (the pinned hashes are little-endian). They are regenerated, not checked into this branch. The independent audit checks their actual graph property, not just their hashes. Keep assertions enabled. The O14 metadata-only source regenerates `o14-census.txt` if desired.
