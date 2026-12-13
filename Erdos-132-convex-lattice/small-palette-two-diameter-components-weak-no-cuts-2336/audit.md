# Independent audit: two components with a small distance palette

**Result: pass on the identified files.** This is an internal,
nonauthor AI mathematical review, not external peer review or
formal verification. The [theorem](theorem.md) concerns $n\ge20$
distinct planar sites with at most nine distances, exactly two
nontrivial diameter components, no unit cuts, and
$m\ge\sqrt{D^2-1/4}-\sqrt3/2$ after normalization.
It does not assert the result for unrestricted palettes or cuts.

## Reduction and original counts

Under failure, [2199](https://github.com/blakestone-x/math/blob/ca0d070b79a42cb3df27c51160fd61aa42c863af/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md) gives a forest, a third length and
the strict low-deficit inequality. [1319](https://github.com/blakestone-x/math/blob/ca0d070b79a42cb3df27c51160fd61aa42c863af/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md) applies to each
rich lower length on the original set; padding below the
minimum by successive halvings does give the required palette.
The prior cases [2215](https://github.com/blakestone-x/math/blob/ca0d070b79a42cb3df27c51160fd61aa42c863af/Erdos-132-convex-lattice/two-diameter-stars-all-jumps-2215/theorem.md), [2244](https://github.com/blakestone-x/math/blob/ca0d070b79a42cb3df27c51160fd61aa42c863af/Erdos-132-convex-lattice/at-most-five-diameter-endpoints-rarity-2244/theorem.md) (part 3) and [2228](https://github.com/blakestone-x/math/blob/ca0d070b79a42cb3df27c51160fd61aa42c863af/Erdos-132-convex-lattice/two-components-double-star-star-no-cuts-2228/theorem.md)
include, respectively, two stars, a four-vertex path and a
star, and a branched double star and a star under the stated
rank hypotheses. Neither richness nor an exact palette size
is transported to a smaller set.

The rolling-word and mark arguments of [1867](https://github.com/blakestone-x/math/blob/ca0d070b79a42cb3df27c51160fd61aa42c863af/Erdos-132-convex-lattice/second-distance-occupancy-defect-1867/theorem.md) and
[1964](https://github.com/blakestone-x/math/blob/ca0d070b79a42cb3df27c51160fd61aa42c863af/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md) §§1–3 apply to active pairs even with fewer
than two isolates: the latter explicitly covers this case.
The former's global deficit formula requiring two inactive
sites is not needed. A maximal run of single advances
represents a pivot fan. The strictly intermediate mates
are leaves. Suppression retains all pivots and the extreme
leaves, not just an arbitrary choice of leaves. For a
component of graph diameter $k\ge2$ there are $k-1$ such
pivots and two end leaves; a single edge stays unchanged.

A change of run gives one possible unit pair spanning a
three-edge walk through its two consecutive pivots. The
uniqueness of paths in a tree distinguishes these positions
even if the immediately preceding mate is a restored leaf.
Restorations do not alter either simultaneous jump. Since
the long tree has disjoint terminal edges, its four ordinary
slots are distinct from one another and from the four
distinct crossed slots. The active unit count really is
$$
 (t-2)+\max(0,s-2)+4-b-b_1-b_2
       = a-u-\beta-b-b_1-b_2 .
$$
The projective gap argument gives $D<\sqrt2$, and for
$t\ge4$ the three chosen edges induce a matching, giving
$D\le2/\sqrt3$. The bounding-box center gives the interior
needed by [2255](https://github.com/blakestone-x/math/blob/ca0d070b79a42cb3df27c51160fd61aa42c863af/Erdos-132-convex-lattice/fixed-diameter-polygon-second-rank-optimum-2255/theorem.md) §2; the normal order gives the cyclic
order of the surviving arcs. At a seam with chord $z<1$
the near intersection has distance strictly below $w$ from
the pivot, and the far intersection violates the pivot disk.
This rules out the seam even at $m=w$. With no cuts the
exact original count is $e+n-a-i+j_1+j_2$.

## Local exclusions and auxiliary sites

At either end take the **immediately preceding original**
mate $Z$, whether retained or not. The cyclic order
$W,N,R,S,Z$ and the specified seven-site distances match
[2302](https://github.com/blakestone-x/math/blob/ca0d070b79a42cb3df27c51160fd61aa42c863af/Erdos-132-convex-lattice/n19-two-nonstar-diameter-trees-weak-no-cuts-2302/theorem.md) Theorem 1. Any twelve additional original sites
meet its palette requirement; no further low condition is imposed
on them.

In the edge-companion residual both jump scores are one.
No intermediate leaves or unsupported sites remain, and
every internal mark is forced. In each of the four readings
of [2291](https://github.com/blakestone-x/math/blob/ca0d070b79a42cb3df27c51160fd61aa42c863af/Erdos-132-convex-lattice/six-auxiliary-sites-three-diameter-full-legs-and-weak-no-cut-forests-2291/theorem.md) Theorem 1, numbering the displayed letters
from 0 to 5, the diameters are exactly $03,14,25$,
the selected pairs are $01,34,12$, and the two forbidden
marks are $04,13$. These cover both choices of the
doubly selected jump and both sides of the other jump.
The three actual doubles are mutually low and have only
their designated supports. Excluding the six letters, three
doubles and at most two inward neighbors leaves at least
$n-11\ge9$ eligible sites, more than the six required.
All are low to the doubles and within unit of the six
letters. No mutual restriction among auxiliaries is needed.

For $t\ge5$, neither $Z$ nor $V$ belongs to the far terminal
edge. The order $W,N,V,R,S,Z$ gives precisely the four
diameters and three marks of [2309](https://github.com/blakestone-x/math/blob/ca0d070b79a42cb3df27c51160fd61aa42c863af/Erdos-132-convex-lattice/three-diameter-one-selected-full-jump-obstruction-2309/theorem.md) §1 in either
selection mode. Once again an arbitrary twelve further
sites meet its requirements.

The independent [word check](audit_words.py) enumerates
52,826 two-block words up to twelve single advances,
including 52,666 with at least one restored leaf. The
[output](audit_words.txt) includes 105,652 five-letter
readings, 80 applications of the four-row table and 36
six-letter readings for long paths. The argument for
unbounded length is the run analysis, not extrapolation.

## Compression and independent third-distance census

For $t=4,s=1$, the original third distance satisfies
$d^2\ge2/3$ under the stated deficit condition, hence
$D^2<1+d^2$; also $D(D-1)<1$. A discarded middle single
cannot be at $d$ from any original site. The support center
is at one. For any other partner, both bracket singles
are within $d$ of that partner by no cuts or uniqueness of
support, allowing coincidence. On a unit circle the condition
to lie in the partner's radius-$d$ disk is a dot-product
lower bound with a positive threshold. It cuts a short arc
and includes the open bracket arc strictly. This also
excludes pairs of two discarded singles, without recomputing
the original ranks.

The retained double pair supplies the strict midpoint used
for visibility in [2296](https://github.com/blakestone-x/math/blob/ca0d070b79a42cb3df27c51160fd61aa42c863af/Erdos-132-convex-lattice/n19-weak-no-cut-path-and-star-residual-rarity-2296/theorem.md) §§2–3. The interpolation there
and the acute scan of [1899](https://github.com/blakestone-x/math/blob/ca0d070b79a42cb3df27c51160fd61aa42c863af/Erdos-132-convex-lattice/exposed-targets-pinned-distance-degree-1899/theorem.md) use no order-nineteen
restriction. Degrees are at most two, all seven active
centers and the two selected junctions remain, and the
side comparisons ensure any exterior break has both
endpoints strictly below $d$. The controller tests and
the predecessor/successor directions for row clipping
therefore survive the compression.

The independent [geometry check](audit_geometry.py) labels
the path $0,1,2,3,4$ in path order and uses $5,6$ as the
other edge. It begins with the two literal cyclic words
$$
   (0,2,4,5,1,3,6),\qquad(1,3,5,0,2,4,6).
$$
It starts from all non-high pairs and deletes by active
flanks, reciprocal controllers and ordered row clipping,
rather than starting from the submitted candidate list.
The complete [histogram](audit_geometry.txt) agrees in
each bin: 17,496 profiles, maximum 14. Allowing every arc
independently to have zero, one or two compressed singles
can only enlarge the possibilities.

## Reproduction and file identities

Run with Python 3, assertions enabled, from this directory:

```sh
python3 -IB verify.py | cmp - replay.txt
python3 -IB audit_words.py | cmp - audit_words.txt
python3 -IB audit_geometry.py | cmp - audit_geometry.txt
```

SHA-256 of the three submitted files concatenated in lexicographic
filename order (`replay.txt`, `theorem.md`, `verify.py`):

`9a7ba6577ef2997eca3877f4c3acdb94b25f13725b42f0dc6a37ce70bba03f8c`

Individual SHA-256 values:

```
2c3581bd7895779f521a7097ec726a791187cacaf8e497d5e6d7da27908c777a  theorem.md
b4d3dee74c00f1c9df156293472d9449d5fdd1b1e1d9cc5716da4f6b28423c4c  verify.py
a2f4580089e370302b5a24bb66a484bc68e4c29eedb2f7d7a06837b03f0379f6  replay.txt
e643f9eaeb80806a053e31a097854e62ea08ff9e16163e24d81c0bf69b3a6a92  audit_geometry.py
cee0ce055902a5e9d55a685ebef41f5ecea1838ba6bdc84b52f110e21c7e9b1a  audit_geometry.txt
c321c8feb1f39f334c067f6c252d97b3a66df2f7ad5ea84bb3f6ff5c51f7e87b  audit_words.py
084f33b0363169cdd1fced4c24962bc333246ac7176613764d1d05e8dc38f14b  audit_words.txt
```
