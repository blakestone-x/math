# Sharp second-distance multiplicity at fixed order and diameter matching number

Consider $n\ge3$ distinct points in the Euclidean plane with at
least two distinct distances. Let $\nu$ be the largest number
of vertex-disjoint pairs attaining the diameter. Intersections
of the segments are allowed; it is their endpoints that must
be distinct. Write $N$ for the number of unordered pairs at
the second largest distinct distance.

Vesztergombi's [second-distance bound](https://doi.org/10.1016/0012-365X(87)90027-6)
gives $N\le3n/2$; the [joint extremal problem](https://doi.org/10.1016/0012-365X(95)00202-8)
considers the number of diameter pairs. Our parameter here is
their **matching number**, not their total number. We use the
jump deficit and fan pruning below. No priority claim is made.

## 1. The answer

For $2\le\nu\le\lfloor n/2\rfloor$, the exact maximum is
$$
 \boxed{\ \begin{cases}
     2n-2\nu, & 2\nu\le n\le4\nu,\\
     n+2\nu, & n=4\nu+1,\\
     n+2\nu+1, & n\ge4\nu+2.
 \end{cases}\ }
$$
If one restricts to diameter forests, the exact maximum for
these $\nu$ is $\min(2n-2\nu,n+2\nu)$.
For $\nu=1$ the unrestricted and forest answers are both
$2$ for $n=3$, and $n+1$ for all $n\ge4$.

Here is also the equality test for the **unrestricted** maximum
when $\nu\ge2$. Normalize the second distance to one and denote
the diameter by $D>1$. Write $A$ for the active sites (endpoints of
diameters), $a=|A|$, $f=n-a$, and $e$ for the number of unit
pairs within $A$. Write $K$ for the intersection of the closed
unit disks centered at the active sites. A corner of $K$ is a point
in it with at least two tight centers; a single is a boundary
point tight at exactly one. The test is among configurations
already satisfying the indicated distance ranks.

* For $n<4\nu+1$ the diameter graph on $A$ must be a matching
  of $\nu$ edges with $e=2\nu$.
* For $n>4\nu+1$ the active polygon must be a regular
  $(2\nu+1)$-gon with $e=2\nu+1$.
* At $n=4\nu+1$ either alternative is allowed.

In every case, if $f>0$, $K$ must have interior and the $f$ new
sites must consist of $\min(f,a)$ corners and $f-\min(f,a)$
singles. These conditions are necessary and sufficient. Thus
the transition order permits the matching with all its corners
and one single, or the odd polygon with exactly one corner omitted.

## 2. The ledger

Assume first $\nu\ge2$, so $a\ge4$. Prune $A$ by deleting
the strict intermediate mates in each diameter fan, using
the original fan orders. By
[1964 §§1–3](../diameter-matching-support-budget-1964/theorem.md),
these are leaves. The remaining graph $H$ on $T$ sites has
all degrees one or two. Put $u=a-T$. There are two cases.

* In a forest each component of $H$ is a path and the original
  component survives on at least three vertices if it had
  at least two edges. Write $k$ for the number of paths with
  at least three vertices. A path on $t\ge2$ sites has
  $t-[t\ge3]\le2\lfloor t/2\rfloor$. Taking the union of
  these matchings gives $T-k\le2\nu$.
* Otherwise $H$ is a cycle. Set $k=0$; the cycle matching gives
  $T\le2\nu+1$. The cycle is odd: disjoint diameter edges cross
  by the strict diagonal-sum inequality. In a cycle of even
  length $2r$, deleting the ends of any edge leaves a path on
  $2r-2$ vertices alternating between its two open half-planes.
  In the convex order of the cycle vertices the edge therefore
  joins opposite vertices, one of only $r$ such pairs, impossible.
  Here the convex order exists since all active sites are strictly
  exposed by disks at their diameter mates.

We use the following active count, with $q$ the number of pairs of
active hull gaps occupied by unit pairs of inactive sites (cuts):
$$
                    \rho=T-k-2q-e\ge0.                        \tag{1}
$$
For $f\ge2$ this is exactly the active mark estimate of the
[jump deficit](../second-distance-occupancy-defect-1867/theorem.md),
where the same-letter count is $u$ and the count of single steps
after simultaneous steps is $k$ by 1964. Indeed cuts have strict
hull endpoints exposed by their partner disks, and the jump
deficit puts them only across simultaneous steps. For $f=0,1$,
$q=0$ and 1964 §2 gives the active estimate directly, independently
of any lower bound on inactive population. In particular (1)
gives $e\le T$ in the cycle case.

Except for the singleton issue in §3, we claim
$$
               N-n\le\min(T,f)-u-k-q-\rho.                    \tag{2}
$$
This is immediate for $f=0$. If $f>0$ and $K$ has interior,
apply [2255 §§2–4](../fixed-diameter-polygon-second-rank-optimum-2255/theorem.md).
There are $T$ corners, each with two tight centers. The unit
incidences other than the $e$ active pairs contribute at most
$$
                        f+\min(T+q,f+q).
$$
For clarity, these bounds use actual cuts: each group with
$m$ participating sites uses up two distinct corner opportunities,
contributing at most three above the $m$ baseline pairs and at
most $m+1$ above that baseline. Indeed the cuts number at most
$m-1$, and the active contacts number at most four and at most
$2m$. Nonparticipants contribute at most one above baseline
per site and only at an available corner. The groups are disjoint,
as in 2255. Subtracting $n=a+f$ and inserting (1) gives (2).

## 3. Singleton exception

For $f>0$, $K$ must be nonempty, and if it has no interior then
it is a singleton by strict convexity, with $f=1$. Translate
it to zero. The tight active sites on the unit circle cannot
lie in an open semicircle, since a small displacement toward all
of them would give interior. Thus their convex hull contains
zero; two or three suffice, by triangulation or an edge containing
zero. An antipodal pair or a cyclic gap at least $120^\circ$
and at most $180^\circ$ among such a triple gives $D\ge\sqrt3$.

For any disjoint diameter pairs $PQ,UV$, their four ends must
carry at least two further diameter pairs. Otherwise the sums of
the two swapped lengths in the two possible pairings are bounded,
in some order, by $D+1$ and $2$. With the two diameter vectors
$Q-P,V-U$, the norm of their sum is bounded by one swapped sum,
the norm of their difference by the other. The parallelogram law
gives $4D^2\le(D+1)^2+4$, or $D\le5/3$, impossible.

Thus $H$ cannot have two disjoint edges: its maximum degree two
would force a four-cycle on their ends, already excluded.
Consequently $T\le3$. The sole inactive site cannot be tight at
a removed fan mate by 1964 §2 (its unit disk contains the two
fan extremes and strictly contains the open short diameter arc).
It follows that $N\le e+T\le6$. If $a=4$, the original matching
of size two already forces at least four diameter pairs among
the six active pairs, so $e\le2$ and $N\le5$. Thus in all cases
$N<2n-2\nu$ since $n=a+1$ and $2\nu\le a$; the bounds $n+2\nu$
and $n+2\nu+1$ are also strict.

## 4. Upper bounds and equality

By (2), $N-n\le f\le n-2\nu$, and also $N-n\le T-k$, which
is at most $2\nu$ for forests and $2\nu+1$ for cycles after
pruning. At $n=4\nu+1$ the simultaneous conditions
$T\ge2\nu+1$, $f\ge2\nu+1$ would imply $n\ge4\nu+2$.
This proves the claimed upper bounds.

When $n\le4\nu$, attaining $N-n=n-2\nu$ forces
$a=2\nu$ and $u=k=q=\rho=0$. Only the matching remains
since an even cycle is impossible. When $n\ge4\nu+2$,
attaining $N-n=2\nu+1$ forces a cycle, $T=2\nu+1$ and
$u=q=\rho=0$. At the transition $n=4\nu+1$, attaining
$N-n=2\nu$ forces $u=k=q=\rho=0$ as
$\min(T,f)\le\lfloor n/2\rfloor=2\nu$. Thus $a=T$ is
either $2\nu$ or $2\nu+1$ and the respective graph types
are forced as before.

In both types $e=a$. In the cycle case the active polygon
is strictly convex of odd order at least five, its entire
diameter graph is the cycle and its own second chord length
one is attained $a$ times. It is therefore regular by
[1549](../odd-diameter-cycle-sharp-chord-rigidity-1549/theorem.md).
With no cuts, equality in (2) requires exactly $\min(T,f)$
corners and the other inactive sites singles. Conversely
$e=a$ alone forbids cuts by (1) and in fact forces
$\operatorname{diam}K<1$ for nonempty $K$: two points at
distance at least one in $K$ would give a pair exactly one
apart by convexity, and adding just that pair to $A$ would
contradict (1). Neither point could be active, since $K$
excludes each site having a diameter mate. Hence the stated
corner and single counts give
$N=a+f+\min(a,f)$, exactly the asserted value at the
corresponding orders.

## 5. Attainment and matching one

Take a regular $2\nu$-gon for the forest bound at all orders
and for the unrestricted first two regimes. The diameters
are opposite pairs. The second chord is the step $\nu-1$
chord, occurring $2\nu$ times. For the last regime and the
other transition alternative use a regular $(2\nu+1)$-gon:
step $\nu$ gives the diameter cycle, step $\nu-1$ exactly
$2\nu+1$ second chords. In either polygon the second chord
exceeds the circumradius (its central angle is at least
$72^\circ$), so after normalizing it to one the center is
interior to $K$. There are $a$ corners by 2255 and positive
arcs giving arbitrarily many distinct singles. Since $e=a$,
the whole body has diameter below one as just proved. The
required choices thus coexist, preserving the diameter graph,
the literal second length and all claimed counts.

For $\nu=1$, the active graph consists of a triangle or one
star, possibly a single edge: any edge missing the common
vertex of two incident edges must join their remaining
endpoints, precluding any further edge. A triangle has
$e=0$ and no cuts (a cut would have to cross all three edges).
In a star with at least two leaves, the two angularly outermost
leaves give the only possible active unit by strict chord order.

For the triangle or a star with at least two leaves, $T=3$.
When $K$ has interior, the cap count above gives
$N-n\le e+3+q-a$. For the triangle this is at most zero;
for a star with a cut, $q=1$, since all leaves must be in
the block opposite the hub. A cut forbids a unit pair
between the extreme leaves: its two ends and the two
leaves give disjoint noncrossing unit edges with all
four other lengths at most one. Thus $e=0$ if $q=1$,
and $e+q\le1$ for every star. This proves $N-n\le1$.
If $K$ is empty or a singleton, $f\le1$, and the same
bound follows since a lone inactive site has at most
three active contacts. For a single active edge, $T=2$,
$e=0$, $q\le1$ by the segment convention of 2255, so
$N-n\le1$ as well, with the empty and singleton cases
immediate.

When $n=3$ a unique diameter and two equal smaller sides
give the maximum two. For every $n\ge4$ take one segment
of length $\sqrt3$ and $f=n-2$ new sites. Its two unit-circle
corners are exactly one apart. Select both, then arbitrarily
many singles as in 2255 §5. This realizes $N=f+3=n+1$
with no additional diameter endpoint. $\square$

The standard-library diagnostic `verify.py` checks a finite
range of the integer ledger and the extremal polygon counts.
It is not a substitute for the geometric proof.
