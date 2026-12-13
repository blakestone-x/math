# Order nineteen, weak gap and no cuts: every diameter forest with at least three nontrivial components

**Theorem.** Suppose nineteen distinct planar points have a diameter
graph which is a forest with $h\ge3$ components containing edges.
Normalize the largest two distinct distances to $D>1$ and one.
Assume the minimum distance satisfies
$$
                m\ \ge\ w_*=\sqrt{D^2-1/4}-\sqrt3/2
$$
and no two diameter isolates are at distance one. Then two distinct
distances each occur on at most nineteen unordered pairs.

There is no restriction on the graph diameters of the trees, their
cyclic order, their branching, the number of isolates or the number
of convex hull vertices. The result does not cover configurations with
unit pairs of isolates (cuts), or the regime $m<w_*$.

## 1. Scope, ranks and the terminal budget

If every nontrivial component is a star (including single edges),
use the all-deficit results
[2183](https://github.com/blakestone-x/math/blob/98646d5c0b3d2833c8f6862c470c25c41f9ccef5/Erdos-132-convex-lattice/three-diameter-stars-low-deficit-2183/theorem.md)
for three components and
[2086](https://github.com/blakestone-x/math/blob/59fc024d4eab84f299e2264b81a0293bcf9553db/Erdos-132-convex-lattice/diameter-star-forests-all-deficits-2086/theorem.md)
for four or more. Thus assume at least one tree has graph diameter
at least three edges. Earlier results for mixtures of stars and
bare three-edge paths include
[2180](https://github.com/blakestone-x/math/blob/e8ded88b88912d6f212bc7fbdd890f14bc0822b2/Erdos-132-convex-lattice/three-components-one-hinge-2180/theorem.md),
[2172](https://github.com/blakestone-x/math/blob/cfc03376aee4600283ff2830d9ef5a2fedbf9905/Erdos-132-convex-lattice/three-components-two-hinges-2172/theorem.md)
and [2157](https://github.com/blakestone-x/math/blob/aba48fd0e2ff545e300c8642578a03cc3da7b5e1/Erdos-132-convex-lattice/mixed-diameter-hinges-and-stars-2157/theorem.md).
These are comparisons, **not** needed for the proof below.

Assume a counterexample. The diameter is rare by acyclicity, hence
every smaller length occurs at least twenty times. By the
[order-nineteen reduction through 1016](https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/notes/Fathom-proof-batch-2026-12-11-1016utc.md)
and [1319](../rich-planar-distance-sharp-gap-1319/theorem.md)
we have
$$
  0<\lambda_1<\cdots<\lambda_7<\lambda_8=1<D,\qquad
                  \lambda_{i+1}\le2\lambda_i\quad(1\le i\le7).
$$
Call distances below one low; all are at least $1/128$.

**Scales.** Write $p=D^2-1$. By using one diameter from each
component we have $h$ induced disjoint diameters. For each
projective direction gap $g$, the sum of the two oriented vectors
has norm $2D\cos(g/2)$; exchanging heads bounds it by two.
Thus every such gap is at least $2\psi$ for
$\psi=\arccos(1/D)=\arctan\sqrt p$. In particular
$$
 h\ge5\quad\Longrightarrow\quad
        p\le \tan^2(\pi/10)=1-2/\sqrt5<.106.                   \tag{1}
$$
For **all** $h$ here, take two disjoint diameters of the nonstar
tree and one in each of two other components. These four directions
are distinct by crossing. For a gap between edges of one component
the swapped sum is at most $D+1$ (two more diameters would form a
cycle), giving $g\ge2\tau$ with $\tau=\arccos((1+1/D)/2)$.
At least two gaps are between components, so $4(\tau+\psi)\le\pi$.
At $D=28/25$ the cosine of the sum is
$(1325-\sqrt{327\cdot159})/1568<.7<1/\sqrt2$.
Monotonicity gives
$$
                     D<1.12,\qquad p<.255 .                    \tag{2}
$$

**Actual word.** Use the rolling diameter list and active mark
rule from [1867](../second-distance-occupancy-defect-1867/theorem.md)
and [1964 §§1–3](../diameter-matching-support-budget-1964/theorem.md).
There are $a$ active sites (diameter endpoints) and $h$ cyclic
blocks of diameter edges, one per component, modulo the exchange
of coordinates after a half-period. Jump $s$ from block $s$ to
block $s+1$ advances both coordinates. It has two crossed legs
which may be active unit pairs (marks), and two ordinary sides
joining like coordinates. Ordinary sides are low, since two
components meet only once when $h\ge3$ and a cross-component
mark can only be a crossed leg at that meeting.

Write $t_s$ for the graph diameter of tree $s$ in edges. Suppress
the $u$ intermediate mates of all fans in the word, **not** in
the measurements. These are leaves. The nonleaves retain degree
two, and each component becomes a longest path of $t_s$ edges,
since the nonleaves were connected and every other vertex a leaf.
Inside each component with $t_s\ge2$, there are $t_s-1$ alternating
single advances, expanded into that many positive runs in the
actual list. Thus there are $t_s-2$ internal possible marks, one
at each change of single-step type. Each uses the actual neighboring
letters of the change, possibly intermediate mates. Different
changes have distinct central edges in their three-edge paths,
hence distinct possible marks by uniqueness of tree paths.
There is no internal position on a single edge.

Write $\beta=\#\{s:t_s\ge2\}$, $b$ for the number of missed
internal marks and $b_s$ for the number of missing legs on jump
$s$. Thus
$$
 a=\sum_s(t_s+1)+u,\qquad
 e=2h+\sum_{t_s\ge2}(t_s-2)-b-\sum_s b_s
   =a-\beta-u-b-\sum_s b_s
$$
for the original active unit count $e$. Indeed restoration of
the leaves just repeats single-advance types, changing neither
the jumps nor the number of changes.

**Double selections.** A pair of mates at one pivot is low.
They lie on the same side of a diameter of another component by
crossing both spokes, and a chord of at least one would force
the two cross-component diagonals to sum to more than two.
The active unit disks have common interior by (2), using the
center of their centers' bounding box. By
[2255 §2](../fixed-diameter-polygon-second-rank-optimum-2255/theorem.md)
the contributing arcs are the retained centers in cyclic order,
with just two tight centers at a junction. An isolate has zero,
one or two active unit supports. A double selects one side
in the retained order, at most one double per side. Except
for the ordinary sides these are pairs of mates at a pivot.
For such a pair of separation $x<1$ the near unit intersection
is at distance $\sqrt{D^2-x^2/4}-\sqrt{1-x^2/4}<w_*$ from the
pivot by strict increase with $x$, and the far one misses the
pivot disk. This excludes these selections also at equality
$m=w_*$.

Let $j_s$ count selected ordinary sides of jump $s$, $i$ count
unsupported isolates, $J=\sum j_s$, $B=\sum b_s$. The no-cut
hypothesis gives $20\le e+19-a-i+J$. Consequently
$$
 J\le19-a,\qquad J-B\ge\beta+1+u+b+i.                         \tag{3}
$$

Use state $F_j,A_j,B_j$ for $j$ selections and respectively zero,
one or two missing legs. At any jump incident to a block with
$t_s\ge2$, state $F_2$ is impossible by
[2302 Theorem 1](../n19-two-nonstar-diameter-trees-weak-no-cuts-2302/theorem.md).
Indeed take this block ending at the jump, by reversal if
necessary. Exchange coordinates to see the literal diameters
$(Z,R),(W,R),(N,S)$ around the jump, with $W$ the terminal leaf.
The active letters are cyclically $W,N,R,S,Z$, $Z$ may itself
be an inserted leaf, $WZ$ is low, $ZN,ZS\le1$ across components.
Both crossed legs are unit and the two actual doubles have
only their stated supports and are mutually low. All twelve
other sites are admitted by the exact local theorem.

At a block with $t_s\ge3$, let $f_s$ count its ends incident
to state $F_1$. An end of this kind either has an intermediate
mate at its terminal pivot or its first change inwards lacks
the internal mark, by
[2309 §2](../three-diameter-one-selected-full-jump-obstruction-2309/theorem.md).
This is the literal marked three-edge path test, in both
orientations, not a test on the pruned marks. The two terminal
pivots are distinct, and for $t_s\ge4$ the first and last changes
are distinct. For $t_s=3$ there is just one change, so do not
charge it twice. Hence
$$
 C=\sum_{t_s=3}\min(1,f_s)+\sum_{t_s\ge4}f_s\le u+b,\qquad
 J-B\ge\beta+1+\max(C,u).                                      \tag{4}
$$
No such end cost is claimed at a two-edge tree.

## 2. A single-edge block and its neighboring jumps

The local restrictions below concern **two consecutive jumps
through a single-edge component**. Use oriented diameters
$(Z,T),(W,R),(N,S)$ in three consecutive blocks, the middle
edge being the single one. The six letters have cyclic order
$W,N,T,R,S,Z$ up to reversal and induce exactly these diameters.
The four pairs between the outer edges are all low. For $h>3$
their blocks are nonadjacent. For $h=3$ at least one of those
blocks is a nonstar; its two terminal edges are disjoint since
$t_s\ge3$, so the third jump cannot mark any pair between the
two measured outer edges.

* **Triple rule.** If $u\le2$ and the two jumps have three or
  four selections, a jump with two selections must have both
  legs missing. Indeed if $ZW,TR,WN$ are selected, use the
  reading $Z,W,N,T,R,S$ in the roles of
  [2291 Theorem 1](../six-auxiliary-sites-three-diameter-full-legs-and-weak-no-cut-forests-2291/theorem.md),
  excluding $ZR,TW$. For $ZW,TR,RS$ start at $T$; for a doubled
  right side reverse and start at $N$ or $S$. The three doubles
  are mutually low with exactly the displayed unit supports.
  Out of the ten remaining sites, exclude all diameter mates of
  any of the six. There are at most two further retained mates
  (one inward at each outer terminal) and $u$ omitted leaves.
  This leaves at least six sites. All have low distance to the
  three doubles by exact contacts and no cuts; their mutual
  distances need not be low. If $u>2$, simply skip the rule.
* **FH.** An $F_2$ cannot be next to any jump having a mark.
* **HF.** An $A_2$ cannot be next to a full jump.
* **TWO.** Two full jumps cannot each have a selection.
* **FF**, if $h\ge5$: two full jumps cannot have even one
  selection between them.
* **LAST**, if $h\ge5$: if the right jump is full and has
  a selection and the left jump selects $WZ$, then $RZ$ is
  not low. Use also with rows exchanged or reading reversed.

Here and below length bounds in (1) and (2) are upper bounds
for the entire set, **not** deductions from three measured
diameters alone. The last five restrictions are certified next.

## 3. Expanded chart domains and the two-selection test

We use the coordinate derivations and measured slots of
[2319 §§2–4](../n19-weak-no-cut-long-trees-arbitrary-edge-runs-2319/theorem.md),
not its group inequality or global hypotheses. In particular its
number of consecutive single edges is not used as a scale bound.
All interval charts are replayed in [turns.cpp](turns.cpp).
The only local order information needed there was precisely
the order and low outer pairs at the start of §2. Each of its
two-double charts uses the exact contacts and low mutual
distance of the doubles. In each instance all unmeasured sites
are permitted both upper ranks as well as the seven lows.

Here are the chart transfers explicitly. Write $L(x)=\sqrt{1-x^2/4}$
and $\mathcal J$ for the positive quarter-turn. For a right full
jump put
$$
 x=WN,\quad y=RS,\quad p=xy,\quad H=L(x-y),\quad a_0=(x+y)/2,
 \qquad W,N=(\mp x/2,0),\quad R,S=(\pm y/2,H).
$$
For $RZ=1$ put $z=WZ$, $w=p/z$ and
$$
 E=((z+w)(R-W)/2+L(z-w)\mathcal J(R-W))/D^2,\qquad Z=W+zE.
$$
Here $w\le RT\le1$ by Ptolemy; if $WT=1$ also, $w=RT$ and
$T=R-wE$. These identities use only $W,N,T,R,S,Z$ as above.

* **FH** takes $WN,RS$ selected and $RZ=1$ (exchange rows to
  choose the marked leg). This is 2319 FH with the $p$ cap
  enlarged from $.172$ to $.255$ by (2).
* **HF** takes the two selections on the half-marked jump and
  the full neighbor on its other side. Use the 2319 HF reading
  $B,P,K,F,Q,O$ with $BP,FQ$ selected and $BQ=1$, $PF$ low,
  after reversal or exchanging rows. The letters here are
  $Z,W,N,T,R,S$ in order when $ZR$ is the unit mark. The full
  step gives $PK\cdot QO=p$. Use the same four-parameter chart,
  again with $p\le.255$ instead of $.172$.
* **FF** places the selected side at $WN$ by the same two
  symmetries. Apply (1). For the additional 2319 FF test
  $$D\big(HL(z-w)-a_0(z+w)/2\big)\ge\sqrt p(3-p),$$
  take one diameter from **each** component including the three
  measured. The two measured angular gaps are consecutive in
  this induced matching: oriented disjoint chords with ends in
  corresponding cyclic order turn positively by crossing, and
  the measured edges are terminal on the indicated sides.
  At least three other gaps remain, each at least $2\psi$.
  Thus the sum of the two half-gaps is at most $\pi/2-3\psi$,
  which proves the same test. No second terminal edge in a short
  tree is required.
* **LAST** uses 2319 LAST for each selection at $WN$ or $RS$,
  with $WZ$ selected and $RZ$ low, increasing the cap from
  $.072$ to $.106$ by (1). In particular for $c=WZ$ the angle
  $\gamma=\angle RWZ$ satisfies
  $\cos\gamma\ge(p+c^2)/(2Dc)>c/2$. The unit ray from $W$
  to the double on $WZ$ is clockwise from $WZ$ by
  $\arccos(c/2)>\gamma$, hence clockwise from $WR$.
  The other choice misses the unit disk of $R$.
  This checks the sign of the angular variable without any
  restriction on the lengths of the outer components.

**TWO** is a separate chart at $p\le.255$. Take one right
selection at $WN$ by exchanging rows and its point
$X=(0,L(x))$. Both jumps are full. One left selection gives
$$
 Y=\begin{cases}
 (W+Z)/2-L(z)\mathcal JE,& WZ\text{ selected (mode 1)},\\
 (R+T)/2+L(w)\mathcal JE,& TR\text{ selected (mode 2)}.
 \end{cases}
$$
Indeed the ordered sides $ZW,TR$ have directions $-E,E$,
respectively, and the selected contacts are the left
intersections. Equivalently the wrong choices lie farther
than one from the opposite row of the corresponding full
trapezoid, whose height is $L(z-w)\ge\sqrt3/2$.
These two modes include both orientations of either jump.
Use the eleven squared low slots of FF
$$
 WN,RS,WZ,XR,XZ,XT,ZN,ZS,TN,TS,RT,
$$
then $XY,YN,YS$ and $YR$ in mode 1 or $YW$ in mode 2.
The three population anchors are $X,T,Z$; the five other
measured sites are $W,N,R,S,Y$. Exactly eleven sites remain.
No condition involving the unmeasured arms of a tree was
imposed.

### Exact replay

The checker uses the following closed domains and depths,
in the notation of 2319. Let $I=[1/128,1]$. An extra axis,
when present, is bisected $d+1$ times at primary depth $d$
on every branch still requiring it.

| test | cap on $p$ | primary domain | maximum depth | extra axis and start | sites needed |
|---|---:|---|---:|---|---:|
| TWO, both modes | .255 | $I^3$ | 16 | none | 11 |
| FF | .106 | $I^3$ | 14 | none | 12 |
| FH | .255 | $I^3$ | 15 | none | 12 |
| HF | .255 | $I^2\times[0,1]$ | 15 | $PK\in I$, 6 | 11 |
| LAST, both modes | .106 | $I^2\times[0,1]$ | 17 | $WZ\in I$, 7 | 12 |

The FF test is unchanged from 2319. FH, HF and LAST have
the same measured slots and anchors there, with the cap and
depth choices in this table. TWO uses $x,y,z$ and the stated
fifteen slots, with the same test as FF for $w\in I$, but
**not** its additional angular inequality. There is no test
based on the cut or no-cut status of unmeasured pairs in
any population calculation.

For clarity, the filters of
[2309 §1](../three-diameter-one-selected-full-jump-obstruction-2309/theorem.md)
use low squares in $[1/16384,1]$; strict interval separation
forces a rank increase, and a squared ratio strictly exceeding
$4^j$ forces at least $j+1$ steps. Seven steps are impossible.
The population test extracts disjoint low intervals in order
of earliest upper endpoint. Seven known lows together with
$1,D^2$ allow circle intersections about the first two anchors
for each pair of ranks and sign. Six known lows leave one
unknown low rank; use all anchor pairs having known distances,
the perpendicular bisector if two distances are missing, and
a circumcenter allowance if all three are missing. Each
site must accommodate its forced missing distances with one
common square, and enclosing rectangles merged at diagonal
strictly below $1/128$ have capacity one. No bound is used with
fewer known lows. For charts without an extra axis start this
test at depth eight; with an extra axis test at its end. The
six-known case is deferred to depth ten. All operations are
outward interval bounds in units of $2^{-34}$ with signed
128-bit products and integer-corrected roots, as in 2309.

## 4. Whole cyclic enumeration

[verify.py](verify.py) represents a component by
$T_s=\min(4,t_s)$. Rotate a maximum to the front; it is at
least three. Try every word of length $3$ through $8$ in
these four symbols with that convention, and $0\le u\le19$.
There cannot be more components since a nonstar gives
$a\ge 2h+2$. For $T_s=4$ allow the true tree to be longer
without increasing the count used for pruning:
$$
        C_0=19-\sum_s(T_s+1)-u\ \ge\ 19-a\ \ge J .
$$
The mark demand (3) is independent of the length beyond
four. Start only if $C_0\ge\beta+u+1$.

For each jump try all nine states, rejecting partial words
with $J>C_0$ or $C_0-B<\beta+u+1$ (using partial $J,B$).
Apply 2302 to both incident blocks and the tests in §2 to
the two states around each single edge. The first block need
not have the latter tests since it is not a single edge.
The final jump still checks its actual endpoints modulo $h$.
Compute (4) on both ends of every eligible block cyclically.
Finally apply LAST at $h\ge5$ as follows: if a jump between
two single edges has a selection and a missing leg, and
both neighboring jumps are $F_1$, choose a selected side of
that middle jump. A missing crossed leg has one endpoint
on that side; name it $Z$, and the other endpoint of the
selected side $W$. Then $RZ$ is low where $R$ is the mate
of $W$. Read toward the neighboring $F_1$ through $WR$.
This is excluded by LAST in one of its two modes.

Here are the counts of starting pairs (word, $u$) in the
nonstar sweep. They count necessary masks, not configurations.
The two middle columns distinguish $u=0$ and $u>0$; all
final counts are zero.

| block types | consecutive single edges somewhere | $u=0$ | $u>0$ | open |
|---|---|---:|---:|---:|
| only 1,4 with a 4 | no | 4 | 5 | 0 |
| only 1,4 with a 4 | yes | 11 | 12 | 0 |
| 4 and at least one 2 or 3 | no | 36 | 23 | 0 |
| 4 and at least one 2 or 3 | yes | 20 | 10 | 0 |
| at most 3 with a 3 | no | 35 | 32 | 0 |
| at most 3 with a 3 | yes | 36 | 26 | 0 |

In particular the last two rows include all mixtures of
short trees with inserted leaves, not only bare hinges.

Use GCC C++20 with assertions enabled and Python 3:
```sh
g++ -std=c++20 -O3 turns.cpp -o turns
./turns | diff -u replay.txt -
python3 -B verify.py | diff -u ledger.txt -
```
The [interval replay](replay.txt) has zero open leaves in each
of seven runs. In the [word ledger](ledger.txt) the intermediate
counts are prefix rejections in test order, not disjoint
classes of realized configurations. There are $250$ starting
pairs and no surviving word. This contradicts (3)–(4) and
proves the theorem. $\square$
