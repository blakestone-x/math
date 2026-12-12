# Rank 74 ordinary order 72: cotrees and one deep 23-shore

**Theorem.** Let K be a simple connected bridgeless cubic graph on 72 ordinary vertices, of ordinary girth at least six. Subdivide any 37 distinct ordinary links once, obtaining the unit graph U of cycle rank 74. Then U has an acyclic matching of at least **36 edges**. The constructive input is [rank 72, with 35 edges](https://github.com/blakestone-x/math/blob/a7e1533a59a4b751e44fb5640e957a512dd101b6/Line-graph-signature/rank-seventy-two-exact-max.md).

## Transfers and ordinary cotrees

Use the bare-hexagon transfer, the [universal marked-cycle transfer](https://github.com/blakestone-x/math/blob/a7e1533a59a4b751e44fb5640e957a512dd101b6/Line-graph-signature/universal-marked-cycle-transfer.md), and the adjacent-mark transfer from the [rank-70 O70 proof](https://github.com/blakestone-x/math/blob/a7e1533a59a4b751e44fb5640e957a512dd101b6/Line-graph-signature/rank70-o70/README.md), with constructive rank 72 in every rank-drop child. They handle positive reached excess and leave the decorated graph with girth at least seven. Any marked ordinary link outside all ordinary two-edge cuts is disjoint from other marked links in the remaining case.

In a maximum matching maximizing ordinary exposure, the remaining case has all units matched and the exposed set S independent. Let t=|S|=d. As in the [rank-72 ordinary ledger](https://github.com/blakestone-x/math/blob/a7e1533a59a4b751e44fb5640e957a512dd101b6/Line-graph-signature/rank72-o72-o86/README.md#zero-excess-shore-ledger), the deficiency has the parity of 37 and at most floor(37/3): every Tutte–Berge odd component has cut at least two, and each with cut two contains a subdivision vertex, since an odd set of cubic vertices has odd cut. Thus t is 1, 3, 5, 7, 9, or 11. The maximum matching has h=(109−t)/2 pairs, so the allowed feedback loss is (37−t)/2.

Put J=K−S, so m(J)−n(J)=36−2t. Use the [global ordinary cotree and deep-dimer framework](https://github.com/blakestone-x/math/blob/a7e1533a59a4b751e44fb5640e957a512dd101b6/Line-graph-signature/rank70-o70/README.md#ordinary-framework-and-exact-profiles). With F=max_X(k+p−|X|), where k is the number of components of J−X and p the number of odd-rank components, the ordinary feedback cap is (36−2t+F)/2. Thus F≤t+1 suffices. A minimal maximizing partition has induced parts, a simple compression with links only between odd-rank parts, and any tree part is unsplit and has order at least five. The hexagon distinct-port filter and small ordinary girth/cut bounds are the same as in that proof. Its local cap C(o,r) is reproduced in the checker. If the partial caps exceed the half-rounded rank sum by E and the compression has cycle rank ρ, independent deep savings on (F−t−1)/2+E+ρ eligible parts suffice. The same fully retained cut-two parts of orders 14, 18, 22 and 26 and cut-three parts of orders 15 and 19 supply a unit saving each. This geometry and availability result is independent of the total mark count.

The ordinary profile check has 1,177 raw profiles and keeps 1,092. Exactly fifteen miss the target by one. In every one, |X|=0, so these parts are actual ordinary components of K−S. In particular no matching pair or selected cross link joins two different components. A marked link to S belongs to the component of its ordinary matching partner.

## Scoped unit arithmetic

For each of the fifteen profiles only, distribute 37 matched units. A part with ordinary order o and boundary b takes s units with 0≤s≤o and s≡o mod 2. Its connected literal quotient has n=(o+s)/2 pairs, m=(2o+s−b)/2 edges, and a=4n−m−1. Its endpoint graph is simple subcubic of girth at least seven, so the quotient is simple triangle-free of maximum degree four. The ordinary boundary is positive, giving 2n−m=(s+b)/2>0; in particular the exceptional four-regular low-factor cases do not occur. We take the smaller of the ordinary projected cap (including its established deep saving when eligible) and the literal loss using [AMT](https://doi.org/10.1002/jgt.1028), [Shi–Xu](https://doi.org/10.1002/jgt.22104), and the named earlier strict scores already used in the [rank-72 exact ledger](https://github.com/blakestone-x/math/blob/a7e1533a59a4b751e44fb5640e957a512dd101b6/Line-graph-signature/rank72-o72-o86/verify.js). Including a literal witness that rematches its endpoints is safe because the distinct component endpoint graphs do not meet or have cross edges. Equal ordinary parts are sorted by unit count, without losing any allocation up to permutation.

The check has exactly **1,745** candidate unit tuples across those profiles. Every one passes directly except t=3 with

| Ordinary order | K-cut | Matched units | Available loss before final repair |
|---:|---:|---:|---:|
| 12 | 4 | 8 | 3 |
| 23 | 3 | 13 | 6 |
| 34 | 2 | 16 | 9 |

These three losses sum to 18 but the budget is 17. The last shore's (n,m,a) is (25,41,58), and raw Shi–Xu gives at least 16 pairs, hence loss nine. No general improvement at literal factor 25 is asserted or needed.

## Why the deep 23-shore proof needs only five dimers

Use the [published deep 23-three-shore argument](https://github.com/blakestone-x/math/blob/a7e1533a59a4b751e44fb5640e957a512dd101b6/Line-graph-signature/rank66-o68-o70-split/deep-23-three-shore.md). The earlier application had six internal ordinary–ordinary matching pairs, but its proof needs only five. Here their number is (23−13)/2=5. The only two uses of that count are:

1. Trim the possible single pendant vertex. Forbid it, if present, and the core's boundary owners. There are at most three forbidden vertices, so some ordinary dimer D avoids all of them. It lies between two degree-three vertices of the core. The same connectivity and cotree proof after deleting D applies: the reduced core has rank eight and only the possible obstruction consisting of a 6-cycle and a rank-seven order-15 side, joined by a bridge. In that obstruction all three original boundary owners lie on the 6-cycle, and both ends of D attach there.
2. In the obstruction, at most three of the other dimers touch the 6-cycle. If the bridge is used as a dimer then only two dimers can be internal to the remaining five ring vertices; otherwise at most three are internal to the ring. None of the other dimers uses either endpoint of D. Thus among the five original dimers, at least 5−1−3=1 lies entirely in the order-15 side. Choose it as D′. It is deep because all three ports lie on the old ring. An obstruction for D′ would again have a 6-cycle with those three ports. It would share at least four old ring edges because each port has internal degree two. A nonempty symmetric difference would be an even-degree edge set of size at most four in a graph of girth six, impossible. So the ring must be the original one; but it now has both links to the retained ends of D and cannot be joined to the rest by one bridge. Contradiction.

Thus one of the two dimer deletions leaves a connected rank-eight core with an even cotree, so four ordinary feedback vertices besides the dimer suffice. The two ordinary dimer endpoints project to deletion of just one matching pair, making the projected loss at most five in the middle shore. A trimmed leaf cannot add a cycle. The combined loss is 3+5+9=17 and leaves 36 pairs.

Run `node verify.js | diff -u replay.txt -`. The replay uses only ordinary profile arithmetic, simple compression feasibility and the 1,745 unit tuples on the fifteen isolated profiles. It does not generate any ordinary host or marking layout.
