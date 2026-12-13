# A linear-in-rank bound when every second-distance pair meets a diameter endpoint

Let $S$ be $n$ distinct planar sites with largest and second-largest
distinct distances $D>1$ and one. Write $A$ for the $a$ sites
incident to a diameter, $F=S\setminus A$, $B$ for the sites of $F$
with a unit neighbor, and $I=F\setminus B$. Put $b=|B|$, $i=|I|$,
$w=a+i$. Suppose there is **no cut**: every pair in $F$ has length
strictly below one. Thus each member of $B$ has a unit neighbor
in $A$. Assign each member to one such support, arbitrarily. Let
$t$ count the supports used and $r$ the number of diameter edges
between used supports. Let $\mu(d)$ count unordered pairs at $d$.

**Rank theorem.** For the $j$-th largest distinct distance $d$
**strictly below one**, starting at $j=1$ for the third overall
rank, we have
\[
 \begin{split}
  \mu(d)&\le 2j(t+2r)+3a+(\tfrac92j+4)i\\
        &\le (6j+3)w.                                        \tag{1}
 \end{split}
\]
This requires neither unit richness nor a matching hypothesis.

**Rare prefix.** Let $R$ count positive distances of multiplicity
at most $n$. Put
\[
                   J=\max\{0,\lfloor(n-3w)/(6w)\rfloor\}.
\]
The first $J$ distinct lengths below one in decreasing order
exist and are all rare. In particular,
\[
                        R\ge1+J,\qquad R>\frac{n}{9w}.          \tag{2}
\]
If $\mu(1)>n$ and $\nu$ is the maximum matching size in the
diameter graph, then $w\le5\nu-1$, so also $R>n/(45\nu)$.

The bound in (1) is useful when $w$ is small relative to $n$.
For the third rank alone with $\mu(1)>n$, $a\ge3$ and $|F|\ge2$,
the [separate third-rank theorem](../no-unit-cut-third-rank-1937/theorem.md)
gives $\mu(d)\le7a-3$. We make no claim of sharpness or resolution
of the unrestricted two-rare-distances conjecture.

## 1. Candidate sites on support circles

For any active site $T$ with diameter mate $P$, every site
$Y\ne T$ satisfies
\[
                2(P-T)\cdot(Y-T)\ge|Y-T|^2>0
\]
by $|PY|\le D$. The rays at $T$ therefore lie in the open
semicircle about $TP$. In particular the group assigned to
$T$ is ordered in this semicircle on the unit circle of $T$.

Each endpoint of a $d$-pair in $B$ must be among the first
or last $j$ sites of its own assigned group. Indeed, for one
endpoint $U$ with assigned support $T$, the other endpoint
$V\in B$ is not $T$ and its ray from $T$ is in that same
semicircle. At least one of the two directions along the group
from $U$ moves strictly away in angle from the ray to $V$
(either direction if the rays coincide). Along that direction
distances to $V$ increase strictly because the angular differences
are below $\pi$. If $U$ had at least $j$ further group members
in each direction, there would be $j$ distinct lengths above
$d$ but below one, impossible. This uses the actual order of
the **assigned** sites even if a site had a choice of supports.
At most $2jt$ sites in $B$ can participate.

## 2. Exceptions pay only on diameter edges

Fix one participating site $U\in B$, with support $T$. Its
$d$-neighbors in $B$ have rays from $U$ in the open semicircle
about $UT$, since $|UT|=1$ and all such neighbors are within one
of $T$. Consider a neighbor $V$ with assigned support $W$ such
that $|TW|\le1$. The ray to $W$ is also in this semicircle:
\[
                 2(T-U)\cdot(W-U)\ge |W-U|^2>0 .
\]
This includes $W=T$. If $V$ were angularly intermediate among
these $d$-neighbors, one of the extreme neighbors would be
strictly farther from $W$ than $V$ is. This is impossible as
$|WV|=1$ and every site of $B$ is within one of $W$.
Thus each participating site has at most two such neighbors.
The condition is symmetric in the assigned supports, so these
pairs contribute at most $2jt$ after dividing degrees by two.

In every remaining pair the assigned supports are **joined by a
diameter**. For each of the $r$ such support pairs, take one
of its groups. At most $2j$ of its sites can participate, and
each sees at most two sites of the other group at $d$, by
intersecting a $d$-circle with that group's unit circle.
Thus all remaining pairs within $B$ contribute at most $4jr$.
Counting all pairs of groups instead would incur a quadratic
loss in the number of supports.

## 3. The other pairs

At a pin in $A$ at most two $d$-neighbors in $A$ are possible,
and at most two in $B$. Indeed, in the first case an intermediate
neighbor would have a diameter witness and in the second a unit
witness. That witness differs from the pin because $d<1$.
The open semicircle at the pin contains the witness ray and the
target rays, so an extreme neighbor in the same class would be
strictly farther from the witness, impossible. Hence the two
contributions are at most $a$ and $2a$.

For a pin in $I$, every $d$-neighbor in $A\cup B$ has an
incident length strictly greater than $d$. There are $j+1$
larger lengths globally. The [pinned rank theorem](../sharp-pinned-rank-degree-1912/theorem.md)
therefore gives at most $3(j+1)+1$ such neighbors at this pin.
For pairs internal to $I$, if $d$ occurs at all, its rank $k$
among distinct lengths in $I$ is at most $j$ by the no-cut
condition. Their count is at most $3ji/2$: at $k=1$ use the
planar diameter bound, at $k\ge3$ the [global rank theorem](../global-distance-rank-eccentricity-bound-1918/theorem.md)
gives $3(k-1)i/2$, and at $k=2$ even the bound $2i$ suffices.
The latter follows directly from (2) of that proof: with $g=1$
and high and low populations $h',l'$ the bound is at most
$3h'/2-u'/2+t'+2l'\le2(h'+l')$, since the two indicated
subpopulation counts satisfy $t'\le u'\le h'$.

Adding these disjoint contributions proves the first line of
(1). For the second, $r\le t\le a$ by the planar diameter bound
on the used supports (trivial if $r=0$), and
$9j/2+4\le6j+3$ for $j\ge1$.

## 4. Lengths available

If $J>0$ then $n\ge9w$. Some assigned group has size at least
$b/a$; pinning its first site gives at least $b/a-1$ distinct
positive lengths in $F$, all below one. In particular
\[
               b/a-1\ge n/w-2\ge n/(6w)\ge J.
\]
For each $1\le j\le J$ the second line of (1) is at most $n$.
The diameter is also rare by the planar diameter bound. Thus
$R\ge1+J$, even if $J=0$. For $n<9w$ this already exceeds
$n/(9w)$; for $n\ge9w$ use
$1+J>(n-3w)/(6w)\ge n/(9w)$.
The matching consequence follows by the
[diameter-matching support budget](../diameter-matching-support-budget-1964/theorem.md).

For arithmetic and small exact lattice diagnostics run `python3 -B verify.py`
and compare [replay.txt](replay.txt). These do not replace the
geometric argument.
