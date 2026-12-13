# Two diameter trees of total retained order at least nine: the strict gap without cuts

**Theorem.** On nineteen distinct planar sites suppose the diameter
graph off its isolates consists of two trees. Let $R_1\ge R_2$ be
the numbers of **vertices** on longest paths in the respective
trees, and require $R=R_1+R_2\ge9$. Normalize the second-largest
distance to one. Suppose there is no unit pair between diameter
isolates and that, for the minimum $m$ and diameter $D$,
$$
                m<w:=\sqrt{D^2-1/4}-\sqrt3/2.
$$
Then two different distances each occur on at most nineteen
unordered pairs.

There is no condition on the full convex hull. The proof uses
two distinct counting scales and actual low distances. Except for
one eight-mark pattern, the last cases force three consecutive
pivots matched to doubles; the resulting short hinge is impossible.
We give a direct interval certificate for the eight-mark pattern,
specializing the chart of
[1490](../n19-h9-nine-centers-twelve-spokes-p7-edge-excluded-1490/theorem.md).
The unmodified local statement of
[1838](../n19-h9-five-centers-strict-gap-excluded-1838/theorem.md)
is an input. No assertion is made here about lesser retention,
unit cuts, the weak gap or the full conjecture.

## 1. Geometry and scale

Let $A$ be the active sites (diameter endpoints), $a=|A|$.
The diameter is rare, on $a-2$ pairs. Suppose for a contradiction
that every other distance occurs on at least twenty pairs. Put
$$
 u=a-R,\quad d=\#\{j:R_j\ge3\},\quad e=\#\{j:R_j=3\},\quad
 p=D^2-1=w^2+\sqrt3w .
$$
Here $R_1\ge5$ and $e\le1$.

We recall the reduction of
[1964 §§1–3](../diameter-matching-support-budget-1964/theorem.md).
Each active site is strictly exposed by a diameter disk at a mate,
and disjoint diameter pairs cross by strict diagonal sum.
List oriented diameters $(x,y)$ in cyclic active indices lifted to
$x<y<x+a$, lexicographically. The second index cannot retreat by
crossing, and each index occurs in each coordinate. Thus each
step advances one or both indices by one. The increasing map
$(x,y)\mapsto(y,x+a)$ exchanges the rows and shifts the list by
a half-period, since its square translates by $(a,a)$. The $a-2$
half-period steps have total advance $a$, giving two simultaneous
steps. Starting after a simultaneous step makes the two coordinate
intervals disjoint modulo $a$; each simultaneous step starts
a component, each single step extends it.

A pivot is an active site of degree at least two in the diameter
graph. Each maximal run of alike single steps lists the mates of
one pivot. An intermediate mate occurs only once and is a leaf.
Set aside all those intermediate fan mates for the geometry, not
for any multiplicity. The remaining graph in each tree is an
induced path: every pivot retains precisely two mates, its extremes,
and connectivity is unchanged. The path contains all pivots and
two end leaves (or just the endpoints for an edge tree), so is
longest. Thus the retained orders are $R_1,R_2$ and there are
$R-4$ pivots in all. The number of set-aside leaves is $u$,
also the number of alike consecutive single steps in a half-period.

Call active unit pairs marks. By the active-only count of 1964 §2
there are at most $R-d$ marks **in the original set**. Indeed two
slots per simultaneous step and one per change between unlike
consecutive single steps give $4+(a-4-d-u)$, since $d$ counts
the components starting with at least one single step.

The two paths admit a matching of four diameter edges meeting both
trees: $\lfloor R_1/2\rfloor+\lfloor R_2/2\rfloor\ge4$. On a
direction circle modulo $\pi$, any successive gap $x$ between the
chosen diameter directions gives oriented vectors with sum of norm
$2D\cos(x/2)$. Exchange heads. Across trees both new lengths are
at most one, and within a tree at most one can be $D$ since four
diameters in the resulting cycle are impossible. In particular
the directions are distinct. At least two gaps cross between
trees. With $\alpha=\arccos(1/D)$ and
$\beta=\arccos((1+1/D)/2)$ we get $4\alpha+4\beta\le\pi$.
At $D=28/25$ the cosine of $\alpha+\beta$ is
$(1325-\sqrt{159\cdot327})/1568<7/10<1/\sqrt2$ and both angles
increase with $D$. Hence
$$
 D<28/25,\qquad 7m<7w<14(D-1)/\sqrt3<1,\qquad
                     2(D+1)^2m<\sqrt3.                      \tag{1}
$$
Here rationalize $w$ and use
$\sqrt{D^2-1/4}>\sqrt3D/2$.

All isolates lie in $K$, the intersection of closed unit disks
centered at $A$. This has interior since a bounding-box center
is within $D/\sqrt2<1$ of every site. By
[2255 §2](../fixed-diameter-polygon-second-rank-optimum-2255/theorem.md)
there are no triple contacts, and the centers providing positive
arcs are exactly the retained sites. Their arcs occur in cyclic
center order: on an arc interior the negative outward normal
strictly exposes its center among the active sites.

Write $B$ for isolates with a unit partner, $I$ for the rest,
$b=|B|$, $i=|I|$, so $b=19-R-u-i$. By no cuts every support
(unit partner) of a site of $B$ is active, and each such site has
one support or two. Call these singles and doubles. The order
of $B$ on the strictly convex boundary of $K$ agrees with its
cyclic convex order. Each double occupies a distinct transition
between successive arcs, i.e. a gap of the retained cycle. If
$j$ counts doubles and $S$ counts active sites supporting $B$, then
$$
            j\le\min(R,b),\qquad S\ge\min(R,j+1)\quad(b>0).     \tag{2}
$$
Indeed any nonempty proper subset of the gaps is a forest on
its incident vertices; for zero doubles use any support.

## 2. Counts and necessary matches

For multiplicity $\mu$, counting unit pairs gives
$$
  20\le\mu(1)\le R-d+b+j,\quad j\ge1+u+i+d,\quad
                   2(u+i)\le18-R-d.                          \tag{3}
$$
In particular $2\le b\le10$. If $i\ge4$ then $R=9$, $d=1$,
$u=0$, $i=4$ and $b=j=6$, with path orders $(7,2)$. For this
record we use (3) and §3 only. In what follows in this section
suppose $i\le3$.

Let $\varepsilon$ be the number of minimum pairs in $A$. The
local pair estimates of
[2106 §1](../minimum-distance-rarity-supported-forests-2106/theorem.md)
apply before any sibling-separation condition, by the forest
hypothesis and $D<5/4$: all active distances exceed $w$ except
possibly between leaves at the same pivot. Only consecutive
leaves there can be at $m$, by chord increase on the short fan arc
(of angular width at most $\pi/3$ by the diameter bound). In a
component of retained order at least four there are two distinct
terminal pivots with leaves, so the count of sibling minima is at
most its original number of leaves minus two, the number set aside.
A tree of retained order three is a star and costs at most one
extra; an edge costs none. Thus $\varepsilon\le u+e$.

Use case (a) of the
[mixed theorem of 2221](../strict-gap-matched-seam-geometry-2221/mixed.md)
with (1), the two components and $m<w$.

* The minimum pairs between $A$ and $B$ form a matching, say of
  size $q$, and the supports of every matched site of $B$ are
  diameter mates of its matching active. Put $v=b-q$. At least
  $j-v$ doubles are matched to distinct pivots, so $j-v\le R-4$.
* The minimum graph on $B$ has maximum degree two and no cycle
  of order at most eleven. It has $k\ge1$ path components (count
  isolated sites), with $b-k$ edges joining consecutive cyclic
  positions when $b\ge3$.
* The count of minimum pairs from $I$ to its complement is at most
  $3i-\tau$, with $\tau$ the minimum vertex-cover size of its
  internal minimum graph. Internal edges minus $\tau$ number at
  most $[i=3]$, since only a triangle gives positive difference.

With brackets for indicators this gives
$$
 \begin{aligned}
 20&\le\mu(m)\le\varepsilon+q+b-k+3i+[i=3],\\
 q&\ge R+1-2i+k-e-[i=3],\\
 2R+u+v+k-1&\le17+i+e+[i=3].
 \end{aligned}                                                \tag{4}
$$

If $k=1$ index the path from $0$ to $b-1$. An active that
supports some site and is matched must have its match at least
seven indices from every site it supports, by (1): otherwise a
unit pair has a route of at most seven minimum steps. At most
$2\max(0,b-7)$ path positions have any index at least seven away.
Since there are $q$ distinct matched actives, necessarily
$$
             q+\min(R,j+1)\le a+2\max(0,b-7).
$$
Also $q<a$: otherwise the support of a middle site would have
a match at least seven away, impossible for $b\le10$.

A matched double at a pivot uses its two retained mates, since
only retained sites can support. Their gap is called a seam.
Its span $z$ is below one: a diameter of the other tree crosses
both spokes, putting both mates on one side, and a unit between
them would force two cross-tree diagonals to be diameters by
strict diagonal sum. A diameter between the mates is also
impossible in a tree. The pivot and its matched double are on the
same side of their common chord, since the other bisector choice
has distance greater than $\sqrt3>D$. Thus
$$
             m=\sqrt{D^2-z^2/4}-\sqrt{1-z^2/4}.               \tag{5}
$$
Strict increase by rationalization makes all **matched** seam
spans equal. We make no assertion here about unmatched seams.
When $u=0$, $R_2=3$ and $\varepsilon=1$, the two leaves on
the shorter path are at $m$. Every seam on the longer path
contains a nonleaf and has span greater than $w$ by the
active-pair estimate. If $j-v\ge2$ the short path's pivot
therefore cannot be among the matched doubles.

## 3. Exact census and the local low-rank test

For $R=9$, $u=0$ there are ten isolates. The three possible
pairs of path sizes give the following cyclic templates on the
letters $0,\dots,8$. A string in the first two columns is a path
in diameter order. The third column lists possible marks.

    path     path    possible marks
    4051627  38      03 06 14 17 25 28 37 48
    051627   384     04 06 17 25 28 37 58
    041526   738     03 05 16 24 27 36 48
    05162    3748    04 06 25 27 36 38 58
    05162    7384    04 06 25 27 36 47 58

The [checker](verify.py) fixes one letter, tries all $8!$ orders
requiring disjoint diameters to cross, and checks that the
displayed templates generate all passing orders by path reversals,
cyclic shifts and reflection. There are respectively $4,8,8$
anchored orders by shape. For each nondiameter, any disjoint
noncrossing diameter forces both diagonals to be diameters if
that nondiameter is a mark, by strict diagonal sum. This gives
the displayed supersets $M$; all nine cyclic gaps are low
(strictly below one).

There are at most seven low lengths since $9\cdot20+7>171$.
By [1319](../rich-planar-distance-sharp-gap-1319/theorem.md)
successive realized lengths up to one have ratio at most two.
All lows thus lie in a list
$0<\lambda_1<\cdots<\lambda_7<\lambda_8=1$ with
$\lambda_{j+1}\le2\lambda_j$, prepending successive halvings
if necessary.

Use **only** the local claim of 1838 on these five templates.
For every ordered sextuple $B,P,K,F,Q,O$ of distinct letters
in cyclic order or its reverse, require $BF,PQ,KO$ to be
diameters, allowing other diameters. If $BP,FQ,PK$ are three
of the occupied double gaps, neither $BQ$ nor $PF$ may be
a mark. Indeed those three gaps are low, $D<6/5$, and we
have the stated list. The ten further sites are **all** ten
isolates, mutually low by no cuts and within one of the six
letters. They include the three distinct actual doubles with
exactly the indicated unit contacts among those six because
no third support exists. In particular the local result does
not ask whether any isolate is itself a vertex of the full hull.

Here is the exhaustive decision procedure in verify.py:

1. Enumerate $9\le R\le19$, $2\le R_2\le\lfloor R/2\rfloor$,
   $0\le u\le19-R$, $0\le i\le19-R-u$ and
   $0\le j\le\min(R,b)$ subject to (3). Defer the one $i=4$
   record straight to the template test. Otherwise try every
   $0\le v\le b$, $1\le k\le b$, $0\le\varepsilon\le u+e$,
   with $q=b-v\le a$, $j-v\le R-4$ and the first line of (4).
   This gives 123 rows including the deferred record. Discard
   the 75 violating either one-path test of §2.
2. For the bare $R=9$ paths, try all $j$-subsets of gaps on
   each applicable template. Delete from $M$ the union of
   forbidden marks over applicable 1838 readings; the
   [replay](replay.txt) lists a literal reading per distinct
   nonempty rule in the table's order. The remaining mark
   count must be at least $20-b-j$. This leaves 638 of 5,940
   row/template/mask combinations and kills the $i=4$ record.
   Of these 638 require at least $j-v$ distinct available
   pivots: their seams must be selected and the last exclusion
   of §2 applies. Six records survive. On each surviving
   $(5,4)$ row all five pivots must be matched to doubles.
3. For all other rows allow any subset of the $R-4$ pivots
   of size between $\max(0,j-v)$ and $\min(j,q,R-4)$ as
   matched to doubles, subject only to the last exclusion of §2.
   This is a relaxation irrespective of the placement of any
   extra leaves; no template or 1838 test is used on these rows.

The complete remaining list follows, with multiplicities counting
templates and masks in step 2 or pivot subsets in step 3.
All entries have $k=2$.

    (R1,R2)  u  i  b  j  v  q  epsilon   count
      (5,4)  0  2  8  5  0  8     0        2
      (5,5)  0  3  6  6  0  6     0        1
      (6,4)  0  3  6  6  0  6     0        1
      (7,2)  0  3  7  5  2  5     0        4
      (7,2)  1  3  6  6  1  5     1        1
      (7,3)  0  3  6  6  0  6     0        1
      (7,3)  0  3  6  6  1  5     1        1
      (8,2)  0  3  6  5  0  6     0        6
      (8,2)  0  3  6  6  0  6     0        1

## 4. Three matched pivots

Apart from the **bare** $(7,2)$ case, each record has three
consecutive pivots on the longer retained path matched to
doubles. Indeed in $(5,4),(5,5),(6,4)$ and $(7,2)$ with $u=1$
all pivots are so matched. In $(7,3)$ all five long-path pivots
must be used, by the exclusion for the three-vertex path when
$\varepsilon=1$. In $(8,2)$ at least five of six are used, so
even omitting one leaves three consecutive. Every record here
has either $b=j$ or both $u=0$ and $q=b$.

Write the five consecutive retained vertices as $P_0,\ldots,P_4$
with $P_1,P_2,P_3$ matched to $X_1,X_2,X_3$ respectively.
The supports of $X_j$ are $P_{j-1}$ and $P_{j+1}$. Since
$P_2$ supports $X_1$ and $X_3$, neither is in the minimum-path
component of $X_2$: the largest component has at most
$b-1\le7$ vertices, so the match plus the route would use at
most seven minimum steps across a unit distance. Thus $X_1$
and $X_3$ are in the other component.

These two are at the two ends of the arc supported by $P_2$
on the boundary of $K$. No single lies between them on the arc:
if singles exist then $u=0$ and all are matched, so one there would
need a match to $P_1$ or $P_3$, already used. Consequently
$X_1,X_3$ are consecutive in the cyclic order of $B$. Their
minimum path cannot go the other way around through $X_2$.
Hence $X_1X_3=m$.

Viewed from $P_2$, the tilt between $P_j$ and $X_j$ for $j=1,3$
has cosine $(D^2+1-m^2)/(2D)$; call the tilt $t$. Set
$\lambda=2\arcsin(m/2)$, $\eta=2\arcsin(m/(2D))$. Then
$$
  \cos(2t)-\cos\eta
       =\frac{(p-m^2)^2-3m^2}{2D^2}>0,\qquad 2t<\eta
$$
since $p>m^2+\sqrt3m$ and $0\le t<\pi/2$. The angle
between $P_1$ and $P_3$ at $P_2$ is at most $\lambda+2t$,
independently of either tilt sign. Since $\lambda+\eta<\pi$,
their span satisfies
$$
 z=P_1P_3<2D\sin((\lambda+\eta)/2)\le(D+1)m .
$$
By (5) this is also the span $P_0P_2$. Writing $d_{ij}=P_iP_j$,
we have $d_{03}\le1$ because the retained path is induced.
The hinge identity now yields
$$
 \begin{aligned}
 p&\le D^2-d_{03}^2\\
 &=d_{01}^2+d_{23}^2-d_{12}^2-d_{03}^2\\
 &=2(P_0-P_2)\cdot(P_3-P_1)\\
 &\le2z^2<2(D+1)^2m^2<\sqrt3m<p,
 \end{aligned}
$$
a contradiction by (1). This argument is invariant under reversal;
even the $u=1$ case used only retained mates as supports, and
has no singles regardless of the omitted leaf's location.

## 5. A local seven-path certificate with two measured sites

The four bare $(7,2)$ masks in §3 are
$$
 \{08,23,45,56,67\},\quad \{08,45,56,67,78\},\quad
 \{23,34,45,56,67\},\quad \{34,45,56,67,78\}.
$$
They all have actual doubles on $45,56$. All eight possible
marks are realized because $20-b-j=8$. Write the active letters
as $H_0,\ldots,H_8$ in clockwise order, reflecting if necessary.
Their diameters are $04,05,15,16,26,27,38$. Rescale **only
in this section** to diameter one and second distance $r=1/D$,
so $3/4<r^2<1$ by (1). Every low length is at least
$r/128>1/256$ by the list of §3. There are at most seven distinct
low lengths, not necessarily exactly seven.

Here we specialize 1490's two-turn chart, a local use also noted in
[1733](../n19-h9-nine-endpoints-at-most-seven-marks-1733/theorem.md).
We do not invoke its global hull hypotheses. We derive its needed
geometry and run a fresh outward interval test directly on these
two measured sites.

The diameter path $4,0,5,1,6,2,7$ advances four active indices
counterclockwise at a time. Each consecutive triple is therefore
counterclockwise. At a pivot let the angle between the rays to
its two path neighbors be its fan angle, strictly between zero
and $\pi/3$ by the low seam span. Each directed path turn is
$\pi$ minus the fan angle. For successive fan angles $a',b'$
the corresponding three-step squared chord is
$$
            3-2\cos a'-2\cos b'+2\cos(a'+b').
$$
This follows by summing the three unit vectors; it is symmetric
and strictly decreasing separately, since
$\sin(a'+b')-\sin a'=2\cos(a'+b'/2)\sin(b'/2)>0$ and
similarly on exchange. All four three-step chords are marked
($14,06,25,17$), so the five angles alternate $a',b',a',b',a'$.

Write $h=2\sin(a'/2)$, $g=2\sin(b'/2)$; both are low. Let $J$
be positive quarter-turn, $R_*$ reflection in the vertical axis,
$L(t)=\sqrt{1-t^2/4}$ and
$$
          C(V,t)=(1-t^2/2)V-tL(t)JV .
$$
This rotates clockwise by $2\arcsin(t/2)$. Put $H_1$ at the
origin, its fan bisector upward. The positive orientation of
$5,1,6$ places $H_6$ on the right. Following successive turns
and reflecting the palindromic path gives
$$
 \begin{aligned}
 A'&=(h/2,L(h)),\quad B'=A'-C(A',g),\quad
 U=B'+C(A'-B',h),\\
 (H_6,H_2,H_7)&=(A',B',U),\quad
 (H_5,H_0,H_4)=(R_*A',R_*B',R_*U),\quad r^2=|U|^2 .
 \end{aligned}
$$
With $d'=U-H_0$, the marks $03,37$ and clockwise order $0,3,7$
give the left intersection
$$
          Z=H_3=(H_0+U)/2+Jd'\sqrt{r^2/|d'|^2-1/4}.
$$
The marks $28,48$ place $H_8$ on the reflected branch by the
order $2,4,8$, so $H_8=R_* Z$ and $38$ gives $Z_x^2=1/4$.

Each of the two measured doubles on $56$ and $45$ lies on the
inward side of that directed active side: it shares a side of
the supporting line with the common diameter mate by the
bisector argument of (5), **whether or not matched**. For $56$
the mate is $H_1$ and for $45$ it is $H_0$. The doubles are
therefore
$$
 \begin{aligned}
 X&=(0,L(h)-\sqrt{r^2-h^2/4}),\\
 W&=(H_4+H_5)/2-J(H_5-H_4)\sqrt{r^2/h^2-1/4},
 \end{aligned}
$$
using $H_4H_5=h$. No position relative to the full hull is
required. Besides the 21 low active pairs, both doubles have
seven low active distances apiece by exact support and are
mutually low by no cuts. These 36 lengths need at most seven
low levels.

The checker covers the full square $[1/256,1]^2$ for $(h,g)$
by bisecting both coordinates on closed intervals, to depth at
most 18. It computes squared lengths with integer endpoints
in units of $2^{-40}$, rounding outwards by integer floor and
ceiling, and bounding square roots with integer square root and
one upper unit. Nonnegative radicands may be clipped at zero;
the squared divisor $|d'|^2$ is clipped to
$[1/65536,\sup r^2]$ after the disjointness test, since $07$
is low. The other divisor $h^2$ is positive throughout.

Discard boxes missing $3/4\le r^2\le1$, the divisor bounds,
$Z_x^2=1/4$, or an obligatory low squared distance in
$[1/65536,\sup r^2]$. Finally, sort the 36 squared intervals
by upper endpoint, keeping an interval whenever its lower endpoint
exceeds the latest kept upper endpoint. Eight kept intervals
certify eight strictly separated low distances and reject the
box; failing to find them would not itself be an exclusion.
The five rejection counts in order are $239,0,3292,859,4263$,
with no open box. This excludes the last records and proves
the theorem. $\square$

## Reproduction and scope of the inputs

Run `python3 -IB verify.py | cmp - replay.txt` here with assertions enabled.
The [checker](verify.py) and [replay](replay.txt) cover the
finite count and order reductions and the directed low-distance
certificate in §5. They do not reprove 1838 or constitute
formal verification.

Inputs were read at
[dbc4137](https://github.com/blakestone-x/math/tree/dbc4137f03d35c208495fb8eb2623bcbf4227971/Erdos-132-convex-lattice).
The following Git blob IDs pin the two computational sources.
Only the local claim of 1838 is imported as a computer-assisted
result. The 1490 chart is credited above and checked anew here.

    1838 theorem.md   cac28acc54fa8f30b96aecacaa7b8b8869353a6e
    1838 turns.cpp    b4a8a3147104adf268bff86dd61e37d65cf8f0d0
    1490 theorem.md   415374471b626b3a94e4f396e27d44b1c1bac01a
    1490 verify.cpp   a5d462052ca963f0f956337e6b5d42f567020e36
