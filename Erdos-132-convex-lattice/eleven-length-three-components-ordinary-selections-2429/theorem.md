# Three diameter components with only ordinary selections at a strict small minimum

Let $n\ge23$ distinct planar points realize exactly eleven distances.
Normalize the two largest to $D>1$ and one, and let $m$ denote the
minimum. Suppose:

* the diameter graph is a forest with exactly three nontrivial components;
* there are no unit pairs between diameter-graph isolates (no cuts);
* no isolate is at unit distance from two mates of one diameter
  vertex (no selected shared seam);
* $m<w=\sqrt{D^2-1/4}-\sqrt3/2$.

**Theorem.** Two different distances occur on at most $n$ unordered
pairs each.

These are hypotheses on the original set, including all intermediate
fan leaves. We use no assertion that a shared seam cannot be selected
in the strict range, nor an exclusion for smaller palettes.

## 1. Budget and angular scale

Suppose not. By acyclicity the diameter is rare, hence every
other distance occurs more than $n$ times. Write $p=D^2-1$ and
let $\lambda_1=m<\cdots<\lambda_9=d<\lambda_{10}=1$ be those
ten rich distances; the first nine are called low. By
[1319](../rich-planar-distance-sharp-gap-1319/theorem.md) and
[2199](../only-low-deficit-diameter-forests-2199/theorem.md),
$$
     m\ge1/512,\quad m^2\ge d^2/4^8>(1-p)/4^8,\quad
     \lambda_{i+1}\le2\lambda_i,\quad
     \lambda_2^2\le(2+\sqrt3)m^2.                              \tag{1}
$$
The exponent eight counts the steps among the nine **actual** low labels.

There is a component that is neither a star nor a bare path of
three edges. Otherwise apply
[2183](../three-diameter-stars-low-deficit-2183/theorem.md) for stars,
[2180](../three-components-one-hinge-2180/theorem.md) for one
such path and two stars or
[2172](../three-components-two-hinges-2172/theorem.md) for two
or three such paths, allowing a star as third component.
These are all-gap results in their respective scopes.
In particular there is a nonstar and it has at least four edges
if chosen as above.

### Original-order facts

Use the rolling order as in [1964 §1](../diameter-matching-support-budget-1964/theorem.md),
[2378 §1](../eleven-length-weak-no-cut-forests-separated-single-edges-2378/theorem.md)
and [2393 §1](../eleven-length-three-diameter-components-two-single-edges-2393/theorem.md).
We detail the inputs because we are not in the weak-minimum regime.
The diameter endpoints (actives) are strictly convex. Through one
half-turn the oriented diameter edges appear in order, each row
advancing in cyclic active order, with rows exchanged at the wrap.
The edges at any pivot form a consecutive fan by its support interval.
Each tree is one block with a single row advancing at each internal
step; both rows advance at a jump to the next block. There are
three jumps. At a jump $(W,R)\to(N,S)$ the active sides $WN,RS$
are low, and only $WS,NR$ may give inter-block unit marks.
Indeed the sides are consecutive, with both ends strictly on the
same side of a diameter of the third component. The diagonal
sum then rules out a side at least one. Each block pair meets at
only one jump. Similarly all mate chords are low by testing against
a diameter in another block crossing both spokes. Marks within a
block are possible only at switches of the advancing row; these
active rules use just the original-polygon marking proof, not
the number of isolates (see also
[1867](../second-distance-occupancy-defect-1867/theorem.md)).

Price a turn by $D$ times its angle, with total $\pi D$.
Each jump costs at least $2D\arctan\sqrt p\ge2\sqrt p$ since
the sum of its oriented diameter vectors has norm at most two
by exchanging heads. Each single advance costs at least its
moving chord. On a diameter path $A$–$B$–$C$–$E$ the turns
between the first and second edges and between the second and
third lie on the two consecutive fans at $B,C$. These intervals
meet just at the middle edge: the two fans are consecutive
intervals intersecting only there. Each is the short angular
interval even when leaves intervene (all mates subtend angles
at most $\pi/3$). Thus they cost at least $AC+BE$ disjointly
from the jumps. Since $AB,CE$ cross and $AE\le1$ by acyclicity,
Ptolemy gives $AC\cdot BE\ge D^2-D=pD/(D+1)$. The internal
cost is therefore at least
$$
        K=2\sqrt{pD/(D+1)},\qquad
        6\arctan\sqrt p+2\sqrt{1-1/D}\le\pi .
$$
Both terms in the angular inequality increase in $p$. At
$p=.2046$, $\sqrt p>.4523$, $D>1.0975$ and
$1-1/1.0975>.298^2$. At $t=.4523$ the rational expression
$6(t-t^3/3+t^5/5-t^7/7)+.596$ exceeds $22/7$, a contradiction
using the alternating arctangent bound. Hence $p<.2046$; the
checker relaxes this to $.205$. At least three original single
advances also occur since a block has at least four edges.

The active unit disks have common interior by the bounding-box
radius $D/\sqrt2<1$. By
[2255 §2](../fixed-diameter-polygon-second-rank-optimum-2255/theorem.md)
each isolate has at most two unit supports, and each double
support selects a side of the active polygon after suppressing
strictly intermediate mates, at most once per side. Its sides
other than the ordinary jump sides are common-mate chords.
We exclude their selection by **hypothesis**, not by comparing
the pivot distance with $m$. A measured selection sees every
other site low except for its two active unit supports.

### The original count

Let $\beta$ count blocks of at least two edges. For each such
block write its graph diameter as $t$ in edges and its number
of edges as $t+u$. Its internal single advances form $t-1$ runs:
each nonleaf pivot has a run, and the pivots form a path with
an extra extreme leaf at each end, as in 2393 §1 (for a star,
one run). Indeed intermediate fan mates are leaves, since a
second spoke from an intermediate mate could not cross both
extreme spokes. There are at most $t-2$ internal switches
giving marks. Count $b_*$ missing internal marks in all such
blocks. For jump $J$ let $b_J$ be its missing crossed marks
and $j_J$ its selected sides. A jump $F_j,A_j,B_j$ has
respectively $0,1,2$ missing marks and $j$ selections.

There are $a=2(3-\beta)+\sum(t+u+1)$ active vertices.
There are at most $6-\sum b_J+\sum(t-2)-b_*$ active unit
pairs and $n-a+\sum j_J$ further unit pairs by no cuts.
Thus, with $S_J=j_J-b_J$,
$$
            \sum_J S_J\ge1+\beta+\sum u+b_*.                 \tag{2}
$$
Only $F_2$ scores two and only $F_1,A_2$ score one.

## 2. Scope of the local exclusions and how they suffice

The following are **strict-range** verifier tests, detailed in §3.

* Case 0 excludes $F_2$ meeting a multi-edge component.
* Cases 10–13 exclude two positive jumps on opposite sides
  of a single-edge component.
* Case 1 also excludes $F_2$ facing any jump other than $B_0$
  across a single edge.

With $\beta=3$, case 0 gives total at most three, contradicting
(2). With $\beta=2$ all jumps still have score at most one.
Thus all must be positive, contrary to cases 10–13 across the
unique single edge.

With $\beta=1$ write the jumps in linear order from the sole
multi-edge block around to itself. Each end scores at most one.
A positive middle score of one forces both ends nonpositive.
A middle score of two forces both ends $B_0$ by case 1.
Therefore the sum can reach two only with **both ends
positive and the middle of score zero**. By (2) equality is
necessary and $u=b_*=0$. The tree is now a bare path of
$t\ge4$ edges with every switch marked, since the bare
three-edge path was already treated.

Only now use the supplemental tests 2–9 across a single edge.
A positive end $A_2$ cannot face a score-zero middle jump by
cases 2,3. A positive end $F_1$ cannot face $F_0,A_1,B_2$
respectively by cases 4, 5–8, 9. These are all possibilities,
giving the contradiction. No supplemental test is applied to
a tree of graph diameter three.

## 3. The strict charts

The coordinate and sector formulas used here are from
[2391 §§2–5](../eleven-length-weak-no-cut-forests-arbitrary-single-edge-runs-2391/theorem.md),
[2378 §§2–3](../eleven-length-weak-no-cut-forests-separated-single-edges-2378/theorem.md)
and [2393 §§2–3](../eleven-length-three-diameter-components-two-single-edges-2393/theorem.md)
(main `aef6063018d8855e6b974b218383e65a2c00fdc0` for 2393).
We use **no weak-minimum exclusion**. The two uses of the weak
assumption there are replaced separately: the shared selections are
excluded by the present hypothesis and every numerical lower
bound involving $w$ is removed. The chart replays are new.

### Physical admissibility

At a central single edge, at least one of the two neighboring
components is a nonstar; otherwise the three components are stars.
The two facing terminal edges have **all four mutual cross
contacts low**. Indeed their two components do meet at the third
jump, but it uses the nonstar's opposite terminal edge, disjoint
from its facing terminal edge since $t\ge3$. An active inter-block
mark would have to be at that third jump. This holds also
when the other component is a star with a pivot used on both
sides, or a single edge.

Use the full-jump notation $(W,R)\to(N,S)$ with $WS=NR=1$,
$x=WN$, $y=RS$, and $X$ selected on $WN$, after exchanging
rows if necessary. Then $p=xy$, and the directed diameter
difference has length $x+y$ by the reflected trapezoid
formula of 2391. For a general jump the difference is at least
$\sqrt{x^2+y^2+2p}$ by expansion with crossed legs at most
one. With $L(z)=\sqrt{1-z^2/4}$, a selected isolate on an
oriented side $AB$ of length $z$ is
$(A+B)/2+L(z)J(B-A)/z$ in counterclockwise polygon order,
where $J$ is the positive quarter-turn. The other intersection
misses the unit disk of an active mate, as in 2391 §2. Neither
this sign nor the following tests use the size of $m$ relative
to any pivot gap.

**Cases 0,1** are 2391 §3 in those numbers. Case 0 takes the
multi-edge block to end with $(Z,R),(W,R)$. Then $WZ=z$ is a
low mate chord and $ZN,ZS$ are low because the unique jump
between the two blocks does not use $Z$. This includes an
intermediate leaf. In case 1 orient $NS$ as the single edge.
A jump other than $B_0$ on its far side supplies an active on
a mark or a selection $Z$ at unit distance from just one
central endpoint, say $N$. Then $Z$ is low to $S,W,R$ by
the side and facing-edge rules or by exact isolate supports.
Both $X$ and the second selection $Y$ are low to $Z$ as
well. This proves the sector condition $WZ<1$ for the signed
rotation about $N$ in 2391. In both cases take at least
$n-7\ge16$ other sites, low to $X,Y$. No opposite-terminal
test is used.

**Cases 10–13** are 2378's cases 4–7 respectively. If both
jumps across a single edge are positive, ignore any redundant
selection at a fully selected full jump.

* For two full jumps use cases 10,11. With central edge $WR$
  and preceding edge $ZT$ use $z=WZ,v=RT=p/z$, and the
  second selected isolate $Y$ on $ZW$ or $TR$ respectively.
  The oriented cyclic order is $W,N,T,R,S,Z$. Reversal
  gives $z\ge x$ in case 10; reversal and row exchange send
  $(x,y,z,v)$ to $(v,z,y,x)$ in case 11, allowing $z\ge y$.
* Otherwise orient $A_2$ toward a single edge as
  $(B,F)\to(P,Q)$ with $BQ=1$, $PF<1$ and selections
  $X,Y$ on $BP,FQ$. In cases 12,13 take
  $(A,C)=(Q,P),(P,Q)$ respectively. The other positive
  jump admits a new active $Z$ with $CZ=1$ and a selected
  $T$ on $AZ$: for a full jump take the mark at the
  participating new active, and for $A_2$ use the selection
  at the marked new active. Here $ZB,ZF$ are low by the
  facing-edge rule. All unlisted contacts of $T$ are low.
  These are exactly the two sector placements in 2378's
  fourth diagram, with $W,N,R,S$ denoting $P,B,Q,F$ in
  the code.

These charts have eight anchors, require at least 15 more
sites low to $X,Y$, and allow contacts up to one to both
central actives (the central edge has no other diameter
mate). All other auxiliary contacts are relaxed to their
actual allowable rank lists or wider. In particular an
ignored selection is a permitted auxiliary. No opposite
diameter or specific tree length is imposed.

**Supplemental cases 2–9** have precisely the hypotheses
of the *local diagrams* in 2393 §2 after the count in §2
above: two single edges and a bare path of $t\ge4$, all its
switches marked. We spell out the transfer.

* In cases 2,3 an $A_2$ faces a jump of score zero. The
  latter gives a unit contact on one central endpoint by
  a mark or a selection, low to the remaining five sites
  by the facing-edge and support tests. Use the same
  $P,Q$ frame as in cases 12,13.
* With $WR$ the central single edge and $NS$ beyond it
  on the selected full jump, preceding $ZT$ gives: both
  new actives for $F_0$ (4); the new active involved both
  in a mark and a selection, and that selection, for one
  type of $A_1$ (5,6); both new actives and a selection
  for the other type (7,8); or two selections for $B_2$
  (9). In case 9 $Z,T$ are extra centers, each unit to
  its selection and low to the six other anchors by no
  marks and the facing-edge rule. The two extra centers
  are tested separately, without assuming that all
  surviving placements are jointly feasible.
* Thus seven anchors in 2–6 require 16 auxiliaries,
  eight in 7,8 require 15, and seven plus the two extra
  centers in 9 require 14 outside those nine. Each
  measured isolate has exactly its named supports and
  all auxiliaries low. Both central actives can have
  contacts at most one to them. The opposite terminal
  edge of the path is among the auxiliaries: both ends
  are low to the central edge since its meeting with
  the path is at the facing edge; both are at most one
  to all anchors since the two terminal pivots have
  graph distance $t-2\ge2$, and low to the measured
  isolates. This supplies the *actual* further diameter
  required by the nine-disjoint-label filter, with no
  fourth component. At $t=3$ the pivots are themselves
  mates and we have not used this filter.
* Case 4 retains the supplemental Q test of 2393 §2 as
  a fallback: at depth 16 if necessary use either terminal
  edge and either leaf assignment, both signs. The further
  path vertex at index two has a diameter to the near pivot
  and six low contacts, being on neither terminal edge;
  on adjoining it the opposite-terminal test is disabled
  since it might meet the far pivot at $D$.

### Costs, exact rank modification and replay

Use $G=(9818/3125)D>\pi D$. The costs below are separate
lower bounds; in particular $K$ is not additive with the
$3m$ single-advance bound. Cases 0,1 use
$x+y+4\sqrt p+K$ and also $x+y+4\sqrt p$ plus $z+2m$
in case 0 or $3m$ in case 1. In cases 10,11 use
$x+y+z+v+2\sqrt p$ plus each of $K,3m$. Cases 12,13
need no extra angular pruning. A required cost above $G$
is impossible.

For 2–9 we now have five successive path vertices
$A,B,C,E,F$ with $AE=BF=1$ by the marked switches.
The chords $r=AC,s=BE,l=CF$ obey $rs,sl\ge p/2$
by Ptolemy at each switch ($D(D-1)>p/2$).
Thus three distinct original internal turns cost at least
$r+s+l\ge s+p/s\ge2\sqrt p$. This is separate from all
three jump costs. Accordingly use
$$
\begin{array}{c|l}
2,3 &\sqrt{x^2+y^2+2p}+6\sqrt p\\
4,5,6 &x+y+z+v+4\sqrt p\\
7,8 &x+y+\sqrt{z^2+v^2+2p}+4\sqrt p\\
9 &x+y+6\sqrt p\\
9\text{ (each extra center)}&a'+6\sqrt p.
\end{array}
$$
Here the virtual side used in 5,6 is only $p$ divided by
the measured side, a lower bound by Ptolemy; substituting
this lower bound in the general jump cost gives $z+v$.
In the last line $a'$ is only one side of that jump.

The [checker](verify.cpp) uses the exact strict rank
modification of [2414 §3](../eleven-length-strict-no-cut-ordinary-selections-2414/theorem.md)
(main `775c409d05060af700eefcefe1aa2bb2c356bf05`), **not** its
four-component geometry or conclusion. In grid units
$2^{-34}$, the squared minimum lies in $[\eta,U]$ with
$\eta$ the downward-rounded maximum of $1/262144$ and
$(2-\sup D^2)/65536$, by (1), and $U$ the upward bound
on $w^2$. Use the first-stab cap $U$ including in all
auxiliary tests, next squared ratio bound $3.7321$ and
four thereafter, and allow intervening ranks when the
cap leaves the interval unstabbable by the first rank.
Append $[\eta,U]$ at the population test as a single
demand; it contains an actual rank, not necessarily an
anchor distance. Here the largest primary list has 24
slots (12,13, including the extra two-label demands).
Even with this additional demand and eight spatial
contacts it fits the 36-slot buffer.

All interval, population, two-circle and shared-bin rules
are as in 2391 §§5–6 with these changes. The continuous
[2359 order lemma](../ten-label-double-selection-order-and-shared-palette-2359/gradient.md)
used by cases 2,3,12,13 is independent of the minimum gap.
In 12,13 the two-circle frame is $Q,B$ as in 2,3; in
10,11 it is $W,S$ as in the full-jump cases. The square
$[-2,2]^2$ covers the sites in these coordinates since
$D<1.1$ and the origin is a site or within $1/2$ of one.
Use depth 17 for 0,1,7,8; 16 for 2–6,9; 15 for 10–13.

```sh
g++ -std=c++20 -O3 verify.cpp -o verify
./verify > actual.txt && diff -u replay.txt actual.txt
```

Equivalently, run `./verify i` separately for $i=0,\ldots,13$
and concatenate those outputs in increasing numerical order.
The [replay](replay.txt) has zero open boxes in every case.
In particular no case-4 box needed the supplemental Q fallback
(which would print a Q4 row); the first test there already
sufficed. This completes the strict, three-component assertion
under the stated no-cut and no-shared-selection assumptions.
