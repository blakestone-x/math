# Eight smaller strict literal factors for rank 68

Let Q be a nonempty connected simple triangle-free graph of maximum degree at most four, equipped with a simple subcubic literal expansion of girth at least seven and a perfect matching whose pair contraction gives Q. The following are guarantees for acyclic matchings in the literal expansion, allowing rematching, not induced-forest claims about an arbitrary abstract quotient:
```
factor             29 40 44 48 59 74 85 89
acyclic pairs       9 12 13 14 17 21 24 25
```

Use the [inherited literal scores](../rank66-literal-115-117/README.md#strict-literal-factors-115-through-117) and the same bridge, cut and degree-four peel construction; none of the optional factors 36, 96, 100, 104 or 107 is assumed. The companion checker evaluates new factors in increasing order. It tests only connectedness, degree at most four, and Mantel for possible factor splits. All bridge splits are covered by the old scores or the earlier entries of this sequence. A noncut degree-four peel preserves the factor. At a degree-four cut vertex x of a bridgeless quotient each side meets x twice and the side factors sum to a−1; inserting x increases each side's factor by two. Use either separate literal witnesses with x omitted, or the two actual Shi–Xu forests if both ceilings rise on inserting x and the previous sum was one short. All small a15 and a19 component uses are on proper side components with spare incidence.

The exact remaining cut list is:
```
a29  (11,17)       a40  (11,28)       a44  (11,32)
a48  (11,36)       a59  (11,47)       a74  (11,62)
a85  (11,73),(14,70)                  a89  (11,77)
```
The factor-11 side is a square. Omit one neighbor of x to keep the other three square pairs along a path; they attach at most once to the larger side with x included. Its new factors, respectively, are 19,30,34,38,49,64,75,79, giving the desired totals by the inherited strict scores. For (14,70), take the larger side with x at a72→20. The smaller side is a five-vertex unicycle or K3,3. In the first at least one x-neighbor is on the cycle, so omit it and keep four; in the second the two x-neighbors are in the same bipartition class, so keep the other class and the third vertex of their class. At most one attachment remains.

In the final connected bridgeless subcubic stage the [previous enhanced positive-deficit cap](../rank58-o70-o80/README.md#the-a100-improvement) applies to all order possibilities at factors 40,48,85: each has 2(a+1)−5n≥1. It gives minimum respectively 12,14,24, without using the score at a100. For factors 29,44,59,74,89 the original subcubic cap suffices except when n is respectively 12,18,24,30,36 and the quotient is cubic. In those five cases use the [cubic singleton-cross lemma](../rank68-literal-118-121/README.md#minimal-proof-of-the-a104-prerequisite): the chosen quotient vertex x can be deleted with any neighbor y leaving connectivity. Take y at the singleton literal incidence of x, omit both old pairs, and use the enhanced cap on the connected quotient remainder of order n−2 and rank n/2−2. It has positive deficit four and the exact verifier gives omission budgets 2,4,6,8,10, respectively. The chosen literal edge xy then provides one extra pair attaching at most once to the residual forest, yielding 9,13,17,21,25. There is no circular reference: the singleton-cross lemma is purely structural and the enhanced subcubic cap uses only the old a15 literal base.

Run `node verify.js | diff -u replay.txt -`. The source checks just bounded factor-split arithmetic and order/rank states, not graphs or marking layouts.
