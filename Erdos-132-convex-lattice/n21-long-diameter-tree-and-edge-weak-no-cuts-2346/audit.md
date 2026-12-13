# Independent audit: twenty-one sites, one long tree and an edge

**PASS**, for the exact [weak-gap no-cut theorem](theorem.md)
at order 21. This is a nonauthor internal AI audit and independent
computer-assisted reconstruction, not external peer review,
formalization, or a result for unrestricted configurations. I also
audited the earlier reductions [2341](https://github.com/blakestone-x/math/blob/3ba5436a4f457eeccfed02a356b4e291cd6690c3/Erdos-132-convex-lattice/ten-label-full-diameter-jump-obstruction-2341/theorem.md) and [2342](https://github.com/blakestone-x/math/blob/395abad3825d0997b9e22b1c068e91341312d59a/Erdos-132-convex-lattice/ten-label-two-component-diameter-forest-reduction-2342/theorem.md);
the latter public theorem at 395abad3825d0997b9e22b1c068e91341312d59a
agrees byte for byte with the copy I reviewed.

## Scope and local arguments

* A failure gives a rare diameter and at least 22 pairs at every
  other length, hence at most ten labels. Reduction 2342 gives
  the **original** bare path, not one with deleted leaves, and
  all the support and jump conditions. The two distinct upper
  ranks leave eight low labels, or at most seven if there are
  fewer than ten labels; padding below does not alter any
  original contact. Exactly ten labels give $t+1\le210-9(22)=12$.
* For $t\ge12$ and fewer labels, I checked the four six-letter
  readings against [2291](https://github.com/blakestone-x/math/blob/ca0d070b79a42cb3df27c51160fd61aa42c863af/Erdos-132-convex-lattice/six-auxiliary-sites-three-diameter-full-legs-and-weak-no-cut-forests-2291/theorem.md), Theorem 1. The low crossed
  pairs forced in succession are $CX,YA$; $RX,YB$; $AY,XC$;
  $BY,XR$. The two terminal edges and companion induce the
  matching, three selections are distinct actual isolates,
  and at least $21-9-2=10$ auxiliaries remain after the inward
  neighbors are excluded. These are low to the selections,
  within one of all six, and need not be low to each other.
  Thus the double-selected alternatives are impossible. In
  the fully crossed case take the four final path vertices
  in reverse path order $W,R,Z,V$; the only internal unit
  among them is $WV$, and $Z,V$ cannot participate in the
  opposite jump. This gives exactly the six active letters
  and seventh selected site of [2309](https://github.com/blakestone-x/math/blob/ca0d070b79a42cb3df27c51160fd61aa42c863af/Erdos-132-convex-lattice/three-diameter-one-selected-full-jump-obstruction-2309/theorem.md) §1; the twelve
  further sites require no local contact constraints.
* The directions from even to odd path vertices have positive
  pairwise ordered determinants, including shared-tail and
  shared-head triangles. The disjoint-edge gap estimate follows
  from $2D\cos(g/2)\le2$, giving each sign in (1). The two-step
  length is below one, so both half-angle tangents are below
  $1/\sqrt3$. Expanding the alternating three-step sum gives
  (2); the derivative numerator after positive factors is
  $1-u^2-2uv>0$. Hence turns of equal parity agree. For the
  squared odd steps the shift-by-two rotation gives
  $C_2-C_1=2\cos(a+b)(C_1-C_0)-(C_0-C_{-1})$ with $C_{-1}=C_0$.
  Only for $t\ge7$ do we use $3(a+b)<\pi$, yielding
  $C_2<1-p<d^2$.
* Short-arc deletion is lossless even for a proposed pair of
  two deleted singles: the opposite pin is within $d$ of both
  brackets, possibly equal to one, unless it is the center,
  which is at one from the proposed single. The radius-$d$ disk
  cuts out a strict short circular arc, so its interior cannot
  carry equality. The seam and fully crossed comparisons of
  [2296](https://github.com/blakestone-x/math/blob/ca0d070b79a42cb3df27c51160fd61aa42c863af/Erdos-132-convex-lattice/n19-weak-no-cut-path-and-star-residual-rarity-2296/theorem.md) §2 only use the indicated local coordinates.
* For a one-leg jump, suppose $X$ misses all four controllers
  of $Y$. In the interior-hull argument all four vertices
  survive removal of the supports of $X$. Exposing disks still
  witness the retained vertices even if their centers were
  removed. Crossing of $YU'$ with $Q'V'$ and $YV'$ with
  $T'U'$ forces any inserted $Y$ into the unchanged $T'Q'$
  side, impossible for $Y$ in the original hull. A convex
  combination of at least two remaining vertices therefore
  gives strictness at $d$. In the exterior case the side tests
  use just comparison (1) of [1963](https://github.com/blakestone-x/math/blob/ca0d070b79a42cb3df27c51160fd61aa42c863af/Erdos-132-convex-lattice/matching-junction-locality-1963/theorem.md). On $YT'$ the
  matched lengths to $V',U'$ are $1,D$; the other two are
  $1,\le1$, and $V'U'<1$. Reverse the assignments for $YQ'$.
  All relevant witnesses lie on the inner side and are within
  one of $X$. Thus the two new sides also lose both endpoints
  when viewed from the outer closed half-plane.
* For visibility at unit scale, the second mate $R$ of the
  chosen pivot, if present, gives interpolated squared radius
  $1+lRZ^2$ at $Z$ and at most $1-l+l^2D^2<1$ at the
  uninvolved actives since $D(D-1)<1$. Two isolates exist
  after the cutoff. Their midpoint is strictly inside all
  unit disks, so interpolation supplies the tight witness.
  The angular scan of [1899](https://github.com/blakestone-x/math/blob/ca0d070b79a42cb3df27c51160fd61aa42c863af/Erdos-132-convex-lattice/exposed-targets-pinned-distance-degree-1899/theorem.md) applies from a support,
  or at diameter scale from an active pin. The inserted $Y$
  is an actual site and its neighbor in the acute sector is
  an intervening visible active at most $d$ from the pin.
  This is sufficient; visibility of $Y$ is not needed.
* Actual and virtual junctions are distinguished: a single's
  farther arc end must be unselected by no cuts, so it cannot
  be a one-leg junction. The row order follows from strictly
  decreasing distance to the predecessor and increasing
  distance to the successor inside the polygon angle. After
  removing high entries, strict short-arc clipping allows only
  an extreme, with the appropriate forced end for an adjacent
  pin. A coincident target remains in the row.

## Independent finite census

[The audit ledger](audit_rows.cpp) works in physical coordinates
$0,2,\ldots,T,N,1,3,\ldots,H,S$ and uses one reading. The other
reading in the theorem is a cyclic shift with the two edge names
exchanged and a permutation of the jump modes, so it duplicates
the same enumeration. Instead of generating compressed states,
I enumerated all 2,182,664 original weak compositions for this
reading, projected counts to at most two, and deduplicated only
within each fixed pair of jump modes. I started from every
non-high unordered pair, applied actual adjacency and mutual
controller tests, and explicitly filtered each full row at
every target to keep its admissible extremes. The physical
crossed pairs and both flanks were tested directly for every
retained 22-subset.

[Output](audit_rows.txt): doubling the 1,225,444 compressed
states reproduces every ledger count (maxima are unchanged).
This includes eliminated $t=4,10,11$, 32 two-reading rows of
cost 23 and all 736 of their one-erasures. All 1,312 subsets
have a double flank; twelve have just one parity and 64 use a
single missing leg at $d$. In the latter case the two unmarked
pairs have the same edge endpoint and $t=7,8$. The 30 distinct
physical chart indices actually needed form a subset of the
author's 38. At $t=5$ there are no same-end cases.

## Independent continuous check

For a two-flank single the two equal flanks determine the
internal angular bisector by positive projective component
($d<1$). The two parities give (4); if both occur, the factor
$x+y-2\sin((a+b)/2)$ is positive by $|a-b|<a+b$ and $D>1$.
In divided units my [second checker](audit_chart.cpp) uses
a reflected polygon, rational two-step rotations and, writing
$z$ for the relevant half-angle tangent and $z'$ for the other,
$$
 T_2=U-\frac{4z}{1+z^2}
       \left((u+v)\sqrt{\frac{U}{1+z'^2}}-z\right).
$$
It forms circle intersections from the numerator
$4r\Delta^2-(\Delta^2+r-s)^2$ with $\Delta^2$ the squared
center separation. Both signs are tested at each free edge
endpoint, retaining possible tangencies. For a relaxed leg
the opposite endpoint is constructed first from two unit
marks, and replaces the erased path center at squared radius
one. The relaxed leg still contributes a low label. The four
oriented junctions are then inserted in reverse order with
the reflected right sign. The other sign is impossible since
the opposite matched endpoint is strictly above the original
base and at norm greater than half the base length from its
midpoint. Every point is within one of $P_0$ in this scale.

The checker uses outward $2^{-39}$ intervals with checked
integer bounds, exact square-root correction and closed
subdivision. In particular, a possible squared denominator
$\le2^{-16}$ requests splitting. Low slots are intersected
with the weak minimum bound, the ratio lower bound and the
upper bound on the third distance. In contrast to forward
stabbing, sort by **decreasing lower endpoint** and start at a
lower bound for the mandatory squared unit. If a new lower
label is needed, take the maximum of the next lower endpoint
and one quarter of the previous value, inserting bridges until
the current upper endpoint is attained or undershot. The
first slot always costs a lower label. Inductively the chosen
value is at most the actual next descending label: earlier
actual labels are too large to hit the pending interval, so
the next one must be at least its lower end as well as at
least a quarter of its predecessor. A ninth cost therefore
certifies impossibility. Scaling ticks by $4^8$ makes all
eight divisions exact.

[Output](audit_chart.txt): 38 charts, 146,106 early exclusions,
2,291,043 later exclusions and **zero open boxes**. I also
compiled and ran the two submitted programs independently;
both outputs matched the original transcripts byte for byte.

    g++ -O3 -std=c++20 audit_rows.cpp -o audit_rows
    ./audit_rows | diff -u audit_rows.txt -
    g++ -O3 -std=c++20 audit_chart.cpp -o audit_chart
    ./audit_chart | diff -u audit_chart.txt -

## Source identities

SHA-256 of the five submitted file contents concatenated in
lexicographic filename order, without separators:
`7184bd5e83fce9e105e08233372f95d266388e8beeedfecdf98db5295df967cf`.

    0c1540683ea9da4e929c5db1557269cae42afc2067428506e014c99c3522db0f  replay.txt
    1dc639047f43767bdbb1de341cdfc930da6b9a25b185a9d9c05dab511bcb94f7  rows.cpp
    9fd6379d43fcd9db0cd254a4fe65d3b6d52758266f8957e902799b4d0f9cf8be  rows.txt
    3ca08e51fe54468c2713170bce16b31c377b2cc1c1b089a3b05a7076e8072e91  theorem.md
    697116ce9069d6cacb90343dee8fa6a3752e059e562803e56ff9890f8e021740  verify.cpp
