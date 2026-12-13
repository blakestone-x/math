# Connected active octagons with seven or eight retained sites: the strict minimum gap

**Theorem.** Take nineteen distinct planar points with exactly
eight strict convex-hull vertices, each a diameter endpoint, and
exactly nine distinct distances. Suppose the diameter graph on
the eight endpoints is a tree with seven or eight retained sites
(as defined below), equivalently with graph diameter six or seven.
Normalize the second-largest length to one; let $D$ denote the
diameter and $m$ the minimum. Suppose
$$
                m<w=\sqrt{D^2-1/4}-\sqrt3/2 .
$$
Then two distinct realized lengths each occur on at most nineteen
unordered pairs.

This is a computer-assisted theorem. In particular it does not
include the shorter trees. Two features of the argument are a
gain of one selected seam except when a sibling pair realizes the
minimum, and testing the distance **between** selected junctions.

## 1. Necessary data

Suppose otherwise. The seven diameter pairs already give one
rare length; each of the other eight lengths occurs at least
twenty times. Set
$$
  p=D^2-1,\qquad \sigma=D-1,\qquad p=w^2+\sqrt3w.
$$
By [1319](../rich-planar-distance-sharp-gap-1319/theorem.md)
the eight squared ranks through one ascend by factors at most
four, so $m\ge1/128$ and $p>m^2+\sqrt3m>1/75$.
Among the eight diameter endpoints, called active sites, the
unit chords are marks. There are $e\ge4$ marks by
[1411](../n19-h8-at-least-four-second-pairs-1411/theorem.md).

At each pivot discard the strictly intermediate members of its
fan of diameter mates (the cyclic order beginning just after
the pivot). Write $W$ for the cyclic list of retained sites and
$r=|W|$. Use the **pre-gap** order results of
[2248 §1](../n19-eight-hull-connected-weak-gap-2248/theorem.md):
only leaves are discarded, the retained diameter tree is a path
on $r$ letters, and there are $r-2$ internal pivots, giving the
graph-diameter equivalence. The $r-2$ gaps of $W$ between retained
mates of a common pivot are called seams; each span is below
one. The two other gaps are ordinary. The same tests yield
$e\le r-1$. If $e=7$, the unique mask is the eight-letter path
with all three-step and six-step chords marked; §3 of 2248
applies **without** a minimum-gap assumption once this mask
is reached. The alternating turns and the two six-step chords
force the regular nonagon with one missing vertex, excluded by
[2224](../regular-path-fourth-distance-rarity-2224/theorem.md)
with the other eleven sites. Thus $4\le e\le6$.

Every inactive site is within one of every site; none of the
eleven is a strict vertex, so two of them cannot form a unit
pair. Write $B$ for those having a support (active unit
neighbor), $I$ for the rest, $b=|B|=11-i,\ i=|I|$.
The positive-arc argument at the start of 2248 §2 applies:
there are three disjoint diameters so $D(D-1)<1$, and a strict
point of the active unit-disk intersection is supplied by the
midpoint of two inactive sites. The discarded disks are strict
on the retained intersection, and each retained disk contributes
a positive arc in cyclic order, without triple contacts.
Consequently the $j$ inactive sites with two supports, called
doubles, select distinct gaps of $W$ and
$$
 20\le e+b+j,\quad 9-e+i\le j\le\min(r,11-i),\quad
                    i\le4 .                                    \tag{1}
$$
At least $7-e+i\ge1$ seams are selected. For any such seam $UV$
of span $z$ with common mate $P$ and double $X$,
$$
    \sigma<PX=F(z)=\sqrt{D^2-z^2/4}-\sqrt{1-z^2/4}<w.           \tag{2}
$$
Indeed $P,X$ lie on the perpendicular bisector on the same side
of $UV$, as the farther intersection misses the unit disk about
$P$. The formula follows and $F$ increases strictly from $\sigma$
to $w$ for spans from zero to one.

Write the retained vertices in path order as $P_1,\ldots,P_r$.
As in [2218 §2](../strict-gap-connected-nonagon-single-level-2218/theorem.md)
use path edges $12,34,67$. For projective angle $\omega$ between
two edges, orient consistently and exchange heads in their vector
sum of norm $2D\cos(\omega/2)$. This is at most $D+1$ for the
first two by acyclicity, and at most two for either with the last
because no diameter joins their endpoints. Each circular projective
gap is at least its pair's smaller separation, giving
$$
              4\arccos(1/D)+2\arccos((1+1/D)/2)\le\pi .
$$
Thus $D<1.20$ (at $1.20$ the angles exceed $.584,.409$,
respectively, by the degree-six cosine lower bound). In
particular $\sigma<w<2\sigma/\sqrt3<.231$ by substitution.

Call a pair of leaves with a common mate a sibling pair.
There is at most one: each class has at most one retained leaf
and at most one site in total was discarded. The local comparisons
of [2106 §1](../minimum-distance-rarity-supported-forests-2106/theorem.md)
for a forest at $D<5/4$, **before** imposing sibling separation,
give active distances above $w$ except for siblings. Also
each active site has at most one inactive neighbor at distance
$m$ (the two rays would be less than $60^\circ$ apart by the
cone estimate in §3 below).

## 2. Below $\sigma$: a free seam

If $m<\sigma$, active-inactive minimum pairs are impossible by
comparison with a diameter mate. We invoke only the local
unsupported-layer bound of [2218 §§2–3](../strict-gap-connected-nonagon-single-level-2218/theorem.md)
through its equation (3) for $i\le3$. We give the hypothesis
check, since the nonagon theorem there does not apply as stated.

* For **every** diameter $UV$, a second diameter has both ends
  within one of both $U,V$. For a retained edge remove its two
  path indices and their immediate neighbors; at least three
  letters remain in at most two intervals, hence a path edge.
  For a discarded leaf at a pivot remove only that pivot and
  its two path neighbors. This proves the independent witness
  property used in 2218 (1): if $JU=JV=1$ and $Z$ lies in the
  convex hull of the inactive sites, then $JZ\ge\sigma$ by
  the same contraction of the witness into the three unit disks.
* Here $D<1.20,\ m<\sigma<.20$, all inactive sites are within
  one of all sites, and every support of $B$ is active.
  These are the remaining geometric hypotheses of 2218 §3.
  In particular its opposite-support argument applies to
  $B$ sites within $2m$, so any respective supports are at
  distance at most one. Their unit exposure normals therefore
  differ by at most $1+2m<\sqrt2$. As in that section the
  number of minimum neighbors in $B$ is at most two from $B$ and three from $I$; two
  members of $I$ attaining three cannot themselves be at the
  minimum. The last assertion uses just the two clusters of
  normals of width below $90^\circ$, with cross differences
  bounded by $D+3m$, not a hull count.
* Hence if $E_I$ counts minimum pairs within $I$, and $L$ is
  $3i$ minus the number from $I$ to $B$, then $E_I-L\le1$
  for $i\le3$: the nonsaturated sites form a vertex cover.
  The extra nonagon argument for a strict unsupported hull
  vertex when $i=4$ is **not** used here.

Thus for $i\le3$ the minimum multiplicity is at most
$$
               (8-r)+b+3i+1=20-r+2i\le19 ,
$$
impossible. For $i=4$, (1) forces $e=6,\ b=j=7$. At least
five seams are selected, so in any list of $r-6$ distinct seams
at least one is selected (all five if $r=7$, or all but at
most one of six if $r=8$). We use the first $r-6$ in cyclic
gap order, one chart per possible choice **of one selected
seam** in this list. Only its span $z$ is seeded in addition
to the diameters and marks. Its realized shift $F(z)$ is
strictly larger than $m$; we impose **no** equality with $m$
or with any other shift. These are the free charts.

## 3. At and above $\sigma$: saving a supported input

Assume $\sigma\le m<w$. Call any pair at most $w$ short.
There is at most one active short pair. For an active site $P$
with mate $U$ and an inactive short neighbor $Y$, write
$y=PY\in[m,w]$. Since $UY\le1$ and $w<\sqrt p$,
$$
      \cos\angle UPY\ \ge\ \frac{p+y^2}{2Dy}
        \ \ge\ \frac{p+w^2}{2Dw}
        =\sqrt{1-1/(4D^2)}>\sqrt3/2.
$$
Thus each active site has at most two inactive short neighbors:
among three, two rays are separated by at most $30^\circ$,
giving squared distance at most
$$
     (w-m)^2+4w^2\sin^2(15^\circ)<m^2
$$
by $w<2m/\sqrt3$. At **one** selected seam $UV$ use its
actual double $X$ in (2). Every inactive short neighbor of
the pivot $P$ is within $30^\circ$ of **both** $PU$ and
$PV$, hence of their internal bisector $PX$ as well (the
rays lie on the short arc, since $UV<1$). The very same
distance bound against $X$ excludes any second such neighbor.
We subtract this saving only once, obtaining at most fifteen
mixed short pairs.

The straight-line short graph on the inactive sites is plane
as $w<\sqrt2m$: crossing diagonals would give a quadrilateral
with an angle of at least $90^\circ$, and no edge can contain
a third site. Every $X\in B$ is strictly exposed among inactive
sites by the unit normal $N_X=X-U$ for a chosen support $U$,
since
$$
                    N_X\cdot(X-Y)\ge |X-Y|^2/2                 \tag{3}
$$
for every inactive $Y$. Thus triangulation gives at most
$3\cdot11-3-b=30-b$ inactive short pairs. In total there
are at most
$$
                  1+15+30-b\le39
$$
since $b\ge7$. Two short labels would need forty pairs.
Consequently $m$ is the only short label, so all selected
seams have a common span $z$ satisfying $F(z)=m$. This also
excludes the boundary $m=\sigma$ by (2).

If $i\ge1$, (1) gives **at least $8-e$ selected seams**.
Seed any $8-e$ of these with the common span $z$;
we try all such subsets of the seams. These are the base charts.

For $i=0$ we need a substitute seed. We first show that the
minimum graph within $B$ has maximum degree at most two.
Suppose some $X\in B$ has three neighbors at the minimum.
By (3) their rays from $X$ lie in the open semicircle about
$-N_X$ and are separated by at least $60^\circ$. Lift to
$0,\alpha,\lambda$ in degrees, with $60\le\alpha\le\lambda-60$
and $\lambda<180$. The normal at the middle neighbor strictly
prefers its own ray to the other two by (3), so lies between
$\alpha/2$ and $(\alpha+\lambda)/2$. But $-N_X$ lies between
$\lambda-90$ and $90$. These two directions differ by less
than $60^\circ$. Hence the middle normal differs in norm
from $N_X$ by more than $\sqrt3$, impossible since the two
supports are at most $D$ apart and $D+m<1.431$.

Now $b=11$ gives at most eleven minimum pairs inside $B$.
At most eight minimum pairs are mixed by the active cone.
Thus the required twenty force the one possible sibling pair
to realize $m$. This requires $r=7$ and an actual pair of
sibling leaves. In these sibling charts we seed that pair
with $m=F(z)$, and take any $7-e$ selected seams with the
common span $z$, again trying all choices. This argument
does not require the boundary minimum graph to be acyclic.

## 4. Verification on necessary masks

Use [verify.py](verify.py) with Python 3, standard library only:

~~~sh
python3 -IB verify.py | cmp - replay.txt
~~~

Here is the full construction of the test. It is a superset
of the required incidence data, not a realization count.

* Number the eight active sites cyclically from zero. Enumerate
  all increasing lists of seven diameters covering and connecting
  the vertices; keep one lexicographically least representative
  per dihedral orbit. Require every disjoint diameter pair to
  cross by strict diagonal sums. Form $W$ and its gaps from the
  original mate fans, keeping $r\ge7$. Try every mark set with
  at least four members on the remaining pairs. Two disjoint
  noncrossing marks require at least one diameter diagonal;
  a disjoint noncrossing mark and diameter require both.
  The sole mask with seven or more marks is checked against
  the one excluded in §1.
* For each $D$-list and mark mask generate the seam seed sets
  $S$ of §§2–3. Discard a requested sibling minimum seed if
  already marked. Seed all squared diameters, all squared
  marks, the squared span $z^2$ for each member of $S$, and
  the sibling squared minimum if required. In all modes
  $x=F(z)$ is realized and low (below one); compute it as
  $$
            x=\frac{p}{\sqrt{1+p-z^2/4}+\sqrt{1-z^2/4}} .
  $$
  In the code the variable named `m` in `one_box` holds $x^2$,
  not necessarily the squared minimum in free mode.
* The ordinary parameters are $p,z$. **Calibration:** if two
  adjacent degree-two pivots have both seam spans seeded and
  the end chord of this three-edge path is marked, the two
  turns are equal. In the crossing configuration of the two
  outer edges these angles $\theta$ have the same sense for
  the alternating edge vectors. Since
  $z=2D\sin(\theta/2)$, the unit end chord has square
  $D^2(2\cos\theta-1)^2$. Thus $p=2z^2-z^4/D^2$, and
  $z<1<D$ gives $z^2=D(D-1)=pD/(D+1)$. We can then spend
  the second parameter on any one unseeded active pair's
  linear length. Add such a seed if it increases the number
  of computable active distances, maximizing this number
  with ties broken in pair order. Every such pair is low
  since both largest levels are fully assigned.
* As in [2236 §4](../n19-h8-two-components-five-strict-profiles-2236/theorem.md),
  for squared base $t$ and squared distances $u,v$ and $l,h$
  to its ordered ends from two other active vertices, put
  $G(u,v)=\sqrt{4tu-(t+u-v)^2}$. By projection and signed
  heights the latter vertices have squared distance
  $$
       \frac{(u-v-l+h)^2+(G(u,v)\pm G(l,h))^2}{4t}.
  $$
  Use plus exactly for crossing with the base in convex order.
  Greedily choose a computable rule until none can add new
  pairs; the order affects efficiency only. Extra checks
  intersect enclosures of a single pair. Not every chart
  requires all 28 pairs.
* For each $UV\in S$ with pivot $P$, the actual junction
  $X$ has known distances $XU=XV=1,\ XP=x$. The sign in
  (2) fixes the vector
  $$
     X-P=\frac{x}{\sqrt{D^2-z^2/4}}\left(\frac{U+V}2-P\right).
  $$
  Thus when the three inputs are available we include
  $$
     XY^2=PY^2+x^2+\frac{x}{\sqrt{D^2-z^2/4}}
                \left((UY^2+VY^2)/2-PY^2-D^2\right) .          \tag{4}
  $$
  First use every other active $Y$ outside $\{U,V,P\}$:
  $XY$ is low since $X$ has just the two supports.
  Next for each other seeded junction (with distinct gap)
  apply (4) at **that** junction with $X$ as target, using
  the preceding known distances from $X$ to its pivot and
  supports. The same internal bisector sign holds there.
  This is a distance between two distinct inactive sites,
  again low. The code tests each ordered-by-pair-index
  combination when its inputs are available.

## 5. Enclosures and rank test

Use the closed ranges $1/75\le p\le .441$ and $1/128\le z\le1$
or the same linear range for the optional free chord.
All endpoints are integers in units of $2^{-36}$, rounded
outward on products, squares and divisions with checked
positive divisors. Square root uses integer square root after
rescaling, clipping a straddling radicand at zero below and
adding one unit above. The initial bounds for $p$ round
down, safe since $p<.44$ and the slack exceeds one unit.
Reject empty intersections and entirely negative radicands.
All low squared lengths are in the closed relaxation
$[1/16384,1]$. Outside free mode we also have the lower
bound $x^2$ on them; in free mode include a separate
minimum interval $[1/16384,\sigma^2]$ with the upper end
rounded outward.

Process the resulting low squared intervals in order of
increasing upper endpoint. Start with count $k=1$ and
bound $L$ the first upper endpoint. At each next interval
$[l,h]$, increment $k$ and multiply $L$ by four until
$L\ge l$, then replace $L$ by $\min(L,h)$. If $q$ is the
largest actual rank processed (minimum has rank one),
then $q\ge k$ and the squared length at $q$ is at most
$4^{q-k}L$: any increase in $q$ costs at most a factor
four per rank, so the loop cannot require $k>q$, and
clipping is sound since $h$ bounds every processed value.
Reject if $k>7$ or $4^{8-k}L<1$, since rank eight is one.

Bisect each free axis of a live box at its grid midpoint
rounded down, keeping both closed parts. A surviving box
at depth 19 would stop the program with an assertion failure.

The exact [replay](replay.txt) groups the charts by diameter
word, mark count and mode. It records the number calibrated,
number with an extra seed, box calls, maximum depth and
minimum number of computed active pairs. There are **1,485**
base charts, **215** sibling charts and **17** free charts;
of the total **1,717**, the calibration applies in 1,080,
with 149 extra seeds. They use **464,699** calls, maximum
depth **10**, with **zero** open boxes. Every hypothetical
counterexample in scope supplies a covered chart, proving
the theorem. $\square$
