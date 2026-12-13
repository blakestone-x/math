# Ten labels and two diameter components, with no cuts

**Theorem.** Let $n\ge21$ distinct planar sites realize at most
ten different distances, the largest two scaled to $D>1$ and one.
Assume the diameter graph has exactly two nontrivial components,
no two of its isolates are at unit distance, and the minimum
distance satisfies
$$
                m\ge\sqrt{D^2-\tfrac14}-\sqrt3/2.
$$
Then two distinct distances each occur at most $n$ times
on unordered pairs. At $n=21,22$ the ten-label assumption
can be dropped.

There is no hull hypothesis. The proof closes a necessary
reduction by using two local obstructions on the longer paths
and a population-free finite upper bound on the shortest one.
It does not treat cuts or the strict opposite minimum inequality.

## 1. What the reduction supplies

Suppose there are not two such rare distances. Apply
[2342](../ten-label-two-component-diameter-forest-reduction-2342/theorem.md)
(commit 395abad3825d0997b9e22b1c068e91341312d59a),
whose initial hypotheses are exactly those of our first assertion.
It is essential that this result concerns the **original** sites,
not just the graph after deleting intermediate leaves. It supplies
all of the following:

* The diameter graph off its isolates is a bare path $P_0,\ldots,P_t$
  with $t\ge4$ edges and a disjoint edge $NS$. In particular the
  diameter is rare, so the third distance $d$ occurs at least $n+1$
  times. We have $1-d^2<D^2-1\le1/3$, hence $d^2>2/3$ and
  $D^2<1+d^2$. Below one (called low) all lengths fit the common list
  $0<\lambda_1<\cdots<\lambda_8=d<\lambda_9=1$ with
  $\lambda_{i+1}\le2\lambda_i$. Any padding goes below the minimum.
* In the rolling order there are two jumps. Each involves one terminal
  path edge and $NS$. At a jump from an ordered diameter $(W,R)$
  to $(N,S)$ the ordinary sides are $WN,RS$; the crossed legs are
  $WS,NR$. Either both legs are unit and exactly one side is selected
  (type $F_1$), or exactly one leg is unit and both sides are selected
  (type $A_2$). A selection is an actual isolate supported at unit
  distance by both ends. The remaining active units are exactly
  $P_iP_{i+3}$ for all valid $i$; active means a diameter endpoint.
* All isolates have one or two unit supports. The doubles are exactly
  the selections, one per selected side. All other isolate pairs
  with actives are low, as are all isolate-isolate pairs.

Thus stars or branched trees are not being subsumed into a path
calculation. Their elimination and the decoration and scale conditions
above are precisely the input from 2342.

## 2. The long end

Suppose $t\ge5$. Four disjoint diameters are
$P_0P_1,P_2P_3,P_4P_5,NS$. Their direction gaps on the projective
circle sum to $\pi$. For a gap $g$ orient the vectors to make
angle $g$. Exchanging their heads gives two lengths whose sum is
at least $2D\cos(g/2)$ by vector addition. At most one is a diameter
by acyclicity; neither is a diameter across components. Thus each gap
is at least $2\tau$, and the two incident with $NS$ are each at least
$2\psi$, where
$$
        \tau=\arccos((1+1/D)/2),\qquad \psi=\arccos(1/D).
$$
In particular $\tau+\psi\le\pi/4$. At $D=28/25$ the cosine of
that sum is $(1325-\sqrt{159\cdot327})/1568<7/10$, so by
monotonicity $D<28/25$, giving $D^2-1<.255$.

Take $W=P_t,R=P_{t-1},Z=P_{t-2},V=P_{t-3}$. Label $N,S$ and
choose the rows so the consecutive diameters are
$(Z,V),(Z,R),(W,R),(N,S)$. Reading the two rows of the active
polygon and ignoring the other vertices gives the strict convex order
$W,N,V,R,S,Z$ up to reversal. The opposite jump uses $P_0P_1$.
Even at $t=5$, $Z=P_3,V=P_2$, so neither is an endpoint of
that other jump. Thus among these six sites the only diameters are
$WR,RZ,ZV,NS$, the unit $WV$ is present, $WZ,RV$ are low and
$Z,V$ are low to both $N,S$. Only the stated crossed legs
can supply additional units.

For $F_1$, let $X$ be the isolate selecting either $WN$ or $RS$.
The seven sites have exactly the measurements in
[2352](../ten-label-one-selected-marked-run-2352/theorem.md)
(commit beab8072fbdff39f633471fe032699f9dfc0826c), including
both unit crossed legs. All $n-7\ge14$ other sites are low to $X$
by the support statement and absence of cuts. This is impossible.

For $A_2$ take $(B,P,F,Q)=(W,N,R,S)$ if $WS=1$, and
$(N,W,S,R)$ if $NR=1$, the latter reversing the cyclic orientation.
Write $X,Y$ for the selections on $BP,FQ$. These six have
$BF=PQ=D$, $BQ=XB=XP=YF=YQ=1$ and all other distances low,
including $PF$ and $XY$. Every remaining site is low to $X,Y$.
This is the one-leg setting of
[2359](../ten-label-double-selection-order-and-shared-palette-2359/theorem.md)
(commit 6ae3beb91a275bf4639ca803d295f9f058bd1909).
If $BP\ne FQ$ we have $n-6\ge15$ auxiliaries. For equality take
$V$ as the seventh site of that lemma (not our path label $Z$):
its only unit to the six is to $W$, and its other five distances
are low. This leaves $n-7\ge14$ auxiliaries. Both cases are excluded.

## 3. The four-edge path, with no bound on the population of an arc

Now $t=4$. The preceding seventh-site argument cannot simply be
reused, as $V=P_1$ belongs to the other terminal edge. Instead use
the necessary local tests of
[2346 §3](../n21-long-diameter-tree-and-edge-weak-no-cuts-2346/theorem.md)
(commit dd4fd9a9fa8def89c3efe6708b7281a7346d343f).
We use neither its 21-site conclusion nor its population budget.
Here is the transfer and the complete list of tests used.

The active order, consecutive low sides, terminal jump patterns,
strict convexity, unit-disk intersection and its ordered support arcs
are as in 2342. The exterior and junction comparisons of 2346 §3
use just this local data: a seam between consecutive mates has the
common mate as controller; an ordinary side at a two-leg jump has
the two opposite endpoints. Both ends at a one-leg jump are actual
selections, for which that proof uses all four jump endpoints.
In particular there is no virtual one-leg comparison. The proof
by removing supports or inserting an exterior junction keeps the
four controlling actives, and does not require any prescribed
number of other vertices. Its visibility construction uses degree
at most two, $D(D-1)<1$ and the midpoint of two distinct isolates
(strictly within one of every site); there are $n-7\ge14$ isolates.
The acute scan uses $D^2<1+d^2$. Thus every hypothesis of these
local comparisons holds on the original set.

On each open unit-support arc retain just its first and last
single, retaining a sole single once. This loses **no** original
$d$ pair: if a deleted single $X$ had $XY=d$, then $Y$ is not
the center of that arc and is within $d$ of each retained bracket,
even in case of coincidence. Indeed each bracket has this center
as its only unit support, is not active, and has no unit isolate
partner. The arc has span less than $\pi$ by containment in
a unit disk of another active center. In coordinates centered at
the support, a unit vector $u$ within $d$ of $Y$ satisfies
$2u\cdot Y\ge1+|Y|^2-d^2>0$. The short arc between the brackets
satisfies the strict inequality in its interior, by normalizing
their proper convex combinations. This contradicts $XY=d$ even
if $Y$ too was to be deleted. We do not identify any two sites
or recompute ranks. All retained pairs still have their original
lengths, so all original $d$ pairs remain distinct.

Count eligible pairs on these compressed lists, using high to
mean length one or $D$:

1. For each pin the possible active targets at $d$ are the two
   flanks immediately outside its block of high active targets.
   Require both tests on active-active pairs.
2. A double has the controllers of its side. A single uses the
   union of the controllers of its **unselected** arc ends.
   A pair of isolates at $d$ requires each to have a support
   among the other's controllers.
3. At each active the unit row in order from the successor ray
   toward the predecessor ray consists of the active unit at
   diameter from the predecessor, preceding selected junction,
   ordered singles, following selected junction, and active unit
   at diameter from the successor, skipping absent entries.
   In every row containing $X$ erase all entries high to $Y$.
   For $XY=d$ the surviving $X$ is first or last, necessarily
   first if $Y$ is the predecessor and last if the successor.
   Coincidence is not high. Require the reverse tests as well.

These are exactly the three necessary conditions proved in 2346 §3.
The first two use unchanged active blocks, supports, and selections;
the last remains necessary when intermediate row entries are deleted.
No sufficiency or simultaneous realizability of the eligible pairs
is presumed.

## 4. Exhaustive certificate

The [checker](verify.cpp) specializes the rolling rows in 2346 §4
to $t=4$, removing the population restriction altogether. Label the
path $0,\ldots,4$ and the other edge $5,6$. Start with $(0,1)$
or $(1,0)$, replacing the earlier endpoint successively at each
advance, then take $(5,6)$ and return to the exchanged initial
entry. Reading the rows in succession without repeated entries
supplies the cyclic active list. At each jump use mode 0 or 1
for $F_1$ selecting that row, or mode $2+j$ for $A_2$ omitting
the crossed unit leaving row $j$ ($j=0,1$).
Thus either orientation and either pattern of missing legs at
the endpoints of the separate edge are allowed.

All $3^7$ assignments of zero, one or two retained singles to
the seven arcs are tested, even if no original allocation would
give that assignment. There are at most $7+4+14=25$ retained sites.
In the code, fl gives active flanks, ct gives controllers, high
is the symmetric high relation, and ok tests all row positions
against high erasures using before/after masks. Count each surviving
unordered pair once. For each of the two starts the maxima with
first and second jump modes indexing rows and columns are
$$
  \begin{pmatrix}
 14&14&16&16\\
 14&14&16&16\\
 16&16&19&18\\
 16&16&18&19
 \end{pmatrix}.
$$
Thus the $2\cdot4^2\cdot3^7=69\,984$ masks bound the original
third-distance multiplicity by $19<n+1$, a contradiction.
Reproduce with GCC and assertions enabled:

```
g++ -std=c++20 -O3 verify.cpp -o verify
./verify | diff -u replay.txt -
```

Each [output](replay.txt) line gives start, two modes, allocations,
maximum eligible pairs and count reaching 22.

Finally, in any counterexample with two nontrivial components the
diameter is rare (also by
[2199](../only-low-deficit-diameter-forests-2199/theorem.md)),
and accounts for at least two pairs. Eleven or more distinct labels
would cost at least $2+10(n+1)$ pairs, exceeding $\binom n2$ at
both 21 and 22. This proves the stated corollary only at these
two orders; the larger-order assertion retains the ten-label bound.
