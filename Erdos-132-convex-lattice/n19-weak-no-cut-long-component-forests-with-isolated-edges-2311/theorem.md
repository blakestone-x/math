# Weak-gap forests with long components and isolated edge blocks at order nineteen

**Theorem.** Take nineteen distinct planar sites. Suppose their
diameter graph is a forest with $h\ge3$ nontrivial components.
Each such component is either a tree of graph diameter at least
four **edges**, or a single edge. No two single-edge components
are consecutive in the actual cyclic order of diameter blocks.
Arbitrary diameter isolates are allowed, with no hull condition.
Normalize the two largest distances to $D>1$ and one. Suppose
that no two diameter isolates have unit distance and that the
minimum distance is at least
$$
               w=\sqrt{D^2-1/4}-\sqrt3/2.
$$
Then two distinct distances each occur on at most nineteen
unordered pairs.

Here a single edge means a whole nontrivial component isomorphic
to $K_2$. The two hypotheses on the block lengths are used
separately: the first to give distinct terminal marks, the
second to group the jumps in singletons and pairs.

## Original counts and terminal budgets

Suppose the conclusion fails. The diameter has fewer than
nineteen pairs, so every other length occurs at least twenty
times. By the
[order-nineteen reduction through 1016](https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/notes/Fathom-proof-batch-2026-12-11-1016utc.md)
and [1319](../rich-planar-distance-sharp-gap-1319/theorem.md)
there are nine distances and the ratios of consecutive lengths
in increasing order through one are at most two. Call distances
below one low.

Use [1867](../second-distance-occupancy-defect-1867/theorem.md)
and [1964 §§1–3](../diameter-matching-support-budget-1964/theorem.md).
In the rolling diameter list, considered modulo the half-period
which exchanges coordinates, each component occupies one block,
and consecutive blocks are separated by simultaneous advances
(jumps). This is the cyclic order in the theorem. Write $a$ for
the number of active sites (diameter endpoints), $k$ for the
number of single-edge components and $l=h-k$ for the number
of long trees. For counting, suppress the $u$ intermediate
mates in all fans. Each is a leaf; both extreme mates stay at
each nonleaf. Thus in each long tree the nonleaves stay
connected of retained degree two, forming a path extended by
one leaf at each end. This retained path is a longest path:
every vertex outside its nonleaf spine is a leaf on that spine.
If it has $t$ edges, its block has $t-1$ alternating single
advances, expanded to $t-1$ positive runs of single advances
on restoring the leaves.

A mark means an **original** active unit pair. By the mark rule
the possible positions are the two crossed legs per jump and
one per change of single-advance type inside each block. A
long block contributes $t-2$ internal positions, a single edge
none. These are distinct positions: in a block each records the
two outer letters of a length-three path through its own spine
edge, between blocks the legs are distinct and no two blocks
meet twice since $h\ge3$. Denote by $b$ the number of missing
internal marks and by $b_J$ the number of missing legs at
jump $J$. The mark count $e$ is
$$
   e=2h+\sum_{\rm long}(t-2)-b-\sum_J b_J
    =a-u-l-b-\sum_J b_J .
$$

Every ordinary side (pair advancing in the same coordinate at
a jump) is low, since the two components meet only at that jump
and these are not crossed legs. All other sides in the retained
cyclic order are seams: mates at a common pivot. Any two such
mates lie on the same side of a diameter of another component
by crossing with their spokes. A chord at least one between the
mates forces the two cross-component diagonals to sum to more
than two, impossible. Thus seam chords too are low.

Take diameters in three components. The gaps between their
directions modulo $\pi$ are at least $2\arccos(1/D)$ by
exchanging heads and bounding the sum of the two resulting
cross-component distances by two. Hence $D\le2/\sqrt3$.
The active bounding box center is within $D/\sqrt2<1$ of
every active. By [2255 §2](../fixed-diameter-polygon-second-rank-optimum-2255/theorem.md)
the intersection of the active unit disks has the retained
positive arcs in cyclic order, with exactly two tight centers
at each junction. All isolates lie in the intersection. A double,
meaning an isolate with two unit supports, selects a side of the
retained order, at most one per side. For a seam of length $x<1$
its two-circle intersection on the pivot's side is at distance
$\sqrt{D^2-x^2/4}-\sqrt{1-x^2/4}<w$ from the pivot by strict
increase in $x$, and the opposite one is outside the pivot
disk. So even at minimum $w$ only ordinary sides are selected.

Let $j_J\in\{0,1,2\}$ be the number selected at $J$ and $i$
the number of unsupported isolates. Since isolates have no
unit pairs among themselves, the unit count gives
$$
  20\le e+19-a-i+\sum_Jj_J,\qquad
  \sum_J (j_J-b_J)\ge l+u+b+i+1 .                       \tag{1}
$$

Give each terminal end of a long block the budget
$$
             c_{\rm end}=u_{\rm end}+b_{\rm end},
$$
where $u_{\rm end}$ counts intermediate mates at the terminal
pivot and $b_{\rm end}$ indicates the absence of the first
internal mark inwards, on the original word. These are disjoint
budgets of total at most $u+b$: the two terminal pivots are
distinct, and even for $t=4$ the two changes are the first and
second of $t-2=2$ different positions. A hidden mate neighboring
a change can supply an actual mark; it is not to be replaced by
a retained mate.

At an end of budget zero, the terminal pivot has degree two
and the first change is marked. Thus by the
[one-selection obstruction, 2309 §2](../three-diameter-one-selected-full-jump-obstruction-2309/theorem.md)
a jump with both legs marked there has no selections. Indeed
the inward literal three-edge run has the marked outer chord,
and the neighboring component has no other meeting with this
one. The obstruction includes both possible selected sides.
It is read toward this end, exchanging coordinates or reversing
the half-period as needed.

## Disjoint groups

Group the jumps on both sides of each single-edge component
as a pair; leave each remaining jump alone. The hypotheses
ensure disjointness even across the wrap. There are $h-k=l$
groups. Each has two long ends, one on either side of the
group. Write $C$ for the sum of their budgets. We prove
$$
                \sum_{J\text{ in group}}(j_J-b_J)\le 1+C .       \tag{2}
$$
For one jump this follows at once: if $C>0$ the bound is at
least two, and if $C=0$ a full jump has no selections while
a nonfull one has at least one missing leg.

For two jumps, if the two terminal insertion counts alone
sum to at least three, then $1+C\ge4$ pays even four selections
without any mark exclusions. Suppose now they sum to at most
two. For at most two selections the only possible violation
has $C=0$, two selections and no missing legs. Both jumps
then have a clean long end and neither can have a selection.

For three or four selections read the six active letters of
these jumps, in their actual cyclic order, as
$$
                       A,U,B,F,V,G
$$
where $AF,UV,BG$ are the consecutive terminal, single-edge,
terminal diameters, oriented in the rolling word. These
diameters belong to three distinct components and form an
induced matching on the six. The two ordinary sides on the
left are $AU,FV$, and on the right $UB,VG$. The table lists
the six letters in the order of the roles $B,P,K,F,Q,O$
of [2291 Theorem 1](../six-auxiliary-sites-three-diameter-full-legs-and-weak-no-cut-forests-2291/theorem.md),
allowing reversal. Each indicated triple of selections
forbids both marks in its last column:
$$
\begin{array}{c|c|c}
  \text{selections}&\text{reading}&\text{absent marks}\\ \hline
  AU,FV,UB &A,U,B,F,V,G& AV,FU\\
  AU,FV,VG &F,V,G,A,U,B& FU,AV\\
  UB,VG,AU &B,U,A,G,V,F& BV,GU\\
  UB,VG,FV &G,V,F,B,U,A& GU,BV
\end{array}
$$
Indeed the three doubles have exactly the measured unit
supports and are mutually low. Of the ten sites outside the
six letters and these three doubles, at most four are diameter
mates of a letter: the single edge has none outside, and each
long end has just one further retained mate at its pivot plus
its own intermediate mates. Thus six further sites have
distances at most one to all six, and low to all three doubles
by exact double supports and absence of isolate-isolate unit
pairs. These six have the original minimum separation and
palette; mutual diameter contacts are permitted in 2291.
This proves each use of the table without a bound on the
number of remaining isolates.

With three selections at least two legs are missing; with
four all four are missing. This proves (2) in every case.
Summing (2) uses every end once and gives an upper bound
$l+u+b$, contradicting (1). $\square$

The [diagnostic](verify.py) checks the oriented readings, the
local cost inequality, and the cyclic disjointness and end
indices in the order-nineteen range. It does not assume that
the remaining abstract masks are geometrically realizable.
