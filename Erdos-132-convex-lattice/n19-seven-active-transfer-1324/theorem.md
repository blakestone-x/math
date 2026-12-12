# Seven diameter-active sites require an inactive second-distance pair

**Theorem.** Let X be a nineteen-point exactly-nine-distance
counterexample to Erdős–Pach #132. Let D>d be the two largest
lengths, H the set of all endpoints of D-pairs, and I=X minus H.
If |H|=7 then **some pair in I has length d**, irrespective of
the number of strict hull vertices.

In particular, at eight strict hull vertices the only possibilities
are:

* six diameter-active sites, with the two other strict vertices
  joined at d by a chord crossing every D- or d-pair of active sites;
* all eight active.

The alternatives follow from the [low-active bound](../n19-h8-low-active-reduction-1323/theorem.md)
and this theorem: a d-pair in I needs **two** inactive strict
vertices, since each endpoint is farthest from the other.
Neither remaining alternative is excluded here.

## Proof strategy and replacement hypotheses

Assume |H|=7 and there is no such pair. The
[seven-hull closure](../n19-h7-four-pair-last-patterns-seven-hull-closed-1321/theorem.md)
is **not** directly applicable. Instead we transfer its constituent
proofs, replacing the seven hull vertices by H throughout. We give
the changes and a dependency ledger below. No change to the finite
searches, input files or certificates is needed. This argument
inherits their computer-assisted dependencies.

1. **Separation of the two top lengths.** Every member of H is
   globally strict, being a diameter endpoint. Every site in I has
   distances at most d to H by inactivity alone. The absence of a
   d-pair in I gives the additional strict inequality inside I.
   Thus the twelve sites I use at most the seven lower lengths;
   write R for their diameter, so R<d. The stronger assertion
   that R is third-largest is used only after the respective
   inner arguments establish it, or in cases explicitly testing
   the full palette. An I-site has at most two d-neighbors in H by
   [1030](../second-distance-local-degree2-1030/README.md);
   there is another inactive site, as required. These are **all**
   its d-neighbors. Let e count d-pairs in H and n count d-pairs
   from H to I (spokes). Hence e+n>=20, since D is already rare.
   H covers the union G of the two top graphs. In particular
   two centers without spokes (sterile centers) must be joined
   in G, else five sites cover G, contrary to
   [1024](../n19-nine-core14-unrestricted-1024/README.md).
   This accounts for the use of independence both in the counts
   and in passing to smaller covers.

2. **Outer order.** Use the cyclic order of the convex heptagon
   on H, not that of the full hull. Crossings, opposite-side
   tests, strict diagonal sums, all orientations of triples of
   centers, and their order about any other center are preserved.
   At every center all rays to X minus that center lie in an
   open semicircle by global strictness. The fan argument of
   [1198](../n19-h6-diameter-fan-1198/theorem.md) works on the
   ordered D,d entries **from H only**. An internal D-entry
   among D-entries or internal d-entry among all entries cannot
   have a spoke: that spoke's endpoint is distinct from the pivot
   and within d of all centers, which is exactly what the short
   arc and radial shortening use. The forbidden entries are
   independent by that proof's four-ray comparisons. Their
   complement in H covers G by item 1. Hence at most one such
   entry is possible, and the maximum diameter degree is three,
   or two with no sterile center. The perimeter bound for H
   concerns this heptagon, whose diameter is D: its perimeter
   is at most πD by the width integral, with no requirement
   that it contain I.

3. **Inner geometry.** There is no requirement that I lie
   inside conv(H). A globally strict site in I is automatically
   strict in I and in every subset containing it (the same
   exposing linear functional works). Every supported site
   of I is strict in I because the corresponding radius-d disk
   contains I and is tangent there. Other sites, including
   possible unsupported exterior sites, are classified by
   strictness **in I**. The searches allow any such strict sites
   in the cyclic gaps permitted by the contact geometry, and
   count nonvertices relative to I only. Neither a nonvertex
   nor a smooth site (a single flanked by two contacts on the
   same arc) can meet an R-edge. For a smooth site this uses
   R<d and the short arc cut out by a radius-R disk centered
   at any site of I. For a nonvertex it is the farthest-point
   criterion.

   The disk boundary used for contact order is the intersection
   of the radius-d disks about the nonsterile centers. It contains
   the noncollinear I, has positive arcs by the degree-two bound,
   and orders them by the cyclic order of the chosen centers,
   as in [1234](../n19-h7-spoke-bound-1234/theorem.md). The supported sites inherit this order in I.
   For a two-contact chord the open cap away from its center
   has no R-active site, by short-arc strictness and convexity
   along chords. These facts, not containment inside the
   heptagon, justify the list, skip, projection and incoming
   and outgoing spoke tests. The seven-length extension
   arguments on subsets of I and the
   [global ten-circle bound](../n19-nine-circle10-1022/theorem.md)
   also use no such containment. In strict-extension tests
   adding a center U, its strictness in the enlarged set
   follows from global strictness. No extra site is assumed
   noncentral merely because it is outside conv(H): the
   applicable grid proof either allows a center or rules it
   out by strictness in a set containing the circular sites.

4. **Angular cut for the directional flank test.** In [1276](../n19-h7-active-seventeen-spoke-trapezoids-1276/theorem.md)
   one cannot now start the combined list of center and spoke
   rays at the ray to the next center. Instead take the open
   semicircle in item 2, ordered positively. Its restriction
   to center rays still goes from the next to the preceding
   center. Its restriction to actual spoke rays follows their
   order on the positively oriented boundary arc of their
   disk: this is a short arc, and for each pair the angular
   ordering agrees in both short intervals. If a d-neighbor L
   of A in H precedes all D-partners of A and has a spoke LQ,
   no spoke at A can precede AL. Otherwise L lies strictly
   between that spoke endpoint and a radius-d shortening of
   a diameter on the short arc about A. Both are within d
   of Q by item 1 and convexity; this contradicts LQ=d.
   Coincidence of the two radius-d endpoints would identify
   distinct sites. Reverse the argument at the other end.
   Thus the end tests for distinct first and last contacts
   transfer exactly, with the original exclusions of singleton
   source lists and missing junctions. No interleaving of
   other rays is presumed.

5. **Sign of a junction.** For adjacent centers A,B in H with
   a common contact J, J is on the same side of AB as the
   other centers. Indeed H lies in the radius-d disk about
   J, and AB<2d since the two disks about A,B contain the
   noncollinear I in their intersection. If J were across
   AB, H would be in the short closed circular cap in the
   first disk. Its diameter is AB and only A,B attain it,
   by chord monotonicity on the short arc and strict convexity
   of squared distance for convex combinations. This contradicts
   seven active sites. This is the cap proof of
   [1228](../n19-h7-active-centers-1228/theorem.md). It applies
   even when A,B are not adjacent on the **global** hull and
   even if J is a global vertex. It is not an assumption that
   every contact pair is adjacent in H.

## Dependency ledger

Here “inner” and “outer” refer to I and H, not to their relative
geometric positions. All finite rows remain necessary, not
claims of realizability.

* **High e.** [1231](../n19-h7-high-second-distance-1231/theorem.md) uses items 1–2 for the five masks.
  Path turns and triangle orientations involve centers alone.
  In the regular heptagon use item 5. The omitted outward
  radial single in the six-vertex heptagon test is still
  impossible: displacing a circumcircle vertex outward by d
  puts it farther than d from every other vertex, as in 1228.
  The six-diameter test tries both intersections. When dropping
  vertex 4 in the five-diameter test, the linked proof already
  checks the short cap using the six remaining vertices and
  excludes the omitted single by its distance to a center.
  The nonconsecutive chord tests there and in [1233](../n19-h7-high-second-distance-complete-1233/theorem.md) use
  circumradii of center triples and the radius-d disk about
  a double. Use item 5 for the remaining consecutive signs.
  The inversion, rank and required-spoke tests use only center
  orientations, distance constraints and the sterile-pair
  bound. Thus e<=5.
* **Spoke bound and eighteen spokes.** [1234](../n19-h7-spoke-bound-1234/theorem.md) uses items 1–3
  for the contact count, five smooth sites, inner cycle and
  projection; the last sterile-pair check uses the fan and
  diagonal tests. Thus for z sterile centers,
  20−e<=n<=18−2z and e>=2+2z. In [1237](../n19-h7-two-pair-alignments-1237/theorem.md) the independent-set
  tests, cyclic gaps and transfer of R-edges use item 3.
  Four endpoints in the transfer are strict in their own
  four-set under the contrary assumption that all six lengths
  are at most d: every endpoint meets a d-spoke there.
  [1247](../n19-h7-two-pair-closed-1247/theorem.md) and its [eighteen-spoke transfer](../n19-h7-two-pair-closed-1247/n18-transfer.md)
  can therefore retain any two marks. The witness intersection
  is chosen using distance to its pivot, not position in the
  heptagon. Minimum-pair counts use the partition into H and I
  and actual supports. Hence n<=17 and e>=3.
* **One sterile center.** For sixteen spokes [1250](../n19-h7-sterile-sixteen-spokes-1250/theorem.md) uses
  the same inner, fan and transfer tests; [1251](../n19-h7-sterile-good-center-exclusions-1251/theorem.md) uses common
  neighbors and its gap bound. In [1261](../n19-h7-sterile-sixteen-spokes-closed-1261/theorem.md) the sterile U is
  globally strict, and the R-active inner sites stay strict
  upon adding U by the diameter criterion. Thus its insertion
  in the cyclic order and the swap test of [1260](../n19-h7-three-pair-smooth-placements-1260/theorem.md) remain valid.
  For fifteen spokes the grid and extension tests of [1267](../n19-h7-sterile-fifteen-spoke-three-nonstrict-1267/theorem.md),
  [1271](../n19-h7-sterile-fifteen-spoke-one-two-nonstrict-1271/theorem.md) and [1275](../n19-h7-sterile-all-strict-1275/theorem.md) concern strictness in I or in a specified
  subset with U added. The path comparison [1245](../n19-h7-two-pair-path-order-1245/theorem.md) uses only
  occupied junctions and resolves the bisector sign by distance
  to the pivot. The thirteen-site grid test on I with U in
  1275 allows one central site and uses the absence of spokes
  at U. The original division by zero through three inner
  nonvertices is exhaustive. Hence z=0.
* **Three outer d-pairs.** Necessarily n=17.
  [1243](../n19-h7-three-pair-strata-1243/theorem.md) and [1249](../n19-h7-three-pair-full-support-1249/theorem.md) use item 3 for the nine-site tests, list
  order and skips; gap witnesses use distances to the centers
  and actual noncontacts. The full/incomplete incompatibility
  [1279](../n19-h7-three-pair-junction-incompatibility-1279/theorem.md), fork [1286](../n19-h7-three-pair-two-sided-fork-1286/theorem.md) and chain [1290](../n19-h7-three-pair-seven-rank-chains-1290/theorem.md) need center crossings,
  specified spokes and low ranks. [1293](../n19-h7-three-pair-nearest-neighbor-cones-1293/theorem.md) uses supporting disks
  for I and cones at each of the seven centers. The added flank
  [1301](../n19-h7-three-pair-extra-flank-1301/theorem.md), two half marks [1307](../n19-h7-three-pair-two-half-flanks-1307/theorem.md) and reversed wings [1312](../n19-h7-three-pair-reversed-closed-1312/theorem.md) use
  cyclic orientations of centers alone; the inner signs and
  angular comparisons are forced by distances. In particular
  the two chains in 1312 are chains of the selected outer
  polygon. These tests exclude e=3.
* **Seventeen spokes with four or five marks.** [1276](../n19-h7-active-seventeen-spoke-trapezoids-1276/theorem.md)
  retains actual triples as above and uses item 4; the
  trapezoid reflections and choices of the two intersections
  follow from crossing and the cross-distance bounds.
  This excludes e=5. For e=4, [1284](../n19-h7-four-pair-opposed-junctions-1284/theorem.md) uses the opposing
  junctions and [1292](../n19-h7-four-pair-seventeen-closed-1292/theorem.md) the chain and minimum budget. Supporting
  normals there are for disks containing I, so the needed
  polygon sides are sides of I. This excludes n=17.
* **Shorter counts.** Write m for the number of nonvertices
  in I. The reductions [1281](../n19-h7-active-shorter-spoke-nonvertices-1281/theorem.md), 1284, [1288](../n19-h7-five-pair-fifteen-spoke-four-nonvertices-1288/theorem.md) and [1291](../n19-h7-shorter-spoke-hereditary-lift-1291/theorem.md) use
  item 3, in particular the extension tests with the original
  qualifications and possible central sites, and item 4 for
  list ends. At e=4,n=16 the perimeter and minimum tests of
  [1296](../n19-h7-four-pair-sixteen-strict-1296/theorem.md) use the perimeter of H from item 2 and strict sites
  in I. Thus m=0. At e=5 these reductions and [1298](../n19-h7-five-pair-sixteen-and-fifteen-reduction-1298/theorem.md) leave
  six labels at n=16 and eight at n=15,m=1, besides n=15,m=0.
  The three-junction geometry [1305](../n19-h7-five-pair-three-junction-closure-1305/theorem.md) uses outer orientations,
  inner ranks and distance-based intersection choices, and
  eliminates both finite lists.
* **Strict residuals.** [1310](../n19-h7-five-pair-all-strict-fifteen-1310/theorem.md) and [1311](../n19-h7-strict-shorter-spoke-residuals-1311/theorem.md) count minimum
  neighbors within I, within H, and across the partition.
  Supporting disks of either radius contain I; the two
  normal directions, gap tests, mixed cones and the perimeter
  costs therefore require no placement in conv(H). For e=5
  the extra apex [1313](../n19-h7-five-pair-extra-unit-apex-1313/theorem.md) is fixed by outer orientation and
  distance constraints. In [1316](../n19-h7-five-pair-equilateral-core-1316/theorem.md) replace “inside the hull”
  for Z by item 5 at B,U. The last two labels in [1317](../n19-h7-five-pair-final-two-closed-1317/theorem.md)
  use inner transversals and supporting normals, and the ray
  SC lies inside angle ASB by the order in H alone.
  For e=4, [1315](../n19-h7-four-pair-shared-apex-1315/theorem.md) and [1318](../n19-h7-four-pair-final-full-flanks-1318/theorem.md) use shared outer vertices and
  crossing; the factor-two rank bound is global. The final
  thirteen labels are excluded by [1320](../n19-h7-four-pair-mixed-wing-1320/theorem.md) and [1321](../n19-h7-four-pair-last-patterns-seven-hull-closed-1321/theorem.md). For the
  latter use item 5 at S,F in case 0 and B,C in case 1;
  the apex sign is an orientation in H.

Thus every possibility contradicts the transferred proof.
The assumption of no inactive d-pair cannot be dropped:
without it the seven-length budget on I, the center cover,
the spoke count and the strict inner-diameter separation
would not all be guaranteed. The argument does not close
the full eight-hull or nineteen-point case.

Run `python3 verify.py` for the coarse case split after the
high-e and spoke bounds. This checks only the arithmetic
coverage by the cited branches, not the geometric transfers
or the inherited exact searches.

