# Exact square-cycle width checks

For persistent liminal burning on a cycle C_n, write U for the least reveal width attaining ordinary burning time when only unburned vertices can be newly revealed, and B for its all-slots counterpart. Then:

| n | U | B |
|--:|--:|--:|
| 16 | 6 | 7 |
| 25 | 9 | 9 |
| 36 | 11 | 11 |
| 49 | 14 | 14 |
| 64 | 17 | 17 |

In particular the two rules also differ on a connected cycle. The [separate width-16 obstruction on C64](c64-width16.md) completes the last row.

The square-path comparison packet proves the finite-search reduction. On a cycle, the same tiling proof applies with odd tiles consecutive in cyclic order. Enumerate the linear spatial permutations once; after subtracting the first center modulo n they give all possible second/third offsets relative to any first center. At each fixed viable first center v and second candidate w, let D3(v,w) list all possible third centers. Use the same allowed independent size-2k superset test as for square paths: disallow any second reveal w with |D3(v,w)| > max(0,n−3k), and put an undirected edge w–x for every x ∈ D3(v,w). Condition on each first choice independently. A third center always gives a winning completion if the fourth reveal fully reveals all vertices (4k ≥ n), and if none is possible then a full square finish is impossible even without 4k ≥ n. The clipped maximum is necessary when 3k exceeds n, since infeasible second centers with empty D3 remain legal Saboteur fillers. All all-slots claims here have 4k ≥ n at both tested widths.

For the unburned-only lower certificates at n=25,36,49,64, the code gives an explicit first set at widths 8,10,13,15 respectively. It supplies a contingent second revealed set R of exactly 2k vertices for every feasible first center v, verifying that no unrevealed burned neighbor of v is added. For each compatible second choice w among R, let F include the cycle's radius-two ball about v and radius-one ball about w. Verify that R avoids D3(v,w) and |D3(v,w)|+|F ∖ R| ≤ n−3k. Consequently after propagation there remain enough fresh unburned vertices outside D3 to withhold every third center. This proves lower bounds independently of the fourth reveal. The code tests positive compatible second sets of cardinality 100 in total for n=49, and loops over all 2k revealed second positions in each branch. For n=25 and n=36 the chosen second sets avoid every valid second center directly; that is sufficient.

At n=16, the second candidate set has four vertices for every first center by circular translation of the four subset sums of {1,3}. Each is at circular distance at least six because the first two final radii are three and two. A contiguous first reveal of width six misses all these second candidates for every first choice; at width six the all-slots rule can withhold exactly four vertices at the second reveal. At width seven it cannot. In the unburned-only rule at width five use a contiguous first reveal and withhold all candidates after at most two additional vertices have burned outside that first set. At width six the Arsonist chooses any boundary vertex in the proper first reveal; at least one new neighbor is burned outside it prior to the second reveal, leaving at most three unburned withheld vertices. This forces a second candidate, and the third reveal exposes all vertices that will ever be needed. The all-slots upper bounds imply the unburned-only upper bounds at the other orders.

Prior literature: Bonato–Marbach–Marcoux–Mishura, doi:10.1016/j.disc.2026.115198; Ambrose et al., arXiv:2509.20572v2 §3, concerns paths. Repository 4140 exact P9/P16/P25, 4149 and 4153 order upper bounds, 4156 leading lower bound, and the square-path rule comparison packet use the persistent convention. Both companion exact checkers were replayed internally, and the C64 compatibility relation was reconstructed independently. No external peer review.

Run `node check.cjs` for the all-slots upper and baseline certificates; run `node c64-check.cjs` for the last unburned-only lower bound.
