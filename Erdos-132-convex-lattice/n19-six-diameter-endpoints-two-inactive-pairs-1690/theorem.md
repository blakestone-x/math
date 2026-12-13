# Six diameter endpoints require two pairs among the inactive sites

**Theorem.** In a nineteen-point exactly-nine-distance
counterexample to Erdős–Pach #132, normalize the second-largest
length to one. If exactly six sites are incident with diameter
pairs, then at least two unit pairs have both endpoints outside
those six sites. This conclusion holds at **any** hull size.

In particular, with nine strict hull vertices and exactly six
diameter endpoints the unit graph on the three remaining strict
vertices is a two-edge path. Both its edges cross every diameter
and every unit edge between diameter endpoints. This is a
necessary condition, not a closure of the two-edge case.

## The reduced outer order

Write D for diameter, A for its six endpoints and J for all
thirteen remaining (inactive) sites. A pair inside J at unit
distance consists of two globally strict hull vertices: each
is farthest from the other. The zero-pair case is impossible
by the any-hull theorem of
[1228](../n19-h7-active-centers-1228/theorem.md).
Suppose there is exactly one such pair UV. Put
```
    H₀=A∪{U,V},   W=J−{U},   L=J−{U,V}.
```
Use the strict eight-site order of H₀. In particular the
eleven sites of L need **not** be nonvertices of the original
configuration, and no containment in conv(H₀) is assumed.

We transfer the constituent arguments in the eight-hull
six-active exclusion, **not** that theorem with a different
number of strict hull vertices. Here are the key replacements.

* The thirteen inactive sites are within one of every site,
  and UV is their only non-low pair. Thus all of W uses at
  most the seven low lengths below one. Every site of J has
  at most two unit neighbors **in A**, by the
  [inactive degree bound](../second-distance-local-degree2-1030/README.md);
  another inactive site exists. This does not impose a
  two-neighbor bound after adding U or V to A.
* A diameter or active-active unit pair crosses UV by the
  strict diagonal sum, since the two possible diagonals of
  a noncrossing configuration would meet inactive sites.
  Every unit contact from A to L also crosses UV: both
  chords are diameters of their four-set. In particular
  two active contacts of one L-site lie on the same side
  of UV. No assumption on L being inside H₀ is involved.
* Write e for the number of active-active unit pairs, u≤v
  for the numbers of active unit neighbors of U,V, and f
  for the number of contacts from A to W at one. These
  satisfy f≥19−e−u since UV contributes one and the
  diameter is already rare. The seven successive low
  ratios through one are at most two by
  [1319](../rich-planar-distance-sharp-gap-1319/theorem.md).

## Two orientation replacements

The following points take care of using the eight-site order
where a label outside H₀ might itself be globally extreme.

**A double at a reduced side.** For consecutive sites C,E
of H₀, let Z in L have ZC=ZE=1. Then Z lies on the side
of CE containing the other members of H₀. Otherwise
H₀ lies in the closed circular cap of the unit disk at Z
on the far side of the chord CE, since Z is inactive.
The chord has length strictly below two (the unit disks of
C,E contain the noncollinear J if C,E are active, as
in the applications; more generally D<2 by comparison
of a diametral pair through all of J). Thus the cap is
the convex hull of the short circular arc and has diameter
CE, attained only at C,E by chord monotonicity and strict
convexity of squared distance. This is impossible: every
diameter of the full set lies in H₀ and not all are CE.
Collinearity likewise requires CE=2. In particular a
clockwise reduced side still takes its right-hand unit
intersection. This is the cap argument of 1228.

**The extra R-contact in chart 1 of 1336.** In that
chart B,V are consecutive in the displayed eight-site
order, with F and U on the same side of BV. The extra
site T in L has BT=1. We have
```
          BU=UV=1,     BV<1,     TU<1.
```
Hence angle UBV=acos(BV/2)>60° while angle UBT<60°.
The ray BT lies strictly on U's side of the line BV:
all rays from the strict vertex B to other sites lie in
one open semicircle, and reaching the BV ray from BU
would already require more than 60°. Thus T lies on
F's side, exactly the sign imposed in the chart. T need
not be inside the eight-site polygon. This also handles
the chart's uses in 1341.

## Ledger of the high-contact argument

1. **[1331](../n19-h8-six-active-three-mark-cut-1331/theorem.md).**
   For e+u≤3 there are at least sixteen A-to-W contacts.
   The argument on W uses only this twelve-site low
   set, relative strictness in W and the contact disks
   at the used active sites. Supported sites are exposed
   in W. Positive short arcs, at most two A-supports,
   the smooth-site lower bound and exclusion of smooth
   sites from the diameter R of W therefore apply.
   The cycle, independent-set and circle-extension tests
   all concern W; additional globally extreme sites in
   W are strict there too. U has the single contact V
   in W; V is globally strict and cannot be smooth since
   UV=1. No other site in W contacts U.

   The outer masks see just H₀ and all possible placements
   of V relative to U. Disjoint diameters cross; the
   diameter graph is bipartite across UV and has no cycle
   by the crossing rule as in 1331. Strict diagonal tests
   depend only on H₀. The fan and directional-end rules
   use the common open semicircle at a globally strict
   vertex, as explained for this purpose in
   [1324](../n19-seven-active-transfer-1324/theorem.md),
   so no ray to an exterior site must be assigned a
   position between two consecutive H₀ rays. The other
   use of sidedness is that an R-edge of W avoiding V
   crosses UV: both ends are in L and all four cross
   lengths are at most R once W realizes all seven low
   lengths. The four sites are extreme in their four-set
   by the farthest-point criterion; noncrossing would
   contradict the strict diagonal sum.

   The projection, nested contact and minimum budgets use
   distances to A and within J, the supporting arcs, and
   the perimeter of W when strict. The exceptional
   unsupported U bound uses its global strictness.
   The last local matching tests use specified pairs
   and contacts, not a bound on the original hull count.
   Thus the 238 outer masks, 168 alignments and two
   necessary equality patterns up to reflection still
   cover e+u≤3.
2. **[1336](../n19-h8-six-active-three-marks-excluded-1336/theorem.md).**
   The first two junctions are contacts of the prescribed
   active pairs, with the stated lows forced by the
   degree bound and the sole inactive unit edge. The
   choices of X,Y use the low-distance bounds to the
   opposite letters, while the positions of U,V use
   the strict order of H₀. For chart 1 use the second
   orientation replacement above for T. Both interval
   exclusions therefore apply, giving e+u≥4.
3. **[1341](../n19-h8-six-active-fifteen-contact-reduction-1341/theorem.md).**
   At f≥15 the same support, short-arc and relative
   strictness arguments apply, including the extension
   and circle tests with nonvertices **relative to W**.
   The endpoint lists in the order of W allow every
   distribution of unsupported strict sites among their
   gaps. The exterior sides, fan, and minimum arguments
   have the same inputs as in 1331. In particular in the
   unsupported-site test with u=2 the chosen R-neighbor
   differs from V, so is within R of U by uniqueness of
   the exceptional UV edge. The local junction tests
   use prescribed A-contacts, W-edges and list orders.
   The checker condition called global adjacency of
   B,V in its final chart is adjacency in the scanned
   eight-site order; its only geometric use there is
   the sign of T just established. This leaves the same
   62 necessary labels.
4. **[1345](../n19-h8-six-active-fifteen-contacts-excluded-1345/theorem.md).**
   The 36,16,10 labeled calls to its three charts use
   cyclic orders of subsets of H₀, specified contacts
   to L and prescribed W-distances. In chart 2 the
   common contact T is on H's side of BC by TH<1;
   in chart 3 HY<1 selects the near QC-intersection.
   The XY=R conditions in charts 1 and 2 and every
   additional low pair follow as before. Chart 3 needs
   no R-edge. Hence f≤14 and e+u≥5.

## Ledger of the remaining charts

5. **[1348](../n19-h8-six-active-low-contact-matching-1348/theorem.md).**
   The seventeen outer masks are enumerated by the
   reduced order, coverage of A by diameters, diagonal
   sums and u≤v≤2. In types 6 and 7 at least twelve
   contacts go to the eleven sites of L, forcing a
   double. All other distances of that site to H₀ are
   low. Its two supports are on the same side of UV.
   For adjacent letters use the cap sign above; for BH
   and FC both signs are tried. This excludes those
   six masks, leaving the eleven matching labels.
6. **[1349](../n19-h8-six-active-six-mark-matching-excluded-1349/theorem.md).**
   In type 5 at least eleven contacts go to L. For a
   contact from an active center the opposite matching
   end cannot also be a support since UV separates the
   two. The angular capacity test uses that low length,
   all other distances to H₀ at most one, and minimum
   separation at least 1/128. It does not use containment
   of the counted sites in the reduced polygon.
7. **[1352](../n19-h8-six-active-double-trapezoid-reduction-1352/theorem.md).**
   In types 2,3 at least thirteen contacts go to L,
   in type 4 at least twelve. This forces the indicated
   two or one doubles. The impossibility of two different
   common contacts at a short chord, using the low bound
   between L-sites or the unit bound to an active site,
   is unchanged. The common-contact signs use the same
   low distances; orientations involving only H₀ use
   its strict cyclic order. The remaining cell tests
   count contacts at L exactly as in 1349.
8. **[1353](../n19-h8-six-active-complete-1353/theorem.md).**
   The last four labels have twelve contacts to L and
   require a double. The clockwise signs on BP,PH,FQ,QC
   are the reduced-side signs above; BH uses both. The
   low distances to the chosen double, the unit bounds
   to H₀ and the capacity charge of ten more contacts
   all apply unchanged. These last charts exclude type 1.

This exhausts the single-pair case. The cited finite
calculations are dependencies, not new searches.
With nine strict vertices there are only three inactive
strict vertices. Every unit pair among them crosses each
diameter, so their unit graph is bipartite. With at least
two edges it must be a path of length two. Both edges
also cross each active-active unit pair by the strict
diagonal sum, proving the stated specialization.
