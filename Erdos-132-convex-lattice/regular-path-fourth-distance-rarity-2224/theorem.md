# A fourth-rank test and rare distances on regular diameter paths

Let H≥7 be odd. Suppose the set of diameter endpoints of n distinct
planar sites is, up to similarity, a regular H-gon with one vertex
removed. Other sites are unrestricted except that they are **not**
diameter endpoints. They need not be on rings or inside the convex
hull of the endpoints. Write μ for unordered multiplicity; a realized
length is rare if μ≤n, rich otherwise.

**Theorem.** There are at least two distinct rare distances. In
addition to the diameter one can use the following choices:

* If the actual second distance exceeds the second chord rank
  of the endpoint set, either the second or the minimum is rare.
* If those second distances agree, one of the second, third and
  (when present) fourth ranks is rare. If both second and third
  are rich, the fourth exists and has multiplicity at most n−1.

For every H in this range the fourth rank really can be needed
in the second alternative. The diameter graph is a single path
with H−2 edges and arbitrary isolated sites. No restriction on the
number of distances or on a ratio of successive gaps is imposed.
This does not cover nonregular diameter paths.

We use the regular construction of Vesztergombi as described and
extended in [2089](../top-three-rank-obstruction-2089/theorem.md)
as a comparison, not as a hypothesis on the other sites.

## 1. Outer geometry and the higher second-rank branch

Set the circumradius to one and delete direction zero. Write

    a = π/H,   c = cos a,   K = cos 2a,   C = cos 3a,
    D = 2 cos(a/2),   L = 2 cos(3a/2),   J = 2 cos(5a/2).

The top three outer chord lengths D,L,J are realized: at every
nonzero circular offset up to (H−1)/2, exactly H−2 pairs survive.
The largest offset generates a cycle in the full polygon and hence
a path here. D is rare. Call the H−1 endpoints outer, the remaining
sites extras, and the actual second length M≥L. We have c>.9
by [2089](../top-three-rank-obstruction-2089/theorem.md) (or
the cosine triple-angle calculation below), so D/L=1/(2c−1)<5/4.

Every extra belongs to the common closed disks of radius M
centered at the outer sites. Call an outer site at distance M a
support. At a supported site its **opposite direction** (the
direction from the site to the origin) is closest in angle to
precisely its supports among the outer directions. The origin is
not supported, as M≥L>1. Thus a double has opposite direction
at a gap midpoint and there is at most one per gap: with offset u
from that midpoint to either endpoint its radius is

    R_M(u) = sqrt(M²−sin²u) − cos u .

This is strictly increasing for 0≤u≤2a. All gaps have width 2a
except the gap of width 4a across the deleted direction.

Suppose M>L. With at most two extras μ(M)≤5≤n by the support
bound plus the possible extra-extra pair. Assume at least three
extras and μ(M)>n. Apply
[1867 (1)–(2)](../second-distance-occupancy-defect-1867/theorem.md)
at the actual second rank. In that note's notation the number of
active vertices is A=H−1 and there are A−1 diameters. So there
is only one simultaneous jump: if s counts those jumps and R
counts single advances, then 2s+R=A and s+R=A−1. Hence q≤1.
There is no active mark, so ρ=A−b−u−2q. Consequently

    μ(M) ≤ n+j+p+3q−t−A ≤ n+q−t−u ≤ n+1.

Equality forces j+p=A−2: in particular at least H−3 extras
are doubles. Also **every** extra has an M-partner, since
otherwise removing that site would preserve both top ranks,
all their edges and the active set, but the same upper bound
on the remaining set would contradict μ(M)=n+1.

At most two gaps lack a common diameter mate of their endpoints:
the long gap and the short gap whose common mate was deleted.
Indeed the diameter-neighbors of an outer direction in the full
polygon lie at offsets ±a from its antipode. Thus some actual
double is supported by two diameter mates of a common pivot.
After dividing distances by M this supplies a selected seam in
[2106 Theorem 1](../minimum-distance-rarity-supported-forests-2106/theorem.md).
Its hypotheses hold: D/M<5/4, a forest without sibling leaves,
and every extra supported at the actual second length. Therefore
the minimum is rare. This branch does not assert a fourth-rank bound.

## 2. Comparison lengths when M=L

For the rest of the proof take M=L. Define

    f_b(x)=1+x²+2bx,       g=L−1,   r=R_L(a),    W=R_L(2a),
    B²=f_C(r),            E=rD,     G²=f_K(g).

Then 0<g<r<W<1 because f_K(1)>L²=2+2C and f_c(r)=f_K(W)=L².
All extras have radius ≤W by the nearest-opposite-direction
test, including extras without an outer support.

Here are the needed strict comparisons:

    2W<L,     G>max(B,W+r),     L>B>E>J,
    E²>f_{cos 5a}(r),           E²>f_{cos 4a}(W).              (1)

First c²>v=cos(3a/2), since
2(c⁴−v²)=(c−1)(2c³−2c²−2c+1)>0. Thus
f_K(v)−L²=(1−v)²+4v(c²−v)>0, proving 2W<L.
In particular no M-pair is formed by two extras.

The identities

    1−r = 8c(1−c²)/(1+r+2c) > 4c(1−c),
    1−r = 4c(1−K)/(1+r+2c)

give 1+r<2c and then r<K. So
G²−(W+r)²=(1−r)(1+r−2g)−2(g+W)(r−K)>0.
Also L²−G²=2g(1−K)<2r(c−C)=L²−B² since c−C=2c(1−K).
By direct substitution B²−E²=(1−r)²(1+r)>0.
For R=cos(5a/2)/cos(a/2)=4c²−2c−1>0 one has
f_c(R)−L²=8c(c−1)(2c²−1)<0, giving E>J. Further,
J²−f_{cos 5a}(r)=(1−r)(1+r+2cos 5a)>0: here r>.54
by f_c(.54)≤1.54²<2.4<L² and 5a≤5π/7<3π/4.

For the last comparison in (1), divide both L²−f_{cos 4a}(W)
and L²−E² by 2r(c−C). The desired inequality becomes

    (W/r)(2c−1/(2c)) > 1+(1−r²)/(r(1+r+2c)),                (2)

using (K−cos 4a)/(c−C)=sin(3a)/sin(2a).
For H≥9 one has c>.93 and r>.68 by f_c(.68)≤1.68²<2+2C.
Then the left side exceeds 1.32 and the right side is <1.23.
For H=7, .9<c<.91 gives r>.59 since
f_c(.59)≤1+.59²+2(.91)(.59)<2.432<L². Also
W/r=1+2(c−K)/(W+r+2K)>1+.09(2.8)/2. The left side of (2)
exceeds 1.39 and the right side is <1.33. The cosine bounds
follow, for instance, from the increasing 8x³−4x²−4x+1
on [√3/2,1] vanishing at cos(π/7) and changing sign between
.90 and .91, and cos(π/9)≥1−(π/9)²/2>.93.

Two useful disk bounds follow.

* The full common L-disk intersection has diameter ≤W+r. It is
  compact and has diameter ≤2W<L. At either endpoint of a
  diameter a single tight constraint would give a local maximum
  along an open radius-L arc; that would require separation ≥L
  from the other endpoint. Hence both endpoints are doubles.
  All but the one possible long-gap double have radius r.
* Let d be the actual third length. An extra without an L-partner
  (a core site) has outer distances ≤d. If such a site exists,
  d≥1 by the nearest-opposite test (also true at the origin).
  Its radius is at most Q_d=√(d²+K²−1)−K. As the derivative
  of Q_x in x is >1 on [1,L], W+Q_d<d follows from 2W<L.
  Thus a core site has no d-contact with any extra.

## 3. The third-rank test

Let j be the number of double extras, s the number with one support
(singles), i the number of core sites. Then n=H−1+j+s+i and
μ(L)=H−2+2j+s. Henceforth suppose L rich; thus i≤j−2≤H−3.
There is at least one short-gap double, of radius r in an ordinary
polygon direction. Its two outer partners at angular distance 3a
from the opposite direction lose at most one to deletion, so B
is realized and d≥B. Each short-gap double has no outer distances
strictly between B and L. For the long-gap double Y, if present,
the next outer length below L is √f_{cos 4a}(W)<E.

A single with support P has opposite direction offset β toward
one of the two neighbors of P, with 0≤β<b where 2b is the
gap in that direction. At β=0 either direction can be chosen.
Its radius is R_L(β). The squared distance to that neighbor is

    L²−4R_L(β) sin b sin(b−β).                               (3)

This increases strictly: the logarithmic derivative of R_L is
sin β/√(L²−sin²β) ≤tan β<cot(b−β), as b≤2a<π/2.
For b=a the distance thus starts at G. For b=2a the distance
at β=a is B, with radius r. In this latter case the opposite
neighbor is at offset 2a+β and its squared distance is
L²−4R_L(β) sin a sin(a+β), decreasing strictly from G to B
on [0,a] and below B thereafter up to 2a, since 3a<π/2.
Every nearest non-support is one of those two neighbors:
these are the first sites in either direction after excluding
the support. Each is less than π away along its side since
the sum of the two neighboring gaps is at most 6a<π.

If d≥G, no two extras are at d by (1) and the diameter bound.
Only singles and cores can contact outer sites at d. Each core
has at most two such contacts by circle intersection (if at the
origin it could see every outer vertex at one common length,
but d≥B>1). For singles there is at most one contact plus at
most one bonus per support. Indeed to tie at the largest nonunit
outer length both neighbors must be equidistant in angle. With
two short gaps this forces β=0, at most one site per support.
With one long gap it forces β=a toward that gap, giving B<G.
Thus μ(d)≤s+(H−1)+2i≤n.

If B<d<G, no single can aim in a short-gap direction by (3).
Only two supports are possible, those bordering the long gap,
and all singles are on their exceptional arcs. A d-contact of
a single with an outer site must be with a nearest non-support
in angle, hence one of the two neighbors. Each of the two
monotone comparisons above allows at most one such single per
support and neighbor. Thus at most four outer-single pairs
contribute (both β<a and β>a must be allowed).

In this case every extra-extra d-pair meets the radius-r site
of direction zero, if it is selected. Indeed each exceptional
arc, continued to its two limiting doubles, runs from Y to
a short-gap double with opposite direction ±3a. It is a
short radius-L arc: seen from its support the directions to
the points stay in an open semicircle since W<1. For every
ordinary radius-r polygon site except direction zero the
squared distance to Y is at most

    W²+r²+2WrK = B²−2(1−r)(KW−C) < B²,

since 2(KW−C)=1−W²>0. Two radius-r polygon sites are at
distance at most E<B. A closed radius-B disk containing the
endpoints of a short radius-L arc contains the entire arc:
seen from the arc center its intersection with the radius-L
circle is a short arc or a single point, since B<L.
Thus every point of either exceptional arc is within B of all
ordinary radius-r sites except possibly direction zero. The
two arcs are also within B of each other and of themselves:
apply the same argument with each endpoint as disk center,
then with each arc point as center. Core sites cannot participate
by §2. This proves the claim, so μ(d)≤4+2i+s+1<n by i≤j−2.

We conclude that **if the second and third ranks are both
rich, then d=B**. In that case no short-gap single is possible,
and the two monotone tests on each extraordinary arc force
β=a exactly. These possible singles have radius r and opposite
directions ±a, so are also on the ordinary H-gon of radius r
with directions aligned with the full outer polygon (H odd).

## 4. An actual rare fourth length

Suppose both ranks are rich. We now have k ordinary radius-r
sites including any singles, y∈{0,1} long-gap doubles, and i
core sites. Thus j+s=k+y, j≤H−1 and

    n=H−1+k+y+i,       i≤j−2≤k+y−2,       i≤H−3.

At B the outer-ordinary and outer-core contributions are at
most 2k and 2i by circle intersection. The only other possible
contribution is Y to ordinary, at most 2y: use (1), the bound
E<B within the radius-r polygon, and §2's core test. Hence
2(k+i+y)≥μ(B)≥n+1, giving k+i+y≥H. Therefore
2k≥H+2−2y≥H. More than half the radius-r vertices survive,
so some farthest pair on that odd cycle survives. Its distance
is E, hence the fourth rank F exists with E≤F<B.

There is a sharper core bound here: Q=Q_B<r since K>C, and

    2r−W−Q = 2r[(K−C)/(r+Q+2K) − (c−K)/(W+r+2K)]
            > 4r K(1−c)/(W+r+2K) > 2r(1−cos(a/2)),

using c+C=2Kc and 4K(1+cos(a/2))>2+2K>W+r+2K
(K>.5, cos(a/2)>.9). Thus W+Q<E, excluding *all* pairs
between cores and extras at F. The outer-outer contribution
is zero by J<E. The outer-ordinary and outer-Y contributions
are zero by the last two comparisons in (1). Among ordinary
sites there are at most k pairs, even at equality F=E.
The circle tests count at most 2i outer-core pairs and at most
2y pairs between Y and ordinary sites. Consequently

    μ(F) ≤ k+2i+2y = n−(H−1−i−y) ≤ n−1.

This is a later-rank witness, not a claim that E itself must
be the fourth length.

## 5. Why three ranks cannot suffice

For any odd H≥7 use the construction in
[2089](../top-three-rank-obstruction-2089/theorem.md), retaining
all H ordinary middle sites of radius r. Delete the outer site
in direction zero, and include s inner sites of the same polygon
directions and radius q>0 with f_c(q)=B². Choose their directions
to avoid the two directions at offsets ±(π−a) from zero.
There are H−2 eligible choices and we take 2≤s≤H−4.

By the strict rank comparisons in 2089 these sites introduce
no new outer diameter or intervening length. The inner sites
have both their outer B partners retained. Thus

    n=2H−1+s,    μ(D)=H−2,    μ(L)=3H−4,    μ(B)=2H−2+2s.

Both lower ranks are rich throughout the indicated range.
In fact F=E and μ(F)=H: the next outer-inner squared distance
is f_C(q)<E². For this last comparison use
B²−f_C(q)=2q(c−C), whereas B²−E²=(1−r)²(1+r).
Their desired ordering follows from the estimates below.

Indeed r>.59 and C>.216 give B²>1.60, so q≥B−1>.26.
But 2(c−C)=(1−r)(1+r+2c) and
(1−r²)/(1+r+2c)<.20. This proves f_C(q)<E². Since q<r,
all pairs involving only middle and inner sites, at least one
inner, are strictly below E by maximal offset. The remaining
comparisons are (1). Thus at the fourth length only the H
farthest middle pairs contribute.

These examples include H=7, n=13+s, with multiplicities
5,17,12+2s,7 at the top four ranks for s=2,3; in general
μ(L)+μ(B)=2n+H−4. No claim of optimizing the fourth
multiplicity is needed. □

The accompanying verifier checks rational guards, polynomial
identities and the offset counts. It is supplementary; the
geometry and arbitrary-H proof do not rely on finite sampling.
