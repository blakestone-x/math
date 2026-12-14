# Regular-polygon rigidity from farthest targets with virtual sources

Let $\mathcal P$ be a finite set of $n\ge2$ distinct planar sites with
$K$ distinct positive distances. Define
$$
 F=\{X\in\mathcal P:\text{ for some }Z\in\operatorname{conv}(\mathcal P),
                \quad |ZX|=\max_{T\in\mathcal P}|ZT|\}.
$$
The source $Z$ can be any point of the **closed convex hull**, not
necessarily a site. Ties count. In particular $F$ contains all
diameter endpoints, all reciprocal farthest endpoints, and every
target farthest from some site even without reciprocity. Put
$M=|F|$ and $S=2K+2-M$.

**Theorem.** We have $S\ge0$. If
$$
                           K\ge\max(28,52S+11),                              \tag{1}
$$
then $F$ consists of vertices of a regular $q$-gon, and the only
possible site outside $F$ is its center. With $\eta=1$ for a present
center and 0 otherwise, $\kappa=\eta[6\nmid q]$ and
$\tau=q\bmod2\in\{0,1\}$, one has
$$
       M=n-\eta,\quad q=2(K-\kappa)+\tau,\quad
                   q-M=S-2-2\kappa+\tau .
$$
Every positive distance has at most $n$ unordered pairs except for
one rich distance exactly when the center is present and $6\mid q$:
then it is the radius. Thus at least $K-1\ge27$ different distances
are rare (multiplicity at most $n$).

In particular, in **any** configuration failing to have two distinct
rare distances,
$$
                         n-|F|>(n-230)/104.                        \tag{2}
$$
This deficit counts sites which are not farthest from **any**
allowed source. It is a restriction, not a solution of the general
rarity problem; (2) is vacuous at small orders.

We use the chain lemma [2460 §1][chain] and the final circle
arguments [2467 §§3–4][balanced]. For reciprocal endpoints alone
2467 gives a better numerical threshold. Here farthest sources
need not be targets, much less reciprocal partners; we do **not**
assume a balanced edge for $F$. Instead we give a geometric
substitute for the circle-gluing step. See 2460 for related
regular-polygon work. No optimal constant or priority is claimed.

## 1. Exposed targets and opposite sources

Rescale the diameter to one. Every point of $F$ is strictly
exposed: the disk about its source through it contains the full
set, and its tangent there exposes it. In the collinear case
only the two extreme sites qualify; (1) cannot hold,
so take the noncollinear case. List $F$ in hull order.

Fix **any** diameter and put its endpoints at $U=(0,0)$ and
$V=(1,0)$. Every other point of the full convex hull lies
strictly between the vertical supports $x=0$ and $x=1$,
since the hull is in both closed unit disks at $U,V$. Thus
its upper boundary from $U$ to $V$ is the graph of a nonnegative
concave function, and the lower boundary is its counterpart
under reflection (not necessarily the same function). All
members of $F$ other than $U,V$ lie strictly above or below
the diameter line; collinear intermediate points cannot be
strictly exposed.

Every target has a source on the boundary of the full hull.
Indeed, move any witnessing source along the ray away from
the target until hitting the boundary. With target $X$,
$Z'=Z+t(Z-X)$, $t\ge0$, we have
$$
 |Z'X|^2-|Z'T|^2
 =(1+t)(|ZX|^2-|ZT|^2)+t|XT|^2\ge0 .
$$
We claim that for a target on the upper arc this boundary source
lies on the **opposite closed boundary**, including the possibilities
$U,V$. Take two upper boundary points $P=(p,y)$ and $Q=(q,z)$
with $0<p<q<1$. By concavity $y\ge pz/q$, and $z^2\le1-q^2$.
Thus
$$
 PV^2-PQ^2=(1-q)(1+q-2p)+2yz-z^2
        \ge(1-q)(1+q-2p)+(2p/q-1)z^2>0.
$$
If $2p\ge q$, the first term is positive. Otherwise substitute
$1-q^2$ for $z^2$ on the right, obtaining $2p(1-q)/q>0$.
Reversal gives $QU>PQ$. Hence neither of the two points can
be a farthest target of the other. This also treats sources
in the interiors of upper hull sides. Reflecting the entire
argument treats the lower arc.

Let $P_1,\ldots,P_a$ be the upper targets from $U$ to $V$.
For $i<j<k$ take an opposite boundary source $Z$ for $P_k$.
The four points $P_i,P_j,P_k,Z$ are in strict convex order:
the three targets are strictly exposed, and $Z$ is on the
other side or on the diameter segment, outside their triangle.
Consequently
$$
 P_iP_k+P_j Z>P_iP_j+P_k Z,\qquad P_j Z\le P_k Z.
$$
Reversing gives the other strict inclusion comparison.
Distances **among the open-arc targets** therefore increase
under proper inclusion of nondegenerate index intervals. These
distances are all below the diameter, by the same-side comparison
above. Thus $a\le K$ by the chain of $a-1$ different spans
when $a\ge2$; trivially otherwise. This applies to either arc
of every diameter, proving $S\ge0$.

It also gives a degree bound: for any diameter endpoint $X$,
the number of targets strictly before a diameter mate, starting
from $X$ in one fixed circular direction, is in $[M-2-K,K]$
by applying the preceding split to that pair. Thus $X$ has at
most $S+1$ diameter mates.

For the endpoint comparison, if $j<k$ and $UP_k<1$, its
chosen opposite source cannot be $U$ since $UV=1$.
The same strict quadrilateral argument gives $UP_j<UP_k$.
Indeed $U,P_j,P_k,Z$ remain in strict convex position: $U$ is
exposed and if $Z$ is on the diameter segment it is distinct
from $U$, so outside the triangle of the first three.
Consequently from $U$ the distances are a strictly increasing
prefix followed by terminal diameter contacts. The corresponding
reversed statement holds for $V$. No virtual-source distances
have been counted as realized ranks.

## 2. Circular arcs and the new gluing test

Assume (1). For each open arc let $s=K-a\ge0$ be its slack,
with $s_1+s_2=S$, and $N=a-1=K-1-s$. Thus $N\ge51S+10$,
and the internal chords have ranks at most $K-1=N+s$ in
the increasing list of actual distances of $\mathcal P$.
The strict inclusion comparison gives exactly the hypotheses
of [2460 §1][chain]. Hence the targets on that arc lie on a
circle, with all but $b\le9s/4$ consecutive steps given by
one rotation about its center.

For both arcs use
$$
                 R=K-1,\qquad R-2=K-3\ge\max(25,52S+8).
$$
Recall the transfer rule on this common range of keys
$2,\ldots,R-1$. The reference pin (first open-arc site) misses
at most $3s+2b$ keys. A pin seeing an increasing list of
consecutive sites on the arc, in either direction, missing
at most $z$ ranks among $1,\ldots,R$ misses at most $3z+2b$
keys. Here each key requires its rank and the two adjacent
ranks on consecutive sites with both steps given by the
rotation. These failure counts follow since a missing rank
costs at most three keys and a broken step at most two;
the reference uses the $N$ sites following it. In contrast to
the internal adjacent-pin comparison of 2460, we can use the
**full** rank range below the diameter: we are comparing to
a full one-sided reference and use actual missing-rank bounds,
not a lower bound on a common side of two adjacent pins. If
$$
                         3s+3z+4b<R-2,                            \tag{3}
$$
one common key forces the pin onto this circle by the two-radii
identity of 2460 (4). All pins used with (3) are actual sites.

Each arc circle has center different from $U$ and $V$:
the degree bound $S+1$ and $a\ge K-S$ give at least two
different distances in each endpoint's increasing prefix.
At most two open-arc sites can then be diameter contacts of
that endpoint by circle intersection. The prefix misses at
most $s+2$ ranks. This satisfies (3) since
$6s+6+4b\le15S+6<R-2$. Thus both circles pass through $U,V$.

Choose $W=P_1$ on the first open arc. In fact $U$ has at
most **one** diameter contact on this open arc: the two
circles already intersect at $V$. Hence the entire list from
$U$ is strictly increasing and
$$
                 \rho=\operatorname{rank}(UW)\le s_1+1.          \tag{4}
$$
We will transfer $W$ to the other arc circle, without asking
for any shared mate. Write $O,r$ for its center and radius and
$Q_1,\ldots,Q_c$ for its open-arc targets from $U$ to $V$,
so $c=K-s_2$. Since these targets and both endpoints are on
one circle in strict convex order, their unwrapped angular
offsets $t$ from $OU$ are in increasing order along the
chosen $U$-to-$V$ arc. Let $\alpha\in(0,\pi]$ be the minor
central angle of $UV$. This chosen arc may be **major**.
If its angle is $\alpha$ then $0<t<\alpha$. Otherwise
$0<t<2\pi-\alpha$, and $UQ\le UV$ forces
$t\le\alpha$ or $t\ge2\pi-\alpha$, leaving only $t\le\alpha$.
Thus all actual offsets are in $[0,\pi]$, including when
$U,V$ are antipodal. We need no choice of a preferred side
for $O$.

First $UW<r$. Otherwise partition $[0,\pi]$ into three
bands of width $\pi/3$, assigning common endpoints once.
Every chord within one band has length at most $r\le UW$.
A band of $k$ targets gives $k-1$ different distances from
its first member by §1, so $k\le \rho+1$. This would give
$c\le3(\rho+1)$ contrary to (1), (4), even if the occupied
angular span is small.

Now $W\ne O$ and the signed angle from $OU$ to $OW$ has
a representative $\epsilon$ with
$$
       |\epsilon|\le\delta=\arcsin(UW/r)<\pi/2 ,
$$
by the tangent rays to the disk about $U$ of radius $UW$.
For offsets in $[\delta,\pi-\delta]$, the squared distances
from $W$ are strictly increasing since
$$
            WQ^2=OW^2+r^2-2r\,OW\cos(t-\epsilon)
$$
and $0\le t-\epsilon\le\pi$. The removed end bands have width
at most $\delta$ each. Split each into two half-bands. Within
one half the chords are at most $2r\sin(\delta/4)\le r\sin\delta=UW$,
since $4\cos(\delta/4)\cos(\delta/2)\ge2$. Thus at most
$4(\rho+1)$ sites are removed. The retained list is consecutive
and misses at most $z=s_2+4(s_1+2)$ ranks. It satisfies (3):
$$
          3s_2+3z+4b_2\le15s_2+12s_1+24
                       \le15S+24<R-2 .
$$
So $W$ is on the second circle. The two circles coincide
through the noncollinear sites $U,V,W$.

## 3. Finishing the classification

We detail why the last two steps of [2467 §§3–4][balanced]
apply without balanced arcs and without reciprocal sources.
All $M$ targets lie on a common circle, the two arc slacks sum
to $S$, and the two broken-step counts sum to at most $9S/4$.
A further site off the center gives two increasing lists of
distances to $F$ on the two half-open semicircles, read from
its radial direction in the two senses. Assign each boundary
ray to only one list. The total number of missing ranks is
$2K-M=S-2$, so this case requires $S\ge2$. The two passes
have $2(R-2)$ potential keys. As in 2467, missing ranks cost
at most $3(S-2)$, triples meeting $U,V$ at most twelve, broken
steps at most $2(b_1+b_2)$, and failure of the corresponding
arc references at most $6S+4(b_1+b_2)$. The total is at most
$45S/2+6<2(R-2)$. Thus the site also lies on the circle.

With the set $X$ of all angles on that circle, one has
$|X-X|\le2K+1<3M/2\le3|X|/2$. The angular difference argument
of 2467 §4 therefore gives a regular $q$-gon containing those
sites, with $q=|X-X|\ge M\ge7$, all circular steps witnessed,
and $|X|>2q/3$. Its center is in the convex hull of the
present sites: a closed semicircle contains at most
$\lfloor q/2\rfloor+1<2q/3$ vertices of the full polygon.
Taking that center as a source now shows that **every** site on
the circle belongs to $F$. The center does not belong to $F$
since $F$ was already shown to lie on a circle of positive radius.

The circular distances number $\lfloor q/2\rfloor$, each
with at most $|X|$ pairs. The possible center adds $|X|$ pairs
at the radius, which equals a circular chord exactly when
$6\mid q$, at step $q/6$. In that case there are at least
$2|X|-q>1$ unordered pairs of this step by overlap with the
translate by $\pi/3$. Thus precisely the stated exception is
rich. Hence $K=\lfloor q/2\rfloor+\kappa$, proving both the
order and the hole formulas.

Finally, if two rare distances fail, the total number of pairs
is at least $1+(K-1)(n+1)$, so $K\le\lfloor n/2\rfloor$.
If $K<28$, then $M\le2K+2\le56$. Hence (2) is trivial
for $n<230$ and follows from $n-M\ge n-56$ otherwise. Otherwise the
theorem's contrapositive gives $K<52S+11=104K+115-52M$,
hence $52M<103K+115\le103n/2+115$, exactly (2). $\square$

### Why allow virtual sources?

With $U=(0,0),V=(40,0),P=(20,20)$ add
$B=(10,-1),C=(30,-1)$. No actual site sees $P$ as a farthest
target. But $P$ is uniquely farthest from the midpoint
$(20,-1)$ of $BC$. If instead of $B,C$ we add a single
$(20,-2)$, that site sees $P$ farthest but not reciprocally.
These are examples distinguishing the incidence definitions,
not examples near threshold (1).

### Reproduction

Run `python3 -B verify.py` and compare with [replay.txt](replay.txt)
for supplementary checks. The proof does not depend on sampling.

[chain]: https://github.com/blakestone-x/math/blob/a05c562a3eaa03f7df8155e5a9db53392ef1361a/Erdos-132-convex-lattice/linear-rank-deficit-and-regular-polygon-classification-2460/theorem.md
[balanced]: https://github.com/blakestone-x/math/blob/14be2e3c10b8a4cb206b5d0e37587d59918bfe0f/Erdos-132-convex-lattice/balanced-reciprocal-farthest-pairs-regular-polygon-2467/theorem.md
