# Which compatible residues collide in the two factorial fluctuation maps?

This note extends the extremal fiber bounds in the joint fluctuation law ([batch 1219](../factorial-floor-fluctuations-1219/three-factorial-floor-fluctuations.md)). It classifies **all** collisions, not just the largest possible fiber. It concerns the two limiting maps attached to [A356015](https://oeis.org/A356015) and [A356011](https://oeis.org/A356011), not exact coincidences of the original sequences at finite indices. No priority claim is made.

Write $r_q(X)$ for the representative in $[0,q-1]$ of a profinite integer $X$ modulo $q$, with $q\mid X$ meaning $r_q(X)=0$. Define
$$
 F(X)=\frac{1-e}{2}+\sum_{q\ge2}\frac{q-1}{q!}r_q(X),
 \qquad
 J(X)=\sum_{q\ge2}\frac{r_q(X)}{(q-1)!}.
$$
The series converge absolutely and uniformly. Let $D(X)=\{q\in\mathbb Z:q\ge2,\ q\mid X\}$.

**Classification.** For distinct $X,Y$, interchange them if necessary. The following lists are exhaustive; equivalently, unordered pairs collide exactly when one ordering has the specified form.

* $F(X)=F(Y)$ exactly in these cases:
  1. $Y=X+1$ and $D(Y)$ is either $\{2\}$ or $\{3\}$.
  2. $Y=X+2$ and $D(Y-1),D(Y)$ are $\{2\},\{3\}$ in either order. Then $F(X)=F(X+1)=F(Y)$.
* $J(X)=J(Y)$ exactly when $Y=X+1$, $Y$ is odd and every odd modulus divides $Y$. Equivalently, $Y$ has zero component at every odd prime and any unit component in $\mathbb Z_2$.

Thus the collisions follow the ordinary additive steps $+1,+2$ inside the profinite integers. The proof does not assume an order on the profinite integers. For example, the second map has uncountably many colliding pairs, although no two distinct positive ordinary integers collide under that map.

## Prefix arithmetic

Write $F_s,J_s$ for truncation through $s$, and $L_s=\operatorname{lcm}(1,\ldots,s)$. For an ordered pair of inputs put
$$
 A_s=s!(F_s(Y)-F_s(X)),\qquad B_s=(s-1)!(J_s(Y)-J_s(X)).
$$
These are integers. A collision for $F$ implies $|A_s|\le s$ for every $s\ge 2$, and a collision for $J$ implies $|B_s|\le1$. Indeed, since the two residues at $q$ differ by at most $q-1$, the maximal tail differences are bounded by
$$
 \sum_{q>s}\frac{(q-1)^2}{q!}=\frac1{(s-1)!}+\sum_{q>s}\frac1{q!}<\frac{s+1}{s!},
 \qquad
 \sum_{q>s}\frac{q-1}{(q-1)!}=\sum_{j\ge s-1}\frac1{j!}<\frac2{(s-1)!}.
$$
The strict tail bounds follow by geometric comparison, and the first identity by telescoping.

The accompanying integer checker exhausts **all** unordered pairs of different residues modulo $L_s$ at one starting index for each map, without a restriction modulo four. Equal prefixes are treated separately.

* For $F$, take $s=6$, $L_s=60$. There are 16 surviving pairs of step one and six of step two: for each with $|A_s|\le s$, some ordering has $Y-X\equiv h\bmod L_s$, $A_s=-h$, for $h=1$ or $2$.
* For $J$, take $s=10$, $L_s=2520$. There are four surviving pairs with $|B_s|\le1$. Each has an ordering with $Y-X\equiv 1\bmod L_s$, $B_s=1$, and $Y$ odd and divisible by $3,5,7,9$.

In either case, if the initial residues agree then take $h=0$; both scaled differences are then zero at that truncation. Fix the ordering and $h$ once and for all, using $h=1$ for the unequal $J$ prefixes.

## Lifting by two moduli at a time

Suppose the above relations hold through even $s$, and put $p=s+1$, $q=s+2$. Here $p$ need not be prime. Set $k=r_p(Y)-r_p(X)$, $k'=r_q(Y)-r_q(X)$. Because $q/2\le s$, the earlier congruence implies
$$
 k'=h+m q/2,\qquad m\in\{-2,-1,0,1\}.
$$
Indeed $|k'|\le q-1$, $q\ge8$, and $0\le h\le2$. The option $m=-2$ requires $h>0$.

**First map.** Assume $A_s=-h$ and $F(X)=F(Y)$. Then
$$
 A_p=-h+(p-1)(k-h),\qquad A_q=-h+(p^2-1)(k-h)+pq m/2.
$$
Since $p\ge7$ and $|A_p|\le p$, we have $|k-h|\le1$. If $m=-2$, then $A_q\le-h+(p^2-1)-pq=-h-q<-q$, impossible. For $|m|\le1$ and $k\ne h$,
$$
 |A_q|\ge p^2-1-pq/2-2=q(p/2-1)-2>q.
$$
Thus $k=h$, and then $|A_q|\le q$ forces $m=0$. This gives the same relations through $q$: $Y-X\equiv h\bmod L_q$ and $A_q=-h$.

**Second map.** Assume $B_s=h$ and $J(X)=J(Y)$, where $h=0$ or $1$. For $h=1$ retain the induction hypothesis that $Y$ is odd and divisible by every odd modulus through $s$. Here
$$
 B_p=(p-1)h+k,\qquad B_q=p B_p+k'.
$$
If $m=-2$ then $h=1$ and $k'=1-q$, which would require $r_q(Y)=0$, impossible for odd $Y$ and even $q$. Hence $|k'|\le1+q/2$. A nonzero integer $B_p$ would give $|B_q|\ge p-1-q/2>1$ since $p\ge11$. Thus $B_p=0$ and $|B_q|=|k'|\le1$ forces $m=0$. We obtain $k=-(p-1)h$, $k'=h$, so that $Y-X\equiv h\bmod L_q$ and $B_q=h$. For $h=1$ the extremal difference $k=1-p$ forces $r_p(Y)=0$, as required.

Induction gives $Y=X+h$ as profinite integers in both arguments, eliminating $h=0$ for distinct inputs. In the second case it already gives every necessary divisibility condition. Conversely, if $Y$ is odd and divisible by every odd modulus, then
$$
 J(Y)-J(Y-1)=e-1-\sum_{\substack{q\ge3\\q\ {\rm odd}}}\frac{q}{(q-1)!}=0,
$$
because $q/(q-1)!=1/(q-2)!+1/(q-1)!$ and these pairs partition the terms with factorial indices at least one.

## Exact divisibility conditions for the first map

Successive differences satisfy
$$
 F(Y)-F(Y-1)=1-\sum_{q\in D(Y)}\frac1{(q-2)!}
$$
by the residue increment and $\sum_{q\ge2}(q-1)/q!=1$. In this sum each of $2,3$ would contribute one, while the entire tail $q\ge4$ contributes at most $e-2<1$. Hence a zero difference requires exactly one of $2,3$ and no other divisor, which also suffices.

For a step of two, the divisor sets $D(Y-1),D(Y)$ are disjoint since no modulus above one divides consecutive integers. Their combined sum of weights must be two. Thus it contains both $2$ and $3$ and nothing else. They cannot belong to the same divisor set, since that would also contain $6$. This gives the claimed criterion and its converse, completing the classification.

**Replay.** Run `python3 verify-factorial-collisions.py` with assertions enabled (Python 3.9+). Only the two finite prefix checks rely on the computation.
