# A long diameter tree and a single edge at order twenty-one

Let 21 distinct points in the plane have two largest distinct
distances $D>1$ and one, and minimum distance
$$
             m\ge w=\sqrt{D^2-1/4}-\sqrt3/2.
$$
Suppose the diameter graph outside its isolates is a tree
of graph diameter $t\ge4$ **in edges**, and a single edge.
Assume no unit pair of diameter isolates (no cuts).

**Theorem.** Two distinct distances each occur at most 21 times
on unordered pairs.

This proof uses the [two-component reduction 2342](../ten-label-two-component-diameter-forest-reduction-2342/theorem.md)
and, in particular, the public local chart
[2341](../ten-label-full-diameter-jump-obstruction-2341/theorem.md).
We do not assume anything about hull size, equal angles, or
the occupancy of unit-support arcs before the reduction.
The census uses twenty-one sites, not a subset application
of a smaller-order rarity theorem.

## 1. Reduction and the length cutoff

Suppose not. The diameter is rare, so every other distance
is rich (occurs on at least 22 pairs). There are at most ten
distinct distances in all, since $10\cdot22>210$. Apply
2342, including its notation. The tree is the **original**
bare path $P_0,\ldots,P_t$. All pairs three path steps apart
are unit. The two jumps to and from the edge are each of
one of these forms:

* both crossed legs are unit and one ordinary side is selected;
* one crossed leg is unit and both ordinary sides are selected.

There are no other active units. Each selection is the actual
unit junction of the endpoints of that side. The only other
isolates are singles with one active unit support. In particular
all isolates are on the boundary of the intersection $K$ of
active unit disks. We have
$$
     D^2\le4/3,\qquad 1>d^2>2-D^2\ge2/3,\qquad D^2<1+d^2,
$$
where $d$ is the third length. All low distances (below one)
fit a list of eight low labels and a final label one, with
each term at most twice its predecessor.

For exactly ten distinct distances, the pair count gives
$(t+1)+9\cdot22\le210$, so $t\le11$. Here is a direct check
excluding $t\ge12$ also for fewer labels. In this paragraph
there are at most seven low labels, padded below as in 2342.
Use the terminal and edge entries $(A,C),(X,Y),(B,R)$ with the
other occurrence of the long initial edge $(R,B)$; the six
letters occur in order $A,X,B,C,Y,R$. They induce just the
three diameters $AC,XY,BR$. If one jump selects both sides,
the other selects at least one. The readings for
[2291, Theorem 1](../six-auxiliary-sites-three-diameter-full-legs-and-weak-no-cut-forests-2291/theorem.md)
are as follows:
$$
\begin{array}{c|c|c}
 \text{cyclic reading or reversal}&\text{selections}&\text{forced low}\\\hline
 C,Y,R,A,X,B & CY,AX,YR & CX,YA\\
 R,Y,C,B,X,A & RY,BX,YC & RX,YB\\
 A,X,B,C,Y,R & AX,CY,XB & AY,XC\\
 B,X,A,R,Y,C & BX,RY,XA & BY,XR
\end{array}
$$
The sides are low; the three junctions have exactly the
displayed supports and are mutually low. Outside these nine,
omit the two inward neighbors of the terminal edges. At
least ten sites remain, each at most one from the six
letters and low to all three junctions; take any six.
The conclusion contradicts a unit leg on the double-selected
jump. Thus each jump has both legs unit. Use a terminal
three-edge run $W,R,Z,V$ of the long path and the edge
$N,S$, with successive entries $(Z,V),(Z,R),(W,R),(N,S)$.
The cyclic order on them is $W,N,V,R,S,Z$ up to reflection,
the diameters are $WR,RZ,ZV,NS$ and the units $WS,NR,WV$.
In particular $Z,V$ are off the other terminal edge, so
their distances to $N,S$ are low. The one selected junction
supports $WN$ or $RS$ and has all four other distances low.
Taking any twelve further sites with these seven contradicts
[2309 §1](../three-diameter-one-selected-full-jump-obstruction-2309/theorem.md).
This completes the cutoff.

## 2. Order and the fifth step

The rolling order in 2342 gives, up to reflection, the strict
counterclockwise active polygon
$$
      P_0,P_2,\ldots,P_T,N,P_1,P_3,\ldots,P_H,S,
$$
where $T,H$ are the last even and odd indices, respectively,
and $NS=D$. Write $E_i$ for the unit vector directed from
the even endpoint to the odd endpoint of $P_iP_{i+1}$, for
$0\le i<t$, and $K_0$ for the unit vector from $N$ to $S$.
The directions $E_0,\ldots,E_{t-1},K_0$ increase strictly in
an interval of width less than $\pi$: every earlier vector
has positive determinant with each later one, by the cyclic
order of tails and heads (the triangle sign at a shared
endpoint). In particular place $E_0=(1,0)$. Each positive
turn between successive $E_i$ is less than $\pi/3$, since
the corresponding two-step chord is low. Both gaps from
the path to the edge, from $E_{t-1}$ to $K_0$ and from $K_0$
to $-E_0$, are at least $2\arccos(1/D)$ by the swapped-length
argument of 2342. Consequently, with $U=1/D^2$,
$$
 -E_i\cdot E_0\le 2U-1,\qquad
 -K_0\cdot E_0,\ E_{t-1}\cdot K_0\le2U-1.                    \tag{1}
$$

For any two consecutive turns $a,b$ put
$x=2D\sin(a/2),\ y=2D\sin(b/2)$ and $p=D^2-1$.
Squaring the three-step vector of length one gives
$$
 p=2xy\cos((a+b)/2),\qquad
 1-U=\frac{8uv(1-uv)}{(1+u^2)(1+v^2)},\qquad
 u=\tan(a/2),\quad v=\tan(b/2).                             \tag{2}
$$
The fraction increases strictly in each variable: its
$u$ derivative has the sign of $1-u^2-2uv>0$ since
$0<u,v<1/\sqrt3$. Thus the turns alternate, with $a,b$
now denoting the **first two**. This also works at $t=4$.

At $t\ge7$, $3(a+b)<\pi$. For a five-step chord starting
at any index its squared length is
$$
                       1-2p\cos(a+b)<1-p<d^2.                \tag{3}
$$
Indeed extend the alternating formula for the edge vectors
in both directions. The shift by two is a rotation by
$a+b$ about a fixed center: consecutive differences are
carried to the translated differences by that linear
rotation, and a nonidentity rotation followed by translation
has a fixed point. For start $i$ the squared lengths
$C_j=|P_iP_{i+1+2j}|^2$ therefore have the form constant
plus a linear combination of $\cos(j(a+b))$ and
$\sin(j(a+b))$. Their first differences satisfy the
second-order recurrence with coefficients $2\cos(a+b),-1$.
Now $C_{-1}=C_0=D^2,\ C_1=1$ gives (3), in either parity.

## 3. Necessary row tests on the original third distance

All active sides are low; the positive unit-support arcs occur
in the cyclic active order, as in 2342. Compress the singles on
each open arc to its first and last, keeping a sole single
once. **No original $d$ pair is lost.** If a middle single
had a partner at $d$, the partner is not the arc center, and
is within $d$ of each bracket by the unique support and no
cuts (including coincidence with a bracket). The support arc
is shorter than a semicircle by any other active disk.
On the unit circle a radius-$d$ disk containing the brackets
contains the intervening open short arc strictly: its linear
dot-product threshold is strictly positive since $d<1$.
This includes partners that would themselves be removed.

We use the order tests of
[2296 §§2–3](../n19-weak-no-cut-path-and-star-residual-rarity-2296/theorem.md)
but must extend the ordinary-junction test to one-leg jumps.
Here are the full local conditions.

* At a seam (consecutive mates at a pivot), or an ordinary
  side at a two-leg jump, use the exterior and junction tests
  of 2296 §2. On or beyond a side a site of $K$ is strictly
  closer to both endpoints than their side length. From
  anywhere in $K$ the junction is strictly closer than the
  largest distance to its controllers: the common pivot or
  both opposite endpoints, respectively. These statements
  include virtual (unselected) junctions.
* At a one-leg jump both junctions are **actual**. Denote its
  ordinary sides by $T'Q'$ and $U'V'$, with matched diameters
  $T'U',Q'V'$. Use **all four** endpoints as controllers
  of either junction. The exterior test still holds by
  [1963, comparison (1)](../matching-junction-locality-1963/theorem.md):
  the two opposite endpoints witness the side with matched
  lengths $D$, remaining lengths at most one. We prove that
  an actual isolate $X$ at $d$ from the junction
  $Y=J(U',V')$ must have a unit support among the four.

For this last assertion suppose all four supports are missed.
If $Y$ belongs to the active hull, remove the one or two
supports of $X$ from the active polygon, retaining the four
endpoints. Then $Y$ is still in the remaining hull. Otherwise
it inserts as a strict vertex, since the retained vertices
stay strictly exposed by their original mate disks even if
a mate was removed. In the enlarged strict polygon $YU'$
must cross $Q'V'$ and $YV'$ must cross $T'U'$ by the strict
diagonal-sum comparison: otherwise the two diagonals in the
corresponding four vertices would sum to more than $1+D$,
impossible since one touches $Y$. In order $T',Q',\ldots,
U',V',\ldots$ the crossings force insertion between $T',Q'$,
on the open outer side of this unchanged edge, a contradiction.
Thus $Y$ is a nontrivial convex combination of vertices within
$d$ of $X$, which gives $XY<d$.

Otherwise $Y$ is exterior to the original polygon and the
same crossings insert it between $T',Q'$. Then $YT',YQ'<
T'Q'\le d$ by the exterior test. Both new sides have that
test too: on $YT'$ use witnesses $V',U'$ with lengths $1,D$,
and on $YQ'$ use $U',V'$ with the same lengths. These are
precisely the unequal-witness comparisons of 1963, not an
invocation of its global matching assumption.

For clarity, every active site is visible at scale one in
the original configuration by the argument in 2296 §3. For
a target $Z$ with mate $P$ use $G=P$ if $P$ has no other
mate. Otherwise let $R$ be its only other mate and put
$G=(1-l)P+lR,\ l=1-1/D$. Then $GZ^2=1+lRZ^2>1$,
$GR=1$, $GP=D-1$ and for all other actives the squared
distance to $G$ is at most $1-l+l^2D^2<1$, since
$D(D-1)<1$. Isolates are within one of $G$. Interpolating
to the midpoint of two isolates (strictly within one of all
sites) yields a covering disk of radius at most one tight at
$Z$. This also works in the first choice of $G$.

Use the angular scan of 1963 in the polygon with $Y$ inserted:
all vertices at distance at least $d$ from $X$ are on the
far chain in angular order. Indeed every side whose exterior
closed half-plane contains $X$ loses both ends by the
exterior tests. Thus tangent sides lose both ends too;
on an edge use the inward semicircle and in the interior
use cyclic order. Start at an active unit support of $X$
nearest in angular deviation to $Y$. The deviation is acute
since that support is within one of $Y$, and nonzero since
the two far vertices have distinct rays. Between them on
the short scan there is a neighbor of $Y$, hence an active
vertex within $d$ of $X$ (neither neighbor supports $X$).
By [1899](../exposed-targets-pinned-distance-degree-1899/theorem.md),
an intervening visible target at distance at most $d$ forces
the later $Y$ strictly closer. This contradiction proves
the four-controller test. The other side is symmetric.

The remaining tests now follow as in 2296 §3, detailed here
to specify exactly what is counted. Call distances $1,D$ high.

1. At any pin, active targets at $d$ must immediately flank
   the block of high active targets. The block is either
   the support set or, for active pins, checked directly.
   Indeed scan from a unit support or from an incident
   diameter respectively. The target is in the acute
   sector by $D^2<1+d^2$ (or the diameter bound at an
   active pin). The intervening-visible-target argument
   just used precludes any intervening low target. For
   an active pin use the polygon angle; at an isolate use
   the original polygon and the exterior tests. For
   active-active pairs impose the rule both ways.
2. For each double use its controllers above, and for a
   single use the union of the controllers of its
   **unselected** arc ends. Two isolates at $d$ must
   each have a support among the other's controllers.
   For a single, one arc end must be farther than $d$
   from its partner by strict short-arc clipping. Such
   an end is necessarily unselected by no cuts, hence
   only the seam or two-leg comparison is needed there.
3. For each active center list its unit partners in order
   from the successor ray toward the predecessor ray,
   inside the polygon angle: active unit at diameter from
   the predecessor, preceding selected junction, singles
   in order, following selected junction, active unit at
   diameter from the successor. Omit missing entries.
   The active unit positions are checked exhaustively;
   isolate positions are inside the angle by the incident
   exterior tests. Distances to the predecessor decrease
   strictly and to the successor increase strictly.
   For $XY=d$ in every row containing $X$, erase entries
   high to $Y$. Among the rest $X$ must be first or last
   by short-arc clipping; require first if $Y$ is the
   predecessor and last if the successor. Test both ways,
   including when an active occurs in another active's
   row. A coincident target has distance zero, not high.

## 4. Membership ledger

The [rows verifier](rows.cpp) labels the path $0,\ldots,t$ and
edge $t+1,t+2$. Start the path at $(0,1)$ or $(1,0)$ and
replace the earlier endpoint at every single advance, then
take the edge in the given order and return to the exchanged
initial entry. Read the two rows in succession without
repetitions. At each jump allow mode 0 or 1 for the side
selected with both legs marked, or mode $2+j$ for both
selected with the crossed mark leaving row $j$ omitted
($j=0,1$). Thus the missing unit legs use the **same**
edge endpoint exactly when both jumps have modes at least
two and their modes differ: a first-jump omission leaving
row $j$ arrives in row $1-j$, whereas at the second jump
the omission starts on the edge. The two row starts are
retained even where the resulting tests are isomorphic.

If $J$ sides are selected, allocate $21-(t+3)-J$ singles.
Each compressed entry is zero, one or two; a smaller
total is allowed only if some entry is two, the only
place omitted singles can go. This covers every original
allocation; the preceding tests are necessary on the
compressed rows themselves. Count all allowed pairs first
without, then with, (3). No compatibility of the remaining
pairs is presumed. The [ledger](rows.txt) gives:
$$
\begin{array}{c|r|r|r|r|r|r|r|r}
t&\text{alloc.}&\text{raw}\ge22&\text{kept}\ge22&
 \max&23&\text{subsets}&\text{one parity}&\text{one leg}\\\hline
4 &64344&0&0&19&0&0&0&0\\
5 &169856&32&32&22&0&32&8&0\\
6 &347008&60&60&22&0&60&4&0\\
7 &516640&304&304&23&16&656&0&32\\
8 &555016&264&188&23&16&540&0&32\\
9 &434928&256&24&22&0&24&0&0\\
10&252720&192&0&20&0&0&0&0\\
11&110376&128&0&18&0&0&0&0
\end{array}
$$
Thus 2,450,888 allocations give 1,236 raw high budgets,
608 after (3). This accounts for **all** $t=4,10,11$
without needing those lengths in the interval replay.

For each of the 608, both jumps have one unit leg and both
junctions selected. Take every 22-element subset of its
candidate list: the whole list for cost 22, **all 23**
one-erasures for each of the 32 cost-23 rows. If $\mu(d)\ge22$
some such subset consists of actual $d$ pairs. For each of
the 1,312 subsets the verifier checks:

* Some single supported at a path vertex $P_i$ with
  $2\le i\le t-2$ sees **both** $P_{i-2},P_{i+2}$ at
  the proposed length. The latter are exactly the two
  possible active flanks. Only twelve subsets fail to
  supply such singles on both index parities, and those
  have $t=5,6$.
* For $t=5$ the two omitted marks use different edge
  endpoints. In every subset both omitted marks are
  required at $d$, **except** 64 subsets from cost-23
  rows at $t=7,8$ where only one is required at $d$.
  In each exception the omitted marks use the same
  endpoint, hence the units both touch the other edge
  endpoint. These exceptions are included, not discarded.

## 5. Turning the ledger into closed intervals

An interior double-flank single of even index is at unit
distance from its support and equidistant from its two
path flanks. The two support-to-flank lengths are $x$,
the rays enclose $\pi-(a+b)$ by §2, and the single is on
the internal bisector: the projection along either ray
is positive since $d<1$. Therefore
$$
          1-d^2=2x\sin((a+b)/2)-x^2 .                        \tag{4}
$$
For odd index replace $x$ by $y$. These singles need not be
on the same arc. If both parities are supplied, subtraction
gives $x=y$, since the other factor cannot vanish:
$$
 x+y=4D\sin((a+b)/4)\cos((a-b)/4)
      >2\sin((a+b)/2)
$$
by positivity of the turns and $D>1$. Thus $a=b$.
For the 12 one-parity cases we keep two variables.

In the [chart](verify.cpp) divide all lengths by $D$. Then
the diameter is one, the squared unit length is $U$ in (2),
and the squared third length is
$$
 T_2=U+f^2-2\sqrt U f\,
       \frac{u+v}{\sqrt{(1+u^2)(1+v^2)}},\qquad
 f=\frac{2z}{\sqrt{1+z^2}},\quad
 z=\begin{cases}u & \text{even},\\ v&\text{odd}.\end{cases}
$$
For both parities use $v=u$. Cover each parameter by
$[0,37/64]$ since $1/\sqrt3<37/64$. Respect
$3/4\le U<1,\ 2U-1<T_2<U$. Generate the path by unit vectors
$E_i$ as in §2 using the rational half-angle rotations in
$u,v$, starting $P_0=(0,0), P_1=(1,0)$. Check the nonnegative
ordinates of the directions and (1).

The possible crossed contacts, in index order $0,1,2,3$, are
$$
                    NP_H,\ NP_0,\ SP_T,\ SP_1 .
$$
Bit zero of the mode selects the unit $NP_H$ rather than
$SP_T$; bit one selects $NP_0$ rather than $SP_1$. Use
all four modes except that $t=5$ allows only 1 and 2. The
other two contacts must have squared length $T_2$ unless an
erasure is allowed above. In the ordinary case determine
each endpoint independently from its two path centers,
trying both signs. In an erasure case (mode 0 or 3) first
determine the endpoint carrying both units, then the
other from **that endpoint** at squared length one and
the remaining path contact at squared length $T_2$. Try
both erasures and both signs at both stages. The erased
contact is still low, at most the third distance. Require
$|S-N|^2=1$, $K_0=S-N$ with nonnegative ordinate and
$\det(E_{t-1},K_0)\ge0$, and (1). Test all prescribed
cross contacts and bound all other edge-to-path lengths
by the third distance.

Explicitly, with distinct centers $P,Q$, squared radii
$r,s$ and $\Delta=Q-P$, each two-circle solution is
$$
 P+h\Delta\ \pm\sqrt{r/|\Delta|^2-h^2}\,J\Delta,\qquad
              h=\tfrac12+\frac{r-s}{2|\Delta|^2},
$$
where $J$ is the positive quarter-turn. A possible zero or
small denominator (lower bound $\le2^{-16}$ on the squared
length) **defers**, never excludes. A strictly negative
upper bound on the radicand excludes that branch; tangencies
and uncertain signs retain zero. This applies also with
one center constructed previously, which in actual geometry
is an edge endpoint distinct from the path vertices.

Finally insert the four selected junctions, for the oriented
sides
$$
                 P_TN,\quad P_HS,\quad NP_1,\quad SP_0.
$$
Use the left sign and squared radii $U,U$. To see why, let
the base have length $l<\sqrt U$, with midpoint the origin
and polygon above. An opposite matched endpoint $R$ is
above the base and at diameter one from a base endpoint,
so $|R|\ge1-l/2>l/2$. Its squared distance to the lower
intersection exceeds $l^2/4+(U-l^2/4)=U$, impossible.
All distances of each junction to earlier sites except
its own supports are low and at most the third distance.
No single's coordinates are assumed from its row; (4)
alone is used.

## 6. Rigorous exclusion and reproduction

Use the squared-label stabbing test of
[2341 §2](../ten-label-full-diameter-jump-obstruction-2341/theorem.md)
(commit **3ba5436a4f457eeccfed02a356b4e291cd6690c3**) in
the divided scale. Each measured low slot, including $T_2$
and each low path chord, must be hit in its enclosing
interval clipped to
$$
 [\max\{U/65536,(\sqrt{1-U/4}-\sqrt{3U}/2)^2\},\,U],
$$
using outward bounds. This is the eight ratio steps to the
unit and the weak minimum bound. Reject an empty slot.
In nondecreasing upper-end order, skip an interval hit by
the last stab $c$; else append its upper endpoint $b$ on
the first stab, and $\min(4c,b)$ thereafter, repeating
for any bridging labels needed. Reject a ninth stab, or
$4^{9-j}c<U_{\rm lower}$ after $j$ stabs. As proved in
2341, the greedy $j$-th stab dominates the true $j$-th
label squared, including unused labels bridging a gap;
the last test allows the mandatory final step to the unit.
Re-test from scratch on the enlarging slot lists.

The boxes are closed and split at shared midpoints in all
variable dimensions. Use depth 20 in one dimension, 12 in
two. A primary rejection (column after “count”) uses the
scale, third-length, path and label tests; the next column
rejects only when all attempted edge and junction branches
fail. A deferred or otherwise unresolved terminal box
counts as **open**. Interval endpoints are integers in units
of $2^{-34}$. Sums and differences are exact with checked
magnitude below $2^{61}$; products take four endpoint
extrema with signed 128-bit intermediates and round down
and up by C++20 shifts. Reciprocals on positive intervals
use integer division with a one-unit enlargement on top.
Root seeds are corrected by exact integer squares in both
directions, enlarging above by one unit. Lower bounds on
squares and roots clip at zero. No exclusion uses the
precision of the floating seed.

Run with assertions (GNU C++20):

    g++ -O3 -std=c++20 rows.cpp -o rows
    ./rows | diff -u rows.txt -
    g++ -O3 -std=c++20 verify.cpp -o verify
    ./verify | diff -u replay.txt -

In the [chart replay](replay.txt) parity 1/2/3 means even,
odd or both. Omit 0 retains both low equalities; omit 1/2
relaxes the first/second one on the same edge endpoint.
All 38 chart rows close: 69,711 primary terminal boxes,
976,836 further exclusions, **zero open**. Hence $\mu(d)$
cannot reach 22 in the residual configuration. This proves
the theorem. $\square$