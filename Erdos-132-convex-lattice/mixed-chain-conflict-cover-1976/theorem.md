# Mixed chains and a conflict-cover criterion for two rare distances

Let $S$ consist of $n\ge5$ distinct planar points. Scale the second
largest distinct distance to one, and write $D>1$ for the diameter.
The second distance exists since at most three planar points are
pairwise equidistant. A rare distance is a realized positive length
occurring on at most $n$ unordered pairs. Write $N$ for the unit-pair
count. Use these disjoint classes:

* $A$: all diameter endpoints;
* $C$: all endpoints of **cuts**, unit pairs disjoint from $A$;
* $E$: the remaining sites outside $A$ with a unit neighbor;
* $I$: the remaining sites, of eccentricity strictly below one.

Use $a=|A|$, $i=|I|$, $B=C\cup E$ and $F=B\cup I$.

Assign to each $Y\in E$ **one** unit neighbor $T_Y$, necessarily
in $A$. Form a bipartite graph between $E$ and $A$ by joining $Y$
to every $U$ with $|T_YU|=D$. Call these pairs conflicts. One may
choose both the assignment and a vertex cover of its conflicts.
Write $\tau$ for the least possible size of the cover.

**Theorem.** There are two different rare distances if
\[
                        n\ge17(i+\tau)+62.                        \tag{1}
\]
In particular it suffices that
\[
                       17|A\cup C|\ge16n+62.                      \tag{2}
\]
Another sufficient condition replaces $\tau$ in (1) by
$\sum_{T\in H}\deg_D(T)$ for any $H\subseteq A$ supplying a unit
neighbor to every site of $E$, where $\deg_D$ counts diameter mates.
Indeed, $E$ is a cover, as is the union of the diameter neighborhoods
of the chosen supports. These are structural criteria, not a resolution
of the unrestricted conjecture.

Equivalently, for $Z\subseteq A$, let $f(Z)$ count sites $Y\in E$
such that **every** active unit neighbor of $Y$ has a diameter
mate outside $Z$. Then
\[
                  \tau=\min_{Z\subseteq A}\{|Z|+f(Z)\}.
\]
Indeed once $Z$ is the active part of the cover, precisely those
$f(Z)$ sites must themselves be paid for, since at every other
site a permissible support can be selected independently. Thus
a counterexample must have
$f(Z)>(n-62)/17-i-|Z|$ for **every** $Z$. Also for any fixed
assignment the bipartite matching theorem supplies at least $\tau$
vertex-disjoint conflict pairs; the intervening supports need
not be distinct.

The point is to retain diameter endpoints **alongside** sites on unit
support circles in the long-chain argument. The losses in (1) need
not include all diameter endpoints, or all sites on either type of
circle. The sites paid for in a cover are omitted as targets only;
they remain available as witnesses.

## 1. The crossing system

Write $V=A\cup C$ and take as edges all diameters and all cuts,
not all unit pairs. Each vertex is strictly exposed in $S$ by
the disk centered at its mate of radius the length of the edge.
Indeed the end of a cut has eccentricity one. Disjoint edges cross
in their relative interiors: for two diameters use the strict
diagonal-sum inequality; for a cut with ends $(\pm1/2,0)$ all
other sites have abscissa strictly between $-1/2$ and $1/2$,
and two such sites in the same closed half-plane have distance
below one. To see the latter, reflect and order their ordinates
$y_1\ge y_2\ge0$, and bound their squared distance strictly by
$(|x_1|+1/2)^2+y_1^2\le1$.

We recall the cyclic argument from the
[matching proof, §§1 and 3](../diameter-matching-support-budget-1964/theorem.md),
which uses just the crossing property and absence of isolated
vertices at this step. In cyclic order on $v=|V|$ vertices, list
all oriented edges $(x,y)$ with $x<y<x+v$, including all joint
translates by multiples of $v$, in lexicographic order. The
second coordinate cannot fall, by crossing. Every integer occurs
in both coordinates, so steps are $(1,0),(0,1),(1,1)$. The map
$(x,y)\mapsto(y,x+v)$ preserves order and its square shifts by
a full period, so it shifts by a half-period. A half-period of
entries represents each unoriented edge once.

If a simultaneous step $(1,1)$ occurs, start just after it at
$(x_0,y_0)$. The last entry of this half-period is
$(y_0-1,x_0+v-1)$ by the simultaneous step into the next half.
The contiguous blocks
\[
       H=[x_0,y_0-1],\qquad K=[y_0,x_0+v-1]
\]
partition $V$ modulo $v$ and **every** edge goes across them.
The graph is a forest: each single step in this list attaches
one fresh vertex, each simultaneous step starts a new component.
This includes the one-edge case directly.

Otherwise the graph is connected (successive edges meet) with
$v$ edges, by counting coordinate increments. Since diameters
and cuts have disjoint vertex sets, there are no cuts in this
case. In particular $V=A$. By §1 and §3 of the matching proof,
deleting the intermediate mates in each diameter fan leaves a
cycle on $h$ vertices, and the deleted vertices are leaves with
their pivots on that cycle. We call the cycle the core.

## 2. A mixed side is a monotone chain

Fix an assignment and cover attaining $\tau$. In the forest case
we use the two blocks above. In the cycle case first suppose some
diameter edge has **both** endpoints outside the cover. Choose
one of these endpoints $P$ on the core. In the cyclic fan of its
diameter mates choose any two consecutive mates $Q,Q'$ in the
order after $P$. These are consecutive in $A$ by the row steps
above. In cyclic order starting at $P$ let $H$ run from just
after $P$ through $Q$, and $K$ from $Q'$ through just before $P$.
Every diameter not incident to $P$ goes between the blocks,
since it must cross both $PQ$ and $PQ'$ if disjoint from them:
an edge wholly within $H$ is disjoint from and does not cross
$PQ'$, and similarly for $K$ and $PQ$. Omit $P$ as one extra
target. No retained $Y\in E$ has support $P$ (the uncovered
mate would conflict) or any diameter neighbor of $P$ (which
would cause a conflict with $P$).

We now form the **$H$-list**:
all uncovered sites of $H$ together with all uncovered sites of
$E$ assigned to $K$. Use the symmetric rule for the $K$-list.
For the $H$-list put $K^*=K$ in the forest case and
$K^*=K\cup\{P\}$ in the cycle case. Assign each list site $U$
a witness $T_U\in K^*$: keep its chosen support if in $E$,
otherwise take any edge mate. Thus the witness disk has radius
$D$ for $U\in A$ and one otherwise.

Every such disk contains the entire list and all of $K^*$.
For a diameter disk this is automatic. For the unit disk centered
at a cut end it follows from eccentricity one. For the unit
disk of a site $Y\in E$, the support $T_Y$ is within one of all
of $K$ by the block property, and of $P$ when present by the
choice of $P$. It is within one of each listed active vertex by
the cover, and of all the other list sites by their eccentricity.
In particular even a deleted support can certify strict exposure
on the enlarged list. All of $K^*$ is strictly exposed already
in $S$.

For $|K^*|\ge2$, all list sites are strictly on the complementary
side of the chord between the bounding vertices $U_0,V_0$ of the
contiguous block $K^*$ (the side containing $H$). This is clear
for $H$. Consider a listed $Y\in E$. It cannot be on the line
beyond the chord by strict extremality of the endpoints. The
chord and the part of $\operatorname{conv} V$ on the block side
form $\operatorname{conv}K^*$ by the polygon split. This is inside
the unit disk at $T_Y$, with every nontrivial convex combination
strictly inside. Thus $Y$ cannot be there either.

If $Y$ were exterior on the block side, the hull of $V\cup\{Y\}$
would have both $Y$ and $T_Y$ on the closed block arc. In the
forest case choose a bounding vertex other than $T_Y$, and
one of its edge mates in $H$. In the cycle case choose $P$ and
its mate $Q\in H$. In either case the chosen edge is disjoint
from $YT_Y$ and does not cross it: neither of its ends lies
between $Y,T_Y$ along the block arc. With a diameter this would
force both diagonals of the quadrilateral to be diameters by strict
diagonal sum and the gap above one, impossible through $Y$.
With a cut both diagonals are at most one, also impossible.
This proves the side assertion. If $|K^*|=1$ no chord separation
is needed: just start the enlarged cyclic order immediately
after this one witness.

Order the list along its single arc in the enlarged hull. For any
triple $U,V',Z$ in this order, $U,V',Z,T_U$ occur cyclically.
Translate $U$ to zero and write $p,v',z,w$ for the vectors to
$T_U,V',Z,T_Z$. All list pairs have length at most one (the
block has no internal diameter). The ray $z$ is strictly between
$p$ and $v'$, whose angle is acute by $|p-v'|\le|p|$.
If $|v'|\ge|z|$, write $z=\alpha p+\gamma v'$ with
$\alpha,\gamma>0$. Projection perpendicular to $p$ gives
$\gamma<1$, and strict exposure gives $\alpha+\gamma>1$.
By disk containment and subtraction of squares,
\[
                w\cdot p>0,\qquad
                w\cdot p\ge w\cdot z,\qquad
                w\cdot v'\ge w\cdot z.
\]
Indeed $|p-w|\le|p|$ and $w\ne0$, while
$|w-p|,|w-v'|\le|w-z|$ and $|p|,|v'|\ge|z|$.
It follows that
\[
 w\cdot z>(1-\gamma)w\cdot p+\gamma w\cdot v'\ge w\cdot z,
\]
impossible. Reversal proves $|UZ|>\max(|UV'|,|V'Z|)$.
There are no three collinear sites by exposure. This proves
the mixed-chain assertion, and the same proof applies to the
other side, interchanging $Q$ and $Q'$ in the cycle case.

## 3. When the cover hits every diameter of a cycle-type graph

Assume the remaining cycle case of §1, with no diameter having
both ends uncovered. Then $\tau\ge h/2$ just by covering the
core cycle. There is no cut. Assume $N>n$, as otherwise unit
and diameter are already rare. The matching proof, §2 (1),
has no simultaneous jumps here and gives
\[
                    a+i\le2h-1.
\]
We show that $n\ge17\tau$ already suffices in this branch.
We then have $|F|\ge2$, since otherwise $n\le2h$.

Let $d$ be the third-largest distance, present since all pairs
in $F$ are below one. Let $e$ count active unit pairs (both
ends active), and $j$ the active-unit contacts of sites in $B$
beyond their first. The active mark count of the matching proof
gives $e\le h$ (in the jump deficit notation $\beta=q=0$ and
$\rho\ge0$). Hence
\[
                 N=e+|B|+j,\qquad j\ge a+i+1-h .
\]
No deleted fan leaf has a unit neighbor in $F$. Indeed such a
leaf is strictly intermediate on the diameter circle at its
pivot, and all rays there lie in an open semicircle by the
diameter disk about a mate. Some extreme of the fan would be
strictly farther from this neighbor, impossible. Thus only the
$h$ core sites can support $B$.

The unit graph among the $a-h$ deleted leaves has maximum degree
two: from an active pin, any three unit targets in $A$ lie on
rays in an open semicircle together with the diameter witness
of the intermediate target. One extreme would be farther from
that witness than the diameter. Hence greedily choose a subset
$M$ of at least $(a-h)/3$ leaves with no mutual unit pair.
There are no diameters among leaves. It follows that every pair
inside $F\cup M$ is at most $d$.

Use the [no-cut proof, §§1–2](../no-unit-cut-third-rank-1937/theorem.md)
with these populations. Among $B$ sites on the unit circle at
a core support, take the first and last by angle in its open
semicircle. Each multiply supported site is extreme at every
support (measure to any other support); hence at most $2h-j$
different sites occur in these lists. Every $B$ end of a $d$-pair
in $F\cup M$ is extreme at each of its supports: otherwise an
extreme would be farther from the other end, impossible in
$F\cup M$. The other end cannot coincide with that support.
By the planar diameter bound, at most $2h-j+i+|M|$ such
$d$-pairs in total occur inside $F\cup M$.

The remaining $d$-pairs contribute at most
\[
                       a+2(a-|M|)+(a-|M|+i).
\]
Here the first term bounds all active-active pairs, allowing
overcount, by the same angular witness argument as for unit
targets. For the second term, from an active pin there are at
most two $B$ targets at $d$ by the same argument with a unit
witness: every $B$ site lies within one of that witness. For
the last, all sites of $I$ lie within $d$ of every site of
$A\setminus M$. The disk-contact bound (2) of the no-cut proof,
applied to these $a-|M|\ge h\ge3$ strictly exposed centers, gives
at most $a-|M|+i$ contacts. Thus
\[
 \begin{split}
 \mu(d)&\le4a+2h-j+2i-2|M|\\
       &\le2a+5h-2-2|M|\\
       &\le (4a+17h)/3-2 < 17h/2\le17\tau .
 \end{split}
\]
This proves the claim in this branch.

## 4. The global count

The diameter is rare by the planar diameter bound. If it is
unique use the [unique-diameter theorem](../unique-diameter-two-rare-distances-1930/theorem.md).
Otherwise suppose all other lengths are nonrare. Then $N>n$ and
the number $L$ of distinct lengths satisfies
\[
               (L-1)(n+1)+2\le\binom n2,\qquad
               L\le\lfloor(n-1)/2\rfloor .
\]
Section 3 rules out its branch under (1). In all other cases
the two lists of §2 between them retain at least $n-i-\tau-1$
sites, losing at most one extra pivot. Put $J=i+\tau$.
The longer list has length
\[
 u\ge\lfloor(n-J)/2\rfloor,\qquad
 s=L-u+1\le\lfloor J/2\rfloor+1.
\]
The latter follows by taking the two parities of $n$; $s\ge0$
by the strictly increasing distances from the first list site.
By (1),
\[
                 u\ge 8J+31\ge16s+15 .
\]
[Theorem A of the signed-jump proof](../sharp-chain-angular-rigidity-1957/theorem.md)
now gives at least two rare distances, the required contradiction.
This proves (1) and its stated consequences. $\square$

For auxiliary checks of the crossing splits through nine vertices
and the scalar inequalities, run `python3 -B verify.py` and compare
[replay.txt](replay.txt). These checks do not replace the proof.
