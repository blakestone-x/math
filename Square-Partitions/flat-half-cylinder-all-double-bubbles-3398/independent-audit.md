# Independent audit: double bubbles on a flat half-cylinder

**December 17, 2026. Internal mathematical review: PASS.**

Reviewed manuscript SHA-256:
`26df37aa88e027f7d3dea36afde2e7f34322cd58cc7e7278a39662369376d8cd`.

This is an independent analytic reconstruction and adversarial check,
not external peer review, formal verification or a priority finding.
The conclusion is for **one** free circular wall and an infinite end;
it does not classify the finite cylinder with two free circles.

## Benchmarks and attainability

* Doubling sends \((a,b)\) to \((2a,2b)\). The half-chain uses
  the longitudinal axis rather than a line through just one chord.
  I checked [3380, §2] at its pinned revision: the two curved
  separators are invariant individually, and their combined
  excursion \(x\tan(\delta/2)<1/2\) leaves space on the longer
  interval. The segments and exterior caps therefore embed, with
  exactly half of each area and half of each interface length
  above the wall. The inverse signs \(T_x>0,T_y\ge0,B_x>0,B_y<0\)
  give a nonsingular chart. The positive fixed-period mass
  derivatives in [3390, (4)] follow also from
  \(j'=\sin(\theta)M'\) and \(j-2\sin(\theta)M=\cos(\theta)\).
  The excluded \(x=1,x=0,y=1\) limits are strictly beaten or
  lose a mass, including the joint corner. Sorting at equal areas
  causes no downward jump.
* The auxiliary trial only needs the intermediate value theorem:
  on \(y\in[1/2,1]\) the smaller formula ranges from \(T/2\)
  to 0, and \(x\ge T-m>0\). Its exact doubled length is
  \(h_0+2T-m(y-z)^2\). On \(T\le m\) two disjoint disks beat
  the trial benchmark. The difference \(h_0+2T-2\sqrt{2\pi T}\)
  is decreasing there and exceeds \(0.14\) at \(m\).
* I reconstructed the planar diameter test using the half-sum of
  the two individual and union isoperimetric bounds. For
  \(P=\pi,4\), respectively, \(T_0/2-t^2\) exceeds \(0.17,0.11\),
  and the final contradiction margins exceed \(0.12,0.35\)
  (already with the manuscript's outward bounds on constants).
  Concavity on the interval is valid since square root is
  increasing concave and \(T_0-t^2\) is positive concave.
  Thus \(F<\pi\) for any winning standard bubble. Corneli et al.,
  Proposition 5.1.1, indeed gives \(P>\pi D\), so no contact across
  a periodic seam occurs. Reflection of a compact lifted standard
  bubble preserving individual labels can only be its center line,
  including at equal areas.
* For a competitive band lens, \(a\le1/c^2\), so its angular
  diameter is at most \(2\sqrt3/c^2<0.706\). Nonpositive clearance
  to the wall would force \(\sqrt a\le2/(3c)\); the increasing
  disk-comparison upper bound at the latter endpoint is below
  \(-0.15\). Thus even a tying lens has strict clearance.
  Successive bands realize their score in either order.

## Compactness, wall, and two-ended cuts

The projection estimate follows by charging one unit of area per
full height and two angular jumps per mixed height. Good empty
levels have empty traces on both sides. Covering them by an open
set with small excess length and deleting finitely many intervals
between such levels loses only that excess in area, while retaining
a uniformly bounded height up to arbitrarily small error. This proves
compactness also for varying positive target areas. The tail removal
test is strict for small positive tail area, as its saved
\(\min(2,2\sqrt{\pi\eta})\) dominates the linear restoration cost.

A distributional linear dependence of the two area variations off
a point would make a nontrivial combination of the two indicators
constant on the connected punctured interior, impossible with three
positive labels. Local changes on either side of the doubled wall
can therefore be corrected independently. Adding the inequalities
does not require the competitor traces to coincide: any new seam
cost has the favorable sign. This is local almost minimality, not
an unrestricted global minimization statement on the full cylinder.
I checked [CLM, Theorem 5.2] for the local planar regularity used here.
A fixed triple point would have to fix each differently labeled
sector, impossible under reflection. At a regular edge the normal
must be fixed to preserve its labels, giving orthogonal contact.

Folding preserves angular degree; a compact loop in a finite label
can be pushed off the wall. Cutting along an interior primitive loop
introduces no interface because of the pure collar. In the upper
two-ended problem the constant flux pays 1 plus the anisotropic
small-label integral. Its support-function lower bound uses the
intersection of the two unit disks, of area \(c^2/4\).
I checked the finite-perimeter Wulff inequality and rigidity in
the Figalli–Maggi–Pratelli source cited by [3376]. In the full
angular projection case, equality already uses the entire two units
of cost on the middle band. In the other case equality fixes the
lens arcs and leaves only horizontal \(D,X\) edges of the prescribed
orientation. Monotonicity and the angular derivative fix the exterior
also outside the lens projection. The lower piece costs at least
\(\min(1,\sqrt{2\pi v_-})\). The two nonzero pieces cannot tie
because \(\sqrt{2\pi}>c\) and square root is strictly subadditive.
If the upper small area vanishes, equality forces \(a\ge1/c^2\),
strictly beyond the lower single-set disk-to-band threshold; hence
no extra lower half-disk tie. The remaining zero-piece and
\(c\sqrt a=1\) ties give precisely the stated lens and band options.

## Maximum gap, topology, and stationarity

* If the filled union does not wrap, separate lifts are embedded
  and give a planar competitor; equality forces one connected
  planar standard bubble. The finite-perimeter formulation is
  explicit in [QM, §1]. Otherwise, when neither label wraps,
  the two finite perimeter bounds are planar, while the exterior
  pays at least 2 by axial slicing. Averaging the disk and lens
  upper bounds yields \(G\le c\sqrt{\alpha/2}\), so a positive
  supremum cannot escape to a zero mass. The other escape is
  barred by \(J\le4\) and the exterior lower bound. The sign in
  filling an exterior hole is essential: \(J\) cannot decrease,
  while the actual perimeter strictly decreases, contradicting
  maximality.
* Connectedness of the original exterior prevents it from meeting
  the wall in the wrapping double; otherwise its two reflected
  copies would join the ends. Orthogonality excludes isolated
  wall contacts as well. Thus a whole collar of the wall lies in
  one component of the filled union. A second essential component
  would trap exterior. A compact off-wall island can be moved
  toward that collar with its reflection moving in the opposite
  half. First contact occurs before reaching the wall. Positive
  overlap reduces interface count; isolated contact leaves distinct
  incident germs in violation of local regularity.
* Each nonwrapping cell develops with embedded closure. The Jordan
  disks of inner curves project injectively, since translates with
  disjoint boundaries cannot be properly nested at equal finite
  area. A horizontal slide inside the bounded enclosing disk
  reaches contact. A disk crossing the axis is itself invariant;
  off-axis pairs stay in opposite halves, and moving contents with
  the disk while filling behind preserves area. This excludes
  holes without translating an unpaired piece through the wall.
  The annulus glued from disk cells has a connected unicyclic
  graph because shared intervals are disjoint even at their ends.
* Increasing one area at a maximal gap forces its pressure to be
  nonnegative. A leaf's own pressure is positive by turning;
  its exterior edge cannot be invariant since the exterior misses
  the wall. For its neighbor at positive pressure I recovered the
  common circle center from the difference of the two constant
  curvature vectors. Rotation preserves the exterior-edge area
  flux by equality of the endpoint distances. At zero neighbor
  pressure the equal-radius circle centers have difference
  perpendicular to the chord, so both adjacent straight edges
  are collinear and the chord-parallel translation works.
  Simultaneous reflected motions preserve the half-areas. A wall
  collision gives contact in the double. Exhaustion of an adjacent
  arc leaves at least four incident arms unless overlap has already
  decreased length. This rules out leaves.
* A reflection preserving cylinder winding acts orientation
  preservingly on the spine. A fixed disk forces every disk and
  separator fixed, including the two-parallel-edge cycle. A lift
  preserving a compact arc cannot square to a nonzero translation;
  all oriented separator chords therefore point the same way.
  I checked [3380, Appendix B, §2]: the conserved signed coefficient
  is strictly increasing, since at unequal pressures it equals
  \((2p_1/(p_1-p_2)-1)\sin d-\sqrt3\cos d\) with \(d<\pi/3\),
  and at equal pressures it is affine of positive slope.
  No division by a possibly zero conserved vector is needed.
  Reflection fixes the equal exterior turns, so the rectangle
  calculation applies also at zero vector.
* For \(n\) repeats, scaling one pair to unit period indeed gives
  area \(nT\) and unchanged total doubled perimeter. The derivative
  of \(d j(\theta)-d^2M(\theta)\) is
  \(dM'(\theta)(\sin\theta-d)\); the two complementary minima sum
  strictly above \(\pi/4\). For \(n\ge2\) the comparison reduces to
  \((2\sqrt T-\sqrt{\pi/2})^2\ge0\), with a strict preceding
  inequality. Thus one pair remains. The ceiling 4 forces \(x<1\).
  The auxiliary \(Q\) can only tie at equal chords, when the trial
  is itself a chart chain. The maximum-gap argument is then valid
  both to exclude a positive maximum and to classify every tie.

I verified both pinned [3380] appendix digests against the manuscript
they support: `232d11736aa61b306d17c68cbef0e1695745b1dfde525975e3e3306a91bbf735`
and `df8fd016cfa8f87d785d8a2a261db25d9e4522677395bdf9c2f9f25ec52a31f1`.
The use of those appendices is local geometry and stationary linkage,
not a global transfer of minimality through reflection.
