# Two or three holes in a regular odd diameter polygon

Let H≥13 be odd. Delete h∈{2,3} vertices of a regular H-gon
at mutual cyclic spacing at least three steps in the traversal
by longest chords. Suppose the surviving vertices are exactly
the diameter endpoints of a finite set of n distinct points in
the plane. The remaining points, called extras, are arbitrary
diameter isolates.

**Theorem.** Besides the diameter, one of the second, third,
fourth (when present) or minimum distances has multiplicity at
most n on unordered pairs. If the actual second equals the
second outer chord rank and both the second and third occur
more than n times, the fourth occurs at most n−1 times.

The issue relative to [P, the four-or-more-hole theorem](../regular-path-forests-two-or-more-vertices-2235/theorem.md)
is that its general path-sum input requires four components.
Here we replace this step by a direct angular localization of
the third distance around the missing directions. No sum
bound for general forests of two or three paths is assumed.

## 1. The reductions used from the earlier proof

Use P §1 throughout: unit circumradius, a=π/H, c=cos a,
t=1−c, K=cos(2a), C=cos(3a), D=2cos(a/2), L=2cos(3a/2),
J=2cos(5a/2), and f_b(x)=1+x²+2bx. The sites at the retained
directions are the A=H−h outer sites; traversal stride one
gives D, stride three gives L, and an ordinary angular step
of 2a gives traversal stride two up to sign. The number of
diameters is H−2h. Write M≥L for the second distance, d for
the third, m for the minimum. Assume M rich (multiplicity >n).

All of P §1 applies, since H≥13, 3h≤H and the same spacing
conditions hold. Thus t<.03, c>.9707, K>.88, cos(4a)>.56,
D>1.98, L>1.868, 2−L>4.32t. In the common intersection
of the outer radius-M disks, denoted by K_M, write
```
 g=M−1,   f_c(r)=f_K(W)=M²,   0<g<r<1,   W>r,   WL<rD.
```
Here r and W are the corner radii for short and long gaps.
If M=L, P §§3–5 apply unchanged. Their comparisons need
only H≥13, and the hole counts there use the spacing,
e+k₄≤h (e and k₄ count gaps of three and four steps),
H≥3h and H>2h; in particular H−2h−e+1>0. No general
path theorem or lower bound h≥4 enters those sections.
This gives the stated alternatives, including the fourth
rank assertion. Henceforth M>L.

As in [2227 §2](../spaced-regular-diameter-path-forest-rarity-2227/theorem.md),
through its first inequality in (2), write i for the number
of extras with no M-partner, and q for the number of jumps
occupied by cuts (M-pairs of extras). The argument counts
the h simultaneous jumps and A−2h internal seams and
allows single-edge components as explained in P §2. It gives
```
 1+i≤q≤h,    #selected seam corners ≥ H−3h−q+i+1>0.
```
There is no initial shortage of participating extras: at most
two could give at most five M-pairs, since none is outer-outer.
A selected seam gives m≤1−r. Thus P §2 through (2) and
the first part of P §2.1 give
```
 g>1−2.5t−t²,   M>1.924,   W<1.048,   1−r<2.07t .
```
In case d≤M−3m/4, including equality, use the minimum
argument of P §2.1: h≤H/3 gives its bound hm<.263;
the count z≥A+i+1−q>2i uses only q≤h and i≤h−1.
The normals, sibling separation and pin projection arguments
therefore apply, giving a rare minimum. This use of P ends
**before** its application of the general path sum.

## 2. Projected long pairs

Suppose d>M−3m/4. Then d>L, d>rD by the scalar comparisons
of P §2.1, and
```
 M²−d² < 1.5M(1−r) < 6.21t,      d>G:=√f_K(g)
```
since M²−G²=4g(1+c)t. In particular D²<2d². The only
outer distances ≥d are diameters.

Radially project any nonzero extra to the boundary of K_M.
For a pair of extras at distance ≥d neither is the origin;
their rays make an obtuse angle since 2W²<d². Projecting
either or both endpoints cannot decrease that distance.

Every projected site has at least one outer support, meaning
a center at distance M. On the circular boundary arc of
one support the radius is
```
 R(u)=√(M²−sin²u)−cos u
```
where u is the unsigned offset of the opposite ray from
the support, up to a on a short side and 2a on a long
side. Split at u=a on each side. Nonlobe pieces have two
aligned endpoints of radius r (the directions indexed
one traversal step either side of the support). A lobe
runs from an aligned endpoint to the exceptional corner
Y at radius W antipodal to a hole T. The aligned end of
that lobe cannot itself be at any hole: its index is one
step from T. Each piece is a short radius-M arc, also
clear from W<M. We use the elementary interpolation rule:
a closed disk of radius d<M containing the endpoints
contains the open short arc strictly.

Any two aligned endpoints have separation ≤rD<d. Two
exceptional corners have separation ≤WL<d. An aligned
endpoint of index different from T sees the exceptional
corner at T at distance strictly below d, since
```
 M²−(W²+r²+2WrK)=(1−r)(1+r+2WK)>1.5M(1−r).
```
It follows by interpolating in both variables that a
projected pair at distance ≥d must use, for one hole T,
a lobe at Y and a nonlobe piece having its aligned
endpoint at T. The boundary points T* (radius r at T)
and Y themselves are included. The far ends of all four
pieces have distance strictly below d from every point
on the opposite pieces, since none is at a hole: the
other end on the T side differs by two steps from T.
This is also true against their radial contractions by
convexity, as the origin is strictly within d.

More explicitly, with T at angular zero, the two participating
sectors are
```
     (−2a,2a)    and    (π−a,π+a),
```
the open active gaps containing T and Y respectively.
They are disjoint for all holes: two T directions differ
by ≥4a and the T-to-other-Y separation is ≥3a by the
spacing assumption. In each sector call the two boundary
pieces the wings. Thus a site participating in an extra
pair of length ≥d belongs to just one sector for just one
hole. This conclusion includes extras with no outer contact.

## 3. Cut strips and the ordinary positions

Let c₀ be the number of cut endpoints, s the other extras
with exactly one outer M support, j those off the cuts
with two, and i as before. In the strict polygon of outer
sites and cut endpoints (exposed by diameter or cut disks)
the two lists for an occupied hole are
```
      P,X₁,…,X_k,Q, … ,U,Y₁,…,Y_l,V, … ,
                    PU=QV=D .
```
Indeed the origin is inside the outer hull, so polar and
polygon orders agree; in the coordinates of §2 the bounding
outer sites have angles ±2a and π±a. Opposite lists
belong to opposite gaps of that jump. Cuts have the usual
staircase order of [2000 §§1,4](../high-deficit-pure-matching-cuts-2000/theorem.md),
using only crossing of disjoint M-pairs of extras:
their cells run from (1,1) to (k,l) in increasing order
with steps (1,0),(0,1),(1,1) since every row and column
is used. Write ℓ for the total number of simultaneous
steps. The only possible outer M contacts of these sites
are the four arms
```
                 PY₁, UX₁, QY_l, VX_k .
```
This follows by angular nearest support and crossing
with disjoint cuts, as in 2000. Write b for the number
of missing arms over all occupied holes. An extra with
two supports and no cut cannot be in either of these
sectors: it would be the central corner T* or Y, and
either opposite cut participant sees the far wing ends
strictly within d. Interpolating from the proposed
noncut corner (also within d of that participant)
would preclude the cut.

Consequently
```
 n=A+c₀+s+j+i,       μ(M)=c₀+3q−ℓ−b+s+2j,
 A−3q+i+1+b+ℓ ≤ j ≤ A−2q,     b+ℓ≤q−i−1.                  (1)
```

We count d-pairs meeting no pin, where a pin denotes one
of the i extras without M-partners.

**Cut pairs and outer contacts to cuts.** The pairs at d
inside the closed opposed lists (including bounding outer
sites) cost at most c₀−q+b in total. Here is a check
of the local staircase bound, since no matching assumption
is in force. All polygon vertices are visible at scale M
as in [1899](../exposed-targets-pinned-distance-degree-1899/theorem.md).
A cut partner is a witness for a cut endpoint. For an
outer vertex take r times a retained diameter mate;
its outer distances are ≤M and its distances to all extras
are <d by §2's interpolation for aligned nonholes.
Thus in scanning H-polygon targets from a mate or cut
block on either flank, only the first sub-M target can
reach d. Here H-polygon means the strict polygon just
defined. This uses the acute comparison of 1899 at
D or M; our diameter bound is D²<2d².

In one strip with f staircase components (one plus
the simultaneous steps), a d-cell among the two open
lists must immediately flank the cut block in both
its row and column. Thus it is an unused turn corner
or an off-diagonal at a simultaneous step. If f₀
components have size two this gives at most
k+l−3f+f₀+2(f−1), by counting turns within components.
Add the missing arms and at most one further extension
at either end: at the first end PY₂ requires PY₁
and X₁Y₂ at M, whereas UX₂ requires the opposite
first step. These implications follow by the same scan
from U and from the cut row or column. There is no
extension at an end whose component has size two.
Reflect at the last end. With f_L,f_R the two size-two
end indicators, f₀−f_L−f_R≤f−1, proving k+l−1 plus
missing arms. Neither diagonal leg reaches d.

Any further cut-to-outer d-pair costs at most **two
per occupied hole**. Only an endpoint with a single
outer M support can have a d target outside the opposite
bounding pair: without an outer M support the nearest
opposite direction is among the two; a double has
next distance below d. Indeed the losses in squared
distance from M² at the next angular offset for T*
and Y are respectively 2r(c−C) and 2W(K−cos(4a)),
both >6.21t by §1. For a single on the Y side the
outward test is below d since its offset from the support
toward the hole is ≥a. More explicitly the outward
neighbor at angular gap at least 2a gives squared loss
at least 4R(u) sin a sin(a+u)≥4g sin²a>6.21t for
u≥a. This comparison uses the closest outward direction;
the directions past the other bounding support are
farther than that support, hence strictly below d too.
Only a T-side cut single remains, one per arm by the
four-arm rule, with at most one external contact each.

**Ordinary singles.** A single contributes at most one
outer d-pair: on the outward side the loss is at least
4g sin²a as above even at u=0, and on the side toward
which it tilts only the nearest neighbor is possible.
Doubles give none by the same angular tests as for T*
and Y (other aligned corners have the same offset
bounds). Count s for these pairs.

For a vacant hole the pairs of extras at d off the pins
number at most three. As in P §4 only one selected
position on each wing can tie, by interpolation from its
far end; a selected central corner replaces both wings
on its side. A full two-by-two array of ties would force
two common circle intersections separated by at least
√(4d²−M²)>M. This proves the bound.

In an occupied hole call an ordinary single a participant
if it has an extra d-pair off the pins. At most one
ordinary single on each wing can participate, by
interpolation from the nearest such single to the corner
toward the far end: the opposite target sees that nearer
single within d, even if the target belongs to a cut.

A participating single X sees at most one cut endpoint at d.
Its M support P₀ is one of the two bounds of the opposite
gap. All cut sites there are on the same angular side of
XP₀ as the other bound, as seen from X. Here is
a direct verification. Set the gap axis at angular zero,
its half-width b₀=a or 2a, so the two bounds are
(cos b₀,±sin b₀), and reflect to put P₀ at the negative
ordinate. The ordinate of X is nonnegative by the support
choice and its abscissa negative. Each opposite cut site
has abscissa >cos b₀, by strict exposure outside the outer
polygon, and ordinate strictly between ±sin b₀. For the
latter, at absolute angle φ from that gap axis the maximal
absolute ordinate is
```
  R(u) sin φ,    u=2a−φ           (b₀=a),
                 u=|a−φ|          (b₀=2a).
```
It increases to r sin b₀<sin b₀: on a decreasing-u
piece use R′(u)/R(u)≤tan u and φ+u≤2a<π/2.
Thus all are strictly on the same side of XP₀ as the
other bound. The one-side scan of 1899 at X gives at
most one d-contact among them.

For a Y-side X its ordinate in these coordinates is at
most W sin a<sin(2a), so the cut rays really are strictly
between the bounding rays (intersect them with the chord).
The other outer bound therefore lies past a cut site within d
and cannot be a d-target by 1899. The outward neighbor
was already strictly below d. Thus such an X contributes
no outer d contact and its possible cut contact is paid
by its single allowance. On the T side charge up to two
additional pairs per occupied hole for the two wings.

Finally a d-pair of ordinary singles across an occupied hole
requires **both corresponding arms missing**. Indeed if
one arm is present then that wing carries a cut site, at
its corner or at a point on the same wing, since the named
outer site is its support. Such an anchor must be nearer the
central corner along the wing than the ordinary single.
Otherwise interpolate from the ordinary single to the far
end against the anchor's cut partner, impossible for an
M-pair. But now interpolating against the proposed
opposite ordinary single from this anchor to the far
end excludes the d-pair as well. Hence (1) implies that
all such extra charges combined cost at most
```
    τ = [q=3 and i=0 and b=2],
```
since each of the two missing arms identifies one wing
and each wing supplies at most one participant.

## 4. Pins and total

A pin sees at most two supported extras at d, where
supported means having any M-partner. To check this use
the middle test [2000 (5)](../high-deficit-pure-matching-cuts-2000/theorem.md).
All d-targets of a pin lie in an angular span <π/2 since
D²<2d². If three targets in angular order are L₀,T₀,R₀
and W₀ is a point distinct from the pin seeing T₀ at
least as far as the two extremes, then both W₀L₀,W₀R₀>d.
Indeed with pin at zero the negative W₀ vector lies
between the internal bisectors for the first and last
pairs, so has positive dot product with each extreme.
For three supported extras use the middle one's M-partner.
Both extremes must then be at M from that partner,
giving three common points of distinct circles.

There are at most two outer d-neighbors of a pin,
by the outer circle. If there are two and an extra at
d, projection to K_M takes the pin to a corner, as both
outer targets were angularly nearest the opposite ray
and remain so on projection. By §2 that corner must be
T* or Y, so the outer targets have no common diameter
mate: for T* the possible common mate is the hole,
for Y the two supports are 4a apart. Now a supported
extra cannot be the third target. If an outer target
is in the middle, use its diameter mate in the middle
test: the other outer target sees that mate below d.
If the supported extra is in the middle, use any
M-partner of it. A cut partner sees both outer targets
within M, again forcing three circle intersections.
An active partner sees outer distances >d only along
diameters, which would give a common mate.

Therefore the total against nonpins is at most 3i.
Since i≤q−1≤2, there is at most one pair among
the pins themselves, and zero unless i=2. Adding all
charges gives
```
 μ(d) ≤ c₀−q+b + 2q + s + 3(h−q) + 2q + τ + 3i + [i=2]
      = c₀+s+b+3h+τ+3i+[i=2].
```
By (1),
```
 n−μ(d) ≥ 2A−3q−3h−i+1+ℓ−τ−[i=2] ≥ 0
```
because A≥10, q≤h≤3 and i+τ+[i=2]≤3.
This closes the last branch. □

The supplementary diagnostic checks the scalar margins,
hole-to-gap correspondence and arithmetic ledger only.
The proof for arbitrary orders and additions is analytical.
