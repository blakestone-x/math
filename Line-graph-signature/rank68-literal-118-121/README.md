# Rank-68 toolkit: strict literal factors 118 through 121

Let Q be a nonempty connected simple triangle-free graph of maximum degree four. Its literal expansion is a simple subcubic graph of girth at least seven with a perfect matching whose pair contraction gives Q. We prove that factor a=4n(Q)−m(Q)−1 in {118,119,120,121} guarantees **33** acyclic matching edges. The only previously optional ingredient used is a104→29, now proved here from the inherited toolbox alone.

## Exact bookkeeping and gluing

Use the [rank-66 literal toolkit](../rank66-literal-115-117/README.md#strict-literal-factors-115-through-117) with ordinary bridge, cut and degree-four peel. The underlying old score table is unchanged: no strict a100, a107 or a111 is used. At a bridge the side factors sum to a, and at a degree-four cut vertex x in a bridgeless quotient they sum to a−1. Each then meets x twice, so adding x on either side increases that side's factor by two. Use separate literal witnesses when they suffice with x omitted, or the ordinary actual Shi–Xu cut gluing if both ceilings rise and their previous sum was one short. Every proper side component has spare incidence for the earlier small a15/a19 restrictions. The verifier tests all possible factor splits by connectedness, degree at most four, and Mantel.

The [two omission rules of factor 111](../rank64-literal-111/README.md#cut-side-omissions) are used, not its numerical score. When a pair of internal degree d is omitted from a side of factor A, its k remaining components have factors summing A−3+d−k. At a bridge mouth 1≤k≤d≤3. After choosing the new literal match across the bridge, reintroduce only its two original bridge endpoints, not their old mates. Each restored endpoint has at most one further edge into its side's literal matching forest. Thus the two post-omission witnesses and the crossing edge glue, gaining one. At a cut of a bridgeless quotient, omit one x-neighbor on one side: d=1 or 2 leaves it connected; d=3 leaves at most two components; otherwise a component not containing the other x-neighbor would have just one incidence to the omitted vertex, a bridge of the original graph. It now attaches at most once to the side containing x. The exact reserve and omit tables use these conditions. A factor-11 side is a square from the degree and Mantel inequalities; a factor-14 side is a five-vertex unicycle or K3,3. As in the previous toolkit, these give three or four respectively with one x-neighbor omitted.

## Minimal proof of the a104 prerequisite

Factor 104 has no remaining bridge deficit in the inherited table. Its four remaining cut cases are (11,92), (14,89), (29,74), and (48,55). Include x on the larger side, giving respectively a94→26, a91→25, a76→21, and a57→16. On the smaller side omit one x-neighbor to obtain respectively 3,4,8,13, from the square, the factor-14 observation, or the exact omission table. These repairs all give 29 without requiring any other optional factor.

For a104 the original subcubic block recurrence gives 34,33,31,29,29,29,29,28 over increasing orders; only n=42 is short, and it is cubic. Both this case and the analogous n=48 cubic case at a119 are repaired by one singleton cross:

In a simple connected bridgeless cubic graph there is a vertex x such that deleting it and any neighbor y leaves the graph connected. If there is no 2-cut, a disconnection would split the four outgoing incidences into two cuts of two, impossible. Otherwise choose x in a leaf blob of the [2-cut cactus incidence tree](../universal-marked-cycle-transfer.md). A disconnection again splits into exactly two sides, each of cut two. Each has one incidence to x and one to y, since otherwise xy itself is a bridge. Hence x,y belong to the same blob by their three edge-disjoint paths. The two cut pairs belong to distinct cactus cycles, since their two edges at x cannot themselves be a 2-cut in a bridgeless cubic graph. This contradicts the chosen blob being a leaf.

The three external literal incidences at x split 1+2 across its matched endpoints. Choose y at the singleton incidence and omit the two entire old pairs. The connected residual quotient is (n,r)=(40,19) at a104 or (46,22) at a119, after losing five links and rank three. It has positive degree deficit. The [enhanced literal block cap](../rank58-o70-o80/README.md#the-a100-improvement) permits at most 12 or 14 omitted pairs, respectively. It uses positive-deficit cyclic blocks and the six-pair rank-three literal base, not a score at a100. Restore only the literal endpoints of xy matched to one another. The singleton endpoint at x has no further incidence, and the chosen endpoint at y has at most one. This yields 40−12+1=29 or 46−14+1=33. This proves a104 from the preceding ordinary toolkit and supplies the only cubic exception at a119.

## Strict literal factors 118 through 121

At a120 and a121 the exact split table leaves no bridge or cut residual, and the original subcubic cap suffices. At a119 there are no bridge residuals. The only cuts are (11,107),(29,89),(44,74),(48,70). Include x with the larger side at factors 109,91,76,72 giving 30,25,21,20; on the smaller side omit one x-neighbor for 3,8,12,13. The sole subcubic shortfall was the cubic endpoint settled above.

For a118 the five bridge residuals after adding a104 are:
- (11,107): omit the square's mouth pair and keep the remaining three as a path. On the other side the exact reserve table gives 29 after omitting its mouth pair, using a104 in the degree-one case. The crossing match gives 33.
- (29,89), (44,74), (48,70), (59,59): omit both mouth pairs and use the exact reserve scores 8+24, 12+20, 13+19, 16+16 respectively. The crossing match gives the remaining pair.

At an a118 cut (6,111), the factor-six side is an edge, so x touching both its endpoints would make a triangle. For all other cut deficits the table gives A (the side omitting a neighbor) and B (the other side before adding x). The scores are the exact omission guarantee and the score at B+2. The square and factor-14 rows use the analytic small-side rules instead of numeric omission.

| A to omit from | B to include x in | Scores |
|---:|---:|---:|
| 11 | 106 | 3+30 |
| 14 | 103 | 4+29 |
| 100 | 17 | 27+6 |
| 21 | 96 | 6+27 |
| 25 | 92 | 7+26 |
| 89 | 28 | 24+9 |
| 29 | 88 | 8+25 |
| 85 | 32 | 23+10 |
| 36 | 81 | 10+23 |
| 40 | 77 | 11+22 |
| 74 | 43 | 20+13 |
| 44 | 73 | 12+21 |
| 70 | 47 | 19+14 |
| 48 | 69 | 13+20 |
| 66 | 51 | 18+15 |
| 55 | 62 | 15+18 |
| 59 | 58 | 16+17 |

Finally, every possible bridgeless subcubic a118 quotient has positive degree deficit, since 2(118+1)−5n≥3. The enhanced prior cap gives at least 33 in each subcubic order, including the two last orders missed by the plain cap. The exact verifier prints the split tables, the subcubic caps, the two singleton-cross checks and the reserve/omit guarantees. Run `node verify.js | diff -u replay.txt -`. It uses no host graphs or marked-layout census.
