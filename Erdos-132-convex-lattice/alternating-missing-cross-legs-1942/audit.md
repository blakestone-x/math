# Independent audit: alternating deficient jumps

**Analytic PASS**, theorem.md SHA-256
9baefc733d0731ba035b7f6ef07cfbb32e79672df2bb9e104adfa7409be87ce2.
I used the actual co-tight contacts of Y, not a shrink-sweep order;
I also checked the 1939 transfer against the 1932 local table and
the independent 1926 threshold. The spare count does not assume the
existence of arcs for lost centers at radius d.

## Actual tight centers and projection

All vectors of the k tight active contacts at Y have pairwise angular
distances at most π/2. Unwrapping around one leaves the two extremes
in an interval of width at most π, so their own distance bounds that
width by π/2. For any nonextreme B and W≠Y with WB at least WL and
WR, −W points in B's closed angular Voronoi cell against the other
two, bounded by the two **internal** half-angles. In particular −W
makes a strictly acute angle with either extreme even at width π/2.
Both WL and WR exceed d. This excludes a second tight location for B.
At a site on C_B both lengths would be one, violating the two-support
bound; an active unit neighbor other than a mate of an extreme would
have both unit as well, giving three active unit neighbors. Here the
word “extreme” refers to the full co-tight list. No undeclared circle
can be substituted for L,R.

The aside on intervening nontight centers is not needed. If read as an
extension, a nontight active site on the polygonal chain in the LR cap
belongs to the convex hull of the minor d-circle arc LR, by convexity
of the active polygon and disk containment. Its squared distance to W
is strictly below the maximum on that arc by strict convexity, so if
it dominates both endpoints, −W points strictly between L,R; the same
dot-product conclusion holds, also proving such a point is not tight
elsewhere. Only tight nonextreme centers are charged in the proof.

For L,B,R arranged as in (3), subtracting squared radii and eliminating
v gives p sin β/sin α ≥ δ+2du(1−cos β+sin β tan(α/2)).
Use u≥d−1 and 2d(1−d)≤δ. The bracket after factoring δ is
cos(β+α/2)/cos(α/2), at least cos(α+β). For β≤π/3 the numerator is
at least cos(5π/12)>1/4. If the bad T is lost, its two unit neighbors
force the actual extremes P,Q whose separation ≤d gives width ≤π/3.
Applying this inequality in both directions forces δ≤2p. Thus only
the good center U can be lost.

## Reserving a spare for U

The unit neighbor P forces its mate P′ to be one actual extreme.
The chain P′,U,…,R lies in the short LR cap; if R were P′'s other
neighbor the entire polygon would lie in a cap of diameter at most d,
since the side P′R would be subunit. Thus PR≤d. The possibilities R=P
or T fail since the full trapezoid gives a triangle with circumradius
D/(2H)<D/√3<d. Hence UR≤d too, which gives β≤π/3. Multiplying (3)
by y=2d sin(α/2) now gives δy<4dp since sin β≤cos α≤cos(α/2).
Losses occur at most once per opposite pair even across different Y.

C_U is unpopulated and QP′<QU eliminates one active next chord.
The one-populated-arc row suffices if S>0. For S=0, the possible
X₁Q equality gives w=UX₁≤y/√3 from the full trapezoid radicals.
The angle PUX₁ is greater than π/3 and PUQ less than π/2. Unless
UX₁ is beyond UQ toward Q, their separation is below π/6, making
X₁Q below d since both radii are ≤d. With it beyond, the cosine rule
bounds the separation below by acos(w/(2d)): (w²+z²−d²)/(2wz)
increases on 0<z≤d. Consequently PUT is smaller than
asin(w/(2d))−asin(w/2) ≤ √(12/11)wδ/[2d(1+d)].
Using δy<4dp gives coefficient at most
2√(12/11)/(√3(1+1/√2))<.72, whereas the half-angle formula gives a
strict lower coefficient √3/(2√1.084)>.80. This eliminates X₁Q.
VP and X₀P clash by active control. Thus one ordinary spare exists.

## No competing payments

Full-jump opposite receipts are absent at δ>3p, and the 1939
full-jump lemma excludes interactions of singles across neighboring
deficiencies. The 1939 argument needs the interior hypothesis only
for the 2t term. Each overage k−2 here has distinct reservations.
At a deficiency using both additional charges:
* with no losses, 1932 supplies the needed one spare;
* with just U lost, C_U is empty, so Z is a single. If X=X₀ the
  endpoint/single argument supplies the spare at the other vertex;
* when both X,Z are singles, including the two-loss case, their two
  ties with Q,U would force the forbidden common midpoint. At the
  nontying vertex no loss gives a spare by ordinary saturation. With
  a loss and S≥2 the single populated arc costs ≤2 leaving two.
  With S=1, the unique single excludes both active candidates and the
  opposite empty arc excludes all adjacency. The failed flank cannot
  be recovered by an endpoint: one endpoint is at unit distance from
  that flank and the other is strictly closer than the single, by
  monotonicity. Thus at most one ordinary charge remains; two spares
  pay the loss and this second charge separately.

Alternation gives disjoint requests across deficient jumps, independent
of orientations at the wrap. Adding the one outside charge per jump,
the 2t and all reserved overages yields at most a+s+e+2t≤n−1.
There is no conclusion for adjacent deficiencies or both legs missing.
