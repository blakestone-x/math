# Regular diameter forests with isolated or paired deletions

Take a regular odd H-gon, H≥13. Traverse it in the cycle of
longest chords. Delete h≥4 nonempty blocks of one or two
vertices apiece, leaving at least **two retained vertices
between successive blocks**, including the cyclic wrap.
Suppose the retained vertices are exactly the diameter
endpoints of a finite planar set of n distinct sites. The
remaining sites (extras) are arbitrary diameter isolates.

**Theorem.** In addition to the diameter, at least one of
the next three distinct lengths (when present) or the
minimum has multiplicity at most n on unordered pairs.

We use specific local arguments from

* [R: spaced deletions](../spaced-regular-diameter-path-forest-rarity-2227/theorem.md),
  [S: the multiple-witness reserve](../regular-path-forests-three-or-more-vertices-2231/theorem.md),
  [P: isolated holes](../regular-path-forests-two-or-more-vertices-2235/theorem.md);
* [T: path accounting](../path-forest-two-rank-sum-2171/theorem.md)
  and its [outer saving test](../adjacent-diameter-hinge-account-2146/theorem.md);
* [the forest reduction](../only-low-deficit-diameter-forests-2199/theorem.md).

Paired deletions are not the isolated-hole case. In particular,
new exceptional pairs can lie strictly **above** the two
previous third-rank thresholds G,B. Also the actual component
count and the number of deleted sites differ. The proof below
does not use any result for fewer than four components.

## 1. Labels and the window allowance

Write k for the total number of holes, l=k−h for the number
of paired blocks, e for the number of intervals with exactly
two retained sites between blocks. In traversal indices,
ordinary angular neighbors have stride two up to sign.
No two holes have this stride. Put
```
 a=π/H,   c=cos a,   t=1−c,   K=cos(2a),   C=cos(3a),
 D=2cos(a/2),   L=2cos(3a/2),    J=2cos(5a/2),
 f_b(x)=1+x²+2bx .
```
Use circumradius one. The A=H−k outer sites carry h diameter
paths, with A−h diameters, so D is rare. The next two outer
ranks L,J are present since H>2k and correspond to traversal
strides three and five. There are H−2k+e outer pairs at L:
a stride-three hole pair is precisely one of the e intervals,
because there are no two-step hole pairs and each block has at
most two vertices.

Let D>M>d be the actual top three distinct lengths and m the
minimum. Write μ for unordered multiplicity, and assume M≥L
is rich (multiplicity >n). The forest reduction applies to any
putative counterexample and lets us restrict to
```
                      d²>2M²−D² .                              (1)
```
Indeed when this fails its input [high-deficit forests](../high-deficit-arbitrary-diameter-forests-2081/theorem.md)
on h≥4 components bounds the two-rank sum by 2n after scaling
M to one; thus d itself is rare.

Use the original-set ledger of T §§1–4 after this scaling.
We recall exactly the needed implication. For every four
consecutive vertices P₀,U,Q,V along a path, put
r₀=[P₀V≥d]. Apart from the separate d-diagonal and the
central single allowances, the window has base 3−r₀. It
pays for the two possible inward slots Q→P₀ and U→V and
at most one inner tie. The first slot counts a pair XP₀=d
with XQ=M, or its passing assignment as in T §2. Here all
diagonals have length L. If at every window the charges fit
**2−r₀** instead, with the same central single allowances
and disjoint offsets from T's outer tests, T §4 gives
```
                         μ(M)+μ(d)≤2n .                          (2)
```
Indeed the number of windows is exactly the entire excess
term of T; a single edge and a two-edge path have no windows.
No multiplicities or rank conditions are transferred to
subconfigurations. A central tie is possible only between
the two lists of T §3, whose largest separation is that
of the seam endpoints by the strict monotonicity there.
Bisector singles are assigned only once.

For the outer disks use the construction of R §1. Every
outer direction has a surviving diameter mate. All extras
are in the intersection of radius-M disks about the outer
sites. A support is an outer site at distance M. The angular
gaps between outer sites are 2a or 4a. On an arc supported
by one site, with offset u of the opposite ray from that
support, the radius is R_M(u)=√(M²−sin²u)−cos u. Write
```
 g=M−1,   r=R_M(a),    W=R_M(2a),    G²=f_K(g).
```
We have 0<g<r<1 and r<W. Arc endpoints with two supports
are either aligned radius-r sites (short gaps) or the
exceptional radius-W site Y antipodal to a hole (long
gaps). A seam selected at a pivot P₁ of a path is the
aligned site rP₁. Accordingly neighboring seam positions
of a window, whether selected or not, have separation rD.
The corner argument of R §1 applies: a farthest pair of
the disk intersection consists of corners, as a smooth
maximizer would put its unique center on the maximizing
segment, impossible since that center has a diameter mate.

We use a<.242, t<.03, c>.9707, K>.88, C>.74, D>1.98,
L>1.868, as in P. In the following sections the two regimes
for M have different r,W.

## 2. The localized minimum reserve for M>L

Suppose M>L. There is no outer pair of length M. As in
R §2 through (1), if i extras have no M-partner and q
ordinary jumps carry cuts (M-pairs of extras), then
1+i≤q≤h. There are h simultaneous jumps since the number
of diameters is A−h. The count does not require isolated
holes: it uses [1867](../second-distance-occupancy-defect-1867/theorem.md)
on deleting the i sites only for this count; at most two
remaining extras could not supply richness. We work with
the original set henceforth.

The cut and corner tests imply W+r≥M or WD≥M: aligned pairs
have length ≤rD<M and exceptional pairs have length ≤WD.
In particular M>1.89. For H≥15 this follows from L alone, by the cosine bound.
At H=13 (using the degree-four upper and degree-six lower
Taylor bounds for cosine), W+r≥M gives g>1−2.5t−t² by the first argument
of P (2), using just W+r≥M. For WD≥M use f_K(M/D)≤M².
Dividing by M², the left ratio decreases with M and is
already greater than one at 1.89, since K>.885, D<1.986
at H=13 and f_.885(1.89/1.986)>3.59>1.89².

Suppose some seam is selected and d≤M−3m/4. Then
```
 m≤1−r<.11,    hm≤9ha²/4≤3π²/(4H)<.57 .
```
Here are details of the multiple-witness minimum argument
S §2.1 in the new scale. Write b for the number of extras
having M-partners and z for the number having at least two
such partners, whether outer or inactive. That section's
chain count gives μ(M)≤b+z+q: the cut blocks use opposite
open gaps only once each, and each block of c₀ participants
has at most c₀−1 cuts and k₀≤4 outer contacts. At least
ceil(k₀/2) participants have multiple partners, proving the
bound; S uses only the two facing diameters at this point.
Thus z≥A+i+1−q>2i as A≥2h and i≤h−1.

Put R₀=max(1,W), so that outer witnesses are covered even
when W<1; inactive witnesses have radius ≤W. When W≤1
use M>1.89, and when W>1 use that W/M increases with M
and at M=D the bound R_D(2a)<1.048 follows by
rationalizing with 2(c−K)≤6t. This gives M/R₀>1.88.
Each supported extra has radius ≥M−R₀>.84. The outward
normal from any M-partner is within acos(M/(2R₀))<.35
of the radial direction by the cosine law as in S.
For two such extras at m the normal spread is therefore
less than .70+2asin(.11/1.68)<.84<asin(.75). The
dot-product test of S applies: the direction of an m-edge
to a site not sharing the partner has projection ≤−.75
on the first normal but positive on the second, impossible.
Two shared partners would be separated by √(4M²−m²)>D.
Hence the z sites have no minimum neighbors among these b.

The active and supported degree bounds of
[2106](../minimum-distance-rarity-supported-forests-2106/theorem.md)
apply by S §2.1: D/M<5/4, there is a selected seam, m/M<.06,
and any sibling distance ≥2sin a exceeds the threshold
≤2(D−M)/√3 by D−M<9a²/4. Finally the projection argument
of R §3 applies on each minimum component of the i
unsupported extras: the supported neighbors' normals differ
in norm by at most (D+hm)/M<1.37<1.5, so fit an arc with
half-width <asin(.75). A mixed edge directed toward its
supported end has projection ≥.75 on that normal, hence
positive on a common direction. Orient the remaining edges
of that component by increasing generic projection. Each
unsupported site pays at most three outgoing edges by
60° separation in an open semicircle. Consequently
μ(m)≤A+b−z+3i<n.

## 3. Remaining M>L cases

Either no seam is selected, or d>M−3m/4 and a seam gives
m≤1−r. In the latter case d>rD, since
```
 M²−r²D²=(1−r)(1−r+rD²),      M−rD>.85(1−r)
```
using r>.89 and D>1.98. Thus either all inner ties use
two central singles, or no tie occurs. For d>L we have
r₀=0, so both slots are already covered and any tie uses
one of its singles. This proves (2) in that case.

Let d=L, so r₀=1 and the goal besides the diagonal is
one unit per window plus the unspent singles. For clarity,
the slot assertion of T §3 at P₀V=d holds here without
requiring a seam tie: a Q→P₀ use is by an ordinary Q-single
X strictly before the ray QV, with P₀X=L. Passing would
lie past QV and the M-step toward V sees P₀ strictly
within L by convexity on QV. A terminal outer junction is
past that ray; a second seam at a nonterminal Q is strictly
closer to P₀ than V is by the projection in T. Reflect for
U→V. Use angles
```
 Q:0,      P₀:2a,       U:π+a,        V:π−a
```
on the outer circle. Distance to P₀ on the Q-arc increases
from G at the origin-facing bisector to M at the seam
P₀Q; it decreases in the other direction as far as QV.

If G≤L, an inward use is therefore central. At equality
the single can be the bisector, so give every shared
bisector to the **earlier** window in the path orientation
used above. A window with both slots spends its Q-single,
which belongs to this window even at equality (Q is the
later of its two pivots); the Q's are distinct across such
requests. A possible tie uses the U-single of the tie, also
assigned to this window. Indeed a two-single tie uses no
bisector by T §3. These are distinct payments, even when
a bisector realizes slots on both sides. Thus (2) follows.

If G>L, no central single is possible because its nonmate
distance there is strictly between L and M. No inner tie
remains. A window with both slots requires
```
       X=Q+M(−cos ε,sin ε),      0<ε<a/2.
```
If V has a further mate at angle −2a, that mate sees X
farther than G, impossible for a single. Thus V is a
leaf; reflection gives the same at P₀. We use just one
terminal saving for this whole four-vertex component.

Use the calculation of P §2.2 for this position with the
following two modifications. First we no longer infer
W+r≥M. Instead G>L gives
```
 g>1−2.5t−2t²,
 f_K(1−2.5t−2t²)−L²=t²(−7/4+24t−4t²)<0 .
```
Therefore c−g<1.56t and (1) gives
```
 M[sin(a+ε)−sin a]=(G²−L²)/(4sin a) ≤ (c−g)sin a,
 Mε < 1.56·.242t/.934 < .41t.
```
The denominator uses cos(3a/2)=L/2>.934.
The other scalar M<2c−.4t is unchanged by (1).
Second, the possible selected seam J′ at UV itself
satisfies XJ′<L by T §3's inequality β−θ>θ₀ for such
a Q-single. That inequality uses only P₀X=P₀V=L.
Every other ordinary V-position Y required by the test,
and the next polygon neighbor N if VN=M (then Y=N),
has UY≤L and P₀Y≤L: UY=M would be J′, while P₀,V
are not consecutive outer supports since π−3a>4a.
The ray comparison in P §2.2 now gives
```
                 XY ≤ |X+gV| ≤ gD+Mε < L .
```
Specifically, clockwise from the horizontal at V the
rays VP₀,VQ,VO,VU have angles −a/2,a/2,a,π/2,
where O is the origin. UY≤L<G places VY after VO
and before angle π−a. VX lies between VQ and VU
and ρ=VX<M. Since
cos∠P₀VY≥M/(2L)>ρ/(2L)=cos∠P₀VX, VY precedes VX,
yielding the comparison along the M-circle. This is
exactly test 2 of the outer saving proof cited in §1.
The different components use different terminal panels
with the disjoint shared-jump assignments of that test.
Again we get (2).

## 4. M=L: ordered tests and a short-window lemma

From now on M=L. Put
```
 B²=f_C(r), E=rD, Z²=f_{cos(4a)}(W),
 R₂²=W²+r²+2WrK,   T₀²=2L²−D².
```
The relevant strict order is
```
 L>WD>G>W+r>B>R₂>E>WL>Z>J,     T₀>Z .                     (3)
```
Here WD is an exceptional pair at adjacent holes. The
inequalities 2W<L, G>W+r, E>WL>Z>J and 1−r>1−K,
W>.916, r>.868 are the scalar tests of R §5 and P §3:
these use only H≥13 and these radii, not hole positions.
In particular cuts are impossible. To detail the new
and close comparisons:
```
 (WD)²−G² = 4t(1+c)(g+W)−(1−W)(1+3W)−2tW²>0
```
since 1−W=2t(4c²+2c−1)/(1+W+2K),
g>.868 and 4·1.97·1.784>40/(1+.916+1.76)+2.
Also
```
 (W+r)²−B² = 2[W(1−K)−(1−r)(W−C)]>0
```
using 1−r=4c(1−K)/(1+r+2c)<2(1−K) and W−C<.26.
The two small differences are
```
 B²−R₂²=2(1−r)(WK−C)>0,    R₂²−E²=(1−r)(W²−r²)>0,
```
where 2(WK−C)=1−W². Finally
```
 T₀²−Z²=4sin²a[(4c²−1)W−2c]>0 .
```

Write j,s,i for the numbers of doubles (two outer
supports), singles (one) and core extras (none).
Then
```
 n=H−k+j+s+i,  μ(L)=H−2k+e+2j+s,  i≤j−k+e−1 .              (4)
```
A core site has maximum outer distance ≤d and radius
≤Q_d=√(d²+K²−1)−K. No d-pair of extras meets the
core since Q_d+W<d by R §5, using 2W<L. There are
at most two d-contacts per core site to the outer circle.

At a single, u is the unsigned offset toward an incident
gap. At zero choose either side. Use the neighboring outer
tests of R §5 and S §3: toward a short gap the distance
increases from G to L; toward a long gap it increases
through B at u=a to L at u=2a. On the other side a
short-gap test decreases from G through B at u=a. With
both gaps long the nearer test at zero is √f_{cos(4a)}(g)<E.
These follow from the squared forward test
L²−4R_L(u)sin b sin(b−u) for half-gap b=a or 2a,
with u negated for the other side. Only the first
outer neighbor on each side can supply a largest
sub-L test. The directions are distinct and the angular
tests stay below π since 8a<π. At a double the first
possible sub-L outer test is B if aligned (anything
further is below J), or at most Z if exceptional.

**Short-window lemma.** In the stated deletion class
with M=L rich and d<B, one has μ(L)+μ(d)≤2n.

Indeed the high-deficit result handles failure of (1).
Otherwise d>T₀>Z>J. For every window P₀,U,Q,V the
diagonal P₀V=L. Neither inward slot can occur. There
are no outer d-pairs, hence no passing use. A Q-single
is impossible because Q has a short gap toward P₀,
so its largest sub-L outer test is ≥B: toward the other
side, the short and possible long tests already meet at
B. A double cannot see P₀ at d by the preceding tests.
Reflect at U. Thus the inner tie alone fits 2−r₀=1
at every window and (2) follows. This conclusion uses
no estimate on how many middle-arc pairs can coincide.

## 5. Contacts above B

Assume d>B. Split each support arc at the aligned
radius-r positions with u=a. Each nonlobe piece has
two aligned endpoints, at traversal indices P₁±1 for
support P₁. A lobe joins one such endpoint to the
exceptional corner Y of the long gap, with a≤u≤2a.
All pieces are short L-arcs; all supports and corners
here may be virtual. Distances between aligned endpoints
are ≤E. The separation of an aligned endpoint from Y
is ≤R₂ unless the index is Y's hole T, when it is W+r.
Two exceptional corners are within WL unless their
holes are paired, in which case the separation is WD.

A closed disk of radius d<L containing the endpoints
of a short L-arc contains the open arc strictly. This
applies twice, one variable at a time. Thus a pair at
d between noncore extras must fall in one of the
following lists, indexed by deletion blocks.

* At an isolated hole T, take the two lobes at its Y,
  opposed to the two nonlobe pieces meeting at the
  aligned corner rT (writing T also for the unit vector).
  The far ends have indices T±1 on the first side and
  T±2 on the other. All are nonholes.
* At a paired block T,T+1 take the two lobes at Y_T,
  opposed to the two lobes at Y_{T+1}, with the following
  **continuations**. At Y_T the wing supported by T+2
  passes through the aligned position T+1 and continues
  to T+3. The entire wing is on the same L-circle, from
  u=2a on one side to a on the other. Its other wing
  ends at T−1. At Y_{T+1} use the reflected rule, with
  the continued wing supported by T−1 going through T
  to T−2 and the other ending at T+2. These four far
  ends are nonholes by the block and spacing rules.
  They see every position on the opposite side strictly
  within d by the aligned tests and interpolation.

To see exhaustion, only an endpoint pair of type Y_T
and aligned T, or Y_T and its paired Y, can exceed B.
Each missing aligned direction at an isolated hole is a
short-gap corner; at a paired hole it is incident to just
one actual outer support and lies between its two pieces
as specified. The merged arc is short since both halves
are in the disk of radius W<L around the origin, cutting
the support circle in a short arc. Even a virtual far end
has the required strict comparisons, so this argument
does not insert an unselected site into the data. For
d≥G the initial split shows that only paired blocks can
contribute: their participants lie on the lobes, with the
aligned ends excluded since W+r<G.

In each block only the selected position nearest the
central corner on each wing can tie: against an actual
opposite target interpolate from it (distance ≤d,
as there are no cuts) to the far end. A selected corner
itself replaces both positions. A full two-by-two array
of ties is impossible, as common d-circle intersections
from two extras within d would be separated by ≥√3 d.
So at most three pairs occur per block.

Let s₀ count the singles without any outer d-contact.
For B<d<G, if an isolated block costs three, one of its participants
is counted in s₀. For an isolated hole the two lobe
participants would otherwise be open singles with the
same forward long-gap test, hence reflections through
the hole axis. No opposing participant is on that axis:
the corner alone would leave just one, and the open
positions move strictly off it. A shared d-target for
both is therefore impossible. For a paired block one
must additionally allow a participant in the continued
portion. In fact the crude bound three already suffices
there; we do **not** require an s₀ saving there when
B<d<G. Charges on isolated lobes are disjoint since
their open arcs are disjoint.

Each single has at most one outer d-contact except
for a possible second at d=G and zero tilt between
two short gaps. This is the angular priority rule:
away from zero a tie of the two nearest other directions
can occur only with different gap sizes at u=a, giving B.
Consequently for B<d<G
```
 μ(d)≤s−s₀+2i+2(h−l)+s₀+3l=s+2i+2h+l≤n
```
by (4), H≥3h+l and e≤h.

For d≥G, if a block costs three, all four participants
are open lobe singles, since only opposing lobes can
contribute and their corners are absent in a two-by-two
array. Two on the same side with outer d-contacts would
again be mirror images: only the long-gap forward test
can reach G on an open lobe. The opposing open lobes
lie strictly off this symmetry axis (its intersection
on that side is the excluded aligned end). Thus some
participant costs an s₀, disjointly by open lobes.
There are at most 2l+s₀ extra pairs at d. At d=G
the possible extra outer tie costs at most A−k: among
the A outer supports at least k border long gaps,
since there are k long gaps. We therefore have, including
equality at G,
```
 μ(d)≤s+2i+2l+A−k≤n
```
since j−i≥k−e+1 and 2k−e+1>2l.

## 6. At B and the fourth length

Suppose d=B. Every supported extra is aligned at radius r,
exceptional, or on an **open middle** arc (u<a and both
incident support gaps long). Let x count aligned sites,
b the singles among these, y the exceptional sites and
v the open middle sites, so j=x−b+y and s=b+v.
There are y≤h exceptional sites since a paired block's
two exceptional sites would give WD>B. Also
```
                        j≤H−2k+l .                              (5)
```
There are H−2k short gaps. Each selected exceptional
site of an isolated block excludes its aligned double
by W+r>B, and only l additional exceptional sites are
possible.

The open middle sites have no outer contact at B.
Nor do the exceptional sites. Of the supported extra
pairs only exceptional-to-middle can attain B:
two aligned or middle sites are within E by interpolation,
two exceptional sites within WL, and the mixed endpoint
tests are strict on one side or the other of B. Each
middle site can supply at most one such B-contact.
In fact its two aligned endpoints have indices differing
by two, hence at most one can be a hole. Unless one
matches the tested exceptional index, both endpoint
distances are below B. Thus
```
 μ(B)≤2x+2i+v.
```
If B is rich this and (4) imply
```
   2x−b ≥ H−e+2 .
```
It follows that E occurs between two aligned sites:
otherwise the x selected indices are independent in
the traversal cycle. There would be H−2x edges with
both ends unselected. In each of the e intervals with
two retained sites, either their edge is unselected at
both ends or one site is selected and is an aligned
single, as one neighbor is missing. These charges are
disjoint, so H−2x+b≥e, impossible.

Let F be the actual fourth length. Then E≤F<B. Core
sites have no extra contact at F since W+Q_B<E by
R §7 (it suffices that 4K(1+cos(a/2))>2+2K).
Open middle sites have no extra contacts at F with
each other or aligned sites, by strict interpolation,
and they contribute at most one outer contact apiece:
the second neighboring test is at most √f_{cos(4a)}(r)<E.
Exceptional and aligned sites have no outer contact
at F by (3) and the outer offset tests. Outer pairs
below L are ≤J.

Here is a joint bound of two per exceptional site for
all its F-contacts to aligned or middle sites, including
coincidences at R₂ or E. Fix Y, place its hole at angle
zero and use the *ideal* intersection of the L-disks
about **all** original polygon vertices. Every aligned
and open middle position belongs to its boundary:
the full nearest offset u is in [0,a], and the retained
support remains nearest on an open middle. Its radius
is ρ=R_L(u). For polar angle φ∈[0,π/2], distance
squared to Y is
```
                W²+ρ²+2Wρ cos φ.
```
This decreases strictly. On each piece with decreasing
ρ this is immediate. On an increasing piece one has
u≤φ/2, since φ=(2j₁+1)a+u for j₁≥0. There
ρ′/ρ=sin u/√(L²−sin²u), and
```
  (ρ+W cos φ)ρ′/ρ ≤ 2W sin u/√(L²−sin²a)
                      < W sin φ
```
for u>0, using sin φ≥sin(2u) and √(L²−sin²a)c>1.
Endpoints follow by continuity. Beyond π/2 distance
is at most √(W²+r²)<E. Reflecting gives the claim.
This estimate compares positions only; it does not
add the missing outer sites to the configuration.

At most x aligned pairs occur at F (only at E), at
most 2y exceptional mixed pairs and at most 2i outer
core pairs. Including the v possible outer contacts,
```
 μ(F)≤x+2y+2i+v=n−(H−k−y−i)≤n−1,
```
by (4), (5), y≤h and e≤h≤k. This completes the proof. □

The diagnostic checks strict scalar guards and finite cyclic
words, including paired continuations. It is not the proof
for arbitrary H.
