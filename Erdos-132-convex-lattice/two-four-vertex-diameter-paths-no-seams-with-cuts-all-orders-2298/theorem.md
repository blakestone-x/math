# Two four-vertex diameter paths: a cut and no selected seam, all orders

Let $S$ consist of $n$ distinct points in the plane. Suppose that,
apart from isolates, its diameter graph consists of exactly two
disjoint paths of three edges each. Call the eight endpoints of
diameter pairs **active** and the isolates **inactive**. Normalize
the second-largest distinct distance to one, denote the diameter by
$D$, the minimum by $m$, and unordered multiplicities by $\mu$.
A **cut** is a unit pair of inactive sites. A **selected seam**
means an inactive site at unit distance from two distinct diameter
neighbors of a common active pivot. This definition includes all
inactive sites, whether on the hull or not.

**Theorem.** Assume there is a cut and there is no selected seam.
There are at least three distinct distances, and for the third
largest $d$ one has
$$
                 \mu(1)>n\quad\Longrightarrow\quad
                 \mu(1)=n+1,\quad\mu(d)\le n .
$$
Thus there are two distinct distances occurring at most $n$ times
each. The hypotheses imply $n\ge10$; there is no additional
order or hull-size restriction. In particular the no-seam
hypothesis holds whenever
$$
                m\ge w:=\sqrt{D^2-1/4}-\sqrt3/2 ,
$$
including equality.

This replaces a fixed-order search by three direct counts, valid
for cut lists and populations of arbitrary finite length. We reuse
the local tests and the final equal-diagonal comparison from
[2290](https://github.com/blakestone-x/math/blob/4e84825fb5e58aadab068c21625e7bebb8ece3fc/Erdos-132-convex-lattice/n19-two-four-vertex-diameter-paths-high-hull-weak-with-cuts-2290/theorem.md),
not its order-nineteen exhaustion. We make no assertion about
configurations without a cut or with a selected seam.

## 1. Saturation at the second distance

Use the original-site ledger
[1960 §§1–2](../unit-cut-diameter-component-ledger-1960/theorem.md).
A cut crosses every diameter and every disjoint unit pair.
Label the active chains on the two sides of a fixed cut, in forward
cyclic order, $0123$ and $4567$. Each path splits two and two.
The four disjoint matching diameters must join the chains in order.
All diameter cells are coordinatewise ordered by crossing, so each
additional diameter joins successive matched pairs: skipping a
matching cell would make an incomparable cell. Thus the diameter
list is
$$
  04,15,\ \text{one of }14,05;\qquad
  26,37,\ \text{one of }36,27 .
$$
Numbers written together indicate pairs. The unspecified choices
are the central edges.

There are two possible **jumps** for cuts: the opposite gaps $34,70$
(occupied by labeling) and the opposite gaps $12,56$. Write $q$
for the number occupied. Active unit pairs, or marks, occur only
in the remaining corner of each path and, if $q=1$, the legs
$16,25$. These are the switch and vacant-jump slots in 1960.
Consecutive active spans are therefore low (below one), so $d$
exists. For diameters $37,40$ the lengths $34,70,03,47$ are all
low. Their squared sum is at least $2D^2$ by the midpoint identity:
$$
                 1<D\le\sqrt2\,d,\qquad D^2<1+d^2.           \tag{1}
$$

Partition the inactive sites into the cut endpoints $C$, the
remaining unit-supported sites $E$, and the unsupported sites
$I$. Write $c=|C|,\ i=|I|$, and $g\ge q$ for the number of cut
components on $C$. There are $c-g$ cuts. Each occupied jump has
at most four **arms** (unit pairs from active to cut site), the
first cut site in each gap with the start of the opposite gap
and the last with its end. Let $f$ count missing arms out of
$4q$, and $u$ missing marks out of $6-2q$.

The closed unit disks of the actives intersect in a body $K$
with interior, by the midpoint of any two inactives. Each active
is an extreme mate in a fan, so by
[2255 §2](../fixed-diameter-polygon-second-rank-optimum-2255/theorem.md)
all eight circles provide positive arcs with no triple junction.
They follow the cyclic center order since a contact $Z$ on the
circle at $P$ gives a strictly exposing normal $P-Z$ at that
center (use the other disk inequalities). Thus every site in $E$
is a single or a double according as it has one or two unit
supports; the latter are consecutive actives. Each gap has just
one junction. Both supports of a double must be on the same side
of any cut, by crossing.

The four seams are $01,45,23,67$. In coordinates with a seam's
centers $(\pm z/2,0)$, $0<z<1$, put $h_t=\sqrt{t^2-z^2/4}$.
Reflect so its pivot is $P=(0,h_D)$. Its geometric junction
$J$ is $(0,h_1)$ since the other intersection is too far from
$P$. Hence
$$
            PJ=h_D-h_1<w,\qquad TJ<TP\le1
                 \quad\text{for every inactive }T .         \tag{2}
$$
The first inequality follows by rationalization since $z<1$,
the second since the height of $T$ is at most $h_1$. Thus
$m\ge w$ suffices to exclude selected seams. We need only their
absence from here on, not the minimum-gap bound itself.

It follows that the $j$ doubles in $E$ can use only the ordinary
slots $12,56$ at a vacant second jump. Suppose $\mu(1)>n$.
Counting separately active marks, arms, cuts and active contacts
of $E$, without counting an arm as an $E$ contact, gives
$$
 n+1\le\mu(1)=(6-2q-u)+(4q-f)+(c-g)+(n-8-c-i)+j,
$$
so
$$
        3-q+i+u+f+(g-q)\le j\le4-2q.
$$
Thus $q=g=1,\ j=2,\ i=u=f=0$ and $\mu(1)=n+1$. There are two
ordinary doubles $J_{12},J_{56}$, and every mark and arm is
present. The cut sites form nonempty ordered lists $X,Y$ in
gaps $34,70$ respectively. The cut cells run from first-first
to last-last advancing one index at each step: they are
coordinatewise ordered by crossing, no index can be skipped, and
a simultaneous advance disconnects the cut graph. Subscripts
$f,e$ will denote first and last. Thus the arms are
$7X_f,0X_e,3Y_f,4Y_e$.

## 2. Local tools for the third distance

Here we justify the precise use of
[2290 §2](https://github.com/blakestone-x/math/blob/4e84825fb5e58aadab068c21625e7bebb8ece3fc/Erdos-132-convex-lattice/n19-two-four-vertex-diameter-paths-high-hull-weak-with-cuts-2290/theorem.md#L114-L223).
Call a pair **high** if its length is at least one. Let
$$
                    H=(0,1,2,3,X,4,5,6,7,Y).
$$
This is a strict polygon by the diameter and cut disks.
Its vertices are all visible at scale one: the seam junction
covers the set by (2) and membership in $K$, and a cut partner
covers the set by inactivity. The following local tests use
only (1), (2) and the listed high pairs.

* At a pin in $H$ or $E$, every target in $H$ at $d$ immediately
  flanks the pin's consecutive high block in $H$. The blocks
  are displayed or described in §3. Use the
  [1899 acute scan](../exposed-targets-pinned-distance-degree-1899/theorem.md)
  from a diameter at an active pin and a unit otherwise.
  By (1) every $d$ ray is acute to this ray, and a visible
  intervening low target would prevent a later tie. Even for
  exterior pins the relevant sites occur in angular order:
  the ends of closed facing sides are both too near. For this
  last comparison as in 2290, at a seam or at consecutive cut
  sites use the equidistant inner pivot or common cut partner
  of radius at least one. For an active-cut side use the
  matching mate and opposite cut partner from its end cell;
  for $12,56$ use the two opposite matching mates. In these
  last cases [1963, comparison (1)](../matching-junction-locality-1963/theorem.md)
  applies since the opposite cross distances and the distance
  between witnesses are at most one. Each side is low. These
  arguments depend on no list-size bound.
* Order the unit rays at each active $v$ from its successor to
  its predecessor in the polygon angle. Distance to the
  predecessor decreases strictly, and to the successor increases
  strictly. The order is the unit extension immediately before
  the mate block, double involving the predecessor, all singles
  at $v$, double involving the successor, unit extension after
  the mate block, with absent entries omitted. In fact a
  preceding active extension sees the predecessor at $D$,
  while a preceding cut extension sees its cut predecessor at
  one; $E$ entries see these at most at one or strictly below
  one respectively. Reverse for a following extension. This is
  read from the blocks in §3 and the first and last cut cells.
  The exterior comparison places the supported rays inside the
  angle. Whenever two entries are within $d$ of a target, all
  entries strictly between are **strictly** within $d$, since
  its $d$-disk cuts a short arc of the circle.
* If a single at $v$ ties a site $T$ of $E$ at $d$, then $T$
  must be supported by the pivot of the seam incident to $v$.
  Indeed the geometric seam junction bounds the single on one
  side, by unit distance to the neighboring seam center. Use
  the active polygon angle for this bound, by the exterior test
  on $K$ with opposite mates at the ordinary sides. On the
  other side the ordinary double or actual arm bounds the
  single. This actual inactive bound is within $d$ of $T$
  since $T$ has no cut. If the geometric bound too were within
  $d$, the short-arc interpolation would preclude a tie.
  Thus (2) forces the pivot to be a unit support of $T$.

## 3. Counting with an arbitrary number of cut endpoints and singles

Write $S_v$ for the ordered list of singles at vertex $v$ and
$s=\sum_v |S_v|$. Thus $n=10+c+s$. All bounds below count only
pairs at $d$. Shift all active labels by four or reflect by
$v\mapsto3-v$ modulo eight, updating the cut lists and their
orders accordingly. These two symmetries preserve the occupied
jump and the set of allowed orientations. They are used for
representative cases, not assumed as symmetries of a realization.

The high blocks in $H$ at the active pins, in cyclic order, are

    0: Xe 4 5       1: 4 5 6       2: 5 6 7       3: 6 7 Yf
    4: Ye 0 1       5: 0 1 2       6: 1 2 3       7: 2 3 Xf

An arm at a cut vertex extends its cut interval at the appropriate
end. In what follows use the ordinary flanks of these blocks and
the unit-list monotonicity of §2.

**Inside the cut strip: at most $c-1+[c=2]$.** Count pairs with
one end in $(3,X,4)$ and the other in $(7,Y,0)$. If $c=2$ the
only available pairs are the two legs $03,47$. For $c>2$ neither
leg can tie: the two flank tests at its ends would require both
lists to be singletons. Besides the actual arms, at the first end
a pair from an active to a cut site can only be $3Y_2$ or
$7X_2$. For the first to tie, $Y_2$ must have $X_f$ as a cut
partner, by the flank at $Y_2$. For the second, $X_2$ must have
$Y_f$ as a cut partner. These require incompatible first steps.
Similarly allow just one pair at the last end.

A cut-to-cut pair not itself a cut must be a vacant cell flanking
a cut interval on each coordinate. The two adjacent occupied
cells must be coordinatewise comparable and differ by one on each
axis. The staircase between them must use the *other* corner of
this unit square. Hence these vacancies inject into turns of the
$c-2$ steps. There are at most $c-3$ turns if $c>2$, proving
the bound. This is the connected full-arm case of the local strip
count in [2210 §5](../two-diameter-stars-one-occupied-jump-2210/theorem.md).

**Remaining $H$ pairs and all $H$–$E$ pairs: at most $8+s$.**
The high-block table leaves only
$$
           06,\ 17,\ 24,\ 35;\qquad
           1X_e,\ 2Y_f,\ 5Y_e,\ 6X_f
$$
outside the strip. Indeed at a cut pin both flanks lie on the
opposite closed list or immediately outside at its ends.
The first four pairs are impossible. For $06$, in the unit list
at $1$ the ordinary double $J_{12}$ precedes $6$ and is within
$d$ of the predecessor $0$. Hence $06<d$. The other three
follow by the two symmetries.

At each active $v$, a single in $S_v$ can tie only the predecessor
or successor of $v$ in $H$, by flanking at the single. Distances
to these targets are strictly monotone on the unit list, so there
are at most two such pairs in total at a nonempty $S_v$.

Each of the eight lists also has exactly one **fallback** pair
to charge, possible only if that list is empty:

* For $S_0$ it is $1X_e$. The arm $X_e$ precedes any singles at
  $0$, each of which sees the successor $1$ at most at $d$;
  a single would force $1X_e<d$. The symmetric charges for
  $S_3,S_4,S_7$ account for $2Y_f,5Y_e,6X_f$.
* For $S_1$ it is $0J_{12}$. A single there precedes $J_{12}$
  and is within $d$ of $0$, forcing $0J_{12}<d$. The other
  charges, for $S_2,S_5,S_6$, are respectively
  $3J_{12},4J_{56},7J_{56}$. This is the full list of possible
  $H$ targets of the two doubles by flanking.

Thus each list costs at most one if empty, two otherwise, in
particular at most $1+|S_v|$.

**Inside $E$: at most three.** Apart from $J_{12}J_{56}$ we show
that at most one pair comes from each path. The single-pivot test
already confines a pair of singles to one path. A pair with one
single and one double is assigned to the single's path.

By symmetry take the first path with central edge $14$. Its
unused corner $05$ is marked. The seam pivot of $0,1$ is $4$;
that of $4,5$ is $1$. Thus two singles can tie only across
$S_1,S_4$, by testing both ends. The only possible ordinary
double against a single on the path is $J_{12}$ against
$S_4$ or $S_5$. In the unit list at $5$ the entries of $S_5$
lie strictly between $0$ and $J_{56}$, both within $d$ of
$J_{12}$. No tie to $S_5$ is possible.

It remains to count between $S_4$ and the list consisting of
$S_1$ followed by $J_{12}$. This latter list is followed by
$6$ on the unit arc at $1$. Every $S_4$ site sees $6$ and
all entries of the list within $d$, so only its **first** entry
can tie, by strict interpolation. In turn, $Y_e$ precedes
$S_4$ on the unit arc at $4$ and is within $d$ of that first
entry. Thus only the **last** member of $S_4$ can tie it.
This proves the one-pair bound for each path.

Adding the three accounts gives
$$
            \mu(d)\le c-1+[c=2]+8+s+3=n+[c=2] .
$$
Strict excess therefore requires $c=2$ and equality in all three
accounts. In particular both legs of the cut strip and the pair
of ordinary doubles have to tie:
$$
                       03=47=J_{12}J_{56}=d .
$$

## 4. Opposite jump ratios

Use exactly the equal-diagonal identity and bounds of
[2290 §4, lines 255–301](https://github.com/blakestone-x/math/blob/4e84825fb5e58aadab068c21625e7bebb8ece3fc/Erdos-132-convex-lattice/n19-two-four-vertex-diameter-paths-high-hull-weak-with-cuts-2290/theorem.md#L255-L301).
For completeness, put $p=D^2-1,\ \delta=1-d^2$ and
$F(x)=\sqrt{1-x^2/4}$. The two quadruples in cyclic order are
$3470$ and $1256$, with diagonals $D$, low opposite bases $x,y$
and the other two sides equal to $t$. The two inward unit junctions
of the bases are distance $l$ apart, where $\{t,l\}=\{1,d\}$.
The occupied jump uses $t=d$ and $l=1$ by the two forced legs
and all four arms of the unique cut. The vacant jump uses $t=1$
and $l=d$ by the marks and the forced ordinary-double tie.

In both cases the opposite bases share a perpendicular bisector,
$xy=D^2-t^2$, and the trapezoid height is
$H_0=\sqrt{t^2-(x-y)^2/4}>1/2$ by (1), so outward junctions
would be farther than one from the opposite vertices. Squaring
$l=F(x)+F(y)-H_0$ gives
$$
          \delta=xy/2-2(F(x)-l)(F(y)-l).
$$
For the occupied jump $1-F(x)<x^2/6$ and likewise at $y$,
so $\delta>4xy/9=4(p+\delta)/9$, giving $\delta/p>4/5$.
For the vacant jump
$$
           F(x)-l=\frac{x(2y-x)}{4(H_0+F(y))},
$$
and similarly at $y$. Both denominator sums exceed $\sqrt3$
and $|2y-x|,|2x-y|<2$. Thus $\delta<2xy/3=2p/3$.
This contradiction proves the theorem. $\square$

The proof is analytic. Run **python3 -IB verify.py** and compare
with [replay.txt](replay.txt) for a diagnostic of the list rules
and counts on finite words. The diagnostic is not used to
extrapolate to arbitrary orders. No claim of novelty, external
peer review or formal verification is made.
