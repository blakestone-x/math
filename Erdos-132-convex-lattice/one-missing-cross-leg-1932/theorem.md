# One missing cross leg still forces a rare third distance

Let n distinct planar sites have largest distinct distances
D>1 and 1. Suppose the **entire** diameter graph consists of
f≥4 disjoint edges and isolated vertices. Let A be its a=2f
endpoints, T_i in cyclic order, with mates U_i=T_(i+f).
For each i modulo f, call the two sides at indices i and
i+f a jump; its cross legs are U_i T_(i+1), T_i U_(i+1).
These a legs are counted as unordered pairs, not counted
again when i is shifted by f. Suppose exactly one has
length below one, all others length one.

**Theorem.** If the unit distance occurs on more than n
unordered pairs, the third-largest distinct distance d
exists and occurs on at most n pairs.

Together with the [full-cross case](../full-cross-matchings-third-distance-rare-1923/theorem.md),
this proves the two-rare-distances assertion for these
matchings with at most one missing cross leg. It allows
arbitrary isolated sites in the diameter graph. The proof
below uses the unique deficient jump; it does not cover
arbitrarily many missing legs.

Write p=D²−1. We use the
[circumradius barrier](../diameter-matching-circumradius-barrier-1926/theorem.md).
It gives D≤sec(π/8)<1.084 and d≥D/√2. At a diameter endpoint
the active distances decrease strictly in each direction
from the mate by [pinned order](../exposed-targets-pinned-distance-degree-1899/theorem.md).
Thus the active unit pairs are precisely the a−1 marked
legs. Every active side and two-step chord is at most d.
For any active side x and opposite side y one has xy≥p:
subtract the two squared cross-leg lengths from the two
squared diameters, obtaining twice a scalar product bounded
above by 2xy. In particular p≤x<1.

Let K be the intersection of the unit disks centered at A.
All the other sites are in K. As in the
[ratio-free structure proof](../ratio-free-full-cross-structure-1919/theorem.md),
every defining circle has a positive arc: its unit step
toward its mate lies strictly inside the other disks by
D²<D+1 and the matching hypothesis, independently of the
cross legs. The arcs are connected and in active order,
with exactly two supports at each junction. Let C_T be
the **closed** arc supported by T, with its endpoints shared
with adjacent arcs. Write J(P,T) for the junction of
consecutive centers P,T. An arc is populated if it contains
a site, including an endpoint. A single means a site in
its open arc. Let j,s,t count the selected junctions,
singles and interior sites of K, respectively.

## A one-leg comparison

For any consecutive active T,Q with mates U,V, one of
UQ,VT is unit. For any X∈K,

    |X J(U,V)| < max(|XT|,|XQ|).                           (1)

Indeed after interchanging ends let UQ be unit. The U-arc
contains the radial step toward T and its junction with V
lies strictly on the Q side of UT, since V is on the other
side and the radial step is strictly inside V's disk.
More explicitly on the U-circle the cut by V's disk is
the short interval about UV containing the radial direction
UT in its interior; the endpoint on the Q side is reached
before UQ, since |VQ|=D>1. The other endpoint of that
cut cannot be J(U,V): the U-arc ends on opposite sides
of its strict radial witness, and the neighboring center
on the other side cuts off that other end. This last sign
also follows because each of the two cutting intervals
has its own center direction on the opposite side of UT
from the other, and neither interval contains the other
(each supplies one junction). Thus the junction lies
strictly between UT and UQ. The direction UX is acute to
UT by |XT|≤1<D; so is UQ. Angular separation from UX on
this short interval is strictly maximized at the ends
rather than any interior point. Extending the radial step
to T cannot decrease distance from X since |UX|≤1. This
proves (1).

For fixed X∈K, distance from X on any closed support arc
can attain its maximum only at the endpoints: an interior
maximum would have to be in the antipodal direction from
the center toward X, impossible since all points of K
lie in the same open half-plane in the direction toward
the mate. Applying (1) gives diam(K)<1. An interior site
has all its active distances ≤d, so by (1) it has no
d-neighbor in K. It has at most two in A by the circumradius
barrier since there are two consecutive full jumps.
Consequently

    n=a+j+s+t,    μ(1)=a−1+2j+s,    j≥t+2                    (2)

under unit richness.

For any single or selected junction X an active d-neighbor
must be immediately outside its unit contacts in active
order. To justify that order even from outside the polygon,
place any active side T,Q at (0,0),(x,0) with the polygon
above, and again orient it so UQ=1. The horizontal coordinates
of U,V are u=(x²+p)/(2x)>0 and v<x, respectively, the latter
by |VT|≤1 and VQ=D. If X=(z,w)∈K and w≤0 then 0<z<x:
otherwise its distance to U or V would be at least D.
Thus

    |XT|²≤2uz−p<x²,    |XQ|²≤(2u−2x)z+x²−p<x²

(the latter affine bound is below x² at both z=0,x).
So neither endpoint of a side seen from the outer closed
half-plane can be a 1- or d-contact. The far chain is in
angular order, and the pinned order argument in the
ratio-free structure proof applies unchanged since d²>p:
the rays at 1,d are acute relative to a unit support ray,
and the outward angular scan past a subunit active target
strictly decreases in distance. For a boundary viewpoint
on the active polygon the two side-endpoint rays are
opposite and excluded by the same calculation.

## Opposite arcs: the ordinary budget

Pair the arcs at T and its mate U. Write P,T,Q for three
consecutive active vertices, and P',U,V for their mates.
Use the following **ordinary** charges for this pair:

* the two candidate active d-pairs P'Q and VP;
* the active d-pairs to P,Q from the T-arc and to P',V
  from the U-arc;
* the adjacent junction pairs J(P,T)–J(U,V) and
  J(T,Q)–J(P',U), when selected and at d.

Let S count singles on the two arcs. No other charges are
included here. We prove an ordinary bound 2+S and identify
when a spare is available.

Angles on the T-circle are measured from TU toward Q as
positive; those on the U-circle from UT toward the same
half-plane. Both arcs extend to each side of zero by the
radial witness. Their endpoints toward Q are J(P,T) and
J(U,V), respectively, by the cut-interval sign in (1).
All tilts are of magnitude less than π/2.

**Active control.** The point P' lies on the Q side of
TU, farther in angle from TU than J(P,T), but not beyond
TQ. Indeed the cyclic order gives the side and the TQ
bound. Its distance from T is at most one and it is outside
P's disk. So the unit step on its ray is also outside that
disk by convexity and |TP|<1; the cut at J(P,T) precedes
it. Thus if |P'Q|=d, all points of the T-arc are strictly
farther from Q than d. To see this, the unit step on TP'
has distance at least d from Q by convexity along the ray
and |TQ|≤d. Then use strict angular comparison: the T-arc
lies before TP', and the separation to TQ is less than π
since TQ is acute to TU. Hence no site on this arc except
the unit endpoint J(T,Q) is possible. By the reversed
reading from U, the only possible U-arc site is J(P',U).
The other candidate VP has the opposite exceptions.
Also on the T-arc the distance to Q strictly decreases with
tilt and the distance to P strictly increases, with the
corresponding statements at U.

**Mixed control.** If |J(P,T) Q|=d then the U-arc is empty.
Put J=J(P,T), w=|UJ|≤d, γ=∠TUJ and η_R=∠TUR for R=P,Q.
We have γ>η_Q. Indeed if UQ=1 and b=|UP| then

    cos ∠PUJ=(b²+w²−1)/(2bw)<b/2≤cos ∠PUQ

by PQ≤1 and w<1. If UQ<1, then UP=1, giving
∠PUJ=acos(w/2)>π/3, while ∠PUQ≤π/2 by PQ≤1.
If γ≤η_Q their difference would be less than π/6;
the side JQ would be strictly below max(w,|UQ|)≤d.
In both arguments the two angles at U are η_P+γ and
η_P+η_Q since the rays are acute to UT on opposite sides.
Now the entire U-arc lies strictly before UQ toward the
Q side: the endpoint J(U,V) precedes UQ even if |UQ|<1
by the same convex radial argument as above using VQ=D.
The unit step on UQ is at least d from J since w≤d and
|JQ|=d. So every U-arc site would be strictly farther
than d from J but below one, impossible. This proves the
claim, including all reversals.

**Adjacent control.** An adjacent pair J(P,T), J(U,V)
has positive tilts α,β on its respective circles. Suppose
its distance is d. If α≤β, the second point viewed from T
has angle greater than β from TU: its sine is sin β divided
by its distance from T, which is strictly below one, and
both angles are acute. Thus every other T-arc point is
farther than d from that second point by angular comparison.
The T-arc has no other site. If β≤α the U-arc similarly
has no other site; equality gives both conclusions. Use
reflection for the negative pair. In particular at most
one of the two adjacent pairs can occur at d.

Here is the ledger. One arc's active contributions total at
most two, one per flank, by strict angular monotonicity.
With only one populated arc, each active candidate at d
forbids the corresponding flank at d on that arc, by
active control. With both arcs populated no junction can
charge a mixed pair by mixed control; if there is a single,
neither active candidate is possible, and without singles
at most one is possible because their exceptions are disjoint.

| Populated arcs | Arcs with singles | Adjacent d-pairs | Ordinary bound |
|---|---|---|---|
| 0 or 1 | any | 0 | 2 |
| 2 | 0 | ≤1 | 1+1 |
| 2 | 1 | ≤1 | 2+1 |
| 2 | 2 | 0 | 2+2 |

These are at most 2+S. In particular if both are populated
and there is **no** adjacent d-pair, attaining 2+S requires
precisely one single on each arc, each tying both its active
flanks. An arc in such a tie has a single at equal distance
d from both active neighbors of its support.

## Remaining charges

Write the unique deficient jump as sides TQ and UV with
mates T↔U, Q↔V and missing leg UQ; thus TV=1. Use P as
the other active neighbor of T. Call T,V the bad centers:
they alone have a neighbor not at unit distance from their
mate. All other centers are good.

The ordinary charges above already include all possible
active-to-active d-pairs except UQ: by active order a d-pair
is at index difference f−1 or f−2, and the only subunit
leg at difference f−1 is UQ. The two choices at difference
f−2 in each opposite-arc pair use the middle active index
and its mate, covering every such pair. The ordinary mixed
charges include all active-to-boundary d-pairs. Each mixed
junction flank is assigned only at the support adjacent
to that flank. By (1) a junction J(T_i,T_(i+1)) can meet
at d only junctions at offsets f, f+1, f−1; the last two
are the ordinary adjacent charges.

For a single X on an arc at a good center, (1) bounds its
distance to every junction strictly below d except possibly
the two endpoints of the opposite arc. But that arc lies
strictly between the two unit neighbor rays from the mate
and so is strictly closer to X than the farther of those two
active neighbors, as in the proof of (1). Thus no d-contact
within K is possible, since a farthest point in K is always
a junction and every junction is strictly closer than d.

Return to the deficient jump. Put

    X₀=J(T,Q), Z₀=J(U,V), X₁=J(P,T), Z₁=J(P',U).

For a T-single X, (1) leaves only Z₀,Z₁ among junctions.
A d-pair of singles has to use the two bad arcs, because
no two singles on one arc can be at d: the whole T-arc
lies strictly between the unit rays TP',TV with |P'V|≤d,
and likewise at V. We add XZ₁, if at d, to the ordinary
adjacent charges of T,U, with the corresponding addition
at V,Q after reflecting the picture. We treat XZ₀ as special
below.

**Validity of the enlarged ordinary table.** Suppose |XZ₁|=d.
On the U-circle Z₁ is strictly between UT and UP and we have
|XP|≤d since X is single. In signed angles measured toward P
from UT, write 0<z<η for the directions UZ₁, UP. The direction
UX has signed angle at least (z+η)/2 because it is acute to
UT and |XZ₁|≥|XP|. Every other U-arc point has smaller angle
than z and hence is strictly farther than d from X. Therefore
Z₁ is the only site on that arc.

From T the ray TZ₁ lies beyond TV toward P. Indeed it lies
on that side by the sign at U; also

    ∠P'TZ₁ = acos(|TZ₁|/2)>π/3≥∠P'TV,

using |TP'|=|TV|=|P'Z₁|=1, |TZ₁|<1 and |P'V|≤d.
Both TZ₁ and TV are acute to TU and TP' is on the other
side. As the entire T-arc lies strictly between TV and TP',
distance from Z₁ is strictly increasing on the arc toward
the Q side. In particular only one T-single can contribute
this charge and X₀Z₁ cannot contribute simultaneously.
X₁Z₀ is already excluded by the absence of Z₀. Hence at
most one ordinary adjacent charge still occurs and it still
requires one arc to have only its endpoint. The table and
its no-adjacency equality condition stand. Moreover, whenever
a pair containing any single attains 2+S, *every* single
there is the only one on its own arc and ties both its
active flanks: this follows directly from rows 1, 3 and 4,
with row 1 necessarily strict for S>0.

**Full opposite junction pairs.** At any full jump, assign
a d-pair of its two opposite junctions to a good pair of
opposite arcs at one end of the jump. This is possible:
the f pairs of arcs form a cycle, and only the two vertices
joined by the deficient jump contain bad centers. No other
jump has both these ends. A good pair can receive at most
two charges.

If any such d-pair occurs, then d²>1−p/√3 by the local
opposite-trapezoid formula of the
[ratio-free proof](../ratio-free-full-cross-structure-1919/theorem.md):
with lengths x,y of the two sides, xy=p, the distance is
√(1−x²/4)+√(1−y²/4)−√(1−(x−y)²/4), whose deficit from one
is at most p/(2√3). At a good center a single can then
contribute at most one active d-pair. Indeed otherwise both
neighbors on the mate's unit circle would be equidistant at
d, forcing the internal bisector since the directions are
acute to the mate's radial direction. At distance v from
the mate this gives

    1−d²≥√3 v−v²≥(D−1)(√3−D+1)>p/√3

as there, using D−1≤v≤1, D≤sec(π/8) and angular separation
at most π/3.

When a good pair receives a charge, both its arcs are
populated. The opposite junctions at the same jump, one
on each arc, forbid both active candidates: either candidate
would leave only the exceptions at different jumps by active
control. Mixed junction charges are blocked. With one receipt
the ordinary charges are therefore at most S+1. With two
receipts all four endpoints are populated, which also
excludes ordinary adjacent charges, giving at most S.
Thus the sum with receipts is still at most S+2. This does
not spend any slack at a pair containing a bad center.

## The deficient jump

It remains to charge UQ itself if at d, and the **special**
pairs between a T-single or X₀ and a V-single or Z₀. The
latter include the deficient opposite junction pair X₀Z₀.

Place T=(0,0), V=(1,0) and reflect so Q,U are above the
line by cyclic order. On the entire arcs C_T and C_V write

    X=(cos α, sin α),      Z=(1−cos β, sin β).

Here 0<α,β<π/3: the radial steps from T,V toward U,Q have
positive height and the arcs cannot meet the axis since
V,T do not belong to K. The opposite center is a strict
subunit distance away because the supports T,V are not
neighbors, so each angle is strictly less than π/3. The
minimum angles on the arcs are attained at X₀ and Z₀:
the endpoint toward TV at T is cut out by Q, and the
endpoint toward VT at V by U. Now

    |XZ|²=3+2cos(α+β)−2cos α−2cos β

is strictly decreasing separately in α and β, since
sin(α+β)>sin α by 2α+β<π and likewise for β.
All actual pairs on the two arcs have distance below one,
so if a special d-pair occurs it is unique. Its sites minimize
the two angles among all actual sites of the respective arcs,
including their other endpoints.

In view of (2) just one extra charge beyond the ordinary
budgets (including full opposite receipts) is harmless.
Suppose therefore |UQ|=d and a special pair X,Z occurs.
We prove at least one spare at T,U or V,Q.

### A tie obstruction when |UQ|=d

At any good center with a single, d²>1−p. As in the
ratio-free proof, choose the active neighbor away from
the tilt of the single. Its distance from the single is
at least its distance from the center's radial unit step,
whose squared deficit from one is [p−(D−1)x²]/D<p for
the corresponding side x.

By contrast a T-single Y tying both active flanks at d
forces d²<1−p. Indeed Q is strictly closer than d to the
radial unit step from T by |UQ|=d and |TQ|≤d, using strict
convexity of the disk along TU. Thus Y is tilted toward P,
by strict monotonicity on C_T. Write w=|UY|<1,
γ=∠TUY, η_R=∠TUR for R=P,Q. Since |PQ|≤d, |UP|=1 and
|UQ|=|YQ|=d,

    η_P+η_Q≤acos(1/(2d)),      γ+η_Q=acos(w/(2d)),
    γ≥η_P+asin(1/(2d))−asin(w/(2d))
     ≥η_P+π/6−asin(w/2).

The last inequality uses that asin(z)−asin(wz) increases.
If w≥p, then cos γ=(p+w²)/(2Dw)≤D/2, giving γ>asin(D/2).
If w<p, the unit UP and |TP|≥p give

    sin(η_P/2)≥p√(1−1/(D+1)²)/(2√D),    η_P>.80p.

As in (2) of the ratio-free proof, asin(w/2)<.51p and
asin(D/2)−π/6<.29p since p≤1/3. Hence γ>asin(D/2)
also in this case. With θ=∠UTP≥acos(D/2) by |UP|=1
and p≤|TP|<1, the P-side signs give

    1−|YP|²−p = 2(P−T)·(Y−U) = −2|TP|w cos(θ+γ)>0,

which proves the strict inequality. The reflected proof
applies to a V-single. In particular neither bad pair of
arcs can contain a good single and a bad single tying both
its active flanks.

### Recovering the spare

In the coordinates at TV, U has first coordinate >1/2
and Q has first coordinate <1/2 since |TU|=|VQ|=D while
|UV|,|TQ|<1. Also X has first coordinate >1/2 and Z has
first coordinate <1/2. Hence

    X+U ≠ Q+Z.                                               (3)

*Both singles.* If both budgets are attained, the table
forces |XQ|=|ZU|=d. Along with |XZ|=|UQ|=d this says X,U
are the two distinct intersections of equal-radius circles
at the distinct points Q,Z. The midpoint of X,U must be
the midpoint of Q,Z, contradicting (3). The points are
distinct since the arcs have nonadjacent supports and
active points are outside K.

*Exactly one single.* By reflection let X=X₀, Z a V-single.
Look at opposite arcs V,Q. Both are populated. Let Z₂ and
X₂ be their endpoints other than Z₀,X₀ respectively. The
ordinary adjacent candidate X₀Z₂ is strictly below d by
monotonicity on C_T × C_V. The other, X₂Z₀, is absent since
Z₀ would have a smaller angle than Z. The enlarged ordinary
charge of a V-single with X₂ would require the Q-arc populated
only by X₂, although X₀ is present. So there is no ordinary
adjacent charge. Equality in the table would require a single
on each arc tying both flanks, contrary to the tie obstruction.

*Both endpoints.* Now X=X₀, Z=Z₀. Set r=|UX| and w=|QZ|,
both positive. We have |XQ|=|UZ|=1 and |XZ|=|UQ|=d.
Use temporary coordinates X=(0,0), U=(r,0), Z=(b,c), where
b=(r²+d²−1)/(2r). Then Q=(r−b,±c). The minus sign, including
c=0, would contradict (3). Thus the signs agree and

    w=r−2b=(1−d²)/r>0.

Consequently at least one of the following two cosines is
nonpositive, including equality when r=w:

    cos ∠XUQ=(r²−rw)/(2rd),    cos ∠ZQU=(w²−rw)/(2wd).

Suppose the first is nonpositive. Consider the T,U arcs.
They are both populated. Their ordinary adjacent candidate
X₁Z is strictly below d by monotonicity on C_T × C_V.
Moreover ∠PUQ≤acos(1/(2d))<π/3. Hence UX lies beyond UP
on the P side of UT: X is on that side and the angles
to UQ are compared within the acute sector about UT.
The direction UZ₁ lies strictly between UT and UP, whereas
UZ lies on the Q side. Thus |XZ₁|<|XZ|=d, by angular
comparison on the U-circle. The enlarged ordinary charge
of a T-single with Z₁ would require Z₁ to be the only
U-arc site, contradicted by Z. Again there is no ordinary
adjacent charge, and the tie obstruction forbids equality.
If the second cosine is nonpositive interchange
(T,U,Q,V,X,Z) with (V,Q,U,T,Z,X) and use pair V,Q instead.
This uses only one spare even when both cosines vanish.

Summing over the f opposite arc pairs, including the special
and missing-leg charges and interior sites, proves

    μ(d) ≤ 2f+s+1+2t ≤ a+s+j+t−1 = n−1.

This completes the theorem.
