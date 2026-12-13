# Two diameter components and eight active vertices of a nonagon

**Theorem.** Suppose nineteen distinct planar points have exactly
nine strict convex-hull vertices and determine exactly nine distinct
distances. Suppose the diameter graph is a forest with two nontrivial
components and exactly eight endpoints of diameters. Normalize the
two largest distances to $D>1$ and $1$. If the minimum distance $m$
satisfies
$$
              m<w:=\sqrt{D^2-1/4}-\sqrt3/2 ,
$$
then at least two distinct distances occur on at most nineteen
unordered pairs each.

The proof is computer-assisted. We first cover the necessary
combinatorial data by a finite list of two-parameter distance
charts. We then exclude all parameter boxes by integer interval
arithmetic. Neither the masks nor the charts are claimed realizable.
The argument does not treat a connected nontrivial diameter graph,
or other hull sizes. For the companion case with nine active sites
see [2222](../n19-h9-two-components-nine-active-strict-2222/theorem.md).

## 1. Two rank counts

Assume the contrary. Each of the eight lengths below the diameter
occurs at least twenty times since there are just six diameter
pairs. By [1319](../rich-planar-distance-sharp-gap-1319/theorem.md),
in ascending order the lengths satisfy
$$
       1/128\le m=\lambda_1<\cdots<\lambda_8=1<D,\qquad
       \lambda_{r+1}^2\le4\lambda_r^2\quad(1\le r<8).
       \tag{1}
$$
Use the definitions and conclusions of
[2221](../strict-gap-matched-seam-geometry-2221/theorem.md) and
[its mixed theorem](../strict-gap-matched-seam-geometry-2221/mixed.md).
The hypotheses here are exactly its strict-gap setting with $a=8$.
Put $p=D^2-1,\ \sigma=D-1$. Then $D<1.2$ and
$p>m^2+\sqrt3m>1/75$. If there is a matching of four diameters,
$D<1.12$. Set $L=8$ in that case, $L=6$ otherwise. When
$m\ge\sigma$, including equality, $D\le1.16$ and
$$
                         (L-1)m<1,\qquad Lm<D.                  \tag{2}
$$
For $m<\sigma$ no active-inactive minimum edge is possible by
comparison to a diameter mate.

Let $A$ be the eight active sites, and $T$ the ninth strict
vertex. Split the eleven inactive sites into $B$ with a unit
partner, $I$ without. Every unit pair meets $A$, and by 2221 §1 each $B$
site has one or two active unit supports. Use $i_*$ for the number
of unsupported sites among the ten nonvertices. There are exactly
seven centers, the active vertices supporting at least one of the
nonvertices. A mark is a unit pair between strict vertices, thus
also counting unit pairs incident to $T$. Let $e$ count marks
and let $j$ count **nonvertices** with two supports. Then
$$
 \begin{aligned}
    i_*&\le3,\qquad i=|I|=i_*+[T\in I],\qquad b=|B|=11-i,\\
    e&\le7,\qquad 20\le \mu(1)=e+10-i_*+j .
 \end{aligned}                                                   \tag{3}
$$
In particular when $i=4$ we need $e+j\ge13$, not necessarily
seven doubles.

Let $k\ge1$ count the components (including isolates) of the
minimum graph on $B$. By the mixed theorem this graph is a union
of paths of consecutive sites in their strict convex order.
There are at most eleven sites so no cycle occurs.
Let $\ell,\tau$ be the number of edges and minimum vertex-cover
size of the minimum graph on $I$; put
$\varepsilon=e_m(A)$ and $q=e_m(A,B)$ for the indicated minimum
pair counts. Since there are at most $3i-\tau$ minimum pairs
from $I$ into $A\cup B$,
$$
               20\le\mu(m)\le\varepsilon+q+b-k+3i+\ell-\tau .
                                                                 \tag{4}
$$
On at most three vertices $\ell-\tau\le[i=3]$. On four it is
at most three: a one-vertex cover allows at most three edges, and
there are at most five edges since four planar points cannot be
equidistant. By 2221 §1, $\varepsilon\le2$; the only possible
active minima are original consecutive diameter mates which are
both leaves (sibling pairs). Thus for $i\le3$
$$
 \varepsilon+q\ge t+k,\qquad t=9-2i-[i=3],\qquad q\ge1 ,
                                                                 \tag{5}
$$
so $m\ge\sigma$. We will **not** make this deduction from (5)
for $i=4$.

## 2. Preparing the enumeration

Label the nine strict vertices in cyclic order. Write $W$ for
the active list with intermediate diameter mates removed from
each fan as in 2221 §1. All seven centers survive, and the disks
of radius one at deleted letters strictly contain the intersection
$K$ of the retained disks. We use the support order of 2222 §2
on this **active** list, with $T$ among the eleven inactive sites.
Here are the details to justify the transfer.

All eleven inactive sites lie in $K$, and the midpoint of any two
is strict in every disk. Every retained circle contributes a positive
arc. For a retained letter $Z$ take a retained diameter mate
$P$. If $Z$ is the only remaining mate of $P$, then $P$ violates
only the disk at $Z$. Otherwise take its other remaining mate $R$
and put $F=(1-l)P+lR$, $l=1-1/D$. Then $FR=1$, $FP=\sigma$,
$FZ^2=1+lRZ^2>1$, and at any other retained letter $V$,
$FV^2\le1-l+l^2 D^2<1$ by $PV\le1$ and $D(D-1)<1$.
Move the violating point toward the strict midpoint until it
enters the disk at $Z$; then all other inequalities are strict.

Each arc is connected, since each other disk cuts a short arc.
At an interior point $X$ of the arc at $U$, the direction $U-X$
strictly exposes $U$ on the retained polygon. The cyclic order
of normal directions therefore gives the same order for the arcs
as for their center letters. Each double occupies a transition
of consecutive arcs, and no gap between consecutive letters in
$W$ can occur twice, since there are at least seven positive arcs.
Consequently $j\le7$ and $e\ge3$. A common diameter mate $P$
of the endpoints $U,V$ of a used gap makes it an occupied seam;
the two are precisely the retained mates of $P$. As in 2221 §3,
the span $z=UV$ is below one: a diameter in the other component
crosses both arms, and a unit $UV$ would force both cross diagonals
with that diameter to be diameters, contrary to the component
split. A diameter $UV$ would form a triangle. The double $X_{UV}$
satisfies
$$
        PX_{UV}=F(z):=\sqrt{D^2-z^2/4}-\sqrt{1-z^2/4}<w .          \tag{6}
$$
Indeed the other circle intersection is more than $D$ from $P$.
This double lies inside triangle $PUV$, hence is not $T$.
These facts need no lower bound on $m$ relative to $\sigma$.
When $m\ge\sigma$, all occupied seams have a common span $z$
and all shifts in (6) equal $m$, by 2221 §§2–3.

One more test concerns center eligibility only. At any hull letter,
a marked neighbor strictly intermediate among rays to all diameter
and marked neighbors cannot be a center. In fact any nonvertex it
supports is within one of that letter and of all the neighbors.
Project bracketing neighbors to unit distance along their rays;
both projections still lie in the disk at the nonvertex by
convexity. The intervening unit arc is strictly inside that disk
apart from its endpoints (the two unit circles have distinct
centers and the bracketed angle is less than $\pi$). This
contradicts the asserted support.

The initial loops in [verify.py](verify.py) are as follows.

1. **Diameter lists and marks.** Enumerate increasing lists of
   six chords meeting pairwise (sharing a site or crossing), with
   exactly eight active vertices and three components counting $T$.
   This is a forest. Use the least list among cyclic relabelings and
   reversals; require $|W|\ge7$. For marks try all subsets of
   three to seven other chords, requiring that disjoint noncrossing
   chords force both crossing diagonals to be diameters for a
   diameter and a mark, and at least one diameter for two marks.
   These and the meeting test follow by strict diagonal sum.
2. **Center and double masks.** The supports of $T$ are read from
   the marks, a list of at most two retained letters; a double
   here uses a nonseam gap of $W$. Choose each seven-element
   eligible center set $C\subset W$ and each set $J$ of at least
   $10-e$ occupied gaps for nonvertex doubles. Both ends must be
   in $C$; a gap used by $T$ cannot recur. Take every $i_*$ allowed
   by (3) and $j=|J|\le10-i_*$. There is no further symmetry
   reduction in these loops.

## 3. Four unsupported sites

Here $T\in I$ and $i_*=3$. The initial enumeration gives 44
records, **including the six-double case**. Each has at least one
occupied seam. Choose one with as few leaf ends as possible. Use
the active diameter and unit pairs and this seam as seed edges.
If repeated completion of the sixth edge of a four-letter set
with five known edges reaches all 28 active pairs, use just these
seeds, with arbitrary span in (6) and no shift equality to the
minimum. These are the 40 free records. The choice by completion
only specifies which proof to use, never a reason to discard a row.

For the other four records the following data are checked explicitly
after relabeling the **eight active** vertices in cyclic order,
allowing reversal. Here $xy$ denotes the pair of letters $x,y$.

    diameters      03 04 05 15 26 37
    active marks   14 16 25 27 36 47
    doubles        01 12 23 35 56 67 07
    seams used     01 07 35

There are no sibling pairs. The matching $04,15,26,37$ gives
$D<1.12$ and $m<w<.14$.

We claim $m\ge\sigma$ in this table. Otherwise $\varepsilon=q=0$,
so (4) gives $k\le2$ since $b=7$. Denote the seven doubles by
their subscripts in the order given. Any two in one path are at
distance at most $6m$. A double on a seam at $P$ is within $w$
of $P$ by (6), so cannot share a path with a double supported
at $P$: their distance is at least $1-w>6m$. Now $X_{35}$ is
at the seam of $0$, so lies on a path different from both
$X_{01},X_{07}$. Hence there are exactly two paths, with the
latter two together. Since $X_{01}$ and $X_{07}$ are at the seams
of $5$ and $3$ respectively, $X_{56}$ and $X_{23}$ both lie
on the path of $X_{35}$. The segment of this path joining
$X_{23},X_{56}$ must run through $X_{35}$ in two steps, as the
other route contains $X_{01},X_{07}$. But supports $2,6$ form a
diameter, so the two-step separation contradicts part 4 of the
mixed theorem (its case (a) holds here even if $m<\sigma$).
This proves the claim. Use all three occupied seams in this
table with common span and shift $m$.

## 4. At most three unsupported sites

Here (5) and (2) apply. The ordering of $B$ includes $T$ whenever
supported. Put $J'$ equal to $J$ with the pair of supports of $T$
adjoined if $T$ is a double.

* Each occupied seam forces the match of its double to the pivot.
  Conversely any double matched into $A$ must be on such a seam
  by the support condition in the mixed theorem. All the assigned
  matches must be injective. Let $r$ count the forced ones. Let
  $E_0$ consist of the possible sibling minima from §1, but if
  some occupied seam is not an original sibling pair delete all
  occupied seams from $E_0$. Indeed in that case their common
  span exceeds $m$ by 2221 §3.
* Distribute $b-|J'|$ singles among the ordered list consisting
  of $C$ and the supports of $T$ (take their union). Require
  at least one nonvertex single at each center not covered by
  $J$, and count $T$ if single as a **separate** required single
  on its own circle. Try all weak compositions of the remaining
  number, allowing even surplus singles at supports outside $C$.
  On each letter read its singles in a run followed by the
  double at the departing gap if present. This gives the cyclic
  word of support lists by §2: an occupied gap has no intervening
  retained letter, even if the displayed list omits unused letters.
  We need not distinguish which position on a single run represents
  $T$. The marks at $T$ are already imposed by its support list,
  and no later test uses its position within such a run.
* Take all choices of $k$ breaks between successive positions for
  $$
           1\le k\le\min(b,\ |E_0|+r+b-|J'|-t,\ 8+|E_0|-t)
  $$
  by (5) and the injective matching bound. These are all
  possibilities for the missing minimum steps on $B$.
  Write $d(x,y)$ for the number of steps on the unbroken path
  or infinity between components (sentinel 99). If positions
  $x,y$ have supports forming a diameter require $d(x,y)>2$
  by part 4 of the mixed theorem.
* At a single allow no match or a match to any diameter mate of
  its support not already used. At forced positions require the
  specified match. A match at $x$ to $P$ and a support $P$ at $y$
  require $d(x,y)+1\ge L$. Matches at $x,y$ to the ends of an
  active mark require $d(x,y)+2\ge L$; to the ends of a diameter
  require $d(x,y)+2\ge L+1$. These follow from (2) and the
  triangle inequality.
* Try every subset of $E_0$ as the active minima satisfying (5).
  Among the chosen edges with **both** leaves matched to $B$, no
  two may share a leaf, and if any occupied seam is nonsibling no
  such edge may have its matches one unbroken step apart (2221 §3).
  Finally, if some diameter with both endpoint degrees two has
  a mark between the two other mates and both its seams occupied,
  apply 2221 §4: no occupied seam can have its ends matched one
  unbroken step apart with a common support of the two matches.

For clarity, the early capacity tests in the verifier are upper
bounds only. In particular at least $t+1-|E_0|-r$ matched singles
are needed. Their number is at most the count of available active
mates in the union of the fans after removing forced pivots.
It is also at most the sum over allocated runs of the smaller of
run length and available mates at that letter, plus all as-yet
unallocated singles. At any partial assignment even counting all
remaining candidate positions and all of $E_0$ must meet (5).
Masks for fixed diameters with the same $C,J,T$-support list
and $i$ are processed together up to the mark-dependent tests;
every original mark list is restored for those tests.

Every remaining record has an occupied seam, checked by assertion.
Its common span $z$ thus supplies $m=F(z)$. In particular the
argument included $m=\sigma$ in the tests, not a strict lower
cut on $m$.

## 5. The two-parameter charts

Retain only active letters and relabel cyclically, allowing
reversal. Take the least simultaneous image of the seed lists
of diameters, active marks, selected occupied seams and chosen
active minima. In §4 we take all occupied seams; use the §3
rules for $i=4$. All seeds are specified by $p,z$:
diameter squared $1+p$, marks $1$, spans $z^2$, and active
minimum seeds $F(z)^2$. For the free charts no minimum is seeded
and $F(z)$ is merely a realized low length (a length below one).
Every active pair other than a diameter or mark also has low
length, whether known or to be computed.

**One extra seed when useful.** When closure by known
four-point sets is incomplete, §4 sometimes supplies a further
length. Let $Y$ be a double supported at $U,V$, $X$ supported
at $U$ with $PX=m$, and suppose $XY=m$, $PU=D$, $PV=1$.
Here $XY=m$ is an actual unbroken step. We can seed $UV$ when
not already seeded, retaining **both** choices of sign.
Put $x=m^2=F(z)^2$. The tilt $t'$ between $UP,UX$ satisfies
$$
   2D\cos t'=2+p-x,\qquad 2D\sin t'=m z .
$$
The second identity follows by squaring the first and using
$p-x=2m\sqrt{1-z^2/4}$ from (6). The angle between $UX,UY$
is $2\arcsin(m/2)$, so
$$
      d=PY^2=x\left(2+\frac{p-x}{2}
                        \ \pm\ z\sqrt{1-x/4}\right).
$$
We have $0<d<1$ since $Y$ has only its two supports. Relative
to the midpoint of $PY$ the squared projection along $PY$ of
$U$ is $k'=p^2/(4d)$, that of $V$ is zero; their absolute
heights satisfy
$$
      b'=\sqrt{1-d/4},\qquad a'=\sqrt{b'^2+p/2-k'}
$$
for $V,U$ respectively. Opposite sides would give
$UV^2\ge k'+a'^2+b'^2>1$, impossible for this unmarked,
nondiameter seed. Therefore
$$
       UV^2=k'+\left(\frac{p/2-k'}{a'+b'}\right)^2 .
$$
Choose one such extra seed only when it decreases the number of
uncomputed pairs after closure (ties by the relabeled pair).
If closure is still partial, simply use fewer constraints.

**Four-point completion.** For two letters separated by squared
length $t_0$, suppose the squared lengths to them are $x,y$
from a third letter and $u,v$ from a fourth. Set
$$
 G(t_0,x,y)=\sqrt{4t_0x-(t_0+x-y)^2}.
$$
Resolving the two letters along and perpendicular to the base,
the missing squared length is
$$
 \frac{(x-y-u+v)^2+
       (G(t_0,x,y)\ \pm\ G(t_0,u,v))^2}{4t_0}.
$$
The sign is plus exactly when the missing edge crosses the base,
since all eight letters are in strict convex order. $G$ is
symmetric in $x,y$. The verifier chooses the order of these
formulas by an integer cost rule and tests up to twelve additional
quadruples for consistency; the cost never rejects a chart.

Finally for each seeded seam $U,V$ of pivot $P$, double $X$,
let $x=F(z)^2$. For each other active letter $W$ with the
three required squared lengths known, add the low squared length
$$
 XW^2=PW^2+x+
      \frac{\sqrt x}{\sqrt{D^2-z^2/4}}
          \left(\frac{UW^2+VW^2}{2}-PW^2-D^2\right).
$$
Indeed $X$ lies along the ray from $P$ to the midpoint of $UV$,
and expansion of the square gives this expression. It is low
since a double has no further unit supports. These formulas may
forget constraints but never require a formal site that need not
be present.

## 6. Interval certificate and replay

The two parameters are $p$ and the **linear** span $z$. It suffices
to use
$$
  1/128\le z\le1,\qquad
  1/75\le p\le
  \begin{cases}
    .255 &\text{with four disjoint diameters},\\
    .441 &\text{otherwise, free chart},\\
    .346 &\text{otherwise, common-minimum chart}.
  \end{cases}
$$
Indeed the respective strict upper bounds from §1 are
$.2544,.44,.3456$. All tested low squared lengths use the closed
range $[1/16384,1]$, also intersecting with the lower bound for
the squared minimum in common-minimum charts. Each evaluation of a
known edge is intersected with its previous enclosure.

Here is the palette test on any list of intervals for low squared
lengths, including the squared shift. Sort by nondecreasing upper
endpoint. Initialize $c=1$ and $R$ the first upper endpoint. For
each next $[l,h]$, while $R<l$ multiply $R$ by four and increment
$c$. Then replace $R$ by $\min(R,h)$. Reject if $c>7$ or if
$4^{8-c}R<1$ at completion. In fact in any realization the largest
rank $r$ seen so far among the processed entries, counting from
the bottom, must satisfy
$$
                       r\ge c,\qquad \lambda_r^2\le 4^{r-c}R .
$$
This holds initially. An increase of $r$ preserves the previous
bound by (1), so each forced increment of $c$ is justified by the
new lower endpoint. The upper-endpoint replacement is valid since
all entries so far have upper endpoint at most $h$. Now apply (1)
up to rank eight. This check allows arbitrary equalities and
unseen intermediate ranks.

Run the following in the packet directory with ordinary Python 3
(standard library only, assertions enabled):

```sh
python3 -IB verify.py | cmp - replay.txt
```

All interval endpoints are integers in units of $1/Q$ with
$Q=2^{36}$. Products, squares and quotients round outward by
integer floor and ceiling, with denominators asserted positive.
Square roots use integer square root on nonnegative endpoints
after rescaling, adding one unit at the top; an entirely negative
radicand or an empty intersection excludes the box. The initial
$p$ endpoints are rounded down; the upper endpoint still strictly
exceeds the required bound by the slack displayed above. If a box
is not excluded, each coordinate interval is split at its lower
dyadic-grid midpoint, keeping **both** closed halves. Both signs
for every extra seed are run. No positive tolerance or unexamined
small box is accepted: a surviving box at depth 19 would abort
with an error.

The [replay](replay.txt) finds 82 diameter orbits before the
seven-survivor requirement and 53 after it. There are 195,570
initial masks and 264,552 with a choice of unsupported count.
For $i\le3$, 546,340 records reach the final hinge test, leaving
143,866 records with full completion and 16 with partial
completion. Including the 44 records from §3 gives 143,926
records in 195 charts. Each chart row lists the active diameter,
mark, seam and minimum lists as concatenated pairs, the extra seed
if any, the free flag, record count, number of known active pairs,
box calls and maximum depth. Six charts use only 18 or 22 known
pairs, the rest 28. There are 241,587 calls, maximum depth eleven,
and **no open box**. These are counts of necessary-data tests,
not counts of placements or of solutions of the interval equations.
As every hypothetical realization would survive in some box,
this proves the theorem. $\square$
