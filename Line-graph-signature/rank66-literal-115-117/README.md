# Rank-66 toolkit: strict literal factors 115 through 117

## Strict literal factors 115 through 117

Let Q be a nonempty connected simple triangle-free graph of maximum degree four, with its literal expansion: a simple subcubic graph of girth at least seven equipped with a perfect matching whose pair contraction gives Q. Each factor a=4n(Q)−m(Q)−1 in {115,116,117} guarantees **32** acyclic matching edges in the expansion.

Use the [rank-64 factor and quotient rules](../rank64-o72-o74/README.md#strict-literal-factors-112-through-114), with unchanged prior strict scores through 114. No strict a100, a104 or a111 score is assumed. At bridges the two side factors sum to a. A noncut degree-four peel preserves a and the literal hypotheses. At a degree-four cut vertex x in a bridgeless graph two links enter each side, and the sides' factors sum to a−1; restoring x to either side increases that factor by two. When the two actual Shi–Xu ceilings rise and their previous sum was 31, the two enlarged forests either already suffice separately or both contain x and glue there. All proper side components have spare incidence for the inherited endpoint restrictions on a15 and a19.

## Outstanding cuts and bridge

The verifier checks every feasible factor split by connectedness, maximum degree and Mantel, and prints the exceptional cases. At a117 there are no exceptions. At a116 the sole exception is cut (11,104). A factor-11 side is a square: take three pairs along a path by omitting one of the two neighbors of x. Including x on the larger side gives a106→29, while the square path has at most one attachment, so the total is 32.

At a115 there is one bridge exception (11,104). Reserve the literal bridge endpoint b on its square side, omitting its old pair and keeping the other three square pairs. On the larger side omit the pair at the literal bridge mouth c. If that pair had internal quotient degree d, where 1≤d≤3, its k≤d remaining components have factors summing 104−3+d−k. The exact omission arithmetic guarantees 28 pairs on those components. Restore only b and c, matched across the bridge; each then has at most one attachment to its side's forest since its old matching edge and the bridge used two of its incidences. This yields 3+28+1=32.

Use the [same cut-side omission rule](../rank64-literal-111/README.md#cut-side-omissions) for a115's cut exceptions. Omitting an x-neighbor of internal degree d leaves k components with factors summing A−3+d−k if the side started at A. Degrees one and two leave one component; in the latter case a disconnected component without x's other neighbor would have a single link to the omitted vertex, making that link a bridge of the original graph. Degree three leaves at most two components, because any component without that other x-neighbor requires two links into the omitted vertex. The table below lists all a115 cut repairs. The side without x has an x-neighbor omitted and therefore has at most one attachment to the witness containing x.

| Cut factors | Repair |
|---|---|
| (11,103) | Three square pairs, and x on the larger side at a105→29. |
| (14,100) | Four small-side pairs, and x on the larger side at a102→28. At factor 14 the small side is a five-vertex unicycle or K3,3. Omit a neighbor on the cycle in the former; in the latter the two x-neighbors are in the same bipartition class, so choose the other class and the third vertex in their own. |
| (25,89), (29,85) | Include x on the larger side at a91→25 or a87→24. On the smaller side after omission, degree three suffices by AMT; degree two leaves connected a23 or a27, scoring seven or eight; degree one leaves strict a22 or a26 with the same scores. |
| (40,74), (44,70) | The exact omission arithmetic on the smaller side gives eleven or twelve, and x with the larger side gives a76→21 or a72→20. |
| (48,66) | Include x on the larger side at a68→19. Omitting a small neighbor of degree one leaves a45→13; degree two leaves a46→13 by Shi–Xu; degree three leaves at most two components of total factor at least 46, again giving at least thirteen. |
| (55,59) | Include x on the factor-55 side at a57→16, and use the exact omission guarantee of sixteen on the factor-59 side. |

## Subcubic endpoint

For a116 and a117 the original triangle-free subcubic block cap suffices. The final quotient's order ranges from ceil((a+1)/3) to floor(2(a+1)/5) and its cycle rank is 3n−a. The original recurrence guarantees 38,37,35,33,32,32,32,32 for a116 and 38,36,34,33,32,32,32,32 for a117.

At a115 use the [published stronger positive-deficit literal block recurrence](../rank58-o70-o80/README.md#the-a100-improvement) also used in [factor 111](../rank64-literal-111/README.md#final-subcubic-stage). In particular all final a115 orders have positive internal degree deficit, since 2(115+1)−5n≥2. The residual pieces after peeling a doubled ring each originally had an attachment to the ring; proper cyclic blocks have an attachment to the rest of their piece. The positive-deficit recurrence is therefore valid. Its exact six-pair rank-three block loses only one by strict literal a15, and the surviving doubled-ring pairs form a tree with at most one attachment to any literally rematched residual forest. The replay gives 38,36,34,32,32,32,32,32 for a115.

Run `node verify.js | diff -u replay.txt -`. The source checks integer factors and block orders/ranks, including 628 reserve compositions on A=104 and the three smaller omission ledgers. No graphs or marking layouts are enumerated.
