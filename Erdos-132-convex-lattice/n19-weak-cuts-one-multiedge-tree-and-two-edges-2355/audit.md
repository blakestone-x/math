# Independent review: a multiedge tree and two single edges with cuts

**PASS** on [the exact theorem and its submitted certificate](theorem.md).
This is an internal nonauthor mathematical and computational audit,
not peer review, formalization or a result for all nineteen-site sets.
It uses one multiedge tree, two other single edges, a cut, and the
weak minimum inequality, **including equality**. No two-component
reduction is needed.

## Geometry and the score endpoints

I checked the interfaces of the sixteen cited inputs at the
source identities in the submission. I did not re-prove those
earlier theorems. In particular the hull exclusions 1014, 1018,
1023 and 1227 are used only after 1016 and the diameter count
put the failure in the nine-distance case. The seven low ranks
follow from the two higher ranks and 1319, not from a bound on
the third rank alone. The all-deficit star result 2183 and the
bare hinge result 2180 dispose of their two cases. The latter
does not remove a branched three-edge-diameter tree.

Opening at a cut gives exactly three simultaneous steps in the
half-period (1960 §§1–2); the four arm incidences per occupied
step remain distinct even on a singleton shore. Intermediate
fan leaves suppress only repeated single advances, not arm or
endpoint slots. The actual active count is $a=t+5+u$, so
$9\le a\le14-c$ and $2r\le c\le5$. There are $a-6$ single
advances, of which one starts the tree and $u$ repeat a type.
Their marked switches, the vacant legs, the $c-g$ cuts,
$4r-K$ arms and the unit incidences of noncut isolates count
disjoint classes in the original set. This gives
$J-B+r-K\ge 2+u+b+i+(g-r)$. The seam comparison is strict
for span less than one so the weak boundary presents no
exception. A selected noncut double is low to all remaining
sites: a third tight active is impossible and a unit to an
isolate would make it a cut endpoint.

For a nonstar with the two other components and a cut, the
direction bound of 2334 §1 gives $p<.159$. I checked the two
terminal readings against 2302 and 2309. In the latter case
$WR+ZS<WS+RZ$ and $WR+VN<WV+NR$ supply the two additional lows.
For neighboring vacancies the third jump is occupied; every
outer-edge cross pair is low. For 2291 the six auxiliary
witnesses may be mutually diametral: the three doubles leave
ten sites and at most $2+u\le4$ need to be discarded. The
FH, HF and TWO tests of 2322 require only the local readings
and $p\le.255$. In the cut-vacancy reading the two near arms
are at the **same** single edge, so both present give exactly
the Cut-F configuration of 2334 or the C–A₂ configuration of
2337 after the permitted symmetry. There is no insertion of
an unmeasured unit into a list of presumed lows.

[My discrete check](audit_ledger.py) distinguishes the two
specific sides, the two individual marks, and every individual
arm, not just their numbers. Of 703 literal masks under the
score and end restrictions (172 after coarsening), 62 survive
the neighbor tests, each with score exactly two. Thus
$u=b=i=g-r=0$ **before** dropping end $F_1$ states; now $t\ge4$.
After this drop there are 20 adjacent occupied masks and ten
other masks. The latter split as $4,4,1,1$ for
$F_2,A_1,F_0,B_2$ respectively. See [output](audit_ledger.txt).

For two occupied jumps, the terminal edges of the long bare
path and the two single edges induce a matching since $t\ge4$.
An actual cut from each jump gives a family of six disjoint
pairwise crossing chords. Their two endpoint lists repeat
in the same order; the oriented determinant at each ordered
pair is positive. Each portion between the cuts contains a
chosen diameter, so even across the seam exactly four gaps
are cut-diameter and two diameter-diameter. Exchanging heads
costs respectively $\chi$ and $2\psi$, with both exchanged
distances at most one; hence $\chi+\psi\le\pi/4$. At $p=1/8$
the cosine is strictly below $.70$ using
$\sqrt{63/8}>14/5$, and both angles increase. Thus the
closed cap $p\le1/8$ covers every remaining case.

For the 20 adjacent masks the two near arms at the common
single edge are present on **both** jumps. One jump is fully
armed. Of the at most five cut endpoints, at least two are
at the other jump, giving a singleton shore on the fully
armed one. Read from it with that singleton $T$ on the second
shore, using its last-last cut $ZT$ and the other first-first
cut $NS$. The singleton gives both $AT=WT=1$, in addition to
$RZ=RN=WS=1$. In order $W,N,T,R,S,A,Z$, the five side/arm
lows $WZ,RT,WN,RS,AZ$, the occupied nonmark $AR$,
common-chain $AW$, third-component $AN,AS$, and four
between-cut lows are precisely all thirteen unlisted pairs.
The mate $B$ of $A$ is distinct and within one of
$W,R,Z,T,N,S$. This is 2337 §4 even when $AB$ is a single
edge. Thus these masks do not persist as additional chart
modes.

## Coordinate checks

The positive cross product of $R-W$ with $Z-W$ gives the
plus sign in (6); the component of $R-W$ along $E$ is
$(z+p/z)/2$. The negative normal for $T$ follows from
$W,T,Z$. The weak inequality gives $p/z\le z+\sqrt3$,
**not** $p/z\le1$. The wrong selected junction sign on
$WN$ has scalar product at most $D\cdot WN/2$ with $R-W$
at $W$, so its squared distance from $R$ exceeds one.
The analogous test at $RS$ uses $W$.

* **F₂.** One can name the unique present near arm $RZ$ by
  exchanging rows. The second cut endpoint need not have the
  other arm and is not used as measured. The reversed
  $1,D$ distances give the reflected trapezoid with $p=xy$.
  The two inward junctions have ordinates $F(x)$ and
  $H_0-F(y)$. The ten measured low slots and anchors
  $Z,Y,X$ have precisely the required statuses.
* **A₁.** Of the four choices of selected side and marked
  leg, each leg meets that side at a unique endpoint.
  Reading from this end and exchanging rows if necessary
  gives $WN$ selected and $WS=1$. Ptolemy gives
  $0<p/(ab)<1$. The projections fix the positive heights;
  rationalizing $g_0-F(a)$ gives the stated $X$ formulas,
  and $XW=1$ implies $SX^2=2X_x$. The five plus eight
  low slots and the extra $z$ axis include this orientation.
* **F₀.** Take the fully armed singleton shore next to the
  first measured single edge. Here $T$ lies below $WR$,
  $\rho=AW\ge p$ by Ptolemy, and $A,Z$ are on the same
  indicated side of $WT$. Their positive determinant fixes
  $\rho>z$ and $AZ=\rho F(z)-zF(\rho)$. The mate $B$
  satisfies $BT\le1$, so its half-angle sine is at most
  $1/2$ with **both** signs needed. Each distance of $B$
  to the six others is at most one and may be low or unit.
  It is not charged as a thirteenth additional site.
* **B₂.** The positive directed gap between $WR,NS$ is
  $2\alpha$; there is no intervening chosen chord there.
  Four remaining cut gaps and one diameter gap yield
  $\alpha\le\pi/2-2\chi-\psi$. Substituting
  $\sin\chi=\sqrt{p(8-p)}/(2D)$ and $\sin\psi=\sqrt p/D$
  into $D\cos(2\chi+\psi)$ gives exactly (9).
  The two squared leg lengths are
  $1+p-xy+k^2\pm2H_0k$. Exchanging rows, translating the old
  $R$ to the origin and rotating by $\pi$ carries
  $(x,y,k)$ to $(y,x,-k)$ and interchanges $Z,T$.
  Thus the submitted nonnegative branch loses nothing.
  In either sign $|k|<(xy-p)/(C+H_0)$ and $xy>p$; with
  $x+y>0$ both projections are positive. The true side
  lengths are less than twice the projections, giving the
  $1/256$ root bound. The left normals to $(x,k)$ and
  $(-y,k)$ give both junction coordinates. The fourth
  variable measures a genuine signed transverse displacement,
  not an assumption of zero displacement. $Y$ is one of
  the twelve outside the seven-site population base.

## Computation and separate diagnostic

I verified the twelve file hashes and compiled and replayed
the four submitted C++20 programs and Python ledger. Every
output matched exactly. I checked signed floor and ceiling,
corrected root endpoints, clipping at the inclusive minimum,
closed dyadic subdivision, auxiliary-axis existential
short-circuiting and the assertions on all passing leaves.
The forward rank costs are necessary by the adjacent squared
ratio bound four, including the last step to the unit.
Only a forced low is added in the optional mate test.

For a **distinct diagnostic**, [this runner](audit_replay.py)
uses the submitted chart formulas, dyadic primitives and
subdivision code but replaces both the rank and population
routines with [independent tests](audit_spectrum.hpp).
It also covers $-1\le\eta\le1$ directly in B₂ and permits
two more primary levels. This is not an independently written
implementation of every chart.

The replacement sorts slots by decreasing lower endpoint.
Starting at the mandatory unit, when another label is needed
it uses the larger of the pending lower bound and a quarter
of the previous value. This is at most the next true label
in descending order: the higher labels cannot reach the
pending interval, so the next must reach at least its lower
end, and the ratio supplies the other inequality. The first
slot always costs a low label. Scaling by $4^7$ keeps the
bridge divisions exact. The independent disjoint witnesses
are also selected in reverse order.

For six or seven disjoint lows, I used the reversed anchor
order and intersected the two endpoint-derived foot and
height enclosures for two known anchor radii. With one
unknown low, two known radii are covered by the three cyclic
anchor pairs; after the first pair it suffices to force the
remaining radius unknown. For two unknown anchor radii they
are equal, giving the perpendicular-bisector construction.
For three unknowns reserve a circumcenter even if the
anchors are collinear. Required unknown slots share one
possible squared value, and accepted rectangles merge only
at strictly subminimum union diameter. The clipped coordinate
box contains every actual point since one measured site
is the origin. These are upper bounds on population,
not existence tests.

[Diagnostic output](audit_replay.txt): zero unresolved boxes
in each mode, including both signs in B₂. From this directory:

    python3 -IB audit_ledger.py | diff -u audit_ledger.txt -
    python3 -IB audit_replay.py | diff -u audit_replay.txt -

For the original source files only, SHA-256 of lexicographically
sorted file contents concatenated without separators:
`37c775dc06ab7aa15eb9154ffd056b318732018000612887f84e748c36f781f1`.

    521c251dba57209ad64ced353760f56559a906e332aa176751dd7c3c0b1036a8  A1.cpp
    b13034f47974ccefbc5de05aace091880f10d014d7fd4e028db05d67fccec504  A1.txt
    1cd0ae02b2d0b78b7a437f1213bd70af90de42b24e103a83b5e88cd8f99148aa  B2.cpp
    55410b75590e31c64c960c51ee4019ad865dc11ea504bfefbc0f9b2a3cc2b00d  B2.txt
    cf729cca74863d34cb5912b7b860613f9c4b0e8f2e9ef43d5bf564de293f77b8  F0.cpp
    7de57c472932fece053d0f1d55d75d6f15dd5cdd1f8c00c83c3ff23c831cc3d6  F0.txt
    a9644cbc35fc647437ca86afec4ed08e43aaf70ee3ab22a55809feac07f29860  F2.cpp
    1e1ec6db982e60700ee98c469ccf72e4220c1f9a49d9268df9a4437328ec62cd  F2.txt
    b6956982a410e825cea43d3395be0b28006dfe4fda10cc65bae8f31ef2d82cc9  common.hpp
    8322f4bd150493ef20f4bca2fa518c89b92dd1ad3f3c91a017b190eb5f792995  ledger.py
    dddc210349dec19895c8961ba86d62e4b162786a997ec825c5d32b119e568102  ledger.txt
    b1b87be2695237551b64b28183f30e7a1dfd98f607372cec8baa9617694ccd05  theorem.md
