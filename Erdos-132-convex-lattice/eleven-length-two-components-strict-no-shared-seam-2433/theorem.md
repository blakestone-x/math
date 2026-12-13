# A strict first-rank test for two diameter components with no selected shared seam

**Theorem.** Let $n\ge23$ distinct planar sites realize exactly eleven
distances. Normalize the two greatest to $D>1$ and one. Suppose
the diameter graph is a forest with exactly two nontrivial
components. The other sites are called isolates. Assume

* no two isolates are a unit apart (no cut);
* no isolate is at unit distance from two different diameter mates
  of a common vertex (no selected shared seam);
* the minimum separation $m$ satisfies
  $m<w=\sqrt{D^2-1/4}-\sqrt3/2$.

Then two distinct distances each occur on at most $n$ unordered
pairs.

We do not infer the second hypothesis from the third. A selection
across a **jump**, in contrast to a shared seam, is allowed.
The new computation tests the strict first rank in the measured
geometries of [2375](../eleven-label-two-diameter-components-weak-no-cuts-2375/theorem.md)
(main 05b50c12b67469fdc6f8647ac555fc4adced8c7a). Its weak
minimum filter and its numerical chart results are **not** used.

## 1. The budget before the charts

Suppose the conclusion fails. The diameter is rare by acyclicity,
so every smaller length is rich (more than $n$ pairs). Put
$p=D^2-1$ and let $d$ be the third greatest distance.
By [2199](../only-low-deficit-diameter-forests-2199/theorem.md)
we have $d^2>1-p$. By
[1319](../rich-planar-distance-sharp-gap-1319/theorem.md), in the
**actual** list of low distances
$m=\lambda_1<\cdots<\lambda_9=d$, with $\lambda_{10}=1$,
$$
 \lambda_2^2\le(2+\sqrt3)m^2,\qquad
 \lambda_{j+1}^2\le4\lambda_j^2,\qquad
 m^2\ge\max(1/262144,(1-p)/65536).
$$
Use nine ratio steps to one or eight to $d$, respectively.

These public inputs dispose of the following topologies:

* Both stars, including one-edge stars:
  [2215](../two-diameter-stars-all-jumps-2215/theorem.md).
* A tree of graph diameter three and a star:
  [2244(3)](../at-most-five-diameter-endpoints-rarity-2244/theorem.md)
  for the bare four-vertex path, or
  [2228](../two-components-double-star-star-no-cuts-2228/theorem.md)
  for at least three pendants in the double star, using $n\ge19$,
  no cuts, $1-d^2<p$ and unit richness.
* Two nonstars:
  [2365](../two-nonstar-diameter-trees-no-cuts-no-selected-seams-all-orders-2365/theorem.md)
  (main 2ec06859cb312464d747887120b3f080126dc7d1), by the two
  explicit nonselection and no-cut assumptions, not its sufficient
  minimum-gap condition.

Thus one tree has graph diameter $t\ge4$ and the other is a star.
Use the original order and unit count of 2375 §1 through (1).
Here are the exact hypotheses in this application. The terminal
edges of a longest path and an edge from the star induce a matching
of three, since $t\ge4$. Their three gaps modulo $\pi$ are at
least $2\arccos(1/D)$ by exchanging heads (each exchanged length
at most one), so $D^2\le4/3$ and $D^2<1+d^2$.
Every isolate has at most two unit supports, and the doubles
can only be across the two jumps of the rolling diameter order,
at most one per side. Indeed the active unit-disk intersection
has interior by the scale bound, and the support order is as in
[2255 §2](../fixed-diameter-polygon-second-rank-optimum-2255/theorem.md).
The elimination of all common-mate junctions, the step in this
count for which 2375 used $m\ge w$, is our explicit hypothesis.

A jump $(W,R)\to(N,S)$ has low ordinary sides $WN,RS$,
possible active unit marks $WS,NR$, and possible selections
(isolate doubles) supported on $WN$ or $RS$. The side pairs
cannot be marks of the other jump because the terminal edges of
the long tree are disjoint. Write $b_j$ for the number of missing
marks at jump $j$, $q_j$ for its selections and $S_j=q_j-b_j$.
Write $a$ for the number of actives (diameter endpoints),
$\beta=1+[\text{the star has at least two edges}]$, $i$ for the
number of unsupported isolates, $u$ for the number of intermediate
fan leaves beyond the two extreme mates at each pivot, and $b$ for
missing internal marks at switches of single advances. As in
2375 the counts are $a-u-\beta-b-b_1-b_2$ active units
and $n-a-i+q_1+q_2$ other units. In particular
$$
                  S_1+S_2\ge\beta+1+u+b+i.                      \tag{1}
$$
No vertex is deleted for this count.

## 2. Local exclusion with a cap, not a floor, at the first rank

A full double means two marks and two selections $X,Y$ on
$WN,RS$ respectively. Exclude the following two placements:

0. The jump leaves the long block, whose last three actual
   entries are $(Z,T),(Z,R),(W,R)$ with $WT=1$.
1. The star is just $(W,R)$ and the incoming jump into this
   single edge has positive score. Exchange rows to have the
   incoming mark $RZ=1$ and selection $T$ on $WZ$, with $Z$
   on the incoming terminal edge. Such a choice exists: either
   both marks or both selections are present along with at least
   one of the other kind.

In either mode there are eight distinct measured sites and at
least fifteen others. None of those others can be a
unit partner of $X$ or $Y$: each already has its two supports
and there are no cuts. Nor can it give a diameter to an isolate.

Use the exact placements of 2375 §§2–3, which require no minimum
separation condition. To specify the transfer let $x=WN,y=RS,z=WZ$
in both modes. The equal crossed marks and swapped diameters give
$D^2=1+xy$ and in positive orientation
$$
 W,N=(\mp x/2,0),\quad R,S=(\pm y/2,h),\quad
 X=(0,F(x)),\quad Y=(0,h-F(y)),\quad
 F(v)=\sqrt{1-v^2/4},\quad h=F(x-y).
$$
In mode 0 the sign for $Z$ uses the order $W,R,Z$,
that for $T$ the order $W,T,Z$. In mode 1 the sign for $Z$
again uses $W,R,Z$, while $T$ must be the unit intersection
near $R$ since $RT<1$. The bound $z\ge p$ in mode 1 follows
by Ptolemy across the incoming jump as in 2375.
In mode 0, $ZN,ZS$ are low: $Z$ is two steps back and off
the other terminal edge when $t\ge4$. We allow $TN,TS$
to be unit; in mode 1 we allow $ZN,ZS$ to be unit.
The low slots are exactly those of 2375 §3:
$x,y,XY,YW,XR,z,XZ,YZ$ in both cases; also
$ZN,ZS,TX,TY,TR$ and a slot for $d$ in mode 0,
or $TN,TR,TS,TX,TY$ in mode 1. The two possibly unit pairs in
each case are also low whenever unit is excluded. A slot left
unrestricted is represented by $[0,1]$ in squared units.

Here are the revised and sufficient tests in [verify.cpp](verify.cpp).
They include no shared-bin enumeration or circle-intersection count.

1. Outward intervals of squared lengths use the grid $2^{-34}$,
   with signed 128-bit products and arithmetic shifts for floors,
   negated floors for ceilings, positive reciprocal bounds, and
   square roots corrected by integer comparisons after a floating
   seed. Keep boundary contacts. Cover $[1/512,1]^3$ (each
   variable a low distance) by the 64 bins in $z$ of width $1/64$
   clipped at the left endpoint. Bisect $x,y$ for the first six
   levels, then all three through depth 14. Every split covers
   the shared boundary. Reject $3xy>1$, infeasible projections,
   or a low slot strictly below the lower bound
   $M=\max(1/262144,(2-\sup D^2)/65536)$ rounded down.
   Reject also $M>F_1$, where $F_1$ is the **upper** endpoint
   of the interval for $(\sqrt{D^2-1/4}-\sqrt3/2)^2$.
   Thus $M\le m^2\le F_1$ is necessary; $w^2$ is not a lower bound.
2. For the forced-low intervals sorted by upper end clip to
   $[1/262144,1]$ and reject empties. If the last stab does
   not hit the current interval, append stabs up to its upper
   end, stopping once the lower end is reached. Each new stab
   is the smaller of that upper end and the following cap:
   $F_1$ for the first, $3.7321$ times the last stab for the
   second (rounded up), four times the last thereafter.
   These stabs dominate the true squared ranks in order:
   when a new stab is needed the lower end exceeds all previous
   stabs, so a true rank meeting this interval is at least the
   next index. The upper end therefore bounds the next true
   squared rank from above, as does the cap by induction and
   $2+\sqrt3<3.7321$. This remains valid for unused levels
   inserted before the interval is reached and for ties in
   upper endpoints. Reject if nine do not suffice, or if
   continuing by factors four through the ninth would still
   be below $2-\sup D^2$.
3. At depth at least eight take a disjoint subsequence of
   $k$ primary slots by greedy earliest right endpoints.
   Slot $j$ (zero-based) requires a rank of index at most
   $10-k+j$ (one-based). Raise $M$ to at least the maximum
   of the rounded-down lower ends divided by $4^{9-k+j}$.
   Cover the square $[-2,2]^2$, sufficient by the coordinates
   of $W$ and the diameter bound, by recursive quartering.
   For a candidate cell test squared distances to all eight
   anchors against $[M,\sup D^2]$. Add the distances to $X,Y$
   to the stabbing test, and each other distance unless the
   interval allows one or could reach the diameter. These
   relaxations need not enforce a single common palette
   between separate candidate cells.
4. Every surviving cell is put into a class whose enclosing
   rectangle has squared diagonal strictly below $M$. Merge
   using the containing rectangle, or start a class when the
   squared side is below $M/256$; subdivide further if needed.
   At most one actual auxiliary site can lie in any class.
   Reaching fifteen classes or exceeding 5,000 visits retains
   the primary box for further testing. Fewer than fifteen
   after full coverage reject it.

Compile and compare with [replay.txt](replay.txt):

~~~sh
g++ -std=c++20 -O3 verify.cpp -o verify
./verify > actual.txt && diff -u replay.txt actual.txt
~~~

Mode 0 has 3,131 bound, 167,416 stabbing and 989 population
rejections; mode 1 has 5,535, 216,039 and 3,827 respectively.
There are no open boxes.

## 3. Why the residual deduction transfers

If $\beta=2$, (1) requires a full double. With only one we
have $u=b=0$, hence mode 0. With two, $u+b\le1$.
The two long ends use distinct end runs and distinct switches
since $t\ge4$. At either end a failure of the required triple
with the indicated mark costs either an extra fan leaf in that
end run or a missing switch mark. Thus at least one end gives
mode 0. Traversal may be reversed. If $\beta=1$ and there
is a full double, a positive opposite jump gives mode 1;
otherwise (1) forces $u=b=0$ and there is mode 0.

Thus the original graph outside isolates is a bare path of
$t\ge4$ edges and one edge: $\beta=1$, $u=b=i=0$ and
$S_1=S_2=1$. Every three-step chord is unit. The only other
active units are crossed marks at the two jumps. At each
jump there are either both marks and one selection or one
mark and both selections. Every isolate not among the indicated
doubles has exactly one unit support.

This is the decoration at the start of **2375 §4**. We invoke
just §§4–5 there, not its weak-gap theorem. Explicitly:

* The alternation and five-step tests use only the marked
  three-step lengths, ordered diameter turns and $d^2>1-p$.
  The nine low ranks give $t\le20$. Visibility and the row
  tests have $D^2\le4/3$, $D^2<1+d^2$, the low ordinary
  sides, no cuts, only the stated supports and at least two
  isolates (one selection per jump). No minimum-gap bound is
  used there. No shared seam is selected by hypothesis.
* The incidence ledger counts the original population with
  $\mu(d)\ge n+1$ and $n\ge23$. In particular no lower bound
  on the spacing of singles is needed. A middle single in a
  pile cannot be incident to any $d$ pair: its proposed
  partner cannot be the support and is within $d$ of both
  brackets by their unique support and no cuts, including
  a zero distance if coincident with a bracket. The radius-$d$
  disk thus strictly contains the open short arc between them
  on the unit circle, by its positive dot-product threshold.
  This rules out even a pair of deleted singles. The longer
  path interior-pile debit in §4 uses the two actual bounding
  three-step units and the same row tests, with original counts.
* Hence the identical public ledger forces $t\ge7$, single
  witnesses at both parities seeing both two-step flanks at
  $d$, and a witness with span at least five to an end.
  Section 5 then uses only the witness equalities, two angular
  gaps to the edge, and low status of the listed distances.
  The same ten distinct low lengths are forced, including
  the opposite-parity single pair in the $\theta=\pi/13$
  resonance. This contradicts the nine low ranks.

This completes the strict no-selected-seam case, without making
any claim for a selected shared seam or for cuts.
