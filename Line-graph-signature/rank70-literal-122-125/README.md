# Rank-70 literal toolkit: 121 through 125 and prior-factor upgrades

Let Q be a nonempty connected simple triangle-free graph of maximum degree four. Its literal expansion is a simple subcubic graph of girth at least seven equipped with a perfect matching whose pair contraction gives Q. The following guarantees concern acyclic matchings in the literal expansion, allowing local rematching; they are not claims about arbitrary abstract induced forests.

Use the [rank-68 high literal toolkit](../rank68-literal-118-121/README.md), its [eight small-factor scores](../rank68-literal-small/README.md), [strict factor 111](../rank64-literal-111/README.md) and the [proved strict factor 100](../rank58-o70-o80/README.md#the-a100-improvement). No strict factor 36 is used and no separate optional proof of 96 or 107 is assumed. All new factors are proved in increasing order.

## Split and omission conventions

At bridges the side factors sum to a. A noncut degree-four peel preserves a and the literal hypotheses. At a degree-four cut vertex x of a bridgeless quotient each of the two sides has two attachments to x. Its factors sum to a−1, and including x in either one raises that side's factor by two. Separate literal witnesses with x omitted, or the actual Shi–Xu cut gluing when the two ceilings both rise, handle all nonexceptional split rows. All proper side components have spare incidence for the inherited endpoint restrictions of 15 and 19. Exact factor feasibility is screened using connectedness, degree and Mantel.

The [bridge reserve and cut omission rules](../rank64-literal-111/README.md) preserve all earlier literal hypotheses: after deleting a pair of side-internal degree d, the k remaining components have factors totaling A−3+d−k if the old side factor was A. At a bridge 1≤k≤d≤3. When the sides' mouth pairs are omitted, restoring just the two literal bridge endpoints as a crossing pair adds one match with at most one attachment to each remaining forest. When omitting a neighbor of a degree-four cut x, k=1 at d=1 or 2 and k≤2 at d=3: a component without the other x-neighbor needs two links to the omitted vertex lest one be a bridge of the original graph. Adding x to the opposite side then creates at most one attachment. Factor 11 is a square and gives three pairs with one x-neighbor omitted. Factor 14 is a five-vertex unicycle or K3,3 and gives four with one x-neighbor omitted: choose a neighbor on the cycle in the first, or keep the opposite bipartition class and the third vertex in the neighbors' class in the second.

## Smaller strict upgrades

The exact scan leaves no bridge deficits in the following stages. The table gives every remaining cut by its two factors and records the scores from the side omitting a neighbor of x and the larger side including x.

| Factor | Target | Cut factors and certified split |
|---:|---:|---|
| 55 | 16 | (11,43): 3 + a45→13 |
| 66 | 19 | (11,54): 3 + a56→16; (14,51): 4 + a53→15 |
| 70 | 20 | (11,58): 3 + a60→17 |
| 77 | 22 | (11,65): 3 + a67→19; (14,62): 4 + a64→18; (25,51): 7 + a53→15 |
| 81 | 23 | (11,69): 3 + a71→20 |
| 88 | 25 | (11,76): 3 + a78→22; (14,73): 4 + a75→21; (25,62): 7 + a64→18; (36,51): 10 + a53→15 |
| 96 | 27 | (11,84): 3 + a86→24 |
| 107 | 30 | (11,95): 3 + a97→27; (14,92): 4 + a94→26 |

The needed 7 and 10 on a25/a36 use the exact omission ledger, not strict scores on those factors. For the final bridgeless subcubic branch use the [enhanced positive-deficit recurrence](../rank58-o70-o80/README.md#the-a100-improvement). The quotient order is between ceil((a+1)/3) and floor(2(a+1)/5), its rank is 3n−a, and all listed whole graphs have positive deficit. The exact enhanced cap works at every order except the largest subcubic orders for 77 and 107. These are treated alongside the sole exception at factor 122 below.

## One-degree-two singleton cross

Suppose a connected bridgeless simple triangle-free quotient is cubic except for one degree-two vertex p, with neighbors a,b. Suppress p to obtain a bridgeless simple cubic graph Q′; a,b were not adjacent, since otherwise the old quotient would have a triangle. The [cubic singleton-cross lemma](../rank68-literal-118-121/README.md#minimal-proof-of-the-a104-prerequisite) gives a vertex x, chosen outside {a,b}, such that Q′−{x,y} stays connected for any neighbor y of x. Indeed, if Q′ is 3-edge-connected any vertex works. Otherwise take x in a leaf blob of its 2-cut cactus, which has at least four vertices: it is a connected two-shore, of even order by cubicity, and two vertices cannot have boundary two in a simple cubic graph. Thus some vertex of that leaf lies outside {a,b}.

Take y on the literal singleton incidence of the degree-three pair x. Both x and y are old high vertices, because x is neither neighbor of p. After deleting their two old pairs the original quotient remains connected: p either subdivides the surviving a−b link, or attaches as a leaf when one of {a,b} was y. The new order and rank are n−2 and r−3 as usual. Restore only the literal endpoints of xy matched to each other; the singleton end x has no attachment and the end at y has at most one outside this match. The three cases (a,n,r)=(77,31,16),(107,43,22),(122,49,25) give connected residual (n−2,r−3)=(29,13),(41,19),(47,22). The enhanced block recurrence gives omission caps 8,12,14 there, and hence the desired 22,30,34 after the crossing match.

## Strict literal factors 122 through 125

In fact the stage at factor **121** improves its previously published score from 33 to **34**, and is proved first. Its sole bridge deficit (11,110) uses the square's three remaining pairs with its mouth pair omitted; exact reserve arithmetic gives 30 on the other side after omitting that side's mouth pair. Restore only the two mouth endpoints matched across the bridge for the final pair. The sum is 3+30+1=34.

At factor 121 the cut (6,114) is impossible: a factor-six graph is an edge, and adding x adjacent to both ends makes a triangle. The other cuts are covered by the following orientations. The omitted side has one x-neighbor removed; the included side's factor is shown after adding x. The certified split scores are validated by the small analytic rules or the exact omission ledger.

| Side to omit from | Included side's new factor | Scores |
|---:|---:|---:|
| 11 | 111 | 3+31 |
| 14 | 108 | 4+30 |
| 103 | 19 | 28+6 |
| 21 | 101 | 6+28 |
| 25 | 97 | 7+27 |
| 92 | 30 | 25+9 |
| 36 | 86 | 10+24 |
| 47 | 75 | 13+21 |
| 51 | 71 | 14+20 |
| 62 | 60 | 17+17 |

At factor **122**, the only residual is cut (11,110), handled by the square's three-pair path and the other side with x at a112→31. At factors **123, 124, 125** there are no remaining bridge or cut cases. The original block cap is sufficient at these three factors. For 121 and 122 the enhanced cap needs positive internal degree deficit, which holds at every possible subcubic order. It gives all orders at 121 and all but n=49 at 122; the one-degree-two singleton cross proves that last order. Hence every factor 121 through 125 gives 34.

Run `node verify.js | diff -u replay.txt -`. The source checks the thirteen literal factor rows, the three singleton crosses and the exact reserve/omit arithmetic. It does not generate graphs or markings.
