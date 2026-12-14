# A nine-slot obstruction for a diameter pair with a common unit contact

Here and below all sites are distinct Euclidean plane points. We
use a *palette* in the sense of an ordered list of permitted
lengths; the interior slots need not be occupied.

**Local theorem.** Suppose all positive distances belong to
\[
  0<\ell_0<\cdots<\ell_7=1<\ell_8=D_0,
  \qquad \ell_{i+1}\le 2\ell_i\quad(0\le i<7).
\]
If there are four sites \(U,L,R,Y\) with
\[
              UL=UR=D_0,\qquad YL=YR=1,\qquad LR\le 1,
\]
then the set has at most **eighteen** sites.

There is no assumption about the gap to the third largest distance,
a minimum-distance regime, the number of diameter components, or
unit pairs between diameter isolates. In particular the proof needs
no fifth or sixth anchor. It uses no prior assumption that
\(Y\) has no incident diameter. It does not assert sharpness of eighteen.

For context, at most nine distances with successive ratios at most
two through the second largest give such a palette by prepending
halvings of the shortest, when the top two lengths are \(D_0,1\).
The ratio hypothesis holds if all but the diameter are rich
(more occurrences than the population), by [1319]. In a diameter
forest the two mates of a pivot automatically satisfy \(LR\le1\),
because an extra diameter would give a triangle. Neither this
specialization nor any forest result enters the local proof.

## 1. Coordinates and strict contraction

Set \(x_0=LR\), \(H_0=\sqrt{D_0^2-x_0^2/4}\) and
\(f_0=\sqrt{1-x_0^2/4}\). Choose coordinates
\(U=(0,0)\), \(L,R=(H_0,\pm x_0/2)\).
The unit-circle intersections have abscissas \(H_0\pm f_0\).
The larger exceeds \(D_0\), since
\(D_0-H_0=x_0^2/[4(D_0+H_0)]<1/4<f_0\).
The smaller \(q=H_0-f_0\) is positive and less than \(D_0\);
as an actual distance it is at most one. Thus \(Y=(q,0)\).

Divide all lengths by \(q\). Write \(\lambda_i=\ell_i/q\),
\(M=\lambda_7=1/q,\ D=\lambda_8,\ X=x_0/q\) and
\[
 f=\sqrt{M^2-X^2/4},\qquad H=f+1,\qquad P=D^2-M^2=2f+1 .
\]
Now \(Y=(1,0)\), \(L,R=(H,\pm X/2)\).
We have \(0<X\le M\), \(6M/7<f<M\), and
\[
  6/7<D-M<1,\qquad 1\le M\le128.
\]
For the first two bounds on \(D-M\), compare \(D^2\) with
\((M+f/M)^2\) and \((M+1)^2\). For the last one use the palette
slot \(UY=1\) and the seven ratio bounds. Thus even the top two
slots satisfy the factor-two bound.

For any site \(T\ne U,Y\) write \(T=(a,\pm z)\), \(z\ge0\),
\(r=UT,\ s=YT\) in this scale. The smaller and larger **squared**
distances to \(L,R\) are
\[
 A=C-Xz,\qquad B=C+Xz,\qquad C=D^2+r^2-2Ha.
\]
These identities apply also if \(T=L\) or \(R\). We have
\[
                        0<r-s\le1.                         \tag{1}
\]
Indeed if \(B\le M^2\) then \(2f(a-1)\ge s^2+Xz>0\), so
\(r^2-s^2=2a-1>0\). Otherwise \(B=D^2\), and \(A<D^2\):
both equal to \(D^2\) would give \(T=U\) or \(T=(2H,0)\),
where \(2H>D\) since \(X\le M<D\).
Thus \(2Xz\ge P,\ 2Ha=r^2+Xz\), and
\[
  r\ge z\ge P/(2X)>\sqrt3/2,\qquad
  r^2-s^2=2a-1\ge (r^2-1/2)/H>0 .
\]
The other bound in (1) is triangular. In particular \(Y\)
has no diameter mate: \(YT<UT\le D\) for every other site
except \(U\), and \(YU=1<D\) as well. This is the contraction
mechanism of [2399, §1][2399], rederived here including \(X=M\);
no exterior diameter or component assumption was used.

Every additional diameter mate \(T\) of \(U\) lies strictly
between \(L,R\) on their short circular arc about \(U\):
\(s\le M\) gives \(a\ge H\), and equality gives just \(L,R\).
Consequently \(s<M,\ z<X/2\) and both support distances are
strictly less than \(X\) by chord monotonicity. These conditions
will be used only after omitting the four anchors.

The boundary \(q=1\) is included in the replay. It can also
be checked directly: \(M=1\), so a nonmate other than \(Y\)
would have \(r\le1\), impossible in the ordinary case and
violating \(2Xr\ge P>2\) in the diameter-contact case.
All mates are on the short arc and \(L\) sees all other mates
at distinct lengths \(\le1\), at most eight. There are then
at most eleven sites.

## 2. Palette words and the signed placement graph

We prove impossibility at population at least nineteen. Define
\[
 e_i=\min\{j:0\le j\le i,\ \lambda_i-\lambda_j\le1\}.
\]
The word is nondecreasing with \(e_0=0\) and \(e_i\le\min(i,7)\)
since \(D-M<1\). By (1) each of at least seventeen sites other
than \(U,Y\) has a rank pair \(r=\lambda_i,\ s=\lambda_j\)
with \(e_i\le j<i\). This fixes \(a,z\), leaving at most two
choices by reflection. Hence \(\sum_i(i-e_i)\ge9\).
These constraints give 2,819 words out of 3,432 before that
last filter. We allow all \(8^2\) choices of the two indices
of \(1,X\), including coincidence and the index of \(M\).

For a fixed word and these indices the certificate encloses
all placements of the **remaining** sites, excluding \(U,Y,L,R\),
over closed boxes of permitted palette values. For each \((i,j)\)
intersect \(r-s\) with \([0,1]\), \(r+s\) with \([1,\infty)\), and use
\[
 a=\tfrac12(1+(r-s)(r+s)),\qquad
 z^2=\tfrac14(1-(r-s)^2)((r+s)^2-1),\quad 0<a\le r,\quad 0\le z\le s .
\]
At \(i=8\) apply the additional-mate test of §1. The case
\(B=D^2\) requires \(i\ne8,\ 2Xz\ge P,\ 2Ha=r^2+Xz\);
if it is ruled out, impose \(a\ge1+(s^2+Xz)/(2f)\).
Refine \(z\) with both radius equations
\[
                  z^2=r^2-a^2=s^2-(a-1)^2.                 \tag{2}
\]
Compute \(A,B\) from §1 and also from
\((H-a)^2+(X/2\mp z)^2\).

Try all rank indices \(k\le l\) for the square roots of \(A,B\),
using \(k\le7\) and \(l\le7\) unless the diameter option is
still possible. For \(i=8\), \(l\) must be strictly below the
index of \(X\). Intersect the two squared intervals with
\(\lambda_k^2,\lambda_l^2\) respectively; require the triangle
inequalities for the sides \(\lambda_k,\lambda_l,X\) and
consistency with
\[
              B-A=2Xz,\qquad A+B=2C.
\]
If \(l<8\), impose the lower bound on \(a\) for \(B\le M^2\)
and \(r>1\) from §1. If \(k=l\), then \(z=0\) and necessarily
\(a=r=s+1\), since this too is the ordinary case. Otherwise
refine \(z\) with the first formula below; in all cases refine
\(a\) with the second:
\[
          z=\frac{B-A}{2X},\qquad
          a=\frac{2(D^2+r^2)-A-B}{4H}.
\]
Further intersect \(a\) with the positive root from \(r^2-z^2\)
and, if \(a\ge1\) is known, with \(1+\sqrt{s^2-z^2}\); then
reapply (2). For each rank pair \(i,j\) keep the box hull
in \(a,z\) over surviving support assignments. Inconsistent
choices across tests can only enlarge the allowed set.

Create a vertex for each signed placement rectangle \((a,z)\),
\((a,-z)\) thus obtained. If the upper bound on \(z\) is zero
one is enough. There are at most 72 vertices. Join two different
vertices when their squared-distance interval meets some squared
palette interval. The true placements inject into these vertices:
for one actual palette a radius pair and sign specify at most
one location; an axial point may be assigned the positive sign.
Thus a clique of size fifteen is necessary.

The checker needs only upper bounds. It greedily partitions
any specified subset into independent classes, taking the least
available index and removing its closed neighborhood from the
current class candidates. If fewer than the requested number of
classes suffice, the subset cannot contain a clique that large.
It may stop early when enough classes have begun. In increasing
vertex order delete a vertex whenever its current closed
neighborhood can be partitioned into fewer than fifteen classes.
No required clique loses a member, inductively. Finally try each
remaining vertex as greatest member of the clique: its earlier
remaining neighbors must need at least fourteen classes. Failure
of all these tests is conclusive; success requires subdivision.

## 3. Reproducible certificate

The checker is a separate reconstruction using the two radius
inversions and the direct signed graph above. The idea of using
signed placements also arose in private exploration of larger
palettes. No result or code from that exploration is a premise.

Run on 64-bit Linux with GCC and Python 3.11 or later:

~~~sh
g++ -std=c++20 -O3 verify.cpp -o verify
python3 -IB controls.py > positive.txt
diff -u controls.txt positive.txt
./verify > actual.txt
diff -u replay.txt actual.txt
~~~

For parallel replay, replace the main sweep by

~~~sh
seq 0 63 | xargs -P4 -n1 ./verify | sort -n > actual.txt
~~~

The zero-based lexicographic index of each word **before**
the population filter gives its shard modulo 64. Initialize
slot zero in \([0,1]\), slots 1 through 6 in \([0,128]\),
slot 7 in \([1,128]\) and slot 8 in \([1,129]\). Fix the
indicated slot of \(1\) exactly. Each node performs five
forward/backward passes of order, ratio and word bounds
(\(\lambda_i-\lambda_{e_i}\le1\), and
\(\lambda_i-\lambda_{e_i-1}\ge1\) when defined), intersecting
with §1's bounds and formula for \(D\) each pass. Stale intervals
are supersets. Each split bisects a slot among \(0,\ldots,7\)
of greatest weighted width among those wider than one grid unit;
the weight is three for slots 7 and the index of \(X\), two
otherwise. Both children include the dividing point. Any
unrejected box at depth 180 or with no such split is reported
live, never counted as rejected.

Endpoints are integers in units \(2^{-18}\). Negative square-root
lower inputs relax to zero, negative upper inputs are impossible.
A floating seed for the integer square root is corrected by
integer comparisons in both directions; upper roots allow one
extra grid unit. Quotients for coordinate lower bounds round
down for nonnegative numerators; a negative lower numerator
may round towards zero since the sought coordinate is
nonnegative. In fact the only potentially signed lower-numerator
divisions are the inverse ordinates \((B-A)/(2X)\), clipped below
at zero, and inverse abscissas
\((2(D^2+r^2)-A-B)/(4H)\), intersected with \(a>0\) enclosures.
For a feasible record both upper numerators are nonnegative.
Upper bounds use ceiling or floor plus one.
The \(X\) denominator is positive already by backward propagation
from \(M\ge1\) through seven ratios; \(f>6M/7\).
Squares and products use 128-bit intermediates, with argument
bounds checked in the code. Other operations fit signed 64 bits:
lengths are at most 129, raw sums at most 258, and the numerators
\(s^2+Xz,B-A,2(D^2+r^2)-A-B\) have absolute value bounded by
\(10^5\) even for the enclosing intervals after rank intersection.
Multiplying by the grid scale twice costs at most \(10^5\,2^{36}\).
The grid-root comparisons have inputs below \(200000\cdot2^{36}\).
Masks use unsigned 128-bit integers; placements number
at most \(2(1+\cdots+8)=72\), so every shift including that
forming the initial mask is below 128. The first-set-bit function
is called only on nonzero masks and tests the low 64 bits before
passing to the high 64. The empty-neighborhood and one-vertex
cases of the reduced controls need no special arithmetic.

Each replay line gives shard, root count, visits, empty-domain
leaves, insufficient-placement leaves, graph rejections, maximum
depth and live leaves. Across all shards the root count is
180,416. Among 91,889,416 visited boxes there are 157,563 empty domains, 7,226,986 placement rejections and 38,650,367 graph rejections, with maximum depth 32 and **zero** live leaves. This proves the theorem.

The separate controls test exact squared rational distances
of four small configurations, in coordinates \((u,\sqrt k\,v)\)
specified in the script. The first two have all nine ranks,
including a case of diameter contact to a support and a
fourteen-site control. The others exercise an additional
diameter mate and \(X=M\); the latter uses extra intermediate
palette slots to meet the ratio bound. These fixtures include
reflected pairs and axial sites. They require acceptance of
the corresponding terminal box by the same test with clique
threshold reduced to the actual population minus four.
They are not used in the exclusion.

[1319]: https://github.com/blakestone-x/math/blob/4e77e80fc65aa0a3f40e94935b3f6d20f1400f9a/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[2399]: https://github.com/blakestone-x/math/blob/2f63b387f67c332a0962ea7b792050830c2d2831/Erdos-132-convex-lattice/eleven-length-selected-seam-contraction-2399/theorem.md
