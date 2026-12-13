# Independent check of 2294, strict cuts only

**PASS, exact bytes below.** I checked the theorem for nineteen distinct planar
sites with at least eleven strict hull vertices, a P5 with one additional
diameter leaf attached internally plus a separate edge, a cut, and m<w.
This is an internal, nonauthor mathematical audit, not a Lean check,
external peer review, a weak-gap result or an unrestricted result.

* theorem.md: afe58b63c1bea11861696f4790a19beb611b4ea04ca99445292cfa6c34ff4427
* verify.py: 80cbe0d9be35e0c5c48c0ca69d4cd9a85c1ec8699cba5976a5e84ac4ca0aae3b
* replay.txt: 1709aacd9bcd55b791a0b2eb203251a67e08939a4656f49a2c8bf5ea0d8b4d18

**Independence.** I had separately investigated a sibling-adjacency
obstruction in a different ten-hull problem. The author confirmed no use
of that proof, code or derivation in this packet; the earlier assignment
handoff about a P6 and edge is not this topology. I did not contribute
to this proof. Here I checked the signed angles from scratch and wrote
a different enumeration. No 2288 or unpublished single-cut result was
used. I read all six direct inputs at dbc4137f03d35c208495fb8eb2623bcbf4227971:
1319 (b6e798c7), 1030 abstract theorem (e2b3ec50), 1960 §§1–2
(03b0a91b), 2106 §1 (2b5bf439), 2221 mixed (3c56c36c), and 1838 local
(cac28acc); prefixes here are git blob IDs. The original 1838 interval
certificate is a cited theorem, not a computation repeated in this audit.

### Reduction checked

Six diameters leave at most eight rich lengths including one; each lower
one satisfies the next-larger bound of 1319, so left padding by halvings
is legal. Anchoring the first active vertex, I tried cyclic words and
recovered one dihedral diagram per shape, with 4 and 8 labeled orders
respectively. Noncrossing unit/diameter pairs need both diagonals at D;
testing produces exactly the displayed mark supersets. In each shape
the stated induced matching of size three exists. The vector-sum
exchange gives D≤2/√3, and 4√3−6<1 gives 6m<D, while 5m<1 follows
from 5·2(2/√3−1)/√3<1. In C, decomposing the four-matching projective
circle into two intercomponent and two intracomponent gaps gives
4α+4β≤π. At D=28/25, cos(α+β)=(1325−√51993)/1568<7/10; hence D<1.12.
The rationalized w bound then gives 7m<1 and 8m<D, both strict.

Three fan mates lie on a short D arc through the intermediate mate.
Every unit disk containing the extremes contains the intermediate
mate strictly: its D-circle intersection has aperture below π, and
the ordered intermediate angle is strictly inside. For each retained
center Z the witness F in §1 has FZ²=1+tVZ² and for other retained
centers W distinct from P,V,Z has FW²≤1−t+t²D²<1; P,V themselves
are allowed, and moving toward the strict midpoint makes all other
constraints strict. The resulting connected arcs are short, with
negated normals exposing their corresponding centers. Thus the proper
transverse doubles permitted by 1030 occupy distinct consecutive
gaps in exactly the indicated retained cyclic order.

For a cut between inactive sites, §1 of 1960 applies even when the
tested disjoint unit has a nonextreme end. I inserted the cut ends
in all original gaps; the two jump pairs, opposite arm letters and two
lost legs per jump match the source. Coordinatewise ordering gives at
most c−r cuts, and first/last availability at most four arms per jump,
also for singletons. Therefore the maximum number of units is
17+r+s+o−i before missing slots; at least twenty forces i≤3.
The active pair comparisons of 2106 §1 hold pairwise without assuming
sibling separation elsewhere; only 01 in S can survive at or below w.
The two components and D<1.16 give all hypotheses of 2221 mixed (a).
In particular q matches are disjoint, cut sites and ordinary doubles
cannot match, and even at b=11 the B graph is a path forest. Including
internal I edges and the cover correction costs at most 3i+[i=3].
Independently enumerating direct edge counts gives no i=0 and q>0,
so D−1≤m follows from a matched pair.

For c=o=2 one necessarily has i≥2, at least three arms and at least
three active marks. Retain one full-arm cut endpoint and omit only its
partner. The remaining ten inactive sites are mutually low, even though
one has a unit contact outside that ten. Each of the three selected
doubles has exactly its indicated two active contacts by 1030. The
three spans are low by the mark list. Enumerating cyclic six-subsets,
rotations and reflections from the full diagrams recovers all eight
listed local readings; in each case the forbidden legs of 1838 are the
two available legs, incompatible with ≥3 marks. This test was not
extended to c≥3.

### Terminals

The four disjoint C diameters have at least q−4 fully matched pairs,
each requiring a span ≥7 on a common B path. With ten vertices only
six positions can participate; with nine, the four possible positions
cannot also spare both cut endpoints, which require a span ≥8; with
eight even a cut is impossible. Direct counts eliminate the other C
rows. In S, a noncrossing inactive drawing of edges of length ≤w exists
since w<2m/√3: the obtuse-or-right quadrilateral angle argument forbids
crossings and no intermediate vertex fits. Triangulation gives ≤22
inactive edges since b≥8 are strict inactive vertices. With ≤16 mixed
by 2221 and ≤1 active, no second rich short length fits. The near
intersection shift F(z) is strictly increasing in the positive span z.
Hence occupied seams have one common z>w and pivot matches at m.
For the reflection in §5, “same side” refers to the line **through
5 and 6**, a supporting line, not its perpendicular bisector. Reflection
in the perpendicular bisector exchanges 1 and 3 when both indicated
marks are present, fixes 2 and gives |23|=|12|<|02| by strict fan
order. Counting every allowable mark and arm total leaves exactly
the two displayed aggregate S rows, including the one missing hinge
when all three seams are selected. Saturation forces |01|=m.

If both siblings match, their two match radii about 5 are one.
Subtracting cos α from 2cos²t−1 gives
((D²−1−m²)²−3m²)/(2D²)>0. Thus 2t<α<λ, and among all four sign choices
the only possible separation is α+2t. The visible angle at a seam
endpoint is arcsin(z/2)−arcsin(z/(2D)), strictly increasing and larger
than the same expression at z=m. This gives λ<α+2t<2λ with no equality
case or wrap. The short supporting arc is connected within K; every B
site now belongs to its boundary because the cut arms are full. No third
site fits between these two on that arc. The sibling matches therefore
consume the unique omitted cyclic adjacency and must occupy slots 0,9.

I replayed the author's checker byte-for-byte. Independently, I generated
the seven matched letters in path order with an eighth omitted, then
inserted three holes for the ordered cut endpoints and an ordinary
junction. The span tests use ≥6 for a cut, ≥5 to a support or between
matched diameter letters, and ≥4 between matched unit letters, with
no compulsory ordering of matched pivots. Across 16 masks I obtained
166 tentative assignments. All matched both siblings: 98 had sibling
span one, 42 span two, 16 span three, 5 span four and 5 span five.
None had span nine. Run Python 3 with assertions on independent.py
and compare independent.txt. No numerical approximations or optimizer
were used.
