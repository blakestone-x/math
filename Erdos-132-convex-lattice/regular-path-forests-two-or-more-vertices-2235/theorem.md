# A later witness for regular path forests allowing single edges

Let H be odd, take a regular H-gon, and delete h≥4 vertices
at cyclic spacings at least **three** in the traversal by
longest chords. Suppose its remaining vertices are precisely
the diameter endpoints of n distinct points in the plane.
All other points (extras) are arbitrary diameter isolates.

**Theorem.** Besides the diameter, one of the second, third,
fourth (when present), or minimum lengths occurs on at most n
unordered pairs. In fact if the second length equals the second
outer chord rank and both the second and third occur more than n
times, then the fourth occurs on at most n−1 pairs.

The traversal gaps may have length three, so some or all
diameter components may be single edges. This is not a
statement about arbitrary realizations of the same graph.
We extend the following proofs; citations to particular
arguments always use the local hypotheses specified below.

* [R, the five-step proof](../spaced-regular-diameter-path-forest-rarity-2227/theorem.md)
* [S, the four-step proof](../regular-path-forests-three-or-more-vertices-2231/theorem.md)
* [T, the general path sum](../path-forest-two-rank-sum-2171/theorem.md)

## 1. Coordinates

Use circumradius one, a=π/H, t=1−c, and
```
 c=cos a, K=cos 2a, C=cos 3a, f_b(x)=1+x²+2bx,
 D=2cos(a/2), L=2cos(3a/2), J=2cos(5a/2).
```
Index in traversal order, so a step of 2a in angle is −2
in index. The surviving A=H−h outer sites carry H−2h
diameters D and H−2h+e pairs at L, where e counts three-step
deletion gaps. Indeed strides one and three give D and L;
stride five gives J, also present since H>2h. Call a
multiplicity rich if greater than n. D is rare.

Write M≥L for the second length, d for the third, m for the
minimum. Assume M rich. We have H≥13 and
```
 a<.242,  t<.03,  c>.9707,  K>.88,  cos(4a)>.56,
 D>1.98,  L>1.868,  2−L>4.32t.
```
Here use the cosine half-angle formulas, K=2c²−1
(and for cos(4a) use K>2·.9707²−1), and
2−L=2(4c²+4c+1)t/(2+L).

No two consecutive angular directions are deleted. Every
outer site has a diameter mate. Exactly as in R §1, the
intersection of the M-disks of the outer sites has boundary
arcs indexed by supports, the outer sites at distance M.
The opposite ray of an extra on the boundary is closest
in angle to its support or supports; at angular offset u
its radius is √(M²−sin²u)−cos u. Write
```
 g=M−1,  f_c(r)=f_K(W)=M²,   0<g<r<1,    W>r.
```
The two-support sites (doubles) are the corners:
at a short angular gap of 2a a radius-r copy of a polygon
direction, at a long gap of 4a a radius-W exceptional point
Y antipodal to the hole. Each Y is labeled by its hole.
Every extra has radius ≤W. Every farthest pair in the
intersection consists of corners: as in R §1 a smooth
maximizer would put the center of its unique tight disk
on the segment, but this center has a diameter mate.

We will need the strict bound
```
                     WL<rD.                                   (1)
```
Indeed (W−r)/r=2t(2c+1)/(W+r+2K), smaller than
D/L−1=2t/(2c−1) since W+r>1. The two exceptional
directions for any two holes are separated by chord at
most L on the unit circle, not necessarily J as before.
Also rD<M since M²−r²D²=(1−r)(1−r+rD²)>0.

## 2. When M>L

First use the count of R §2, up to and including its (1).
The ingredients are no active M-pairs, h ordinary jumps
(two-gap simultaneous changes of diameter pair), and deletion
of only extras without M-partners for that count. The jump
count is A minus the diameter count, including single-edge
components. If i extras have no M-partner, there are
q≥i+1 occupied jumps and q≤h. In particular some cut (an
M-pair of extras) exists. Return to the original set for
every remaining argument.

The corner test and (1) force W+r≥M. Put
G²=f_K(g). We claim
```
                 g>1−(5/2)t−t²,             G>L.              (2)
```
Indeed
```
 1−g ≤ (r−g)+(W−g) ≤ gt[1/(g+c)+2(1+c)/(g+K)]
```
by rationalizing. The right side increases in g. At
g₀=1−(5/2)t its quotient by t is
```
 5/2+t(4−5t)(1+8t)/[8(g₀+c)(g₀+K)] < 5/2+t.
```
This proves the first claim, and
f_K(g₀−t²)−L²=t²(9/4+11t−3t²)>0 gives the second.

### 2.1. At least one selected seam

A seam is a pair of neighbors of an internal path vertex
in the diameter graph. Its selected double is at r times
that vertex. Suppose some such double is present. Then
```
 m≤1−r<2.07t<.063,     hm<.263,     M>1.924.
```
Indeed r−g=2gt/(r+g+2c)>.46t and h≤H/3.

If d≤M−3m/4, follow S §2.1 with the following bounds.
Write b for the number of extras with an M-partner, z
for the number with two or more distinct such partners,
including cuts. Its cut-block proof gives
```
 μ(M)≤b+z+q,     z≥A+i+1−q≥h+i+1>2i.
```
The chain and four incidence bounds still hold: the two
facing diameters are in different components, and the open
gaps are used just once, even if a single-edge component
has its ends in two different jumps.

For clarity on the normal estimates, W≤1+1.60t<1.048
by (W−1)(W+1+2K)≤2t(2c+1) if W>1. With
R₀=max(1,W), we have M/R₀>1.88: for the W term use
that W/M increases with M by M²=f_K(W), and at M=D
the same bound on W holds. Thus the normal from any
M-partner to a supported extra deviates from the outward
radial direction by at most acos(M/(2R₀))<.35. This
uses M²>2R₀² and the radial cosine in S. Supported extras
have radius ≥M−R₀>.876, so a minimum pair of them has
normal spread <2·.35+2asin(.063/1.752)<.8<asin(.75).
The dot-product test of S therefore forces identical support
sets at the two ends, impossible for two shared partners
because √(4M²−m²)>D. Hence all z sites are isolated for
the minimum graph among the b.

The outer minimum incidences cost at most A by
[2106 §1](../minimum-distance-rarity-supported-forests-2106/theorem.md):
D/M<5/4, the selected seam supplies its threshold and any
sibling leaves have distance ≥2sin a>2(D−M)/√3, using
D−M<2.53t and sin a≥a−a³/6. Among supported extras the
degree bound of 2106 §2 applies (m/M<.033). Finally the
common positive projection on each minimum component
of unsupported extras in R §3 still works since
(D+hm)/M<1.2. Thus μ(m)≤A+b−z+3i<n. This includes the
equality in the cutoff for d.

If d>M−3m/4, we have 2−d<4.09t, so d>L, and d>rD
by M−rD>.85(1−r), using r>.924, D>1.98. Also
M²−d²<D²−M² since 1+r+2c>1.5M. Apply R §4:
T on the original set saves one on every window since
its diagonal is L and the two facing seam positions are
at rD, both below d. This proves μ(M)+μ(d)≤2n;
single edges have no windows.

### 2.2. No selected seam

We use T exactly at the original ranks after division by
M. If M²−d²≥D²−M² use its cited high-deficit bound
[2081](../high-deficit-arbitrary-diameter-forests-2081/theorem.md)
to obtain μ(M)+μ(d)≤2n. Assume now 2M²<D²+d².

For d>L we again save one per window compared with T,
this time because any inner tie must be between two singles,
one of which pays for it from its assigned single allowance.
Both slots are paid. No other charge uses this single: T §3
assigns the half-lists separately and no window needs a
seam-tie payment. The diagonal is absent.

For d=L we give the local details since the diagonal itself
costs one. At a window P,U,Q,V use the following angular
directions on the unit circle, reflecting if necessary:
```
           Q: 0,    P: 2a,    U: π+a,    V: π−a .
```
The bisector at Q points to the origin; its M-step has
P-distance G>L. On the half-arc between the seam at PQ
and that bisector every open Q-position has P-distance
strictly between L and M, by monotonicity in the polygon
angle. The seam is absent. Reflect at U. Thus no inner
tie is possible, including either meaning of the bisector
ownership. With at most one inward slot the window costs
at most two including the diagonal, as required.

Suppose both slots are used. By T §3's slot argument at
PV=d (only its slot argument, not the seam-tie hypothesis)
the Q→P use is by a Q-single X strictly before the ray QV.
Indeed the M-step toward V has P-distance below L by
convexity along QV. A passing use would be past that
ray, as would a terminal outer junction. The other seam
at a nonterminal arc is also absent. Consequently
```
 X=Q+M(−cos ε,sin ε),                 0<ε<a/2.
```
If V has another mate besides Q, then the next vertex
after V is at angle −2a and sees X strictly farther than
G, impossible for a single. Hence this is a terminal
panel; the reflected slot likewise needs a terminal
panel. We will use **just one** of the two.

We check the before-radial test of
[2146 §5, test 2](../adjacent-diameter-hinge-account-2146/theorem.md)
as transferred in T §§2–3. From XP=L, g=M−1 and
2M²<D²+L²,
```
 M[sin(a+ε)−sin a]=(G²−L²)/(4sin a) ≤ (c−g)sin a,
 Mε ≤ (c−g)sin a/cos(3a/2) < .41t.
```
Here (D²−L²)/2=4c sin²a, c−g<1.53t by (2),
sin a<.242 and cos(3a/2)>.934. Moreover
M²<(D²+L²)/2=D²(c²+t²) implies M<2c−.4t,
by squaring (the difference of squares is
t(2c²−1.6c−(D²−.16)t)>0).

Take any ordinary V-position Y required by that test, or
the adjacent polygon position N if VN=M, using Y=N.
The latter, when it occurs, is a cut position, since M>L.
In every case PY≤L: a V-position cannot also be supported
by P, which is not consecutive to V in outer order, and
for N the same two-support test applies. Likewise UY≤L,
since UY=M would select the absent seam at UV.

Measure rays at V from the positive horizontal axis
clockwise. VP,VQ,VO,VU have angles −a/2,a/2,a,π/2
respectively, O the origin. The M-step on VO sees U at G>L. Thus for the
clockwise angle ψ of VY from the horizontal, comparison
of projections onto VU gives sin ψ>sin a, i.e.
a<ψ<π−a in [0,2π). In particular 0<ψ+a/2<π.
Now VX is also between VQ and VU: in coordinates
c−g+M(1−cos ε)>0 and sin a−M sin ε>0 are its horizontal
and downward components, and X is before QV on the Q
circle. With ρ=VX<M, the cosine law gives
```
 cos∠PVY ≥ M/(2L)>ρ/(2L)=cos∠PVX .
```
Thus VY precedes VX. Along these rays X-distance of
the radius-M point decreases, giving
```
 XY≤|X+gV|≤gD+Mε<L
```
by L=D(2c−1) and the two strict scalar bounds.
This is precisely the test, including its possible N
position. The panel saves one beyond the ordinary center
budget by 2146 §5. Different such windows are entire
four-vertex components, using different terminal panels;
the shared-jump rules of that test preserve the transfers.
Thus in T §4 every window has total cost at most two
including diagonals after the specified independent offsets.
This proves μ(M)+μ(d)≤2n in this last case also.

## 3. M=L: the comparisons that can coincide

Use R §§5–7 and S §§3–4, now writing
```
 B²=f_C(r),    E=rD,    G²=f_K(g),    Z²=f_{cos(4a)}(W).
```
Here Z is a length, not a site. The needed order is
```
 L>G>W+r>B>E>WL>Z>rL>J,      2W<L.                            (3)
```
For the earlier comparisons, R §5 still applies:
c²>cos(3a/2), W<1, r>.868,
1−r<5t and 50t<2r², so 2W<L, G>W+r and
W+r>B>E. Also √f_{cos(5a)}(r)<J. The step E>WL
is (1). For the new comparisons put k=4c²+2c−1,
so K−C=tk. Then
```
 L²−Z²=4Wt(1+c)(4c²−1).
```
Since 1−W=2tk/(1+W+2K), W>.917 by k<5,
W>.868 and K>.88. Hence W(1+c)(4c²−1)>5>k.
On the other hand
```
 (1−W²)L² ≤ 2tk L²/(1+K)<4tk.
```
This gives WL>Z. From R §5, 1−r>1−K, so
(1−r²)L²>2t(1+c)(1+r)L²>12t(1+c)>L²−Z².
Thus Z>rL. Finally rL>J is equivalent to r>4c²−3
by J/L=1−4ct/(2c−1) and the identity for 1−r in R.
Substitution gives
```
 f_c(4c²−3)−L² = 8(c²−1)(2c²−1)<0.
```
In particular a traversal-stride-three pair of aligned
radius-r sites **cannot** be discarded below J.

We will also use
```
 R₄²=W²+r²+2Wr cos(4a)<J²,     f_{cos(4a)}(g)>J².              (4)
```
Indeed 2(cos(4a)−cos(5a))≤18t by the sine difference
formula and |sin(9a/2)|≤9sin(a/2). But the loss
```
 2+2cos(4a)−R₄²
 = (1−r)(1+r+2cos(4a)) + (1−W)(1+W+2r cos(4a))
```
is larger than 18t using 1−r>4ct>3.88t,
1−W>tk/2>2.34t, r>.868, W>.916 and cos(4a)>.56.
For the second inequality subtract J² to get
4sin²(2a)(K/c−g)>0, since K/c=1−(2+1/c)t
and 1−g=2−L>4.32t.

There are no cuts by 2W<L. With j doubles (including
y≤h exceptional ones), s open-arc singles and i core
extras without a support,
```
 n=A+j+s+i,   μ(L)=H−2h+e+2j+s,   i≤j−h+e−1.                (5)
```
Here j≤A. Every core extra has outer distances ≤d, giving
radius ≤Q_d=√(d²+K²−1)−K when present (then d≥1).
As in R §5, Q_d+W<d; no pair between extras at d
touches this core.

Recall the arcs of S §3. At a single supported by P the
opposite ray tilts by β toward an adjacent gap, up to but
not including a or 2a according as that gap is short or
long. Take either side at zero. With 8a<π and 4a<π/2,
the neighboring outer-site tests of R §5 and S §3 still
apply. In particular toward a short gap the relevant
distance increases from G. Toward a long gap it increases
through B at β=a to L, and the other side if short
decreases from G through B there. With two long gaps
the two long tests reflect; at zero both give
√f_{cos(4a)}(g)<E.

Split at β=a on every long side. A lobe runs from
that aligned radius-r point to the Y of that gap. Every
remaining piece has endpoints at aligned radius-r points,
indexed P±1. This includes the middle piece at a support
with two long gaps, where P±2 are holes. Concretely an
aligned endpoint on the side toward hole T=P±2 has
index P±1 with the same sign, hence cannot be a hole.
But the **opposite** aligned endpoint may now be
another hole, three steps from T.

We use short-arc interpolation as in S: a disk of radius
less than L containing both ends of such an L-arc contains
its open arc strictly. For endpoints the complete rules
needed at B are these.

* Two aligned sites are within E. Two exceptional sites
  are within WL<E. An aligned site and an exceptional Y
  are strictly within B except at equal index (the hole
  indexing Y), exactly as in R §6:
  W²+r²+2WrK=B²−2(1−r)(KW−C)<B².
  At equal index the distance is W+r>B.
* At an open middle piece the endpoints P±1 never
  coincide with a hole or differ by ±2 in traversal
  index from a hole. This follows because P±2 are
  already holes and adjacent holes are forbidden.
  Thus the angular separation from a hole is ≥4a;
  each such endpoint sees every Y within R₄<J.
  By interpolation every open middle point sees all
  Y, all aligned sites and all other middle points
  strictly within E.

The estimates are simultaneous for arbitrary selected sites.
In particular an interpolation endpoint need not be selected.

## 4. M=L: ruling out d above and below B

**d≥G.** No pair between extras can reach G by (1) and
(3) and the corner argument. Each single gives at most
one outer d-pair, plus a possible second at zero tilt
with both gaps short. Indeed the other angular tie
possibilities are at B or below. Thus μ(d)≤s+A+2i≤n
by (5). Here and below at most two outer d-pairs meet
a core site by circle intersection; d≥J>1.

**B<d<G.** There are no outer d-pairs except those
meeting singles and the core. At a single at most one
occurs, by the same angular tie test. Call the number
of singles with none s₀.

A d-pair between extras must join a lobe position
(possibly Y) to an aligned site at that lobe's hole T
or a non-lobe position on an arc with that aligned site
as endpoint. Indeed interpolate twice from the preceding
endpoint rules. Lobe-to-lobe pairs are within B since
their aligned endpoints are not holes. Two non-lobe
pieces are within E. For a fixed lobe and a non-lobe
piece the only endpoint obstruction at B is the pair
Y and the aligned site of index T. Two endpoints of
a non-lobe piece have index difference two, so at most
one can be a hole.

For each T at most two lobe positions can participate,
one per side. If Y is selected, it alone can participate:
the other endpoint of each lobe is within E of every
non-lobe target by interpolation, and Y sees every
actual target within d. Otherwise apply the same
argument with the selected position nearest Y along
each arc. Similarly on the non-lobe side only the aligned
site at T, if selected, or at most one position on each
of its two incident pieces can participate. Indeed the
other endpoint is not a hole, hence within B of every
lobe position. The aligned point at T is an actual
geometric short-gap corner (±1 are retained), with just
two incident arcs. This argument counts an arc endpoint
once, not once per incident piece.

There are at most three d-pairs in the resulting two by
two array, since two distinct sites at mutual distance
≤d have two common radius-d circle intersections at
distance at least √3 d>d, impossible among extras.
If there are three, both lobe participants are open
singles and at least one costs a site of s₀. Otherwise
both have an outer d-neighbor. At a lobe single the
unique largest subunit outer distance (here meaning
strictly below L) is the strictly increasing long-gap
test on its own side: its angle 4a−β is less than
the other side's 2a+β or 4a+β. Thus the two are
reflections about the hole line. No non-lobe target
here is on that line: the aligned point itself would
leave just one target, and the open arcs toward either
side move the polar direction strictly off the line.
Equidistance to the two reflected sites is therefore
impossible, excluding three pairs. Different holes
charge different lobe singles. Hence
```
 μ(d) ≤ s−s₀+2i+2h+s₀,      n−μ(d)≥H−2h−e+1>0.
```

**d<B.** All singles lie on open middle pieces. An
ordinary double at traversal index j₀ requires both
j₀±3 holes (or B would occur). The aligned endpoints
of the allowed middle pieces and the ordinary doubles
have the following index restrictions.

1. A double index j₀ is never ±2 from any hole by its
   two required holes. It can itself be a hole, but
   then cannot coexist with that hole's Y. The middle
   endpoints have already been treated. Thus all Y
   contacts to those pieces or doubles are below J
   by (4) and interpolation.
2. Between the indicated aligned positions no traversal
   difference ±1 occurs. Difference ±3 can only occur
   between two ordinary doubles with both indices
   themselves holes. Indeed two double indices one
   apart would require neighboring holes, and indices
   three apart force each other to be holes. For an
   endpoint P±1 with P±2 holes, a double one step away
   would be at P or P±2; its required holes would be
   neighbors of known holes. A double three steps
   away would be at P±2 or P±4, impossible for the
   same reason. Two middle supports at distances
   1,3 or 5 in traversal would force neighboring holes
   by their ±2 requirements; the endpoints at one
   support differ by two.

Consequently contacts ≥J among these pieces and doubles
can only be rL pairs of actual doubles, each keyed to a
different three-step hole gap. All other endpoint
distances are at most rJ<J; interpolate at J whenever
an open middle point is involved. Similarly Y-to-Y
contacts ≥J can only be WL at distinct three-step
gaps. These two lengths are distinct by (3).

The largest non-support outer test at Y is at most Z
(offset 4a). Any lower angular priority has offset at
least 6a, giving distance <J since W<1. At most
2h−2k₄ such 4a contacts remain in all, where k₄ counts
four-step gaps: each removes two. Ordinary doubles
have sub-L outer distances <J by the missing ±3 sites.
A single contributes at most one outer d-pair plus
one per support for a possible zero-tilt tie. There are
k₄ middle supports. At d=J no singles occur at all by
(4), and μ(J)≤H−2h+k₅+2i≤n, with k₅ the number of
five-step gaps; stride five cannot span two gaps.
For d>J the three special levels Z,rL,WL are distinct
and only one category can contribute. Therefore
```
 μ(d) ≤ 2i+s+k₄+max(2h−2k₄,e) ≤ 2i+s+2h ≤ n
```
using e+k₄≤h and (5).

## 5. The actual fourth length at d=B

Every single is aligned at radius r or lies on an open
middle piece. Write k for the total aligned sites, b for
the aligned singles and v for the open middle singles,
so j=k−b+y, s=b+v. No extra-extra pair is at B by
the endpoint and middle rules: an aligned site at a
selected Y's index would instead give W+r strictly
between B and L. In particular each selected Y excludes
a different ordinary double, so j≤H−2h, the original
number of short gaps. Open middle points and Y have
no sub-L outer contact at B.

Assume B rich. Then
```
 2(k+i)≥H−h+k+y+v+i+1,     i≤k−b+y−h+e−1,
          2k−b ≥ H−e+v+2.                                   (6)
```
There must be a pair at E. Otherwise the k selected
aligned indices are independent on the traversal cycle,
so H−2k cycle edges have both ends unselected. In
each of the e three-step deletion gaps, either both
intermediate indices are unselected (charging their
own edge), or the selected one there has a missing
neighbor, so is an aligned single. These charges are
disjoint even for cyclically consecutive short gaps.
Thus H−2k+b≥e, contradicting (6).

The fourth distance F is consequently defined and
E≤F<B. As in R §7 we have W+Q_B<E: that comparison
needs only 4K(1+cos(a/2))>2+2K and W<1.
Open middle pieces have no extra contact at F, and
each contributes at most one outer contact, since
a nearest-neighbor tie at zero has value <E and
all but the nearest have offset ≥4a and radius ≤r.
Exceptional sites have no outer contact at F by Z<E.
The aligned sites have no outer contact there either;
after offsets a and 3a their distances are below J.
Outer-outer distances below L are ≤J. The remaining
pairs cost at most k aligned-aligned even at E, 2y
aligned-exceptional by circle intersection and 2i
outer-core. We conclude
```
 μ(F) ≤ k+2y+2i+v = n−(H−h−y−i) ≤ n−1
```
since i≤j−h+e−1≤H−3h+e−1 and y,e≤h. □

The supplementary checker uses rational scalar guards
and finite deletion words. It does not replace the
arbitrary-order arguments.
