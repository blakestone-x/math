# Three measured junctions with six auxiliary sites, and a weak-gap no-cut forest reduction

## 1. Local theorem

Call a distance **low** if below one. In a finite planar set suppose
the diameter is $D>1$, every smaller distance is at most one, and
all the low distances belong to a common list
$$
  0<\lambda_1<\cdots<\lambda_7<\lambda_8=1,
  \qquad \lambda_{i+1}\le 2\lambda_i .
$$
Take six sites $B,P,K,F,Q,O$ in cyclic order inducing exactly
the three diameters $BF,PQ,KO$. Let $BP,FQ,PK$ be low. Suppose
three further distinct sites $X,Y,W$ are mutually low, within
one of all six, with unit contacts among the six exactly
$$
               X: B,P;\qquad Y:F,Q;\qquad W:P,K.
$$
Require just **six** further distinct auxiliary sites, disjoint
from those nine. Each has low distance to $X,Y,W$ and is at
distance at most one from each of the six letters. There is **no**
extra upper bound on distances between auxiliary sites: even
diameters are allowed there.

**Theorem 1.** The full pair of crossed marks $BQ=PF=1$ is
impossible. In fact neither mark is possible: **both $BQ,PF$ are low.**

This changes the seven unmeasured, mutually low sites used in
[1832](../three-diameter-three-junction-mark-obstruction-1832/theorem.md).
In particular some of the new witnesses may themselves be
diameter endpoints with mates outside the six letters. We use the
rotation chart and rank tests of that proof, with a new complete
exhaustion; the changed gates and the exact auxiliary hypotheses
are detailed below.

### Proof and reproduction

Use FULL when $BQ=PF=1$, HALF when $BQ=1$ and $PF<1$, FRONT
when $PF=1$ and $BQ<1$. For FRONT first exchange $B,P$ and
$F,Q$ and reverse the cyclic order. Thus in the chart $BQ=1$;
the order is $BPKFQO$ except in FRONT where it is $BPOFQK$,
and $W$ contacts $P,K$ except in FRONT where it contacts $B,K$.

The coordinates in [1832, Coordinates](../three-diameter-three-junction-mark-obstruction-1832/theorem.md)
apply without any auxiliary information. In detail, for two
disjoint diameters making the smaller line angle $\theta$ the
sum of suitably oriented vectors has norm $2D\cos(\theta/2)$,
at most two by the cross distances. The three gaps modulo $\pi$
therefore give $p=D^2-1\le1/3$. The six disks have interior
intersection by the midpoint of $X,Y$, not requiring any
auxiliary sites. Each letter's mate violates only that disk,
giving six positive arcs in cyclic order. Since the measured
doubles have exactly the displayed contacts, the two-circle
choices and arc order at $X,Y,W$ are the same as in 1832.
Use its parameters $a=BP,b=FQ,u=p/(ab),w=XW$, all in $(0,1]$
by Ptolemy and the measured bounds, $u=1$ in FULL by the
crossed trapezoid. As there, extend by $r=PK$ ($BK$ in FRONT)
and the signed unit chord $z$ rotating the direction $KW$
to $KO$, with $r\in[1/128,1]$, $|z|\le1$ since
$OW^2=(D-1)^2+Dz^2<1$. The lower bound follows from
$\lambda_1\ge1/128$.

The primary filter, K extension, O extension and rank-order
tests use **only** the nine measured sites. We refer to the
displayed formulas and slot list in 1832 for these unchanged
tests. Optional unit slots use a duplicate low or are skipped
if one is possible. A strictly ordered interval chain forces
increasing ranks; a squared ratio strictly above $4^k$ forces
more than $k$ ranks of advance. Neither the low-rank count
seven nor these comparisons change. In particular, the greedy
selection at the last stage still takes strictly disjoint
measured low intervals in order of earliest upper endpoint,
rejecting eight, so each selected interval represents a distinct
actual squared low value in any realization. Fewer than six,
or a nonpositive first lower bound, defers the cell test.
Only the population threshold in the cell test changes.

To see that this is sufficient, consider one realization
in a box, and call the selected values known. The three
anchors for the auxiliary test are $X,W,Y$, in that order.

* With seven known values, prescribe the two squared distances
  $s,t$ to $A=X,B'=W$. For $d=AB'$, $v=(B'-A)/d$ and
  positive quarter turn $J$, try both signs of
  $$
  A+h v\pm\sqrt{s-h^2}\,Jv,\qquad h=(d^2+s-t)/(2d).
  $$
  Each ordered choice and sign allows at most one point
  in the realization. Check low distance to the third anchor
  and low or unit to every letter; an upper bound below six
  rejects. Counting a duplicate root twice is safe.
* With six known values, allow one missing squared low value
  in $[1/16384,1]$. Use cyclic readings $A,B',C$ of the
  three anchors. With at least two known anchor distances
  use the same formula, giving the first reading priority
  and requiring the third distance missing in the other
  readings. With only the distance to $C$ known, of square
  $s$, both others are missing and equal, so use
  $$
  C-hv\pm\sqrt{s-h^2}\,Jv,\qquad
  h=(C-(A+B')/2)\cdot v .
  $$
  Distances forced missing by this prescription, or whose
  intervals admit neither a known value nor (for a letter)
  one, must meet a common missing squared value for this
  site. With all three missing allow a further one for a
  circumcenter; three distinct collinear anchors permit none.
  Each remaining choice still uses only known values to
  determine a position, hence counts at most one in any
  realization. The enclosing coordinate boxes are merged
  only if their enclosing rectangle has squared diagonal
  strictly below $1/16384$. Each merged rectangle holds at
  most one actual site since **every** distance between
  distinct auxiliary sites is at least $1/128$. No upper
  bound between them is used. This count, including the
  circumcenter allowance, must reach six.

Negative upper radicands discard choices, while anchor separation
lower bounds below $1/256$ defer testing. Clipping coordinates
to $[-2,2]$ is safe because $Q$ is the origin and all auxiliary
sites are in its unit disk. These are all uses of auxiliary
sites. In particular there is no test of the unmeasured
pairwise low palette beyond minimum separation.

The [source diff](delta.diff) from
[1832 turns.cpp](../three-diameter-three-junction-mark-obstruction-1832/turns.cpp)
(SHA-256 04e4015f9754240e4996859337362f46221c3e2b49ccdaaef69d115018908cf8)
has exactly three edits in **outside**: the six-known envelope
insertion guard changes from n<7 to n<6, its survival test from
n≥7 to n≥6, and the seven-known viable-position early return
from ++n≥7 to ++n≥6. Reaching six cannot later be reversed:
an insertion may enlarge one box, never coalesce older boxes.
All three primary modes are run.

Use GCC with assertions:
```sh
g++ -std=c++20 -O3 turns.cpp -o turns
./turns | diff -u replay.txt -
python3 -B verify.py | diff -u ledger.txt -
```

As in 1832 closed intervals use units $2^{-34}$ and signed
128-bit products, with square-root seeds corrected by integer
comparisons. Primary $a,b,u,w$ boxes bisect $[0,1]$ in each
coordinate to depth 19, retaining only $u=1$ in FULL.
At depth $i\ge7$ the $r$ extension uses $i+2$ halvings,
then $z$ uses twelve for $i<13$, otherwise $i+2$; six-known
cells are used only from $i=13$. An extension rejection
requires all trials to close. The [replay](replay.txt)
has zero open primary boxes in each of FULL, HALF and FRONT,
with 22523, 34252 and 43130 extension rejections respectively.
This proves Theorem 1.

## 2. Weak gap, no isolate-isolate unit pairs

**Theorem 2 (necessary conditions).** Consider nineteen distinct
planar sites with second-largest distance one, diameter $D$,
and minimum $m$. Suppose
$$
                   m\ge \sqrt{D^2-1/4}-\sqrt3/2 .
$$
The diameter graph, apart from isolates, consists of a tree
of graph diameter $t\ge4$ (in edges) and a star, including
the possibility of a single edge. No two isolates are at
unit distance. No hull count is assumed.

If there are not two distinct distances of multiplicity at
most nineteen, then the tree is a path on $t+1$ vertices;
the star is either a single edge or a path on three vertices.
Every isolate has a unit neighbor, there are exactly $t+2$
unit pairs between diameter endpoints and exactly twenty
unit pairs in total. All four simultaneous-jump legs and
all $t-2$ changes of single-step type described below must be
marked. The occupied ordinary transitions must be as follows:

* For a single edge, exactly two of the four are occupied.
* For a three-vertex path, both leaf-side gaps and exactly
  one of the two gaps at the pivot are occupied.

This is a reduction, not a claim that these masks are
realizable or that the remaining cases satisfy the conjecture.

### Original active and isolate ledger

Call diameter endpoints active; write $a$ for their number.
Assume failure of the two-distance conclusion. The diameter
is rare because its graph is a forest, so every other length
occurs at least twenty times. There are exactly nine distances
by the [order-nineteen reduction through 1016](https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/notes/Fathom-proof-batch-2026-12-11-1016utc.md),
and the list through one obeys Theorem 1 by
[1319](../rich-planar-distance-sharp-gap-1319/theorem.md).

Use the original diameter word and mark rule of
[1867](../second-distance-occupancy-defect-1867/theorem.md)
and [1964 §§1–3](../diameter-matching-support-budget-1964/theorem.md).
In a half-period there are two simultaneous steps, between
the two components. Delete from the word the $u$ strict
interior mates in all fans; these are leaves, and this
leaves both extreme mates at each nonleaf. The nonleaves
of the long tree form a path since they stay connected
with retained degrees two; adding the two surviving end
leaves makes a longest path. Write $\varepsilon=0$ if the
star is an edge and $1$ otherwise, so its retained path has
$2+\varepsilon$ sites. Thus
$$
                   a=t+3+\varepsilon+u .
$$
All site counts and distances below are still on the
**original** set.

Write the two end diameters of the long run as $AC$ and
$BR$. The retained star has pivot $Y$ and leaves $X,Z$,
where $X=Z$ in the edge case. By choosing the half-period
with star leaves in the first coordinate and using the
actual exchanged orientation after the wrap, the four
successive entries around the star are
$$
                (A,C),\quad (X,Y),\quad (Z,Y),\quad (B,R)
$$
(merge the equal entries). The intervening long run in the
preceding part of this list starts at $(R,B)$ and ends at
$(A,C)$. Thus in cyclic order, suppressing the internal
long-run letters, we see $A,X,[Z],B,C,Y,R$.
The two simultaneous steps give ordinary gaps and possible
crossed marks
$$
\begin{array}{c|c}
       \text{ordinary gaps} &\text{unit candidates}\\ \hline
           AX,\ CY&AY,\ CX\\
           ZB,\ YR&ZR,\ YB .
\end{array}                                                     \tag{1}
$$
No original insertion changes either simultaneous step:
each repeats the same changing coordinate within one fan.
The long run has $t-1$ alternating single steps after pruning,
expanded to $t-1$ positive constant runs before pruning.
Each of the $t-2$ changes furnishes at most one active
mark by 1867 (possibly incident to a deleted leaf), both ends
in the long component. The star run has no change. Thus on
the original set the active unit count $e$ satisfies
$e\le t+2$. In particular the four gap chords in (1) are
neither diameters nor candidate units, so are low.

The terminal diameters are an induced matching because $t\ge4$;
adding either surviving star diameter gives three independent
diameters still induced. As in Theorem 1, $D\le2/\sqrt3$.
The active unit disks therefore have intersection with interior
even with fewer than two isolates: the center of an axis-aligned
bounding box is within $D/\sqrt2<1$ of every active site.
By [2255 §2](../fixed-diameter-polygon-second-rank-optimum-2255/theorem.md)
the positive arcs are exactly the retained centers in their
cyclic order and no point in the intersection has three tight
centers. An isolate is therefore unsupported, singly supported
or double, according to the number of its active unit neighbors.
Each double occupies a transition between consecutive retained
centers, at most once per transition.

Every transition other than (1) is a seam of two diameter
mates at a common pivot. Its chord $z$ is low: the mates lie
on the same side of a diameter of the other component by
crossing both spokes; if their chord were a unit or a diameter,
strict diagonal sums would contradict the two cross-component
diagonals being at most one each. For this seam the unit-circle
intersection on the pivot's side is at distance
$$
             \sqrt{D^2-z^2/4}-\sqrt{1-z^2/4}
             <\sqrt{D^2-1/4}-\sqrt3/2
$$
from the pivot, by strict increase for $0<z<1$. The opposite
intersection is farther than one from the pivot. Hence no
double can use a seam even at equality in the minimum assumption.

Write $i$ for the number of unsupported isolates and $j$ for
the number of doubles. The no-cut hypothesis gives the exact
original unit count
$$
  20\le N=e+19-a-i+j,\qquad
  4\ge j\ge a+1-e+i\ge 2+\varepsilon+u+i .                      \tag{2}
$$
In particular $\varepsilon+u\le2$.

### Permitted witnesses and exclusions

The following are readings in the notation $B,P,K,F,Q,O$
of Theorem 1, not identifying those role names with the
labels in (1). Reversal is allowed. The last two rows are
used only for an edge, when $Z=X$.
$$
\begin{array}{c|c|c}
  \text{reading}&\text{occupied}&\text{forbidden marks}\\ \hline
  C,Y,R,A,X,B & CY,AX,YR & CX,YA\\
  R,Y,C,B,Z,A & RY,BZ,YC & RZ,YB\\
  A,X,B,C,Y,R & AX,CY,XB & AY,XC\\
  B,X,A,R,Y,C & BX,RY,XA & BY,XR
\end{array}
$$
In each reading the six letters induce exactly the three
independent diameters just described. The doubles are three
distinct actual isolates with exactly the indicated contacts,
mutually low by no cuts. For auxiliary sites take any six
of the other ten sites **not diametrically joined to a
letter**. At most two more retained long-path vertices
are forbidden (one step inward from each terminal edge;
possibly the same vertex), at most $\varepsilon$ other
retained star leaves, and at most $u$ omitted leaves.
This leaves at least $8-\varepsilon-u\ge6$. They are low to
the measured doubles: for isolates by no cuts, for active
sites because both supports of each double are already in
the six letters. They are within one of the letters by
selection, and have the original minimum separation. No
mutual low-distance condition is imposed. Thus every row
whose three gaps are occupied gives both exclusions in
that row, regardless of how many isolates are available.

For an edge, any three occupied gaps activate a row, forcing
$e\le t$, hence $j\ge4+u+i$ by (2); with all four occupied
both pairs of legs are excluded and $e\le t-2$, impossible.
Thus $j=2$ and (2) forces $u=i=0$, $e=t+2$ and $N=20$.

For a genuine star $j\ge3$. If all four are occupied, the
first two rows remove all four legs, again impossible.
Hence $j=3$, $u=i=0$, $e=t+2$ and $N=20$. Neither of
the first two rows can be active. Occupying both $Y$ gaps
would activate at least one, proving the stated necessity.
$\square$

The separate [Python diagnostic](verify.py) expands the two
possible first single-step coordinates and the locations of
all multiplicities still allowed by (2), checks the readings,
witness counts and original marks, and enumerates the rich
masks before and after the exclusions. It is not used in place
of the interval exhaustion.
