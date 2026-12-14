# Balanced reciprocal farthest pairs and regular-polygon rigidity

Let a finite set of $n$ distinct planar sites determine $K$ positive
distances. A reciprocal farthest pair is an unordered pair $X,Y$
whose distance is a maximum from **both** $X$ and $Y$ in the full
set. Ties are allowed. Take any family of reciprocal farthest pairs
containing all the diameter pairs. Write $\mathcal H$ for the set of
their endpoints and put
$$
 M=|\mathcal H|,\qquad S=2K+2-M,\qquad L=\lceil S/2\rceil .
$$
In particular one may use:

* the diameter endpoints $A$ alone;
* $A\cup C$, adding all endpoints of second-largest-distance pairs
  with neither endpoint in $A$ (cuts), when $K\ge2$;
* all reciprocal farthest endpoints, including any lower ranks.

In the second choice, neither end of a cut can see a greater length,
so these really are reciprocal pairs. The largest family gives the
least restrictive test.

**Theorem.** Always $S\ge0$. If
$$
                         K\ge \max(31,52L+11),                     \tag{1}
$$
the sites consist of vertices of a regular $q$-gon, possibly with
holes, and optionally its center. Let $\eta$ be 1 when the center
is present and 0 otherwise; set $\kappa=\eta[6\nmid q]$ and
$\tau=q\bmod 2\in\{0,1\}$. Then
$$
          q=2(K-\kappa)+\tau,\qquad
          q-(n-\eta)\le S-2-2\kappa+\tau .
$$
The diameter graph on its endpoints is a matching if and only
if $q$ is even. In particular any nonstar diameter component
forces $q$ odd.

A distance is called rare if it occurs on at most $n$ unordered
pairs. Under (1) **every distance is rare**, except that if the
center is present and $6\mid q$ the radius is rich. In all cases
at least $K-1$ distinct distances are rare. The exception is
necessary: a regular $6r$-gon with its center has $K=3r$,
$M=6r$ for the active choice, $S=2$, and $12r$ pairs at
the radius, with (1) holding for $r\ge21$.

No hypothesis of a cut, no cuts, a nonstar, a forest, or a bound on
the number of diameter components is required. This is a conditional
classification, not a solution of the unrestricted rarity problem.
We use the quantitative chain lemma of [2460 §1][chain] (main a05c562a3eaa03f7df8155e5a9db53392ef1361a)
and its transfer rule. Its global cut hypotheses and global
classification are **not** invoked. The author of 2460 also suggested testing
its mate order on the active-only arcs of a diameter. See its
related-work paragraph
for context on the regular-polygon question. What matters here is an
explicit incidence test, not a claim of a sharp constant or priority.

## 1. A balanced edge without deleting endpoints

Call the chosen pairs edges, and their other ends mates. Every
vertex of $\mathcal H$ is strictly exposed: the disk centered at
any mate and through this vertex contains all sites, so the tangent
line exposes it. In particular $\mathcal H$ is in strict convex
position when $M\ge3$. Two disjoint edges cross in relative
interiors: otherwise they would be opposite sides, of lengths $a,b$,
of a strictly convex quadrilateral. Its diagonals would have sum
at most $2\min(a,b)\le a+b$, whereas a strict diagonal sum follows
by the triangle inequality at their intersection.

Fix an edge $UV$, and take one open arc of $\mathcal H$ from $U$
to $V$, in forward circular order $P_1,\ldots,P_a$. A mate of
any $P_i$ lies in the opposite open arc or is $U$ or $V$.
No chord internal to the open arc is a diameter, since all
diameters are edges. These internal lengths strictly increase under
proper inclusion of index intervals. Indeed for $i<j<k$ take any
mate $Z$ of $P_k$. In order $P_i,P_j,P_k,Z$ the diagonal sum gives
$$
           P_iP_k+P_jZ>P_iP_j+P_kZ,\qquad P_jZ\le P_kZ.
$$
Reverse for the other endpoint. Thus $a-1\le K-1$ by an increasing
chain from span one to full span, also trivial if $a\le1$.
The same holds on the opposite arc. Consequently $M\le2K+2$,
including trivially $M\le2$.

Apply this split **at each edge incident to any fixed vertex**
$X$. The number of vertices strictly between $X$ and a mate,
reading forward, belongs to $[M-K-2,K]$ since both arc counts
are at most $K$. Different mates give different counts. Hence
$$
                            \deg(X)\le S+1 .                       \tag{2}
$$
This is not limited to vertices on any one arc.

We now assume (1), so $M$ is large. A balanced edge always
exists, with its two open-arc counts differing by at most one.
To see this, index the ordered vertices modulo $M$, lifting to
the integers. In row $i$ put the second coordinates of every
oriented edge $(i,j)$ with $i<j<i+M$, in increasing order.
Every row is nonempty. The maximum in row $i$ is at most the
minimum in row $i+1$: a violation would give edges with lifted
order $i<i+1<j'<j<i+M$, disjoint and not crossing. No integer
second coordinate is missing from the entire lifted list since
that vertex has a mate and both orientations are present. Thus
within and between rows the second coordinate advances by at
most one. The first also advances by at most one, with both
advances allowed at the same step. There is no exceptional
wrap, by the integer lift.

Along the list from $(i,j)$ to $(j,i+M)$ the count $j-i-1$
therefore changes in steps of absolute value at most one to its
complement in $M-2$. This proves balance. Choose such an edge
as $UV$ from now on. Put $s=K-a$ for each open arc separately.
The two slacks $s_1,s_2$ are nonnegative, sum to $S$ and are at
most $L$; write $N=a-1=K-1-s$ and
$$
 R=\lfloor (K-1-L)/2\rfloor .
$$
Thus $N\ge51s+10$, $a\ge K-L>S+3$ and
$R\le\lfloor N/2\rfloor$. In particular
$$
                 2(R-2)\ge51L+5,\qquad R-2>15L+12 .               \tag{3}
$$
For the second inequality use $L\ge1$ or, if zero, $K\ge31$.

## 2. The two arc circles coincide

Rank all distances of the full configuration in increasing order
from 1 to $K$. By §1, internal chords on either open arc have
ranks at most $K-1=N+s$ and satisfy the strict inclusion rule.
The chain lemma [2460 §1][chain] applies to each arc with these
actual ranks. All its points lie on a circle, with all but
$b\le9s/4$ of the consecutive steps given by a single rotation
about its center. The rotations for the two arcs need not agree.

Here is the exact key interface from that lemma. For each arc use
keys $2,\ldots,R-1$. A pin observes a key $r$ if it sees three
consecutive sites of the arc at ranks $r-1,r,r+1$ in either
order, with both steps given by the rotation. The key recovers
the unordered pair of radii of the pin and middle site about the
arc center, from [2460 (4)][chain]. Thus a pin observing any
key observed by the reference pin (the first site of the arc)
lies on its circle. An increasing list of consecutive arc sites
seen from a pin, in either direction, missing at most $z$ ranks
in $1,\ldots,R$ loses at most $3z+2b$ keys. Indeed a missing
rank costs at most three keys and each exceptional step costs
at most two. The reference loses at most $3s+2b$ keys, using
the increasing list of $N$ other sites of the arc. Overall if
$z\le s+4$, combined losses are at most
$6s+12+4b\le15L+12<R-2$. This argument works with the possibly
shortened key range $R$ because the same failure bounds still hold.

From $U$, the contacts along $P_1,\ldots,P_a$ strictly increase
until terminal mates: if $j<k$ and $P_k$ has a mate other than
$U$, the comparison of §1 with first point $U$ gives
$UP_j<UP_k$. A mate of $U$ already realizes the largest
possible distance from $U$. Thus the nonmates form an increasing
prefix. By (2) and $a>S+3$ it contains at least two sites, so
$U$ is not the arc's circle center. At most two terminal sites
are mates, by intersection with a circle about $U$. Therefore
the prefix misses at most $K-(a-2)=s+2$ of the full ranks.
Reversal handles $V$. The key rule puts both $U,V$ on both
arc circles.

We find a third shared point. Use the order on the opposite
arc running from $V$ to $U$, allowing these endpoints as its
first and last positions. If $i<j$, distinct mates of $P_i,P_j$
must be ordered in that same direction by crossing. Let $Y$
be a mate of $P_3$. It is on the opposite **open** arc since
the first and last two positions are the only possible mates
of $V,U$ respectively.

The point $Y$ cannot be the first arc's center. If it were,
every $P_i$ would have the same distance to $Y$. For
$2\le i\le a-1$ a mate $Z$ of $P_i$ strictly after $Y$
would give $P_iY>P_{i+1}Y$, by the order $P_i,P_{i+1},Y,Z$
and $P_{i+1}Z\le P_iZ$. A mate before $Y$ similarly gives
$P_iY>P_{i-1}Y$. Thus every such $P_i$ would have to be a
mate of $Y$, contradicting $a-2>S+1$ and (2). This step does
not assume that a site at the same radius as one of $Y$'s
mates is automatically a reciprocal mate.

For $i\ge5$ all mates of $P_i$ are strictly after $Y$.
Indeed earlier is excluded by crossing and equality would force
$P_4$ to have mate $Y$ by the ordering on both sides. Then
$P_3,P_4,P_i$ would be equidistant from $Y$, making it the
excluded center. The same diagonal comparison now shows that
$Y$ sees $P_a,\ldots,P_5$ at strictly increasing distances.
There are $a-4$ sites, missing at most $s+4$ ranks. The key
rule puts $Y$ on the first circle as well. The circles coincide
through $U,V,Y$.

## 3. Two semicircle passes for an arbitrary pin

Write $O$ and $v>0$ for the common center and radius.
Every point of $\mathcal H$ lies on this circle. Fix any other
site $W\ne O$. Split $\mathcal H$ into two disjoint lists by
angular offset around $O$ from the ray $OW$: take the offsets
in $[0,\pi)$ in increasing order, and those in $[\pi,2\pi)$
in decreasing order. On each list the squared distances to $W$
$$
                      OW^2+v^2-2v\,OW\cos\theta
$$
are strictly increasing. This holds whether $W$ is inside or
outside the disk; no direction is used twice. The sum of the
missing-rank counts over the two lists in $1,\ldots,K$ is
$2K-M=S-2$. If this is negative there is no such $W$.

Count the $2(R-2)$ potential observations, keeping the two
passes distinct even when they use the same key.

* Missing ranks eliminate at most $3(S-2)$ observations. The
  other triples are consecutive in the list in which they occur
  and hence consecutive in circular order. Discard at most six
  per pass containing $U$ or $V$. Each remaining triple lies
  wholly in a single open arc.
* The lists are disjoint, so a broken step in either arc costs
  at most two observations **in total**, not two per pass.
  This discards at most $2(b_1+b_2)$.
* Impose that the same key be observed by the reference pin
  for the arc containing the triple. The two references miss
  at most $3S+2(b_1+b_2)$ keys counted with multiplicities.
  One missing key can cost at most two observations of $W$,
  one in each pass.

The total loss is at most
$$
       9S+6+6(b_1+b_2)\le45S/2+6\le45L+6<2(R-2)
$$
by (3), since now $S\ge2$. A surviving key puts $W$ on the
circle. Thus only the center can be exceptional, even if the
full set had other hull vertices not listed in $\mathcal H$.

## 4. Angular differences and the possible rich radius

Let $X$ be the angles of the $n-\eta$ sites on the circle,
in $\mathbb R/(2\pi\mathbb Z)$. For $G=X-X$ we have
$$
           |G|\le2K+1<3M/2\le 3|X|/2 .
$$
Indeed each positive chord has at most two angle differences,
and the strict inequality follows from $K+2>3S/2$ by (1).
For any $x=b-a$ in $G$, the sets $X-a,X-b$ both lie in $G$,
so $|X\cap(X+x)|\ge2|X|-|G|>|X|/2$. For $x,y$ in $G$ there
is therefore a $z$ in $X\cap(X+x)\cap(X+y)$, giving
$x-y=(z-y)-(z-x)\in G$. The finite subgroup $G$ consists of
multiples of $2\pi/q$ for $q=|G|$: divide each representative
and also $2\pi$ by the least positive representative. Thus
$X$ lies in a translate of $G$, and all circular chord steps
$1,\ldots,\lfloor q/2\rfloor$ actually occur.

Here $q\ge M\ge7$, so the longest chord exceeds the radius.
If $q$ is even, the diameter is an antipodal chord and its
edges form a matching on their endpoints. If $q$ is odd, the
longest step $(q-1)/2$ runs through one cycle on the full
$q$-gon, since it is coprime to $q$. A matching among the
present vertices would allow at most two present in every
three consecutive vertices on that cycle. This contradicts
$3|X|>2q$ upon summing over all starts. Hence odd order is
equivalent here to having a diameter vertex of degree at least
two.

The radius equals a chord exactly when
$2\sin(\pi j/q)=1$ with $1\le j\le q/2$, equivalently
$6j=q$. Therefore $K=\lfloor q/2\rfloor+\kappa$ and
$q-(n-\eta)\le q-M=S-2-2\kappa+\tau$ as claimed.

Each chord step contributes at most $|X|$ unordered pairs
because its graph has maximum degree two. The center, if
present, contributes exactly $|X|$ pairs, all at the radius.
When $6\nmid q$ this rank is separate. When $6\mid q$ and
the center is present, there are additionally at least
$2|X|-q>|X|/2>1$ unordered chord pairs at that rank: use
the overlap with the translate by the angle $\pi/3$, which
counts each such pair once. The radius then has multiplicity
strictly greater than $|X|+1=n$. No other rank can be rich.
In particular the number of **distinct** rare lengths is at
least $K-1\ge30$, more than the two required for a rarity
witness. $\square$

## Supplementary replay

Run `python3 -B verify.py` and compare with [replay.txt](replay.txt).
The checks are finite diagnostics only, not used to infer the
general theorem.

[chain]: https://github.com/blakestone-x/math/blob/a05c562a3eaa03f7df8155e5a9db53392ef1361a/Erdos-132-convex-lattice/linear-rank-deficit-and-regular-polygon-classification-2460/theorem.md
