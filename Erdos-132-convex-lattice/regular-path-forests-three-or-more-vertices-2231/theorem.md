# Regular diameter path forests with three-vertex components

The following extends the spaced-deletion proof
[2227](../spaced-regular-diameter-path-forest-rarity-2227/theorem.md),
denoted R. We use the specified *arguments* of R, not its theorem
outside the earlier spacing range. This allows two long gaps
at a support and allows components with sibling leaves.

**Theorem.** In traversal by longest chords of a regular odd H-gon,
delete h≥4 vertices with each cyclic deletion gap at least **four**
steps, including the wrap. Suppose the surviving vertices are
precisely the diameter endpoints of n distinct planar sites. Thus
each nontrivial diameter component is a path on at least three
vertices; the other sites are arbitrary isolates. In addition to
the diameter, one of the second, third, fourth or minimum lengths
occurs at most n times. If the second length equals the second
outer chord rank and both second and third lengths occur more
than n times, then the fourth occurs at most n−1 times.

We give all changes relative to R, in particular the scale,
the occupied-seam reserve, the contacts on flexible arcs and
the two-rank test on the actual set.

## 1. Common order and scale

Use R §1 notation exactly. The sites outside the active set
are extras; 'outer' refers to diameter endpoints, not to hull
status. H≥4h is odd, so H≥17. With a=π/H and outer radius one,

    c=cos a>.9828,     K=cos 2a>.931,    C=cos 3a>.846,
    D=2cos(a/2),       L=2cos(3a/2)>1.923,    J=2cos(5a/2).

Use a<.1849 and cos x≥1−x²/2. Again M≥L is the actual
second distance, d the third, m the minimum. D,L,J are all
realized as H>2h. In traversal indices, the outer chords at
these lengths have strides 1,3,5; the two largest still occur
on H−2h outer pairs apiece as neither of the first two strides
joins holes. Thus D is rare. We assume M rich (multiplicity
greater than n). In ordinary angular order two neighboring
holes are impossible, since their traversal stride would be
two. Every outer site has a surviving diameter mate.

Consequently R §1's angular gap rule, radial formula R_M,
classification of doubles with r=R_M(a) and W=R_M(2a), and
proof that a diameter of the full body K_M has both endpoints
at doubles all apply without change. In particular no smooth
extremum is possible: the corresponding active disk center
would lie on the maximizing segment but has its own diameter
mate, excluding it from K_M. Put g=M−1, t=1−c. We have

    r>g>.923,        r<1,       W≤1+1.56t<1.03,

the last by (W−1)(W+1+2K)≤2t(2c+1) when W>1.

For j≥4 let k_j count traversal deletion gaps of length j.
We will use

    H≥5h−k₄+k₆,     k₄+k₆≤h.

There are k₄ supports flanked by two long gaps: these and
only these are surviving directions between two holes at
ordinary index difference two, i.e. traversal difference four.
There are 2h−2k₄ supports flanked by just one long gap.

## 2. The M>L branch

Use R §2 and its [1867](../second-distance-occupancy-defect-1867/theorem.md)
input. No spacing-five assumption enters that count until the
last inequality of R (2): every path has at least three vertices,
each internal pivot gives a distinct seam, and the two gaps of
each occupied jump cannot support any counted double. Explicitly,
with A=H−h active sites, i extras without any M-partner, and
q occupied jumps, deletion of these i extras for the top-rank count
gives q≥i+1, q≤h, and at least A−3q+i+1 doubles counted in
that proof. At most 2(h−q) of those use nonseam gaps, so
the number of occupied seams is at least

    H−3h−q+i+1 ≥ H−4h+i+1 ≥ i+1.

These actual sites were not removed. We work now only with the
original set. The presence of a seam gives m≤1−r, and q≥1
guarantees a cut, an M-pair between extras. In particular

    m<2−L≤9a²/4<.077,   hm≤9π²/(16H)<.327.

### 2.1. A minimum reserve from all multiple witnesses

Suppose d≤M−3m/4, equality included. Let B be the b extras
with at least one M-partner and I the i without. Let z count
sites of B with at least two **distinct M-partners anywhere**.
We first show

    μ(M) ≤ b+z+q,           z≥A+i+1−q≥2h+i+1.                (1)

Off cut participants a B site contributes one outer M-pair
plus at most one more if counted by z. Each cut belongs to
the two open gaps of its own occupied jump. Cut participants
are strict hull vertices because they are farthest from the
other end of the cut; the gaps are used once each in the
half-period of 1867. Thus those participants belong to
disjoint blocks, even when jumps share an active endpoint.

On one block let c₀ be the number of participants. Order its
two participating lists forward across their respective
gaps, with the bounding active sites appended at both ends
of each list. The cut cells form a chain in product order:
an inversion would require a diameter diagonal, impossible
between extras. So there are at most c₀−1 cut edges.
If k counts M-incidences between the participants and active
sites in this block, there are at most four. Indeed by the
gap rule of 1867 only the opposite bounding active sites
can be partners. The first such bounding site can meet only
the first participating site of the opposite gap: any earlier
participant has a cut, giving an inversion with neither
diagonal a diameter. Reverse for the last, and interchange
the gaps. This proves the bound regardless of any additional
nonparticipating vertices. At least ceil(k/2) distinct
participants are thus in z, since each has at most two
active partners and already has a cut. Hence the block
contributes at most c₀−1+k≤c₀+ceil(k/2)+1. There are
no active-active M-pairs. Summing proves (1), using
μ(M)≥n+1.

We claim these z sites are all isolated for the minimum
graph **on B**. Use R₀=1.03 as a radial bound on all sites,
including inactive M-witnesses. For any X in B and *any*
M-partner U, the normal N_X=(X−U)/M deviates from the
outward radial direction by at most acos(M/(2R₀)).
Indeed |X|≥M−R₀>.893 and the radial cosine is at least

    (|X|²+M²−R₀²)/(2M|X|) ≥ M/(2R₀),

as this expression decreases up to |X|=R₀ by M²>2R₀².
At X,Z in B with XZ=m their radial gap is at most
2asin(m/(2·.893)) by the cosine law. Thus any choices
of their normals differ by an angle below .83 radians:

    2acos(1.923/(2·1.03))+2asin(.077/1.786)
       < 2(.37+.045)=.83,           sin(.83)<.75.

Suppose U is not shared. Then ZU≤d; with e=(Z−X)/m,

    N_X·e ≤ −(M²+m²−d²)/(2Mm) ≤ −.75,   N_Z·e>0,

the latter since X is within M of every partner of Z.
The angle between the normals must exceed asin(.75)>.83,
a contradiction. All partners are therefore shared. Two
distinct shared partners would be the two radius-M circle
intersections at X,Z, separated by √(4M²−m²)>D. This
proves the claim, including at cut endpoints lacking any
active support.

The active incidence and supported-layer bounds in
[2106 §§1–2](../minimum-distance-rarity-supported-forests-2106/theorem.md)
apply. In fact D/M<5/4, the selected seam gives the stated
minimum threshold, and even a pair of siblings has distance
at least 2sin a, exceeding the absolute threshold

    √(D²−M²/4)−√3 M/2
       < 2(D−M)/√3 < (2/√3)·9a²/4 < 2sin a .

Use a<.1849 and sin a≥a−a³/6. Thus there are no active
minimum edges, at most A such edges between active sites
and extras, and at most b−z within B.

As in R §3, the remaining minimum edges cost at most 3i.
For clarity the normal spread on B neighbors of each connected
component of the minimum graph on I now uses
(D+hm)/M<1.22. Hence the directions fit an arc of half-width
≤asin(.61), using the same lift argument since the pairwise
angle bound is below 120°. Directed edges from I to B still
make angle at most acos(.75) with the B normal, so a direction
of positive projection exists simultaneously for all these
edges at the component. Perturb it generically, directing
internal edges by increasing projection; with no B neighbors
take any generic direction. At most three outgoing rays fit
in an open semicircle with 60° separation. Thus

    μ(m) ≤ A+b−z+3i = n+2i−z < n

by i≤h−1 and (1).

### 2.2. The other third-rank range

If d>M−3m/4 use the proof of R §4 with these explicit margins.
Two exceptional doubles have separation ≤WJ, since holes
cannot be at strides one or three. As J/L<1−4t, we have
WJ<L. A cut and the corner argument now give M≤W+r, so

    1−r ≤ (W−r)+(1+r−M)
         = 2r(c−K)/(W+r+2K)+2rt/(1+r+M)
         < (1.62+.52)t = 2.14t.

Here 6/(2·.923+2·.931)<1.62 and
2r/(1+r+M)<2/(2+1.923)<.52.
It follows 2−M<2.66t, and 2−d<4.265t, whereas
2−L=2(4c²+4c+1)t/(2+L)>4.39t. Also
M²−r²D²=(1−r)(1−r+rD²) gives M−rD>.85(1−r),
so d>rD. As D²−M²=(1−r)(1+r+2c)>1.5M(1−r),
this is the low-deficit case.

Apply the **original-set** argument of R §4 using
[2171 §§1–4](../path-forest-two-rank-sum-2171/theorem.md).
Three-vertex components are included explicitly in that proof
and have zero windows. All V=H−4h remaining windows have
diagonal L<d, two full slot allowances, and no inner tie:
the largest distance on the two facing halves is rD<d,
also at a shared bisector. Thus the total saves V from the
base 3V, without any change in outer, fork or single
allowances. This gives μ(M)+μ(d)≤2n as in R.

## 3. The M=L comparison arcs

Use R §§5–7, now B as the length defined by B²=f_C(r),
E=rD, G²=f_K(g). The comparisons and core bounds from
R §5 preceding the paragraph on singles still hold. Explicitly,

    2W<L,    G>max(B,W+r),     L>B>E>J,
    W+r>B,   E²>f_{cos 5a}(r),   E²>f_{cos 4a}(W)>J².

For the changed numerical guards: r>.923, t<.0172 give
1−r<5t and 50t<2r², so 4r²>B². We still have
2c−1/(2c)>1+(1−r²)/(r(1+r+2c)) and 4a<π/2. These
supply all comparisons there by the same identities. Two
exceptional doubles still have separation ≤WJ<E. The
K_L diameter is ≤W+r and there are no cuts. Write j,s,i
for double, single and core (zero support) counts, and y≤h
for the number of exceptional doubles among j. As in R,

    n=H−h+j+s+i,    μ(L)=H−2h+2j+s,    i≤j−h−1,    j≤H−h.    (2)

A core site has no d-partner among the extras, by R §5's
Q_d bound. When d=B it has no extra partner even at
distance ≥E by R §7's W+Q_B<E, using K>.931.

A single has a unique support P. Write β≥0 for the angular
offset of the opposite ray from P toward an adjacent gap.
As in R, only the two neighbors of P in angular order can
supply the largest sub-L outer distance at the single.
Indeed both are reached within angles ≤8a<π. R §5's
monotonicity formulas apply separately on each side:

* Toward a short gap the distance to the next outer site
  starts at G and increases. Toward a long gap it increases
  from √f_{cos 4a}(g)<E through B at β=a to L at β=2a
  (the terminal double). If the other gap is short, the
  distance to its neighbor decreases from G through B at
  β=a, as in R.
* If both gaps are long, the two tests are reflections of
  the increasing long-gap test. In particular the largest
  outer distance below L is below B exactly at |β|<a,
  allowing a signed coordinate here. At zero offset the
  two neighbors tie strictly below E. At nonzero offset
  the closer angular neighbor is unique.

For arc interpolation split each long side at β=a. This
is an aligned radius-r polygon direction, permitted as a
virtual point whether selected or not. A **lobe** runs from
there to its long-gap double Y. At a support with two long
gaps the intervening **middle arc** joins the two β=±a
positions. At a support with just one long gap the remaining
part joins the β=a position to the short-gap double. Thus
the non-lobe pieces have only ordinary radius-r endpoints.
All are short radius-L arcs by W<1. Their endpoints at
radius r cannot be indexed by a hole: measured from the
incident long-gap hole they have traversal offsets of
absolute value one or three, both forbidden for another
hole. As in R §6 a closed disk of smaller radius containing
both endpoints contains the whole arc, strictly in its
relative interior (the circular cut is a short arc, and
the two unequal circles cannot coincide).

The following details control contacts across different gaps.

1. All these arc points are pairwise within B. Indeed all
   endpoints are: two ordinary endpoints are within E,
   two exceptional endpoints within WJ, and the mixed
   estimate of R §6 gives a strict bound below B unless
   the ordinary position is indexed by the same hole.
   The latter is excluded. Apply interpolation twice.
   From an arbitrary ordinary radius-r vertex, all non-lobe
   pieces are within E, and a lobe is within B unless that
   vertex is indexed by the lobe's hole.
2. Each open middle arc is **strictly within E** of every
   ordinary vertex, of every other middle arc, and of every
   exceptional Y. The first two statements use interpolation
   at E, also on the same arc. For the third, let P have
   two long gaps, so the indices P±2 are holes, in traversal
   notation. Its middle endpoints are at indices P±1.
   Neither endpoint is equal to a hole or differs from one
   by two: that would require a hole at P±1 or P±3, within
   three traversal steps of a different known hole.
   Consequently its angular distance to the direction of
   any hole is at least 4a. For the exceptional Y antipodal
   to that hole the squared separation is at most
   W²+r²+2Wr cos(4a)<f_{cos 4a}(W)<E². Interpolation proves
   the entire middle-arc assertion. These tests do not
   assert that every lobe is within E of Y.

## 4. Exhaustion in the M=L branch

**d≥G.** The proof of R §6 still gives μ(d)≤s+H−h+2i≤n:
a two-long-gap support can have a nearest-neighbor tie
only at β=0, which is below E. No extra-extra pair reaches G.

**B<d<G.** Singles must use supports with a long gap. Each
one-long-gap support supplies at most two outer d-pairs,
one per monotone neighbor test. Each two-long-gap support
also supplies at most two, one on each lobe. Indeed open
middle positions have all non-support outer distances <B.
This gives at most 4h−2k₄ outer-single pairs. The arc
comparison 1 shows that each extra-extra d-pair must join
a lobe point (possibly its Y) to the one ordinary vertex
at the corresponding hole. There is at most one such pair
per lobe site, including both lobes meeting the same Y,
since they have the same hole. Thus

    μ(d)≤4h−2k₄+2i+s+y,
    n−μ(d)≥H−5h+2k₄+j−i−y≥H−5h+2k₄+1>0.

**d<B.** All singles must be on open middle arcs. A regular
double must have holes at offsets ±3, thus the number of
regular doubles is at most k₆ (two gaps cannot fit into six
steps). Hence i≤k₆−1 and at most k₆−1 holes have their
exceptional double absent, by j≥h+1. Of the k₆ distinct
starting holes of six-step gaps at least one has its Y
present. The direction four traversal steps forward is
retained, so d≥√f_{cos 4a}(W)>J>1.

An exceptional double can therefore have outer d-contacts
only at the two offsets ±4a from its hole: any farther
non-support direction has angular separation ≥6a there,
giving squared distance ≤f_{cos 6a}(W)<J². Across all holes
at most 2h−2k₄ such contacts remain (each four-step gap
deletes two). Regular doubles have no outer d-partner:
the next offset beyond the absent 3a directions gives
at most √f_{cos 5a}(r)<J. The flexible singles supply at
most 2k₄ contacts, since each of the two sides contributes
at most one per support, including a possible radial tie.
Among extras only the j+s noncore sites may contribute
and the count is at most j+s by the diameter bound. Thus

    μ(d)≤2h+2i+j+s,       n−μ(d)≥H−3h−i>0,

using H≥4h and i≤k₆−1≤h−1.

**d=B.** A single is either an aligned radius-r site (offset
a toward a long gap) or on an open middle arc. Write k for
the total ordinary aligned sites and v for the latter open
middle sites; j+s=k+y+v. There are no extra-extra pairs at
B by comparisons 1–2 and the mixed calculation of R §6:
a radius-r site precisely at the hole of a selected Y would
give W+r strictly between B and L, so cannot coexist.
Open middle sites have all non-support outer distances below B.
Consequently richness at B implies

    2(k+i)≥H−h+k+y+v+i+1;   i≤k+y−h−1,

where the last inequality uses j≤k+y. Therefore 2k≥H+v+2.
Some ordinary farthest pair survives, giving an actual
fourth length F with E≤F<B. The extra-extra exclusions at
F from R §7 still hold, now also excluding every open
middle point by comparison 2. Each such point contributes
at most one outer F-pair: at zero tilt the tied nearest
non-support distances are below E, and at nonzero tilt
the next-nearest non-support distance is strictly below E
as well. For the latter, from P the opposite neighbor is
at angle 4a+|β|, so its squared distance is at most
f_{cos 4a}(r)<E²; on the nearer side the site beyond
the neighbor has angular offset at least 6a−|β|>4a.
Thus

    μ(F)≤k+2i+2y+v=n−(H−h−i−y)≤n−1

by (2). This proves the claim for all deletion patterns in
the theorem. □

The companion checker verifies numerical guards and finite
index counts. The proof for arbitrary H is analytic.
