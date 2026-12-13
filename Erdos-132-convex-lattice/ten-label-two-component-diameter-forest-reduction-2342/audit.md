# Independent audit: ten-label reduction with two diameter components

**Verdict: pass on the specified theorem.** This is an internal
nonauthor AI mathematical audit, not peer review or formalization.
I also checked the local 2341 obstruction separately. All five
submitted files there agree byte for byte with the public pin
in [the theorem](theorem.md). The conclusion here is a
**necessary residual description** under failure of two rare
distances, not existence or impossibility of the residual.

## Scope and scale

Under failure, [2199](https://github.com/blakestone-x/math/blob/ca0d070b79a42cb3df27c51160fd61aa42c863af/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md) gives a forest, a third length and
the strict low-deficit inequality. Since the diameter is rare,
[1319](https://github.com/blakestone-x/math/blob/ca0d070b79a42cb3df27c51160fd61aa42c863af/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md) applies to every lower rank; padding by halvings at
the bottom preserves the required list and all original values.
The star, bare four-vertex path and branched double-star
exceptions are respectively covered by [2215](https://github.com/blakestone-x/math/blob/ca0d070b79a42cb3df27c51160fd61aa42c863af/Erdos-132-convex-lattice/two-diameter-stars-all-jumps-2215/theorem.md), [2244](https://github.com/blakestone-x/math/blob/ca0d070b79a42cb3df27c51160fd61aa42c863af/Erdos-132-convex-lattice/at-most-five-diameter-endpoints-rarity-2244/theorem.md)
part 3 and [2228](https://github.com/blakestone-x/math/blob/ca0d070b79a42cb3df27c51160fd61aa42c863af/Erdos-132-convex-lattice/two-components-double-star-star-no-cuts-2228/theorem.md) with the stated hypotheses. This leaves
$t\ge4$ or $t=s=3$, with graph diameters counted in edges.

For $t\ge4$ the terminal edges have no diameter joining their
endpoints across the two edges: the path positions are at least
two apart, and a tree has no additional edge between them.
One edge from the other component gives an induced matching of
three diameters. Swapping heads on each successive projective
gap gives $D\le2/\sqrt3$. If $t=s=3$, use the four disjoint
terminal edges, two per component. Of the four gaps at least
two are between components. If $D\ge2/\sqrt3$ these are at
least $\pi/3$ each. The others are strictly above $\pi/6$,
since at most one exchanged length can be a diameter without
a four-cycle and $(1+\sqrt3/2)/2<\cos(\pi/12)$. This would
exceed the available $\pi$. Thus the scale and $D^2-1\le1/3$
are justified before applying the local obstruction.

## Counts on the unpruned configuration

The active word and mark rules of [1867](https://github.com/blakestone-x/math/blob/ca0d070b79a42cb3df27c51160fd61aa42c863af/Erdos-132-convex-lattice/second-distance-occupancy-defect-1867/theorem.md) and [1964](https://github.com/blakestone-x/math/blob/ca0d070b79a42cb3df27c51160fd61aa42c863af/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md)
§§1–3 do not require two inactive sites for this use; the
latter explicitly treats the active argument separately.
A nonempty run of like single advances is a fan. Deleting
only strictly intermediate mates leaves its two extreme mates
and its pivot. The retained path in a block of graph diameter
$k\ge2$ thus has $k-1$ pivots and two end leaves; no extra
leaf can extend it. An edge block has no pivot. Restoring
intermediate leaves elongates runs, not the list of switches
or the simultaneous steps. Distinct switches give distinct
three-edge outer pairs by tree-path uniqueness, including
when one outer endpoint is a restored leaf.

The long block has disjoint terminal edges. So all four
crossed candidates are distinct, and none is any of the four
ordinary sides, even for a single edge in the other block.
The unpruned count is therefore
$$
 e=(t-2)+\max(0,s-2)+4-b-b_1-b_2=a-u-\beta-b-b_1-b_2 .
$$
The scale gives an interior point of the active unit-disk
intersection by the bounding box. The exposed arcs of
[2255](https://github.com/blakestone-x/math/blob/ca0d070b79a42cb3df27c51160fd61aa42c863af/Erdos-132-convex-lattice/fixed-diameter-polygon-second-rank-optimum-2255/theorem.md) §2, ordered by their normals, are precisely those
of the retained centers. Only two disks may be tight at a
junction. At any common pivot, the chord of two mates is low:
a diameter of the other tree crosses both spokes, putting
the mates together on one side, and the two cross-component
diagonals are at most unit. This also applies to a restored
mate. The seam intersection on the pivot side is strictly
closer than $w$ to the pivot, and the other intersection is
outside its unit disk. Equality $m=w$ causes no exception.

Thus every double is at an ordinary transition, at most one
per side. With no cuts the exact unit count is
$e+n-a-i+j_1+j_2$; the $u$ restored leaves are still actual
vertices in $a$. This gives precisely inequality (2) in the
theorem.

## Local transport and final alternatives

At a jump of score two, take the immediately preceding
**original** mate $Z$ of $R$, not a putative retained letter.
The corresponding cyclic restriction is $W,N,R,S,Z$ up to
reflection. Both $ZN,ZS$ are between components and neither
is a candidate at this jump. At $t\ge4$ the first letter $Z$
is absent from the far terminal edge: it is a restored leaf
or the vertex two steps from $W$. At $t=s=3$ both letters
$N,S$ are absent from the opposite terminal edge of their
component. Either way the other jump cannot mark these pairs,
so both are strictly low as required by [2341](https://github.com/blakestone-x/math/blob/3ba5436a4f457eeccfed02a356b4e291cd6690c3/Erdos-132-convex-lattice/ten-label-full-diameter-jump-obstruction-2341/theorem.md).
Together with the two selected sides this supplies exactly the
prescribed three diameters, six units and twelve low pairs.
Each selected double is low to the other and to every remaining
site, by no cuts and uniqueness of its two active supports.
There are at least fourteen other sites. Their mutual and
five-anchor distances need no new restrictions. The original
scale and minimum are retained under restriction to those
twenty-one sites.

Both jump scores are now at most one, whereas their sum is
at least $1+\beta+u+i+b$. Equality throughout gives $\beta=1$,
$u=i=b=0$, and precisely $n+1$ unit pairs. Since $\beta=1$
means $s=1$, the surviving long tree is the bare path with
$t\ge4$. The only score-one choices are $(j_l,b_l)=(1,0)$
or $(2,1)$. No other mark, support or selection is tacitly
inserted.

For at least three nontrivial components one edge from each
of three components gives the scale. A jump bordering a
multi-edge block can always be read with a preceding mate,
and the same two blocks cannot meet at a different jump in
that half-period. This proves the separate local exclusion
even for a two-edge block. It does **not** handle a jump
between two single edges or prove a full multi-component
reduction.

The [optional diagnostic](audit_words.py) checks original
word and local slots, not continuous geometry. It covers
10,492 two-block words including 840 with $t=s=3$ and 10,384
with restored leaves, plus 14,344 three-block readings.
The unrestricted argument is the run and component proof
above. Replay with assertions using
`python3 -IB audit_words.py | cmp - audit_words.txt` and the
[reference output](audit_words.txt).

Reviewed theorem SHA-256:
`ea4af0314d656cff71b4fb80ff2a5671e09cfb6c28f6f7dccfe16124dbc2e308`
