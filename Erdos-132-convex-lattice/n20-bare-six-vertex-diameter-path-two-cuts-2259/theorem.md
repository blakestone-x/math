# A six-vertex diameter path at twenty points with at least two cuts

A distance realized by one to twenty unordered pairs is called **rare**. Scale the second-largest distinct length to one. A site is
active if it is incident to a diameter; other sites are inactive. A
**cut** is a unit pair of two inactive sites.

**Theorem.** Let $S$ consist of twenty distinct planar points. Suppose
its diameter graph, apart from isolates, is a single path on six
vertices. If there are at least two cuts, then $S$ determines two
distinct rare lengths. The cuts need not be disjoint.

No hull count is assumed. This does not cover the cases of zero or
one cut, or arbitrary twenty-point sets.

The proof transfers specific geometric arguments from
[A, the nineteen-point path proof](https://github.com/blakestone-x/math/blob/142b8a38a600782577065ec4c939a86139518692/Erdos-132-convex-lattice/n19-bare-six-vertex-diameter-path-rarity-2249/theorem.md), not its theorem.
At twenty points there can be thirteen supported inactive sites.
The earlier cycle count alone would allow a cut to split a thirteen-edge
minimum cycle into arcs of six and seven edges.
We rule this out by a strict $1/6$ bound on the shortest length in
the only regime where that count is needed.

## 1. Ledger and geometry

Suppose the theorem fails. The diameter $D$ occurs five times, so
every other length occurs at least twenty-one times. There are at
most eight nondiameter lengths, since
$$
                    5+9\cdot21> \binom{20}{2}.
$$
In particular there are at most seven lengths strictly below one.
This is a direct pair count. We make no exact distance-count
assumption and need no reduction forcing a second cut, which here
is a hypothesis.

Write $P_1,\ldots,P_6$ in diameter-path order, $m$ for the minimum
length, and $\mu$ for unordered multiplicities. Put
$$
 p=D^2-1,\qquad \sigma=D-1,\qquad
 w=\sqrt{D^2-1/4}-\sqrt3/2,\qquad p=w^2+\sqrt3w.
$$
Let $B$ be the inactive sites with at least one unit partner (a
support, possibly inactive), and $I$ the rest. Set $i=|I|$ and
$b=|B|=14-i$. Write $g$ for the number of connected components
of the cut graph on its endpoints, $j$ for the number of inactive
sites off the cuts with two active supports, $k_A$ for the number
of three-step chords $P_sP_{s+3}$ not at unit length, and $k_C$
for the number of missing outer contacts at the occupied jump.

The [unit-cut ledger](https://github.com/blakestone-x/math/blob/77d2aa0b4b0e0b8d2b6040609a3b7c0154a19ecb/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md)
has one diameter component containing at least two edges, one
occupied jump, and no straight-step defect. Thus
$$
 \mu(1)-20=j+1-g-i-k_A-k_C,\qquad
 4\ge j\ge g+i+k_A+k_C,\qquad g\ge1.                       \tag{1}
$$
Here the counts, apart from the total population, are unchanged
from A §1. The formula also follows by adding $3-k_A$ active
unit pairs, $4-k_C$ active-to-cut contacts, $c-g$ cuts on their
$c$ endpoints, and $b-c+j$ other unit pairs.

We record the precise transfers from A §1. Its arguments from
the cut order onward use only the path, the cuts and the order
of the top two ranks.

* The active polygon has the odd path indices on one side of
  a fixed cut and the even indices on the other, in respective
  path orders up to reflection. Distinct diameter edges are
  oriented from odd to even. The four successive turns
  $\theta_2,\ldots,\theta_5$ are in $(0,\pi/3)$ and the
  corresponding spans are
  $z_l=P_{l-1}P_{l+1}=2D\sin(\theta_l/2)<1$.
  Here and below site pairs also denote lengths. The oriented
  diameters followed by the cut vectors in crossing order and
  the reversed first diameter give total turn $\pi$. Each
  terminal diameter-to-cut angle is at least
  $\gamma=\arccos((3-D^2)/(2D))$ by exchanging heads.
  Consecutive cuts cost at least $m$ in angle, including
  when they share an endpoint. Thus
  $$
       \theta_2+\theta_3+\theta_4+\theta_5+2\gamma+m\le\pi.    \tag{2}
  $$
  Two successive turns have sum at least
  $2\arccos((1+1/D)/2)$, so A (2) gives $D<1.18$ and
  $D<1.154$ whenever $m\ge\sigma$.
* For successive turns $u,v$ the square of the three-step
  chord is $D^2-H(u,v)$, where, with $z(u)=2D\sin(u/2)$,
  $$
     H(u,v)=2z(u)z(v)\cos((u+v)/2)\ge p.                    \tag{3}
  $$
  The chord is marked exactly at equality. This function is
  strictly increasing in each argument on the stated turn box.
* The $j$ sites correspond to distinct selected pivots
  $l\in\{2,3,4,5\}$. For their two supports $P_{l-1},P_{l+1}$,
  the actual junction $X_l$ is displaced along the internal
  bisector from $P_l$ by
  $$
    f(z_l)=\sqrt{D^2-z_l^2/4}-\sqrt{1-z_l^2/4}\in(\sigma,w).
  $$
  This uses the same positive-arc and same-side argument as A;
  each support pair has only one intersection inside the pivot's
  unit disk. By (1) some such site exists, so $m<w$.
  The [active minimum test](https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/minimum-distance-rarity-supported-forests-2106/theorem.md)
  applies with $D<5/4$, no common-mate leaves, and a selected
  seam. All active separations exceed $w$, each active site
  has at most one minimum neighbor, and $i=0$ already gives
  a rare minimum. Thus $1\le i\le3$.

## 2. The short level before the boundary-cycle test

We use these local arguments of A §2, valid for the present
$b=14-i$:

* Every minimum edge inside $B$ is a side of its strictly
  convex cyclic order. Indeed the support normals at its ends
  differ in norm by at most $D+m<\sqrt3$, whereas skipped
  vertices on both sides would force both angular separations
  above $120^\circ$. Thus the count is at most $b$, and only
  the entire boundary cycle can attain $b$.
* Each $I$ site has at most three minimum neighbors in $B$,
  and sites with three are independent in the minimum graph
  on $I$. The argument uses the angular cells of the minimum
  rays and the common short arc of normals for the two clusters
  at adjacent sites of $I$. Its bound $D+3m<\sqrt3$ still
  holds: for $m<\sigma$ use $D<1.18,\ m<.18$; otherwise
  $D<1.154$ gives $p<1/3$ and $m<w<.175$.

If $m<\sigma$, no active site has a minimum neighbor by
comparison through a diameter mate. For $i=1,2$ this gives
$\mu(m)\le b+3i+\binom i2\le19$. For $i=3$ one has $b=11$.
The endpoints of any cut on a full minimum cycle would need
at least six edges along **each** arc since $5m<1$, impossible.
Thus at most ten internal $B$ edges occur. If $e$ minimum
edges lie in $I$, the vertices lacking a third contact in
$B$ cover those edges. On three vertices such a cover has
size at least $\max(0,e-1)$. Hence
$$
                \mu(m)\le10+9+e-\max(0,e-1)\le20.
$$
Consequently $\sigma\le m<w$.

Before attempting any further cycle bound, use the first
argument of A §3. Since $w<2\sigma/\sqrt3\le2m/\sqrt3$,
edges of length at most $w$ form a straight-line planar graph
on the fourteen inactive sites: a crossing would force a
diagonal of length at least $\sqrt2m$, and no edge contains
a third site. All $b$ supported sites are strictly exposed
by their support normals. Triangulation bounds the number of
such edges by $3\cdot14-3-b\le28$. Each active site contributes
at most two further edges: these rays are within $30^\circ$
of a fixed mate ray, and a pair within $30^\circ$ of each
other would have endpoints separated by less than $m$,
as in A §3. Thus at most forty pairs have length at most $w$.
Two distinct such lengths would need at least forty-two pairs.

The only short length is therefore $m$. Each selected seam
has $f(z_l)=m>\sigma$ and, by strict monotonicity, all selected
turns have one common size $x$. There are at least two of them
by (1), and
$$
                   \cos(x/2)=\frac{D^2-1+m^2}{2Dm}.           \tag{4}
$$

## 3. A strict six-edge obstruction

We claim
$$
                              m<1/6 .                         \tag{5}
$$
Otherwise $w>m\ge1/6$ gives $D>1.145$ by
$p=w^2+\sqrt3w$, and hence $\gamma>.73$. Every turn
$\theta$ has a neighboring turn in (3). Its neighbor's
span is below one, so
$$
     1.145^2-1<p<2D\theta,\qquad \theta>.13 .
$$
In (4) the right side increases with $D$ (since $m<1$) and
decreases with $m$ (since $m^2<p$). Therefore
$$
      \cos(x/2)\le\frac{1.154^2-1+(1/6)^2}{2\cdot1.154/6}
                   <\cos(.35).
$$
At least two turns exceed $.70$, so the left side of (2)
exceeds $2(.70+.13+.73)+1/6>\pi$, a contradiction.
The [rational checks](verify.py) certify the scalar margins.

A full minimum cycle on $B$ now requires at least seven
edges on each arc between the endpoints of any cut, by
the triangle inequality and (5). Yet $b\le13$. Thus there
are at most $b-1$ internal minimum pairs. In particular,
whenever $i=g=1$,
$$
                 21\le\mu(m)\le 6+(13-1)+3=21.               \tag{6}
$$
Every active site then has a minimum neighbor. This counts
all minimum pairs meeting an active site, including a possible
contact to $I$.

## 4. Transfer to the eight-length obstruction

We give the remaining dependencies explicitly. The mate
restrictions in A §3 after its equation (7) use (4),
$m<w<2m/\sqrt3$, and the diameter path only. Thus two
active sites sharing a mate cannot have the same minimum
neighbor. An internal pivot's supported minimum neighbor
is supported only by its mates, never by a cut. At a
matched pivot the turn is at most $x$, with equality
forcing a selected pivot.

Now A §4 applies: it uses (1), the monotonicity in (3),
selection of $j$ turns of size $x$, and the active saturation
in (6) when $i=g=1$. For clarity:

* If $j=2$, then $i=g=1$ and all hinges in (3) are
  marked. The turns alternate, with both unselected turns
  smaller than $x$.
* If $j=3$ there is at most one missing mark. An omitted
  end turn in $(x,x,x,y)$ must have $y\ge x$ because
  the repeated hinges are marked; strict inequality forces
  $i=g=1$ and contradicts (6) and the mate restriction.
  An internal omission gives $(x,y,x,x)$ up to reversal,
  with $y\le x$.
* If $j=4$, at least one mark is present and all turns agree.

Hence, reversing if necessary, the first two hinges are marked,
pivots 2 and 4 are selected, and the turn list is $(x,y,x,x)$
or $(x,y,x,y)$ with $0<y\le x$. Apply the geometric
construction of A §5 in full. Its scalar hypotheses
$D<1.154$, $p<1/3$, $m<.175$, (3) at equality for $x,y$,
(4), total turn below $\pi$, and $P_1P_5<1$ are all satisfied;
the last inequality is the same-side cut-lens comparison.
The unequal last-larger case supplies eight subunit lengths
in A §5.1. For alternating equal turns, at least three selected
pivots give an adjacent selected pair and hence A §5.2's
eighth length. For alternating unequal turns necessarily
$j=2$, and (6) gives distinct minimum neighbors at pivots
3 and 5. At least one is supported since $i=1$, just as
required for the last length of A §5.2. These arguments
use no population bound beyond the one unsupported site
in that last case.

In all cases we obtain eight different positive lengths below
one, contrary to the pair count. $\square$

For reproduction run the supplementary check with Python 3
and compare standard output with [replay.txt](replay.txt).
No priority or external verification claim is made.
