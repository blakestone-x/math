# The second distance and the matching number of the diameter graph

Let $S$ be a finite planar set with largest and second-largest
distinct distances $D>1$ and one. Write $N$ for its number of
unordered unit pairs and $\nu$ for the maximum size of a matching
in its diameter graph. Disjointness here means disjoint **ends**,
not disjoint segments. Let $A$ be the set of all diameter endpoints,
$B$ the sites outside $A$ with a unit neighbor anywhere, and $I$
the remaining sites. Put $a=|A|$, $b=|B|$, $i=|I|$ and $n=a+b+i$.

**Theorem.**
\[
                           N-b\le5\nu.
\]
In particular, if $N>n$ then $a+i\le5\nu-1$. Neither a unit
cut nor any upper bound on the gap between the top two distances
is required.

## 1. The jump count and a different pruning

Pass to $S'=A\cup B$. This retains every diameter and every unit
edge, so both top ranks, $N$, $\nu$ and $A$ remain unchanged.
If $a=2$, the [top-gap proof, §1, (3)](../second-distance-excess-top-gap-1878/theorem.md)
on $S'$ gives $N-(a+b)\le a$, so $N-b\le4<5\nu$.
In what follows $a\ge3$.

Use the [jump deficit](../second-distance-occupancy-defect-1867/theorem.md)
on the active polygon, with $\beta$ in place of that note's
single-jump count $b$. Recall its conventions. The $a$ sites of
$A$ are strictly exposed at their diameter disks and hence form a
strictly convex polygon. In cyclic indices modulo $a$, list all
oriented diameters $(x,y)$ with $x<y<x+a$ in lexicographic order,
including all simultaneous translates by $a$. The second coordinate
cannot decrease by crossing of disjoint diameters (the strict
diagonal-sum inequality). Every integer occurs in each coordinate,
so successive steps are
\[
                 X=(1,0),\quad Y=(0,1),\quad Z=(1,1).
\]
Here $Z$ denotes the jump deficit's simultaneous step. If there
are $d$ unordered diameters, the half-period shift by $d$ entries
sends $(x,y)$ to $(y,x+a)$ and exchanges the two types of single
steps. Indeed this map is order preserving and its square is the
full-period translation. Count in a half-period the simultaneous
steps $s$, the single steps immediately after a simultaneous
step $\beta$, and the single steps immediately after the **same**
single step $u$. Use the actual predecessor in the infinite list,
also at the seam. The number of single steps is $a-2s$, by
adding the coordinate increments in the half-period.

At each active pivot consider its fan of diameter mates, in order
around the polygon starting after that pivot. Delete every mate
strictly intermediate in some fan. Such a vertex has degree one:
in the lifted list the three consecutive entries witnessing
interiority in a column have the same second coordinate and
consecutive first coordinates. The middle row therefore has no
other entry, by monotonicity. The same holds with the coordinates
interchanged. In particular, no vertex is intermediate in two
different fans. In a full period these intermediates are counted
once each by consecutive $XX$ (as middle row), and once each by
consecutive $YY$ (as middle column). The half-period exchanges
these two counts, so precisely $u$ distinct vertices have been
deleted. We are not deleting all but one leaf per pivot.

Let $H$ denote the induced diameter graph left on $h=a-u$ vertices.
Every pivot of degree at least two survives and retains both extreme
mates: an extreme cannot be an intermediate elsewhere because the
latter would have a unique mate. All other retained sites keep their
sole mate, since a pivot having a deleted leaf as its only neighbor
is impossible. Thus the retained degrees are exactly one or two.
Each component stays connected on its surviving vertices, since
only leaves were deleted. A component originally containing at least
two edges retains at least three vertices, by any pivot with two
or more mates.

## 2. Spending unit pairs

We have
\[
                          N-b\le 2h-\beta .                      \tag{1}
\]
If $b\ge2$, the jump deficit applies to $S'$ with all its hypotheses.
In its notation $j+p+2q\le a-u$ and
$N\le a+b+j+p+q-t-u-\beta-\rho$, where $q,t,\rho\ge0$.
This gives (1).

For $b\le1$ we need only the active-active part of the mark
argument, which does not require two inactive sites. Explicitly,
the number $e$ of unit pairs in $A$ is at most
\[
                      2s+(a-2s-\beta-u)=h-\beta .
\]
Orient an active unit pair $(x,y)$ with $x<y<x+a$ so that row
$x$ precedes column $y$; the blocks are disjoint and the
half-period flip allows this choice. If $(x,v)$ ends the row
and $(w,y)$ starts the column, any intervening diameter $(k,l)$
satisfies $x<k<l<y$. The two cross diagonals have sum greater
than $D+1$, forcing both to be diameters. Row and column
extremality and monotonicity then force $l=v$, $k=w$.
Thus there is at most one intervening entry. With none the
transition is $Z$; with one it is $XY$. Each such transition
fixes at most one pair, giving $2s$ and $a-2s-\beta-u$
possibilities over the full period respectively, since the
half-period exchanges $XY$ with $YX$.

If there is one inactive site in $S'$, none of the deleted fan
intermediates can be its unit neighbor. At any pivot the rays
to all other sites lie in an open semicircle about the ray
to a diameter mate by the diameter disk inequality. Thus if a
mate intermediate in the fan were at distance one from the
inactive site, some extreme mate would be strictly farther by
angular comparison in that semicircle, impossible. Hence there
are at most $h$ such contacts. Together with $e$ this proves
(1) for $b\le1$ as well.

## 3. Matching the components

Suppose $s>0$. Start the half-period list of $d$ entries immediately
after a simultaneous jump, at $(x_0,y_0)$. Its last entry is
$(y_0-1,x_0+a-1)$, since the next entry is $(y_0,x_0+a)$ reached
by a simultaneous jump. Hence the two coordinate intervals are
disjoint modulo $a$. This list contains each unoriented edge once.
Every single jump adds one new vertex sharing the other endpoint
with the previous edge, and each simultaneous jump starts another
component with two new endpoints. Thus the original graph is a
forest, and $\beta$ counts its components having at least two edges.
The components of $H$ are paths; from §1 exactly $\beta$ of them
have at least three vertices. A path on $m\ge2$ vertices admits
$\lfloor m/2\rfloor$ disjoint edges and
\[
            2m-\mathbf 1_{\{m\ge3\}}\le5\lfloor m/2\rfloor .
\]
The union of the path matchings is a matching in the original
graph. Summing and applying (1) gives $N-b\le5\nu$.

Suppose $s=0$. The diameter graph is connected, as successive
edges share an endpoint. Here $d=a$ since all steps are single.
Deleting the $u$ leaves preserves equality of vertex and edge
counts, so the connected graph $H$ of maximum degree two is a
cycle. For $h\ge4$, $2h\le5\lfloor h/2\rfloor\le5\nu$.
For $h=3$ with a deleted leaf, the leaf-hub edge and the edge
between the other two triangle vertices are disjoint, so
$2h<5\nu$. For a bare triangle, $e=0$, $a=3$, $s=u=\beta=0$.
When $b\ge2$ the jump deficit has $q=0$ and
$\rho=a-\beta-u-2q-e=3$, giving $N-b\le2h-3=3$.
For $b\le1$ at most three unit pairs occur directly.
This proves the theorem in all cases. $\square$

This is a population budget, not a bound for the number of
distinct lengths. Run `python3 -B verify.py` to check the short
integer comparisons and a finite fan-pruning diagnostic; see
[replay.txt](replay.txt). These checks do not replace the proof.
