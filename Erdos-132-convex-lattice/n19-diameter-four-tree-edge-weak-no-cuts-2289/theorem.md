# A graph-diameter-four tree and an edge: weak minimum gap without unit cuts

**Theorem.** Let nineteen distinct planar sites have at least ten
strict convex hull vertices. Suppose the diameter graph, apart
from isolates, consists of a tree with at least six vertices
and graph diameter four (four edges), and a disjoint edge.
Normalize the second-largest distinct length to one. Assume
no two diameter isolates are at unit distance and
$$
              m\ge w:=\sqrt{D^2-1/4}-\sqrt3/2
$$
where $D$ is the diameter and $m$ is the minimum distance.
Then two distinct distances occur on at most nineteen
unordered pairs each.

For a tree on six vertices this includes both possible locations
up to symmetry of the extra leaf on a five-vertex longest path.
The proof gives a direct version of the first two mask exclusions
in the [disconnected octagon calculation 2242](../n19-h8-two-components-five-weak-profiles-2242/theorem.md)
using **actual isolates**, without placing them inside the active
polygon. No strict-gap or cut case is claimed.

## The original count

Assume a counterexample. The diameter is rare since the graph
is a forest. Each other length occurs at least twenty times.
There are exactly nine distances by the
[order-nineteen reduction through 1016](https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/notes/Fathom-proof-batch-2026-12-11-1016utc.md).
Thus the seven lengths below one (called low), followed by
one, have successive ratios at most two by
[1319](../rich-planar-distance-sharp-gap-1319/theorem.md).

The active set $A$ consists of the diameter endpoints; put
$a=|A|\ge8$. Use [1964 §§1–3](../diameter-matching-support-budget-1964/theorem.md)
and [1867, jump word and mark rule](../second-distance-occupancy-defect-1867/theorem.md).
Omit the strictly intermediate diameter neighbors in each
original fan, which are leaves. The tree reduces to a path
$1,2,3,4,5$ in path order. Indeed its nonleaves make up
a path, extended at either end by a leaf to obtain a longest
path; the three nonleaves and a terminal leaf at either end
remain. Write $X,Y$ for the other component. The cyclic
active order on the retained letters up to the choice of
labels and reflection is
$$
                           1,3,5,X,2,4,Y .
$$
The reduced list of oriented diameters through one
half-period and its next entry reads
$$
                  12,\ 32,\ 34,\ 54,\ XY,\ 21 ,
$$
where juxtaposition denotes a pair. The ordinary gaps come in
two opposite pairs, with the corresponding candidate unit legs:
$$
\begin{array}{c|c}
   \text{opposite gaps}&\text{candidate legs}\\ \hline
       5X,\ 4Y&5Y,\ 4X\\
       X2,\ Y1&X1,\ Y2 .
\end{array}                                                     \tag{1}
$$

These four candidate legs are unchanged on the **original**
active list. In fact each deleted letter lies within a fan,
between successive advances of one coordinate; neither
simultaneous jump changes. The three single steps of the
reduced tree run expand into three positive runs of identical
single steps, alternating which coordinate changes. This
leaves just two changes between unlike consecutive singles,
each furnishing at most one other active unit candidate by
1867. Both ends of either such candidate are in the tree,
even if an end is a deleted leaf. Thus the original number
$e$ of active unit pairs satisfies $e\le6$. In particular
none of the four ordinary gap chords in (1) is a unit or a
diameter, so all four are low.

All isolates are mutually low and within one of all active
sites by hypothesis and the diameter graph. If there are
none, the unit count is already impossible. For just one isolate use the following direct
argument. The disks about omitted leaves strictly contain
the intersection of the retained active unit disks: about
a pivot the open radius-$D$ arc between extreme mates is
strictly inside a unit disk containing both extremes by
short-arc clipping. Thus only the seven retained letters can
support any isolate, and $6+7<20$ already suffices in the
one-isolate case.

With at least two isolates, the intersection of the unit disks
at $A$ has interior by strict convexity. By
[2255 §2](../fixed-diameter-polygon-second-rank-optimum-2255/theorem.md)
its positive arcs are those of the retained centers, in their
cyclic order. Thus each isolate has at most two supports,
and any double uses a transition of consecutive retained
letters, each transition at most once.

A seam, one of $13,35,24$, joins two mates of a common pivot.
Its length $z$ is below one: the diameter $XY$ crosses both
spokes so the two mates are strictly on the same side of
$XY$. A unit pair there would require both diagonals against
$XY$ to be diameters by strict diagonal sums, impossible
between components. The two unit circles of a seam meet on
its bisector; the intersection on the pivot's side is at
distance
$$
           \sqrt{D^2-z^2/4}-\sqrt{1-z^2/4}< w
$$
from that pivot, by strict increase for $0<z<1$. The other
intersection has distance above one from the pivot.
Consequently no actual double uses a seam, even at $m=w$.

Let $j$ count the doubles. Then $j\le4$ and
$$
             20\le e+19-a+j,\qquad j\ge a+1-e\ge a-5 .        \tag{2}
$$
This excludes a rich unit length for $a\ge10$. For $a=8,9$
there are at least three occupied ordinary gaps and at least
ten isolates.

## The three-contact test

Use the local [three-diameter theorem 1832](../three-diameter-three-junction-mark-obstruction-1832/theorem.md).
The six letters $1,5,X,2,4,Y$ in cyclic order induce exactly
the three independent diameters $12,54,XY$. In the following
table the reading is in its notation $B,P,K,F,Q,O$, allowing
reversal. In each row $BF,PQ,KO$ are precisely those three
diameters. The required doubles have supports $BP,FQ,PK$.
$$
\begin{array}{c|c|c}
  \text{reading}&\text{required supports}&\text{forbidden units }BQ,PF\\ \hline
  5,X,2,4,Y,1 & 5X,4Y,X2 &5Y,4X\\
  4,Y,1,5,X,2 & 4Y,5X,Y1 &4X,5Y\\
  2,X,5,1,Y,4 & 2X,1Y,X5 &2Y,X1\\
  1,Y,4,2,X,5 & 1Y,2X,Y4 &1X,Y2
\end{array}
$$
These are all four choices of three ordinary gaps. Take a
row actually occupied, possible by (2). Its three doubles
are distinct, with exactly the indicated unit contacts among
the six. Take them and any seven further isolates (all the
rest when $a=9$). They are ten mutually low sites within one
of all six letters, and their low lengths lie in the original
palette. Thus the theorem gives both exclusions in that row.
This leaves $e\le4$ **including** both possible changes of
single steps. But $e+j\le8<a+1$, contradicting (2).
$\square$
