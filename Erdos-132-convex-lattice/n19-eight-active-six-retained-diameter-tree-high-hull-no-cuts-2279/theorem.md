# Two exterior isolates and a six-letter diameter spine

**Theorem.** Let nineteen distinct planar sites have at least ten
strict convex hull vertices. Suppose that the graph of the diameter
$D$ consists of one tree on eight vertices and eleven isolates.
Assume that deleting all strictly intermediate diameter neighbors in the original
fans leaves a path on six vertices. In units of the second-largest
distance assume
$$
 m:=\min_{X\ne Y}|XY|<w:=\sqrt{D^2-1/4}-\sqrt3/2,
 \qquad\text{no two diameter isolates are at unit distance}.
$$
Then two distinct realized distances each occur on at most nineteen unordered
pairs.

The high hull count supplies two actual exterior points. We use
them first to reduce the scale, then again in the equal-turn case.
We neither assume nor classify a hull with fewer than ten vertices.

## 1. Data on the original sites

Suppose otherwise. The diameter occurs seven times, so every shorter
length occurs at least twenty times. There are exactly nine distances
by the [order-nineteen reduction through 1016](https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/notes/Fathom-proof-batch-2026-12-11-1016utc.md).
The seven distances below one (called *low*) followed by one have
successive ratios at most two by
[1319](../rich-planar-distance-sharp-gap-1319/theorem.md); thus
$m\ge1/128$. Put
$$
 \sigma=D-1,\qquad p=D^2-1=w^2+\sqrt3 w,\qquad
 \sigma<w<2\sigma/\sqrt3 .
$$

The eight active sites $A$ (diameter endpoints) are strictly extreme.
The isolates are mutually low and within one of every site.
Those with a unit support form $B$; all such supports are active.
Let $I$ be the unsupported isolates and $b=|B|=11-i$, $i=|I|$.

Use the [fan pruning of 1964](../diameter-matching-support-budget-1964/theorem.md),
the [jump order of 1867](../second-distance-occupancy-defect-1867/theorem.md)
and [2255 §2](../fixed-diameter-polygon-second-rank-optimum-2255/theorem.md).
Here is the resulting labeling; no site is deleted from any count.

* Write $P_1,\ldots,P_6$, or $1,\ldots,6$, in path order;
  write $jk$ for a pair or its length. The retained cyclic
  order is $135246$ up to reversal: the odd and even rows
  advance alternately. The two pruned vertices are leaves.
  Reinsert them as $0,-1$ in fan order at a nondecreasing list
  of pivots from $2,3,4,5$, repetitions allowed. At pivot
  $j$ insert between $j-1$ and $j+1$.
* The original active unit pairs, called marks, are among the
  two ordinary legs $15,26$ and three actual hinges. At $j=2,3,4$
  the hinge joins the neighbor just before $j+1$ in the fan of
  $j$ to that just after $j$ in the fan of $j+1$; this gives
  $j-1,j+2$ if neither fan was split. These are precisely the
  candidate types of the ordinary jump and consecutive unlike
  single steps. Denote the number of marks by $e\le5$.
* The intersection of the closed unit disks around $A$ has
  interior by strict convexity, since it contains the eleven
  isolates. The positive arcs come from the retained centers
  in cyclic order and a point has at most two active supports.
  Consequently a double support uses an ordinary transition
  $16,25$, or a seam $(j-1,j+1)$ at $j=2,3,4,5$. By the mark
  list the only chord here possibly equal to one is $25$.
  Each transition can be occupied only once: the two circle
  intersections are separated by at least $\sqrt3$.

Let $S$ consist of the occupied seam indices, $s=|S|$, and $o$
the number of occupied ordinary transitions. Thus
$$
  20\le e+11-i+s+o,\quad s+o\le6,\qquad i\le2,\quad s\ge2.       \tag{1}
$$

## 2. The short level

Use the local geometry of
[2218](../strict-gap-connected-nonagon-single-level-2218/theorem.md)
(C) and [2230](../n19-h9-connected-nine-active-strict-2230/mixed.md)
(P), not their hull hypotheses or nonvertex budgets. We give the
input checks, in particular the difference at the central edge.

The retained turns $x_j=\angle P_{j-1}P_jP_{j+1}$ are in $(0,\pi/3)$,
with seam chords $z_j=2D\sin(x_j/2)<1$. The forward path vectors
turn successively by $\pi+x_j$ up to reflection. At each hinge
with consecutive turns $x,y$ the squared free-end separation is
$D^2-F(x,y)$ where
$$
 F(x,y)=8D^2\sin(x/2)\sin(y/2)\cos((x+y)/2)\ge p.                \tag{2}
$$
This follows by adding three oriented path steps. It applies
also to the actual hinge using the last subturn at $j$ and
first at $j+1$. Equality is a unit pair. The increase is strict
in either argument by the sign of $\cos(x+y/2)$ and its reflection.

Put $\psi=\arccos(1/D)$ and $\tau=\arccos((1+1/D)/2)$.
As in P §1, $xy\ge\tau^2$: log concavity of sine in log argument
and AM–GM give $F(x,y)\le F(\sqrt{xy},\sqrt{xy})$, with
$F(\tau,\tau)=p$. In projective order
$\sum_{j=2}^5 x_j\le\pi-2\psi$: the remaining turn exchanges
the heads at the ordinary jump, giving vector sum of norm at
most two since both exchanged lengths are at most one.
Pairing the four turns gives $4\tau+2\psi\le\pi$, so $D<1.261$.

Inserting the two leaves splits the list into six subturns.
Break at each inserted leaf, i.e. between its incoming and
outgoing subturn at its pivot. There are three positive-length
groups; neighboring terms within a group satisfy (2). Each
singleton costs at least $m/D$ by its chord. The three unordered
group profiles $1+1+4,1+2+3,2+2+2$ give lower bounds
$$
 2m/D+4\tau,\qquad m/D+(2+2\sqrt2)\tau,\qquad 6\tau
$$
on the sum (for three terms bound the outer two from the middle).
If $D\ge1.2$, then $m<.199$: otherwise adding $2\psi$ to each
bound exceeds $\pi$. For the first use that $2\psi+2(.199)/D$
increases in $D$, and for the second use $.199/1.261$.

Suppose $m<\sigma$; then $m<.2$ by the preceding bounds.
No active-isolate pair is minimal, by the triangle inequality
using a diameter mate. At most two active pairs are minimal:
without a common mate, distinct nondiametral actives $P,Q$
with mates $U,V$ have $D^2\le1+PQ\cdot UV$ by Ptolemy, since
$PV,QU\le1$, so $PQ\ge p/D>\sigma$. With a common mate,
unless both are leaves, a further diameter at one end supplies
a three-edge path; (2) gives $p\le2PQ$ by the other seam
chord being at most one. Thus only consecutive sibling leaves
can contribute, at most two since each pivot retains at most
one leaf.

Each $X\in B$ has an exposing unit normal $N_X=X-U$ from any
support $U$, satisfying $N_X\cdot(X-Y)\ge |X-Y|^2/2$ for any
other isolate $Y$. The degree arguments of P §§3–4 apply:
three minimum neighbors in $B$ of $X\in B$ would have rays in
an open semicircle and consecutive gaps at least $60^\circ$;
the middle normal would be within $60^\circ$ of $-N_X$, impossible
as neighboring normals differ by at most $D+m<1.461<\sqrt3$.
Indeed with rays $0,\xi,\ell$, the middle normal lies between
$\xi/2$ and $(\xi+\ell)/2$, and $-N_X$ between $\ell-90^\circ$
and $90^\circ$. At an $I$ site minimum neighbors in $B$ have
normals differing pairwise by at most $D+2m<\sqrt3$,
so lying in an arc shorter than $120^\circ$. Each strictly
prefers its own ray there, since it exposes its site among all
isolates. Four neighbors would require the arc to cross two
whole angular nearest-ray cells of width at least $60^\circ$
each. Thus the multiplicity of $m$ is at most
$2+b+3i+\binom i2<20$ by (1), a contradiction.

Hence $m\ge\sigma$, and $D<1.2$ by the $.199$ test.
Now count pairs at most $w$, called short. By
[2106 §1](../minimum-distance-rarity-supported-forests-2106/theorem.md)
at $D<5/4$, only sibling leaves can be short among active pairs.
Skipping a leaf in a fan gives a chord at least $\sqrt3 m>w$
by sine addition on the arc shorter than $\pi/3$. Thus at most
two active pairs are short and none between retained sites.

Each isolate is short to at most one retained site by C §5.
For clarity, the common-mate comparison there bounds the two
active sites' separation by $w$, impossible. Without a common
mate, choose **retained** mates $U,V$; the $UV\le1$ Ptolemy
and angle comparison there uses only $D<1.2$ and the short
ranges. For $UV=D$, the near-cap argument needs a diameter
with both ends within one of $U,V$. For $12,23$ use $56$;
for $45,56$ use $12$. The exception $UV=34$ could occur
only for the sites $2,5$, for which we choose $1,6$ instead,
with $16\le1$. Indeed in the witnessed case any common unit
point $J$ of $U,V$ is at least $\sigma$ from the isolate:
contract the witness diameter about $J$ by $1/(1+JX)$ for
isolate $X$ to put both ends in the three unit disks at
$U,V,J$. The cap of C §2 has diameter at most one. This is
exactly the input to C §5's contradiction at $UV=D$.

Each pruned leaf has at most two short isolate neighbors by
C §5's cone estimate: rays within $\pi/6$ of a mate ray,
with two rays within $\pi/6$ of each other giving separation
below $\sigma$. The short graph on isolates is planar since
$w<\sqrt2m$ and a crossing quadrilateral has an angle at least
$\pi/2$; no such edge can pass through another isolate.
All $B$ sites are exposed, so triangulation gives at most
$30-b$ short isolate pairs. Altogether $30-b+11+4+2<40$.
There is exactly one short length. Each selected seam's
double is therefore at distance
$$
 m=\sqrt{D^2-z_j^2/4}-\sqrt{1-z_j^2/4}\in(\sigma,w)
$$
from its pivot by perpendicular bisectors (the other intersection
is too far). In particular **$m>\sigma$**, and all selected
turns are equal by strict monotonicity.

## 3. Incidence screen and four equal turns

Apply the **local claim** of
[1838](../n19-h9-five-centers-strict-gap-excluded-1838/theorem.md).
For six cyclic letters $B',P',K',F',Q',O'$ with diameter
pairs $B'F',P'Q',K'O'$, occupation of the three low chords
$B'P',F'Q',P'K'$ by doubles forbids marks $B'Q',P'F'$.
Other diameters are allowed. Here $D<6/5$, we have the stated
palette, and may use any ten of the eleven mutually low
isolates including those three doubles, whose support lists
are exact. The checker tries all such readings on the original
eight active letters in both directions, skipping the test
whenever a required chord is marked, in particular allowing
$25$ both marked and occupied.

Enumerating all split lists, transition subsets, mark subsets
and $i$ satisfying this test and (1) gives:
$$
\begin{array}{c|rrr}
 s\backslash i&0&1&2\\\hline
 2&16&0&0\\
 3&100&8&0\\
 4&86&15&1
\end{array}
$$
For $s=2$ both ordinary transitions are occupied and $15,26,25$
are marked. For $s=3$ at least two of $15,26,25$ are marked.
If just one ordinary leg is marked, say $15$ after reflection,
all three actual hinges are marked, the splits are terminal
(since $25$ is marked), and if both are at one terminal then
that terminal is selected. These assertions here concern
$s=3$.

If $s=4$ all turns equal $\lambda$ and the retained hinge
lengths are equal and low, since some hinge is shortened in
turn by a split when passing from the retained to the actual
hinge, and (2) is strictly increasing. We also have
$$
 z=2D\sin(\lambda/2),\quad
 L=D(1-4\sin^2(\lambda/2))=25,\quad W=2z\cos\lambda=15=26,
 \qquad R=\frac{D}{2\cos(\lambda/2)} .
$$
Indeed the retained points are on the circle of radius $R$ by
the constant vector turn, and each selected double is its
pivot projected radially inward by $m$. As $W\le1<D$,
$\lambda<\pi/5$: otherwise $\sin2\lambda\ge\cos(\lambda/2)$
for $\pi/5\le\lambda<\pi/3$.

We dispose of the $s=4,\ W<1$ case by the local four-turn
palette argument of
[2226 §3.1](../n19-h9-connected-high-occupancy-strict-2226/theorem.md).
Here is the check of its inputs. We have $L,W<1$, six
consecutive retained letters, four actual projections, and
$p\le2z^2\cos\lambda$. To supply the scale in its last case
without any additional path turn, note all three actual hinges
are marked by (1), hence there is an interior split (else
$25=1$). A subturn at most $\lambda/2$ there supplies a hinge:
one of the first and last subturns has that bound. Thus
$p\le F(\lambda,\lambda/2)$. If $\lambda\le.5$ then
$p/D^2\le\lambda^2\le.25$, giving $D<1.16$. Otherwise
$W/D=4\sin(\lambda/2)\cos\lambda$ increases from its value
at $.5$ to $\pi/5$ (differentiate, using
$6\sin^2(\pi/10)<1$); its value at $.5$ exceeds $1/1.16$.
Again $D<1.16$. Thus the cited calculation applies: with
$t=1-m/R$, $B(q)=\sqrt{m^2+tq^2}$ it gives
$m<tz<B(z)<z<tL<B(L)<L$. If $W>L$ this misses a low
length; if $W<L$ then $B(W),W$ force $B(W)=tL,W=B(L)$,
impossible since $B(B(L))^2=t^2L^2+(1+t)m^2$.
If $W=L$, then $\lambda=\pi/7$ and $D<1.16$ gives
$tz>2m$, violating the ratio condition. No other four-turn
conclusion is imported.

## 4. Packing the two exterior isolates

There are now either two ordinary marks or, for $s=3$, just
one. **We claim $D<1.197$.** Suppose $1.197\le D<1.2$,
so $p\ge.432809$ and $m>\sigma\ge.197$.

All eight active sites are strict hull vertices; at least two
other strict hull vertices $X,Y$ are isolates. Each is outside
the convex hull of all eight active sites and therefore outside
the retained hexagon. It must lie strictly beyond a side, not
just on its line. This holds regardless of the split leaves'
positions. No seam side can work: its pivot is across the
line at altitude $\sqrt{D^2-z_j^2/4}>1$ since $4p>1$.
Thus each point lies beyond $16$ or $25$.

**Both ordinary marks.** The four sites $1,5,2,6$ in cyclic
order form an isosceles trapezoid: $1,6$ have interchanged
distances $1,D$ to $5,2$, on the same side of $25$, and
are reflections in its perpendicular bisector. Write $x,y$
for the lengths of the two parallel sides $16,25$ in either
order. In centered coordinates the opposite endpoints are
at abscissas $\pm y/2$ and height
$H=\sqrt{1-(x-y)^2/4}$ relative to side $x$; subtraction
of squared lengths gives $xy=p$.

A point strictly beyond $x$ is within one of both opposite
endpoints. Its abscissa lies in the intersection of intervals
of radius at most $\sqrt{1-H^2}=|x-y|/2$ centered at
$\pm y/2$, strictly smaller for positive depth. The width
allowance is $|x-y|-y$, depth at most $1-H$.
Thus only $x>2y$ is possible (zero allowance forbids a
strict exterior point), and only one side can serve. As
$x\le1,y\ge p$, both isolates lie in the same rectangle with
$$
 \text{width}\le1-2p<.136,\qquad
 \text{depth}\le1-\sqrt{1-(1-p)^2/4}<.05 .
$$
Its diagonal is below $.197$, impossible.

**One ordinary mark.** Reflect so $15=25=1$, $26<1$.
At each split terminal its subturn used by the actual hinge
equals the opposite central turn, by strict monotonicity in
(2) and the mark $25$. Thus $x_2\ge x_4,\ x_5\ge x_3$
with strictness precisely at the split terminals. Both
inequalities cannot be strict since three turns agree. When
both splits are at 2, selection of 2 forces
$x_2=x_3=x_5>x_4$. This makes $15<26$: in the two-vector
sum for $15$ the lengths are $z_2,z_4$ and the angle
$x_2/2+x_3+x_4/2$, versus $z_3,z_5$ at angle
$x_3/2+x_4+x_5/2$ for $26$. The former angle is larger;
at the latter angle $x_3+x_4<\pi/2$ by the projective
bound below, increasing the shorter length strictly increases
the sum norm. Thus both splits are at 5 and
$x_2=x_4=x_5>x_3$. In either placement the projective budget
with two extra subturns of size at least $\sigma/D$ gives
$$
 x_3+x_4\le\pi/2-\psi-\sigma/D<.827 .
$$

Now $1=15=2z_4\cos((x_3+x_4)/2)$ and
$p=2z_3z_4\cos((x_3+x_4)/2)$, so $z_3=p$.
We have $x_5-x_3\ge2m/D$, hence $z_5-z_3\ge\sqrt3 m$
by the chord derivative. The two-vector angle for $26$ is
at most $.827+(\pi/3-p/1.2)/2<1.2$. Projection on the
bisector gives
$$
       26\ \ge (z_3+z_5)\cos(.6)>.98 .
$$

Here $16<.73$: at 5 the ray to 6 lies between those to 2
and 1, by cyclic order. We have
$\angle251=\arccos((1-p)/2)<1.29$ and
$\cos\angle256=(1+D^2-26^2)/(2D)<\cos(.67)$
by the preceding estimate. Thus $16^2\le\sigma^2+D(.62)^2$.
If an isolate is beyond $16$, its perpendicular projection
onto the **line** of $16$ lies within one of both 2 and 5,
which are on the interior side. In signed length $l$ from 1
toward 6 the projection must have $l>0$ by the disk at 2:
$12=D$ and the center projects at positive abscissa since
$26<1$. Thus $l\ge\sigma$ by the triangle inequality.
But the disk at 5, with $15=1,65=D$, gives
$l\le x-p/x<.14$ for $x=|P_1P_6|$. Hence neither point is beyond $16$.

Measure abscissas along $25$ from 2. The centers 1 and 6
have coordinates $u=(1+p)/2$ and $1-v$ with
$v=(1+D^2-26^2)/2<.740$. Their heights above the line are
$\sqrt{D^2-u^2}$ and $\sqrt{D^2-v^2}$. For either exterior
point the two disks therefore give the interval
$$
 [u-\sqrt{u^2-p},\ 1-v+\sqrt{v^2-p}].
$$
The left end is $p$ and the right end is below $.600$
since $p>.800(.740)-.400^2$ and $v\ge u>.400$.
The disk at 1 alone bounds depth by
$1-\sqrt{1-(1-p)^2/4}<.05$. Again the rectangle diagonal
is below $.197$. This proves the claim in all cases.

## 5. Closed interval certificates below the packing cutoff

The remaining contradictions are finite. Run **python3 -I
verify.py** with assertions enabled. Its first part checks
the masks and rational bounds above (alternating Taylor bounds
for cosine through degrees four, six or eight and $\pi<22/7$).
The rest uses the following specification. All coordinates and
distances here are divided by $D$, so the squared unit threshold
is $L_*=1/D^2$ and $h=1-L_*$. The admissible range satisfies
$$
 L_*>1/1.197^2,\qquad h>.009
$$
by §4 and $p>\sqrt3m\ge\sqrt3/128$.

Write $t_j=\tan(x_j/4)$, in $[0,9/32]$ as $x_j<\pi/3$.
The function **cs** encloses the half-turn complex number
$(1-t_j^2+2\mathrm i t_j)/(1+t_j^2)$ by monotone endpoints.
For $s=2,3$, **costest** intersects all selected squared
seam chord intervals with each other and $[0,L_*]$.
For a common rescaled squared seam chord $Z^2$, put
$c=1-Z^2/4$. Then
$$
 v=m/D=\sqrt c-\sqrt{c-h},\qquad
 X_j=P_j+(1-\sqrt{c-h}/\sqrt c)
       ((P_{j-1}+P_{j+1})/2-P_j)
$$
for each actual selected seam double $X_j$ (coordinates now
rescaled). Test all pairs of the six retained sites and the
specified actual doubles, except the five diameter edges.
A squared separation must lie in $[v^2,L_*]$, with a required
mark at $L_*$. Among positive squared intervals **strictly**
below the unit threshold, eight pairwise disjoint intervals
are impossible. The checker constructs such a list greedily
by right endpoints, with strict gaps only; it does not need
to claim optimality of the list.

**Two occupied seams.** Both ordinary doubles must also occur.
Vary $x_3,x_4$. Use $h=F(x_3,x_4)/D^2$ since $25=1$ in
original units. Set $P_2=0$, $P_3=1$,
$P_4=1-\exp(\mathrm i x_3)$ and
$Z=P_5=P_4+\exp(\mathrm i(x_3+x_4))$. Put
$f=(1-p)/2$, $p=h/L_*$, $g=\sqrt{1-f^2}$.
Then
$$
 P_1=(1-f-\mathrm i g)Z,\quad P_6=(f-\mathrm i g)Z,\qquad
 J_{25}=(1/2-\mathrm i\sqrt3/2)Z,\quad
 J_{16}=(1/2+\mathrm i(\sqrt{1-p^2/4}-g))Z .
$$
Indeed $P_1,P_6$ are on the same side of $25$ as $P_3$,
the right side since $\Im Z>0$ (the projective budget gives
$x_3+x_4<\pi$ and $x_4/2+x_3$ could in principle approach
$\pi/2$ but is strictly below it since both turns are below
$\pi/3$). The signs for the two junctions follow from the
unit disks at the opposite base: the other $25$ intersection
is vertically farther than one from the $16$ base in original
units since $g+\sqrt3/2>1$, and likewise
$g+\sqrt{1-p^2/4}>1$ for the other $16$ intersection.
The four unordered pairs of selected pivots in **solve2**,
up to reflection, use zero-based indices (subtract one).

**Three occupied seams.** Vary the common selected turn and
the remaining turn. Starting at $P_1=0,P_2=1$, rotate each
step by $\pi+x_j$ to obtain the next. Up to reflection the
omitted pivot is 2 or 3. For each possible pair of required
marks among $15,26,25$, intersect their squared length intervals
for $L_*$. For $25$ use $1-F(x_3,x_4)/D^2$; for $15,26$
use the two-vector formula from §4 with lengths
$2\sin(x_j/2)$. **solve3** takes zero-based selected indices
and one-based mark labels.

**Four occupied seams, $W=1$.** Vary just $\tan(\lambda/4)$
on $[0,21/128]$, sufficient by $\lambda<\pi/5$ (use $\tan u\le u/(1-u^2/2)$ at $u=\pi/20$).
Write $C=\cos(\lambda/2)$, $Z=2\sin(\lambda/2)$,
$l=1-Z^2$, $w_*=2Z\cos\lambda$. These last two are the
rescaled lengths of $25,15$; require $l<w_*$ and
$L_*=w_*^2$. The rescaled minimum is
$v=C-\sqrt{C^2-h}$ and the radial projection ratio is
$r=1-2Cv$. We discard a box if it implies all the strict
comparisons
$$
 2v<rZ<\sqrt{v^2+rZ^2}<Z<rl<\sqrt{v^2+rl^2}<l .
$$
The seven actual levels starting at $v$ exhaust the low
palette, contradicting the first ratio. They use the pairs
$24,25$ with either, both or neither endpoint projected.

The other test here is the **two exterior point** obstruction
of §4 at the actual scale of a box. Whenever $Z^2\le4h$,
even equality makes it impossible to lie strictly beyond a
seam. The two rescaled bases have lengths $l,h/l$. For each
ordered choice $a,b'$ of those lengths, width $a-2b'\le0$
excludes that side. For the sole remaining possible side, if
any, the box is impossible if
$$
 (a-2b')^2+\left(w_*-\sqrt{L_*-(a-b')^2/4}\right)^2<v^2 .
$$
No exclusion by equality of the squared diagonal to $v^2$
is made.

**Coverage.** Endpoints are integers in units $2^{-44}$;
products use min and max of four products with outward floor
and ceiling, division uses nonnegative numerator and strictly
positive denominator, and square root uses integer square root
with an extra unit on the upper end. Intersecting a radicand
with the nonnegative axis is valid for actual square roots.
Splits cover both closed halves, alternating coordinates in
the two-parameter tests. The depth assertions would stop
execution on an unresolved box. The [transcript](replay.txt)
records all terminal counts: maximum depth 24 for the two-turn
tests, and 30 ratio, 9 scale and 3 exterior exclusions in the
last one. Thus no case remains. $\square$
