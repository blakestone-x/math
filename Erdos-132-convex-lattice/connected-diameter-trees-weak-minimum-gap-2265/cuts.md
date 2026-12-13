# The cut ledger

Use §§1–2 of [the main argument](theorem.md) through the exclusion
of selected seam junctions. Suppose there is a cut (a unit pair of
inactive sites); let $C$ be the set of all sites participating in
cuts. We show $\mu(1)\le n$, counting **original** sites and pairs.

Each cut endpoint is strictly exposed, since the other endpoint
is within one of every site. Every cut crosses every disjoint
unit or diameter in both relative interiors. Indeed put its ends
at $(\pm1/2,0)$. Every other abscissa is strictly between them.
Two other sites on the same closed side, reflected to heights
$y\ge w'\ge0$, are at squared distance strictly below
$(|x|+1/2)^2+y^2\le1$, where $x$ is the abscissa at height $y$.
Points on opposite sides have their joining segment crossing
the open cut segment.

Thus each cut separates the two color classes of the connected
diameter tree. In the order of §1 the classes are exactly the
two consecutive blocks, including the intermediate leaves.
The cut endpoints must therefore fall in the two ordinary gaps,
one in each. Write the ordinary jump in the lifted order as
$(P,U)\to(Q,V)$, where $PU=QV=D$. The cyclic order, showing
only the four bounding active vertices and the sites of $C$, is
$$
 P,\ X_1,\ldots,X_f,\ Q,\ \ldots,\ U,\ Y_1,\ldots,Y_g,\ V,\ \ldots .
$$
Here $f,g\ge1$. In particular $P,V$ are on the same side of
each cut, and so are $Q,U$. Neither ordinary leg can be a unit.
There are at most $r_0-3$ active units left.

As in the initial cut count of
[2101, §2](../high-deficit-forest-induced-budget-2101/theorem.md),
the cells $(i,j)$ of cuts $X_iY_j$ are ordered coordinatewise
by crossing, so there are at most $f+g-1=|C|-1$ cuts.
The only possible active contacts of cut sites at distance one are
$$
                       UX_1,\quad VX_f,\quad PY_1,\quad QY_g .
$$
In detail, a unit from $X_i$ to an active vertex must meet both
$PU$ and $QV$: missing a disjoint diameter in the strict hull order
would force both quadrilateral diagonals to be diameters, one at
$X_i$. This restricts the active vertex to the closed opposite
interval $[U,V]$, whose only active sites are its ends. A contact
with $U$ at $i>1$ would miss a cut through $X_1$, and one with
$V$ at $i<f$ would miss a cut through $X_f$. Interchange the
intervals for the other two possibilities. No distinctness of
the two extreme $X$ indices, or the two extreme $Y$ indices, is
needed.

Finally an inactive site not in $C$ cannot have two supports.
They could only be $P,Q$ or $U,V$, by the absence of selected
seam junctions. In either pair the two sites are on opposite
sides of any cut, whereas both would have to be opposite the
inactive site. The latter cannot lie on the cut line and have
such a contact, by the closed-side test above.

The total is therefore at most
$$
       (r_0-3)+4+(|C|-1)+(n-a-|C|)=n+r_0-a\le n .
$$
This proves the cut assertion without a gap condition on rank
three. $\square$
