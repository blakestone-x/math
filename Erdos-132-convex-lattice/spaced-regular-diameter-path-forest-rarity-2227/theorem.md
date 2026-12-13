# Rare distances for arbitrary additions to spaced deletions of an odd polygon

Let H be odd. On a regular H-gon, traverse the cycle of longest
chords. Delete h≥4 vertices with successive cyclic deletion gaps
at least **five steps of this traversal**, including the wrap.
Thus H≥5h and H≥21. Suppose the surviving vertices are exactly
the set of all diameter endpoints of a finite set of n distinct
planar sites. The remaining sites, called extras, are arbitrary
subject to this condition, not necessarily on circles.

**Theorem.** At least two distinct lengths have unordered
multiplicity at most n. In addition to the diameter, one may
take the second, third, fourth (when present) or minimum length.
In fact if the second length equals the second chord rank on
the surviving polygon and both second and third lengths occur
more than n times, then the fourth occurs at most n−1 times.

This is a special geometric class of path forests. It is not
a statement about all such forests. Each nontrivial component
here is a path on at least four vertices. The obstruction in
[2100](../top-three-path-forest-obstructions-2100/theorem.md)
applies even with this spacing: its M=H−4h≥h and the choice
of h+1 inner sites yields both second and third ranks rich.
We call multiplicity greater than n rich and any other
positive multiplicity rare.

## 1. Common facts

Use circumradius one. Write

    a=π/H,   c=cos a,   K=cos 2a,   C=cos 3a,
    D=2cos(a/2),    L=2cos(3a/2),    J=2cos(5a/2),
    f_b(x)=1+x²+2bx.

In particular a<.15, c>.988, K>.95, C>.898 and L>1.949,
by cos t≥1−t²/2. D,L,J are the top three chord lengths, and
each retains pairs since H>2h. Use ordinary indices modulo H in
angular steps 2a, and traversal indices in steps (H−1)/2 of the
ordinary indices. The conversion from ordinary to traversal
indices is multiplication by −2, modulo H. Thus chords D,L,J
respectively have absolute traversal strides 1,3,5. The
A=H−h surviving outer sites carry precisely H−2h diameters
and H−2h chords at L. In particular D is rare. Ordinary
neighboring directions cannot both be holes (stride two).
The remaining angular gaps have width 2a or 4a. A surviving
direction cannot border two long gaps (stride four between holes).

Denote the actual second and third distinct lengths by M≥L and
d<M, the minimum by m, and the multiplicity by μ. Every extra
lies in the intersection K_M of the disks of radius M centered
at the outer sites. Its outer supports are those at distance
M. They are exactly the angularly nearest directions to its
opposite ray if its maximum outer distance equals M; the
origin is unsupported. A double, with two outer supports,
therefore has opposite ray at a gap midpoint. For opposite
ray offset u from a support, the radial coordinate is

    R_M(u)=√(M²−sin²u)−cos u.

This is increasing on [0,2a]. Put r=R_M(a), W=R_M(2a),
g=M−1. All extras have radius at most W, and

    0<g<r<1,    r<W,   f_c(r)=f_K(W)=M².

The inequalities follow from M<D. The only possible doubles
are regular middle sites of radius r aligned with an original
polygon direction (short gaps, H odd), and exceptional sites
of radius W antipodal to a hole (long gaps). Each gap supports
at most one double.

Every maximizing pair in K_M has **two doubles** as endpoints.
Indeed K_M contains the origin in its interior and contains no
outer site, since every outer site has a surviving diameter mate.
If one endpoint X were tight at just one outer center P, the
distance to the other endpoint Z would have a local maximum
on an open radius-M arc about P. As P≠Z, X must be the
antipodal farthest point of this circle from Z, so P belongs
to the segment XZ. This contradicts convexity of K_M. Neither
endpoint can be in its interior. This argument concerns the full
body, not just selected sites.

## 2. When M>L: a cut and many occupied seams

Assume μ(M)>n and M>L. Write i for the number of extras
without any M-partner, and b for the other extras. An M-pair
between two extras is called a cut. Remove the i sites for
this paragraph only. The two top distances and all their pairs
are retained. We have b≥2 since a single M-participating
extra could give at most two contacts, and outer pairs have
length D or ≤L.

Apply [1867 (1)–(2)](../second-distance-occupancy-defect-1867/theorem.md)
after division by M on this reduced set. Its active polygon has
A vertices, h simultaneous jumps (the number of vertices minus
the number of diameter edges), and no active marks. In that
note's notation let q≤h count jumps occupied across by cuts.
Let N₂=j+p count its double nonvertices plus doubles that are
hull vertices in clean gaps. Substituting ρ=A−b₀−u−2q into (2),
where b₀ denotes that note's single-step count, gives

    n+1≤μ(M)≤n−i+N₂+3q−A,      N₂+2q≤A.
    Thus q≥i+1 and N₂≥A−3q+i+1.                              (1)

A seam is the pair of diameter mates of an internal vertex
of a path, the pivot. They are consecutive outer sites: their
directions are at ±a from the antipode of the pivot. The
A−2h seams are distinct, leaving 2h nonseam gaps. For each
occupied jump its two cut gaps are among these nonseam gaps:
these are simultaneous advances rather than single changes at
a common pivot. Neither can support a double counted in N₂.
Indeed fix one cut in these gaps. For a counted double not an
endpoint of that cut, both supports lie on the same side of
the cut line, by the strict half-lens argument in 1867. The
two ends of either cut gap are on opposite sides, by their
strict convex hull order with the cut endpoints. Counted hull
doubles were required to lie in clean gaps, so cannot be the
cut endpoints either. The cut gaps of distinct occupied jumps
are disjoint as open gaps. Hence at least

    ε ≥ N₂−2(h−q) ≥ H−3h−q+i+1 ≥ h+i+1                     (2)

distinct seam doubles are selected. These are actual sites on
the original set as well. Each is the point rP in centered
coordinates, P its unit-radius pivot. We have m≤1−r,
i≤h−1, and at least one cut.

## 3. The minimum for M>L and d≤M−3m/4

Here and below counts again refer to the full set. Write B
for the b extras with an M-partner and I for the i others,
including those without any d-neighbor. The active incidence
argument in [2106 §§1–2](../minimum-distance-rarity-supported-forests-2106/theorem.md)
applies after scaling by M: D/M<5/4, a forest with no sibling
leaves, and a selected seam. In detail, the seam gives the
required upper bound on the normalized minimum. There are no
outer minimum edges, each active site has at most one minimum
neighbor, and the minimum graph on B has maximum degree two.
The last test uses a radius-M witness for every B site against
all extras; its support is allowed to be inactive.

Useful absolute bounds in the present units are

    m ≤ 1−r < 2−L ≤ 9a²/4 < .051,      hm<.212,
    r>.949,    W<1.05.

Use h≤H/5, 9π²/(20H)<.212, and f_K(1.05)>4.

Every selected seam double X=rP is isolated in the minimum
graph on B. For a putative neighbor Z∈B, XZ=m, let U,V be
the two supports of X. Sharing both would give the same double.
If Z shares U, the squared distances to V differ by at most
2m·UV=4m sin a, by subtracting the squared distances to U.
But M²−d²≥(3m/4)(M+d)>4m sin a. Thus neither support is
shared. The two inequalities ZU,ZV≤d imply that the unit step
e=(Z−X)/m has dot product at least 3/4 with each of
(U−X)/M and (V−X)/M: use

    (M²+m²−d²)/(2Mm) ≥ 3/4.

Averaging the vectors gives a positive multiple of −P of
norm at most one, so e·(−P)≥3/4. For any M-partner T of Z
put N=(Z−T)/M. As XT≤M we have N·e>0, whereas

    N·X ≥ N·Z−m
        ≥ (.898²+1.949²−1.05²)/4−.051 > .8.

Here |Z|≥r−m>.898 and |T|≤1.05. Thus N·P>.8 and N·e<0
since acos(.8)+acos(.75)<π/2, a contradiction.

We bound all minimum edges on I or between I and B by 3i.
Work component by component in the minimum graph on I.
For each incident B site choose its unit normal N as above,
using any M-partner. Two such B sites are at distance at
most (i+1)m≤hm, following a shortest walk through that
component. Their normals differ by at most (D+hm)/M<1.2.
Thus their directions lie in an arc of width <2asin(.6)<120°
and may be centered about a common direction v: lift around
one normal, noting that the extreme difference is below 240°
and cannot use the longer separation. Each mixed minimum
edge directed from I to B has dot product at least 3/4 with
the corresponding normal after division by m, since the I
site sees the partner at distance at most d. Consequently its
projection on v is positive, as asin(.6)+acos(.75)<90°.
Choose v generically nearby, or arbitrarily generically
if there is no incident B. Orient edges internal to this
component in increasing v projection. At each I site all
outgoing rays lie in an open semicircle and are separated by
at least 60°, so number at most three. This proves the bound.

Counting all minimum pairs now gives

    μ(m)≤A+(b−ε)+3i = n+2i−ε < n

by (1)–(2), including d=M−3m/4.

## 4. When M>L and d>M−3m/4

Put t=1−c. In this paragraph we first use the cut to prove
d>max(L,rD). We have W≤1+1.54t: when W>1 use
(W−1)(W+1+2K)≤2(c−K)=2t(2c+1).
Two distinct exceptional doubles are separated by at most
WJ since the holes differ by at least five traversal steps:
no chords at D,L can join them. Moreover WJ<L, since

    J/L = (4c²−2c−1)/(2c−1)=1−4ct/(2c−1)<1−4t.

A cut forces the diameter of K_M to be at least M. By §1
its endpoints cannot both be exceptional, hence W+r≥M.
It follows that

    1−r ≤ (W−r)+(1+r−M)
        = 2r(c−K)/(W+r+2K)+2rt/(1+r+M)
        < (1.59+.52)t < 2.12t .

Indeed W>r>.949 and K>.95, M>1.949. Therefore
2−M<2.64t while
2−L=2(4c²+4c+1)t/(2+L)>4.4t.
As d>M−.75m≥M−.75(1−r), this gives d>L. Furthermore

    M²−r²D² = (1−r)(1−r+rD²),
    D²−M² = (1−r)(1+r+2c).

The first identity gives M−rD>.90(1−r) using D>1.949,
r>.949 and M+rD<4. The second gives M²−d²<D²−M²
because M²−d²<1.5M(1−r). Thus d>rD and the normalized
deficit is low.

Use [2171 §§1–4](../path-forest-two-rank-sum-2171/theorem.md)
on the **original** set, dividing by M. All its hypotheses
hold: h≥4, positive-length paths, rich second rank, and we
are in its low-deficit proof. Write V for the number of
windows, one per successive pair of internal vertices
(V=H−4h). We improve the sum in that proof by exactly the
available one-unit saving per window, as follows.

* Each window P,U,Q,T has diagonal PT at L, strictly below d,
  since the two ends are three traversal steps apart. Thus
  both counts u,χ there are zero. There is no diagonal to pay.
* Both **geometric** seam positions in the window are the
  radius-r copies of the neighboring pivots U,Q. In the
  facing halves of 2171 §3 the tie distance decreases in
  either parameter away from those seam positions. Its
  maximum rD is below d, even for unselected seams. This
  includes equality at the half-list bisectors and the
  terminal halves in the specified window. Therefore no
  inner tie is charged.
* The two inward slots are still paid in full, including any
  passing use, and no center spends more than two, instead of
  the base three. The outside allowances of 2171 §2 and the
  full single-site allowance are unchanged. There is no need
  for any before-radial or directed payment. A single at a
  shared bisector stays with its original owner.

Thus from the sum calculation in 2171 §4, replacing 3V by
2V and leaving every other term unchanged gives

    μ(M)+μ(d) ≤ 2n−ℓ ≤ 2n

where ℓ is the nonnegative cut-component loss there. Hence
d is rare. No comparison with ranks on the reduced set in
§2 is used.

## 5. Independent comparison geometry when M=L

From now on assume M=L, hence W<1 by f_K(1)>L².
Use the following lengths (the symbol B now denotes a length):

    B²=f_C(r),     E=rD,     G²=f_K(g).

We need

    2W<L,   G>max(B,W+r),   L>B>E>J,   W+r>B,                 (3)
    E²>f_{cos 5a}(r),        E²>f_{cos 4a}(W)>J².

For v=cos(3a/2), c²>v since
2(c⁴−v²)=(c−1)(2c³−2c²−2c+1)>0. Hence
f_K(v)−L²=(1−v)²+4v(c²−v)>0, giving 2W<L.
Thus there are no cuts in this branch.

From
1−r=8c(1−c²)/(1+r+2c)>4c(1−c)
obtain 1+r<2c and then
1−r=4c(1−K)/(1+r+2c)>1−K. Now
G²−(W+r)²=(1−r)(1+r−2g)−2(g+W)(r−K)>0,
and L²−G²=2g(1−K)<2r(c−C)=L²−B².
Direct expansion yields B²−E²=(1−r)²(1+r)>0.
In fact W+r>B already follows from W>r and
4r²−E²=2r²(1−c)>(1−r)²(1+r), since
1−r<5(1−c), r>.949 and 1−c<.012.
For R=J/D=4c²−2c−1>0,
f_c(R)−L²=8c(c−1)(2c²−1)<0, verifying J<E.
Also J²−f_{cos 5a}(r)=(1−r)(1+r+2cos 5a)>0.
Finally

    L²−f_{cos 4a}(W)=4W sin(3a) sin a < 4 sin(4a) sin a=L²−J²,

and this same left-hand side is greater than L²−E²,
because division by 2r(c−C) reduces that comparison to

    (W/r)(2c−1/(2c)) > 1+(1−r²)/(r(1+r+2c)),

immediate from W>r>.949 and c>.988. This proves (3).
The diameter of K_L is ≤W+r by §1: two exceptional
doubles have separation ≤WJ<J<E<W+r by hole spacing.

A core site, meaning an extra with no L-partner, sees all
outer sites at distances ≤d. If present, it forces d≥1
by the nearest-opposite test, even if the site is the origin.
Its radius is at most Q_d=√(d²+K²−1)−K. The derivative of
Q_x exceeds one on [1,L], so W+Q_d<d by Q_L=W and 2W<L.
In particular no core site meets any extra at d.

For a single (one support P) write β for the offset of its
opposite ray from P toward a neighboring outer site at angular
distance 2b, with 0≤β<b and b=a or 2a. For zero offset
choose either side. The squared distance to that neighbor is

    L²−4R_L(β) sin b sin(b−β).

This is strictly increasing since R_L has logarithmic derivative
sin β/√(L²−sin²β)≤tan β<cot(b−β). In a short direction the
distance starts at G. In a long direction it passes through B
at β=a. In that case the other side of P must have a short
gap: the squared distance to its neighbor is

    L²−4R_L(β) sin a sin(a+β),

strictly decreasing from G through B at β=a, since 3a<π/2.
Only these neighboring outer sites can be closest in angle to
the opposite ray after excluding P. Both are reached within
angles <π on their respective sides since 6a<π.

## 6. The third rank when M=L

Write j,s,i for the numbers of double, single and core sites.
In this branch let y≤h count exceptional doubles, a subset of
the j. Then n=H−h+j+s+i and μ(L)=H−2h+2j+s. Richness gives

    i ≤ j−h−1,      j≤H−h.                                   (4)

Each regular double has outer distances below L bounded by B;
each exceptional double has them bounded by √f_{cos 4a}(W)<E.
Its outer partners at offsets ±4a from its hole survive because
they are four traversal steps from a hole. We treat all possible
d, without assuming that B is realized.

**d<B.** No singles are possible by the angular comparisons.
For every regular double, the two directions three traversal
steps from its polygon index would give outer distance B.
Both must be holes. They must be successive holes in traversal
order, since the six steps cannot accommodate two gaps of
length at least five. Let k₆ be the number of gaps of length
six. Thus

    j≤h+k₆,    i≤k₆−1,    H≥5h+k₆.

Some exceptional double is present because k₆≤h and j≥h+1.
Its surviving ±4a contacts give d≥√f_{cos 4a}(W)>J>1.
Hence no outer-outer pairs are at d. Circle intersection
gives at most two outer contacts per extra at d (none at
the origin); all extra-extra d-pairs are among the j doubles,
at most j by the planar diameter bound (or zero if their
diameter is smaller). For that bound see
[1899](../exposed-targets-pinned-distance-degree-1899/theorem.md),
third-rank application, using only the diameter-count paragraph.
Then n−μ(d)≥H−h−2j−i≥2(h−k₆)+1>0.

**d≥G.** All extra-extra distances are strictly smaller,
as are all outer distances below L except possibly at single
and core sites. A single contributes at most one d-pair plus
a possible second if the two neighbors of its support are
equally near in angle. With two short gaps this means β=0,
at most one site per support. With one long gap it means
β=a toward the hole, giving B<G. Hence
μ(d)≤s+(H−h)+2i≤n by (4).

**B<d<G.** A single must tilt into a long gap, and the two
monotone tests allow at most one d-pair per support and
neighbor, including both possibilities β<a and β>a.
There are at most 4h such pairs.

We claim each extra-extra d-pair joins an exceptional site
(single or exceptional double) to the regular middle site
whose direction is that particular hole. To see this, at
each support bordering the hole consider the closed radius-L
arc from its ordinary double on the short side to its
exceptional double Y on the long side. Include these endpoints
virtually, selected or not. The arcs are short because W<1
puts the entire body in a strict half-plane through the
support. Every eligible single lies on one of these arcs.
An ordinary endpoint has polygon index three traversal
steps from the hole, hence cannot be at another hole.
For every radius-r polygon site except the one directed at
Y's hole, squared distance to Y is bounded above by

    W²+r²+2WrK = B²−2(1−r)(KW−C) < B²,

using 2(KW−C)=1−W²>0. Ordinary pairs are ≤E and exceptional
doubles from different holes are separated by at most WJ<E.
Thus **all** arc endpoints are mutually within B. A closed
B-disk containing both ends of a short radius-L arc contains
the arc, since its intersection with the L-circle is a short
arc or a point (B<L). Applying this first from each endpoint
and then from each arc point proves the same B bound between
all arc points. Applying it from another regular middle site
gives the claim, since core sites have no extra d-contact.
In particular each single or exceptional double can contribute
at most one such pair, even with multiple holes.

We have μ(d)≤4h+2i+s+y, so
n−μ(d)≥H−5h+j−i−y≥H−5h+1>0.

## 7. If both ranks are rich

In the M=L branch we are left with d=B. The two monotone
comparisons force every single to have β=a toward a hole.
It therefore lies at radius r in an ordinary polygon direction,
just as the regular doubles do. Write k for the total number
of these ordinary radius-r sites, so k+y=j+s. No pairs of
extras are at B: the core estimate excludes all core contacts,
the two radii separately give at most E and WJ respectively,
and the mixed comparison in §6 gives a strict bound below B
unless the radius-r site faces the very same hole. In that
case the distance W+r lies strictly between B and L by (3),
so the two sites cannot coexist.

Consequently 2(k+i)≥μ(B)≥n+1=H−h+k+y+i+1. Together with
i≤k+y−h−1 from (4) this implies 2k≥H+2. The odd cycle of
farthest pairs on the full radius-r polygon cannot have so
many independent sites. Thus E occurs, and the fourth rank
F satisfies E≤F<B.

Core sites obey the stronger estimate W+Q_B<E: indeed
Q=Q_B<r, and

    2r−W−Q = 2r[(K−C)/(r+Q+2K) − (c−K)/(W+r+2K)]
            > 4rK(1−c)/(W+r+2K) > 2r(1−cos(a/2)),

using c+C=2Kc and 4K(1+cos(a/2))>2+2K>W+r+2K.
Thus at F the only possible pairs are outer-core (at most
2i), ordinary-ordinary (at most k even at F=E), and
exceptional-ordinary (at most 2y). The omitted outer-outer,
outer-ordinary and outer-exceptional types are excluded by
(3), and exceptional-exceptional by WJ<E. Therefore

    μ(F) ≤ k+2i+2y = n−(H−h−i−y) ≤ n−1,

since (4) gives i≤H−2h−1 and y≤h. This completes both
second-rank branches. □

The checker is supplementary; it tests exact scalar guards
and deletion/slot counts on finite examples, not the existence
of any prescribed configuration. Only the proofs above and
the linked public inputs are used.
