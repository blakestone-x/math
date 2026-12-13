# Rotational energy from rank blocks and a family of sinusoids

Let $P=(p_1,\ldots,p_m)$ be an ordered list of $m=n^{1+o(1)}$ distinct planar points, $m\le n$, with at most $n$ distances including zero. Let $R(i,j)$ denote the rank of $|p_i-p_j|$ in increasing order. Use an integer $b=n^{a+o(1)}$, $0<a<1$, and assume:

* if $i<j<k$ and $j-i,k-j\ge b$, then $R(i,k)\ge\max(R(i,j),R(j,k))$;
* for any $j-i\ge b$ the increment $p_j-p_i$ has positive horizontal component and absolute slope at most $1/10$.

Partition the order into consecutive blocks of size $b$, shortening the last. Fix a center $u$ in the plane, allowed to depend on $n$. Let $X,S\subseteq P\setminus\{u\}$ be sets of sites, not necessarily disjoint. For fixed $\gamma,\tau\ge0$, assume:

1. $|X|=n^{1+o(1)}$. In each block each circle of center $u$ has at most $n^{\gamma+o(1)}$ sites of $X$.
2. In the whole set each circle of center $u$ has at most $n^{\tau+o(1)}$ sites of $S$.

The error exponents in the upper bounds are uniform over blocks and circles. For a rotation $Q$ about $u$, including the identity, put
$$
r_S(Q)=|\{y\in S:Qy\in S\}|.
$$
Only finitely many rotations have positive multiplicity since the center is excluded from $S$.

**Theorem.** The rotational energy obeys
$$
\sum_Q r_S(Q)^2\le n^{2+F+o(1)},\qquad
F=\max\left(0,\frac{\gamma+3\tau}{4},
 \frac{2a+2\gamma+7\tau}{12},
 \frac{\gamma-a+2\tau}{2}\right).
\tag{1}
$$
In particular at $(a,\gamma,\tau)=(1/2,37/125,257/500)$ one has $F=919/2000$. This is an estimate for partial rotational symmetries, not by itself a rare-distance conclusion.

The proof varies the rotation and records the distance from an anchor to the rotated test. The distance functions have few repetitions in a block pair, and across all block pairs we can afford very few ranks per angle on average.

## 1. Two bounds on blocks

Let $J=\lceil m/b\rceil$. Use letters $A,B,D$ for blocks and number blocks in order. Call two blocks separated when their numbers differ by at least two. Then all cross gaps are at least $b$.

For separated $A,B$, define $w(A,B)$ as the maximum rank minus the minimum rank on $A\times B$, with no restrictions to $X$ or $S$. We have
$$
\sum_{A,B\ {\rm separated}} w(A,B)\le O(nJ).
\tag{2}
$$
Indeed by symmetry take $A$ left of $B$. Group the cells by the sum of the two block numbers and the parity of the left number. In each group, read the cells with the left number decreasing. Each step moves the left end leftward and the right end rightward by at least two blocks each. Every rank of the smaller interval is at most every rank of the larger one: use the rank hypothesis twice, extending one end and then the other. Thus each group costs at most $n$ and there are $O(J)$ groups.

For any fixed rotation $Q$ consider the support of pairs $(D,B)$ such that some $y\in D\cap S$ satisfies $Qy\in B\cap S$. We claim
$$
\#\{(D,B)\text{ in this support}\}\le O(J).
\tag{3}
$$
Split by the parities of both block numbers. Within such a class two entries with distinct rows and columns have witnesses separated by at least $b$ in the input and again in the output. Take the input increment in increasing order. Its dot product with its rotated increment is positive for increasing output order and negative for decreasing output order, since both are in the indicated narrow cones up to sign. The dot product also equals the squared length of the input increment times the cosine of the rotation angle. Hence there can be no strictly inverted pairs if this cosine is positive; if negative, reverse the output order. If zero, no two entries have both indices different. In each case, after the possible reversal the support in this parity class is a chain in the product order: entries sharing an index are automatically comparable. The sum of the two coordinates strictly increases along a strict chain, so there are at most $2J-1$ entries. This proves (3), including the case of a shortened last block.

## 2. One layer of rotations

Suppose (1) fails by a fixed positive amount in the exponent on a subsequence. If $S$ is empty there is nothing to prove, so take one dyadic layer $\mathcal Q$ of positive multiplicities which still violates the bound by a fixed power. There are only $O(\log n)$ layers. On a further subsequence write
$$
|\mathcal Q|=n^{t+o(1)},\qquad
r_S(Q)=n^{1-\delta+o(1)}\quad(Q\in\mathcal Q),
$$
where $t\ge0$, $0\le\delta\le1$. Each ordered pair of sites on one circle about $u$ determines exactly one rotation. Consequently
$$
\sum_Q r_S(Q)\le |S| n^{\tau+o(1)},\qquad
t-\delta\le\tau .
$$
Put $e=t-2\delta$. Our assumption gives
$$
e>F,\qquad 0\le\delta\le\tau-e.
\tag{4}
$$

Consider triples $(Q,x,y)$ with $Q\in\mathcal Q$, $x\in X$ and $y,Qy\in S$. Use only those with the block $A$ of $x$ separated from the block $B$ of $Qy$. This discards at most $3b=o(|X|)$ possible anchors per rotated test. The retained count is $n^{2+t-\delta+o(1)}$. The sum of $w(A,B)$ over them is at most
$$
O\big(|\mathcal Q| b^2 n J\big),
$$
because at fixed $Q,A,B$ there are at most $b^2$ incidences by injectivity, and we have (2). Hence we may retain at least half with
$$
w(A,B)\le W,\qquad W\le n^{a+\delta+o(1)}
\tag{5}
$$
using an integer threshold at least one, e.g. the ceiling of one plus twice the average.

Now sort into cells $(A,D)$ with $D$ the block of the **unrotated** site $y$. In each cell let $p_{A,D}$ count distinct pairs
$$
(Q,\ |x-Qy|^2)
$$
of retained triples. At a fixed angle each target block $B$ paired to $D$ allows at most $W+1$ ranks for any fixed $A$ passing (5). By (3) we obtain
$$
\sum_{A,D}p_{A,D}\ll |\mathcal Q| J^2 (W+1).
\tag{6}
$$
No assumption was made that one block is taken into a bounded number of blocks; (3) holds in aggregate at each angle.

## 3. The sinusoid comparison within a cell

Translate the center $u$ to the origin for this section. Choose a rotation $Q_0$ so that none of the finitely many relative rotations $Q Q_0^{-1}$ has angle $\pi$ modulo $2\pi$. Use the relative half-angle parameter $z=\tan(\theta/2)$, where $\theta$ is the angle of $Q Q_0^{-1}$. Each recorded pair gives a point
$$
\left(z,\ (1+z^2)|x-Qy|^2\right)
$$
in an auxiliary plane; the change of coordinates is injective on these records.

For $x\in X\cap A$, $y\in S\cap D$, let $y'=Q_0 y$. All points contributed by this pair lie on the graph of the quadratic or lower-degree polynomial
$$
(|x|^2+|y|^2)(1+z^2)-2(x\cdot y')(1-z^2)+4z\det(x,y').
\tag{7}
$$
This follows from the sine and cosine formulas for twice the half angle. Each graph has an irreducible equation (linear in the vertical variable with unit coefficient). A zero leading coefficient occurs when $x=-y'$, in which case the graph is a horizontal line. These are included. The assumption $x,y\ne0$ excludes the continuous rotational indeterminacy of a zero input.

The coefficients in (7) recover $|x|^2+|y|^2$, $x\cdot y'$ and $\det(x,y')$. The latter two determine $|x|^2|y|^2$ by summing their squares. Hence there are at most two choices for the squared radius of $x$, including the repeated-root case, and at most $2n^{\gamma+o(1)}$ choices of $x$ in block $A$. Given $x\ne0$, its scalar product and determinant with $y'$ determine $y'$ uniquely, hence also $y$. Thus the graph multiplicity within this cell is at most $n^{\gamma+o(1)}$. Its total weight, summed over all graphs in the cell, is at most $b^2$. Each angle and fixed ordered pair of sites contribute at most one incidence.

Apply [Sharir–Zahl, Theorem 1.3 and Definition 3.1](https://arxiv.org/pdf/1604.07877v1#page=13). The graphs are in the fixed three-dimensional projective linear system spanned by $1,z,z^2$ and the vertical coordinate; in particular this allows horizontal lines. Distinct graphs have no common irreducible component. With $p=p_{A,D}$ and $H=n^{\gamma+o(1)}$ an upper bound on weights, the resulting bound for retained triples of this cell is, for each fixed $\varepsilon>0$,
$$
O_\varepsilon\left(
 p^{2/3} b^{4/3}H^{1/3}
 +n^{2\varepsilon}p^{6/11} b^{18/11}H^{2/11}
 +pH+b^2\right).
\tag{8}
$$
Indeed apply the unweighted theorem to the graphs of weight at least $j$ and sum in positive integers $j\le H$. Their counts $b_j$ have sum at most $b^2$, so $\sum b_j^\omega\le H^{1-\omega} b^{2\omega}$ for $0<\omega<1$, and $b_j^\varepsilon\le n^{2\varepsilon}$. The coordinate change $Q_0$ affects neither the family nor its complexity.

## 4. Summing and balancing

By (6) and concavity, the sum of (8) over all $J^2$ cells is bounded by a constant times $J^2$ times the same expression with $p$ replaced by $|\mathcal Q|(W+1)$, adjusting the constant from (6). Subtract $2+t-\delta$, the lower exponent in §2, from the four resulting upper powers. Multiplying the first difference by three and the second by eleven gives, up to $o(1)$,
$$
\gamma-t+5\delta,\qquad
2a+2\gamma-5t+17\delta+22\varepsilon,\qquad
\gamma-a+2\delta,\qquad
\delta-t .
$$
Using $t=e+2\delta$ and (4), these are at most
$$
\gamma+3\tau-4e,\qquad
2a+2\gamma+7\tau-12e+22\varepsilon,\qquad
\gamma-a+2\tau-2e,\qquad -e .
$$
They are strictly negative by (4) and the definition of $F$ if the fixed $\varepsilon>0$ is sufficiently small for the supposed excess $e-F$. This gives the contradiction. No uniformity as $\varepsilon$ tends to zero is required.

**Replay and scope.** Run `python3 -B verify.py` with assertions enabled for finite checks and the exact power ledger. The theorem makes no priority, external review or formal verification claim.
