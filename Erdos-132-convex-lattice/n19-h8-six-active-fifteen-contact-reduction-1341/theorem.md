# Six active sites and a fifteen-contact threshold

**Theorem.** Suppose a nineteen-point exactly-nine-distance
counterexample to Erdős–Pach #132 has eight strict hull vertices,
six of them diameter-active. Write D>d for the largest lengths,
A for the six active centers, U,V for the other two vertices,
and J=X minus A for all thirteen inactive sites. As in the
[three-mark cut](../n19-h8-six-active-three-mark-cut-1331/theorem.md),
let e count d-pairs in A, and u,v the numbers of d-neighbors in A
of U,V respectively, naming the pair so u<=v. Set W=J minus U,
and let f count d-pairs between A and W.

**If f>=15**, the only possibilities are
```
        f=15,    (e,u,v)=(3,1,1) or (2,2,2).
```
Every site of J is supported from A at d, so J and both
twelve-site deletions are strictly convex in their own right.
There are at most 62 labeled incidence patterns under the
conventions below, before inserting the smooth points. These
are necessary data, not realizability claims or isometry classes.

In particular this applies to **all e+u=4**: UV is the only
d-pair inside J and d has at least twenty pairs, so
f>=19−e−u. The [three-mark exclusion](../n19-h8-six-active-three-marks-excluded-1336/theorem.md)
already gives e+u>=4. Thus for e+u>=5, f<=14. This last
range and the eight-active case are not settled here.

## Contacts and ranks

Assume f>=15 throughout. Count only A-to-W contacts in f.
The inactive center U has one further contact V in W;
never require a degree-two bound into A union {U}. Use
[1331](../n19-h8-six-active-three-mark-cut-1331/theorem.md)
for the contact geometry. Specifically each W-site has
at most two contacts in A. Use the c centers of A meeting
W at d; c>=3 since two circles give at most two doubles.
Their radius-d disk intersection contains W. The positive
short arcs occur in center order. With t unsupported sites,
j occupied junctions, m nonvertices relative to W and s
smooth singles (flanked on their own arc), we have
```
       f=12−t+j,   j<=c<=6,   m<=t<=3,   s>=f−2c.
```
V is strict, and not smooth by UV=d and short-arc strictness.
Nonvertices and smooth sites do not meet any pair of the
diameter R of W. There are at least nine strict sites in W,
so R is third-largest: with at most six lengths in W, any
strict nine sites would be cocircular by Lemma A in the
[nine-site proof](../n19-h6-four-hull-cycle-1216/theorem.md)
(the other sites have zero exceptions at six lengths).
The [twelve-site grid argument](../n19-h7-sterile-fifteen-spoke-three-nonstrict-1267/theorem.md)
excludes this even allowing a nonstrict central site.

Call a center good if two W-contacts share an R-neighbor.
It has no d-neighbor among the c used centers or U, and
its used D-partners must contact that neighbor by the
projection proof in 1331. If f>=2c+5 then at least five
smooth sites are forced. By the
[five-smooth argument](../n19-h7-spoke-bound-1234/theorem.md)
there are exactly five, and the seven remaining sites make
a seven-cycle of R-pairs. This application uses only W and
the contact geometry; t<=2 here since the number of singles
is 24−f−2t>=5. Each center takes at most two cycle contacts
and two make it good, by the short-cap argument. Consequently
f=2c+5, c>=5 and all c are good. If c=6 no internal d-pair
of A union {U} is possible. If c=5 every such pair touches
the one unused center, which has at most two d-neighbors
there: by the fan lemma a middle d-neighbor could have no
W-contact. Both contradict e+u>=4.

Thus c=6 and 15<=f<=16. If s>=5 the same cycle would
receive at least ten contacts, giving at least four good
centers and permitting at most three marks in A union {U}.
Therefore 3<=s<=4.

## The reduced inner order

Delete the s smooth sites and m nonvertices, leaving b=12−s−m
cyclically ordered strict sites B, including V. Write E for
the R-graph, supported entirely on B. When m<=2 discard E
if some three vertices cover its edges and at least two of
the three have at most two neighbors outside that triple.
The remaining b−3 vertices with the s smooth sites and all
m nonvertices give an impossible nine-set by the
[qualified extension test](../n19-h7-three-pair-strata-1243/theorem.md).
It has at least seven specified strict vertices. The three
outside sites are strict, and two qualify if six lengths
occur, since the only possible new length is R.

For b=6 this test excludes all crossing-compatible graphs
and for b=7 it leaves only the step-three cycle, as checked
in [1250](../n19-h7-sterile-sixteen-spokes-1250/theorem.md).
That cycle would receive f−s>=11 contacts, impossible as
above. When m=3, necessarily f=15, t=3,j=6 and s=3,
so b=6. Instead test **two** covering vertices each having
at most two other neighbors: use their complement, the
three smooth sites and two nonvertices to make the nine-set.
This is the precise extension argument of
[1267](../n19-h7-sterile-fifteen-spoke-three-nonstrict-1267/theorem.md),
using the two outside strict sites as extensions.
Also discard the three-edge perfect matching by its
maximizing-transversal proof. This use needs only the
nine strict sites of W and the absence of other R-edges,
not a sterile center; see also
[1281](../n19-h7-active-shorter-spoke-nonvertices-1281/theorem.md).

Enumerate all graphs with disjoint edges crossing, recursively
adding edges in increasing order. Maintain the possible covers
in a bit set, then test the degree condition. With k covering
vertices, k=2 or 3, graphs on at most k edges can be skipped:
one endpoint per edge and padding gives a cover, and at most
one vertex could have three neighbors outside. The remaining
inner counts at b=6,8,9 are 146,89,1360.

## Incidence enumeration

Label the eight strict vertices from U=0. Choose V at
any other index. As in 1331 enumerate the three through
five diameters G on A, the marks M in A union {U} and
the v contacts from V to A with u<=v<=2. Each diameter
crosses UV. Use the same diagonal tests and the fan test
on A union {U}, since all seven centers have W-contacts.
Every mark is at an end of its combined G,M fan there;
thus |M|<=7 by degrees. The search for |M|=4 through 7
gives 92,16,1,0 labeled masks respectively.

Use the cyclic endpoint enumeration of
[1298](../n19-h7-five-pair-sixteen-and-fifteen-reduction-1298/theorem.md),
now on **six** lists. After smooth sites are removed there
are f−s contacts, so choose 12−f+s singleton lists, each
stored as a repeated index. Choose j=f−12+t of the six
boundaries to share an endpoint; no singleton may share
both ends. Fix the first endpoint of the first active
center at index zero. Distribute t−m unsupported strict
sites in all ways over the b−t+m advances between distinct
successive events, including the wrap. Inside a list any
skip must be R-inactive by the open-cap test. Smooth
sites are not placed. Try every B-index w for V with
the prescribed contacts.

Apply the following tests exactly as in 1331:
* Actual A contacts at B-sites other than V cross UV.
  Thus each supported one has a specified side and any
  R-edge avoiding V must have endpoints on opposite sides.
* Transfer R-pairs of two starts or two ends to G when
  both lists are nonsingletons and neither contains the
  opposite site, as in the three-pair proof.
* Apply the directional flank test to M from nonsingleton
  active lists, including U's singleton {V} as a possible
  receiver. Test the good-center rules above. All R-active
  contacts are recorded, since no such site is smooth.

The result is 1,520 labeled alignments:
```
 f   m  s  b   endpoint patterns    alignments   left after all tests
16   0  4  8           78                 46                0
15   3  3  6            1                  0                0
15   1  3  8           78                 46                0
15   0  4  8          726                450               30
15   0  3  9          364                978               32
```

## Local incompatibilities

First reject 352 mixed full/incomplete instances by
[1279](../n19-h7-three-pair-junction-incompatibility-1279/theorem.md),
166 extra marked flanks by
[1301](../n19-h7-three-pair-extra-flank-1301/theorem.md)
and six by [1307](../n19-h7-three-pair-two-half-flanks-1307/theorem.md).
The functions `instances` and `extra` use the very same
crossing, side, rank and contact hypotheses as 1331,
with each marked inner pair an R-edge. Another 210 have
the [three-junction obstruction](../n19-h7-five-pair-three-junction-closure-1305/theorem.md).
The function `wing` tests all six active centers' prescribed
high and low pairs, the opposite-side condition and three
distinct doubles with the required R-edge. Even a double
not at R has its complete contact list, by the two-contact
bound into A. All these obstructions are local; they do
not require seven globally active centers.

## A minimum-pair budget

For this part normalize D=1. Let μ be the minimum length;
d>1/2 since W cannot consist of a diameter midpoint.
The checker uses either of the following situations.

1. A junction X between two centers sharing a D-partner P
   with separation below D, and an R-neighbor Y of X absent
   from both lists. The averaging proof in 1331 forces PY=d.
   This directly rejects 207 rows (`avg`). For another 403
   (`witness`) it gives
   ```
        Δ=d²−R²>μ,   1−R>μ,   μ<(2/sqrt(3))(1−d).
   ```
   The last bound follows from
   μ<=cos θ−sqrt(d²−sin²θ) for center separation
   2 sin θ: here that separation is at most d, so
   cos θ>sqrt(3)/2 and sqrt(d²−sin²θ)>=d sqrt(3)/2.
   As in 1331 the angular cone gives at most one
   minimum neighbor in J at each active center.
2. Eighteen more rows have a good center and a perfect
   matching among the diameters. Here f=15,t=0 and u=1 or 2.
   The [good-center gap proof](../n19-h7-sterile-good-center-exclusions-1251/theorem.md)
   gives Δ>μ and 1−R>μ, and at most six mixed minima
   into **W**, two per matching edge. Its hypotheses hold
   since W is strict and every D-partner contacts W.
   Any further minimum from A to U forces a d-contact to
   U at the opposite matching end. Thus the mixed total
   into J is at most 6+u.

In both situations the checker verifies u>=1. By the
exclusive-contact inequality of 1331, minimum pairs within
A or within J must have nested supports across A,J, using
Δ>μ. All supported minimum pairs in J share a center
and are consecutive along its short arc. This allows
at most f+u−6 pairs between supported sites. Among centers
at most one pair could be minimum: even restricting supports
to W a nested pair would require a singleton list, of which
there is at most one. Its sole site is shared with at most
one other center.

Moreover any such center minimum AF **loses one** of the
f+u−6 slots. Let X be their common contact. On the longer
list take an actual adjacent step XY from X among J
contacts, including intervening smooth points or U. F and
A cannot share two contacts: at center separation μ<d
the two intersections are farther apart than d. Thus if
A supports Y we have FY<=R and
```
 Δ <= FX²−FY²−AX²+AY² <= 2μ |XY|.
```
Since μ<1/2 (already 11μ<=πR in these rows), Δ>2μ²,
so the slot is not minimum.

For good-center rows this totals at most 15+u−6+6+u<=19.
The f=16 witness rows have t=0,u=1 and total at most
16+1−6+6=17. In the remaining witness rows f=15,t=1.
Their one unsupported site T needs a separate bound.

### Including U in the unsupported-site charge

If no mixed minimum occurs, at most six pairs at T suffice.
Otherwise d>=1−μ by taking a diameter partner at the
active end of a mixed minimum. Also 11μ<=πR by the
perimeter of W (at least eleven strict sites). Hence μ<1/5:
otherwise R>7/10 and d<1−6μ/7<=29/35 by the witness
bound, contradicting R²<d²−μ.

Translate T to the origin. Each minimum neighbor μp in J
has an active supporting center with vector a. We have
|a|>=d−μ>=1−2μ>3/5. All selected a-directions lie in an
arc shorter than 120 degrees: two separated by at least
120 degrees would be farther apart than 1, and measuring
angles from any one direction then gives spread below
120 degrees. By the [Voronoi argument](../n19-h7-four-pair-sixteen-strict-1296/theorem.md)
at most three p-directions occur. Indeed among these directions p maximizes
dot product with −a, since its center
is at distance d from μp and within d of every J-site.
Their closed angular cells have widths at least 60 degrees
by minimum separation. An arc meeting four cells, even
at endpoints, contains two whole intervening cells.

For u=2 the checker verifies T has an R-neighbor C in W
**different from V**. Thus C is within R of all J, including
U. Write C=Rq. Then q·p>0 and
```
 2R q·a >= R²+(d−μ)²−d² >= R²−2Rμ−μ²>0,
```
since |C−a|<=d, d<=R+μ and R>7μ/2. But T is
unsupported, so |a|<=R<1−μ and
```
 2μ p·a=μ²+|a|²−d²<μ²−μ.
```
Thus p makes angle greater than 120 degrees with a, and
strictly between 30 and 90 degrees with q. At most two
such p fit, one on each side, as in 1250. The totals for
u=1,2 are at most 10+6+3 and 11+6+2 respectively,
both below twenty. This completes both minimum tests.

## Applying the inactive-pair obstruction

The remaining test uses the local data of 1336. Choose
six outer sites B,P,U',F,Q,V' in cyclic order up to
reversal, with U',V' the two inactive sites and the
other four active. Require the exact high pairs there,
including the alternative for PF. The two R-neighbor
doubles X,Y at B,P and F,Q must both differ from V,
so neither touches U or V at d. For PF low the first
chart uses nothing else; this eliminates six rows. For
PF=d require also V'=V, B and V globally adjacent,
and the additional site in B's contact list with an
R-edge to V, different from X,Y and contacting none of
P,Q,F. This supplies the third site's low radii and
orientation for the second chart and eliminates 90 more.

The remaining 62 rows all have t=0, V=4, |M|=4 and
1<=u=v<=2, as checked. In particular when exchanging
the two inactive labels f stays fifteen and the same
reduction applies again. The printed counts do not
identify the two orientations or insert smooth sites.
Run `python3 verify.py` with assertions enabled;
`--ledger` adds witnesses and `--residual` prints the
remaining labels with s, A, G, M, V, the active contacts
of V, its B-index, the list endpoints and E. No prior
nine-site or interval certificate is rerun here.

