# Rotation energy on a common large set of outputs

For a rotation with few matches, averaging the rank spread over all blocks may charge the same bad output locations repeatedly. Here we exclude the bad output blocks **once, independently of any rotation or center**. This makes the width estimate independent of the number of matches. A circumradius argument supplies the auxiliary local-circle estimate without any assumptions about the frequency of pinned frames.

## 1. Statement

Let $n\to\infty$. Let $P$ be an ordered sequence of $m=n^{1+o(1)}\le n$ distinct planar sites, with at most $n$ distance values including zero. We may rank the distances in a larger list of at most $n$ distinct numbers containing them. Fix $0<a<1$, $1/2\le G<1$. Suppose that for indices $i<j$ with $j-i\ge g$, the increment $p_j-p_i$ lies in a common cone of angle strictly less than $\pi/2$, where $g$ is a positive integer with $g\le n^{a+o(1)}$. The cone may depend on the set. Write $P_u(G)$ for the sites on positive-radius circles about $u$ containing more than $n^G$ sites of $P$ each.

**Theorem.** For any $H\ge1$, $H=n^{o(1)}$, there is a set $P^\sharp\subseteq P$ with $|P\setminus P^\sharp|=O(m/H)$, depending only on the ordered ranked set, $a,g,H$. Take any sequence of centers $u$ with $|P_u(G)|=o(m)$. For arbitrary
$$
 Y\subseteq P\setminus\{u\},\qquad Z\subseteq P^\sharp\setminus\{u\},
$$
assume $Z$ has at most $n^{\tau+o(1)}$ sites per circle about $u$, $0\le\tau\le1$. Then, summing over all rotations $Q$ about $u$ including the identity,
$$
 \sum_Q|\{y\in Y:Qy\in Z\}|^2\le n^{2+F(\tau)+o(1)},
 \tag{1}
$$
where, with $\gamma_0=\max(0,a+(G-1)/2)$,
$$
 F(\tau)=\max\left(0,\frac{\gamma_0+\tau}{2},
      \frac{2a+2\gamma_0+\tau}{6},\gamma_0-a+\tau\right).
 \tag{2}
$$
Only finitely many terms can be positive. In particular a uniform $o(m)$ bound on $|P_u(G)|$ gives (1) for arbitrary varying $u$ with the same choice of $P^\sharp$. The input sites $Y$ need not be in this set.

**Sources.** The separated-block and angular arguments below build on [1809 §13](../rare-distance-beyond-square-root-manuscript-1809/beyond-square-root.pdf), [pinned source](https://github.com/blakestone-x/math/blob/b67f8e775f611e5686ab1f57890fa9df47b75574/Erdos-132-convex-lattice/rare-distance-beyond-square-root-manuscript-1809/beyond-square-root.tex). We use the [two-way layer bound, (3)](https://github.com/blakestone-x/math/blob/5959779a8660589a63602478d834edc25207ac32/Erdos-132-convex-lattice/two-way-confocal-comparison-1822/theorem.md) only with its trivial local cutoff, and [Sharir–Zahl, Theorem 1.3 and Definition 3.1](https://arxiv.org/pdf/1604.07877v1#page=5) in weighted form as in 1809 (11). This theorem is a geometric input, not by itself a rare-distance exponent. No priority, external review or formal proof claim is made.

## 2. Output blocks

Take $b=\max(g,\lceil n^a\rceil)=n^{a+o(1)}$. Split the original order into $J=\lceil m/b\rceil$ consecutive blocks of size $b$ except possibly the last. For blocks $A,B$ separated by at least two in block number let $w(A,B)$ be the span of ranks on $A\times B$, and put $w(A,B)=0$ otherwise. All indices between separated blocks differ by at least $b$.

If $i<j<k$ have successive gaps at least $g$, the two increments have positive scalar product, so the outer distance exceeds both inner ones. Hence
$$
 \sum_{A,B}w(A,B)\ll nJ .
 \tag{3}
$$
Indeed for $A$ left of $B$, group the cells by the sum of block numbers and the parity of the first. Read each group in decreasing order of the first block number. Both ends move outwards by at least two blocks per step. Extending one end and then the other shows that every rank in a cell is at most every rank in the next. There are $O(J)$ groups, each of total span at most $n$, and the reverse order follows by symmetry.

Delete as outputs all sites of every block $B$ with
$$
 \sum_A w(A,B)>nH.
 \tag{4}
$$
The resulting $P^\sharp$ has the claimed size by (3) and $bJ=O(m)$. Never regroup: even a discarded block may be used for inputs or auxiliary anchors.

## 3. Local circles from circumradii

Fix any $\gamma_0<\gamma<a$. The sites lying on positive-radius circles about $u$ with more than $n^\gamma$ sites **in their own block** number $o(m)$ in total, for the original blocks, without any deletion from (4).

Suppose otherwise. Discard the circles with more than $n^G$ sites in all of $P$, losing only $o(m)$ sites. The remaining block–circle lists still contain $\gg m$ sites. The lists are disjoint as sets of sites. Order each list around its circle with a cut off the sites, split it into five consecutive pieces of nearly equal size, and use all ordered consecutive triples within each piece, without wraparound. This gives $M\asymp m$ distinct ordered noncollinear placements. The cuts and triples are fixed before seeing the tests.

For each test in a separated block there is a piece on which its distances to the list are monotone: squared distance along a circle is a sinusoid plus a constant, with at most two interior critical angles unless constant. At least one of the five disjoint arc spans has no critical angle in its interior. The monotone piece contributes a fixed proportion of the placements for that list, and the sum of the spans of its triples is at most twice the endpoint rank span. There are at most $3b=o(m)$ excluded tests per list and at most $b n^{-\gamma}$ lists per block. Thus $\gg Mm$ incidences are retained, of total rank span at most
$$
 2b^2 n^{-\gamma}\sum_{A,B} w(A,B)\ll nmbn^{-\gamma}.
$$
Consequently $\gg Mm$ incidences have rank span at most some integer $1\le W\le n^{a-\gamma+o(1)}$.

A fixed ordered shape (up to all Euclidean isometries) determines the circumradius of its triple, hence one circle about $u$. There are at most $n^G$ choices of first anchor on that circle. Each first anchor allows at most two placements of this shape: a congruence preserving the circle fixes the center, and the given first image leaves at most two orthogonal maps. In particular a shape occurs on at most $2n^G$ placements. No information about test images is used for this cap.

Select a dyadic class $[R,2R)$ of full shape frequencies retaining $\gg Mm/\log(2n)$ narrow incidences. Write $R=n^{\rho+o(1)}$ on a subsequence, $0\le\rho\le G$. There are $O(nW^2)$ possible ordered records of three squared distances. Thus by Cauchy–Schwarz the number of ordered equal-record pairs in this layer has lower power $3-2(a-\gamma)$, where a lower power $p$ means at least $n^{p-o(1)}$.

Apply 1822 (3) to the original blocks, with part parameter $b$, local threshold $2b$ and cap $2R$ for the multiplicity of a fixed shape and record. The cap holds since distances to three noncollinear anchors determine a test uniquely. The last line of 1822 (3) is absent. In its notation the two shape-count bounds are at most $M/R$ and its conic weight cap is at most $M$. The five upper powers, up to arbitrarily small fixed positive losses, are
$$
 2+\rho,\quad 2,\quad 7/3+\rho/3,\quad 7/3+\rho/3,\quad
 (50+2\rho)/21.
$$
All are at most $2+G$ before losses since $G\ge1/2$. But $3-2(a-\gamma)>2+G$, so we can fix the incidence loss small enough for a contradiction. This proves the local circle assertion.

Let $X$ consist of $P$ except for $u$ and the locally rich sites just bounded. Thus $|X|=m-o(m)$, and at most $n^\gamma$ sites of $X$ are on any circle about $u$ in any block. This auxiliary restriction concerns neither $Y$ nor $Z$.

## 4. Rank spread and angular incidences

We prove (1) first with $\gamma$ in place of $\gamma_0$, writing $F_\gamma$ for the resulting function. If the bound fails by a fixed power, take one dyadic class $\mathcal Q$ of positive rotation multiplicities still violating it by a fixed power. Each ordered pair of noncentral sites on the same circle about $u$ determines one rotation. There are $O(\log(2n))$ classes, and on a subsequence we can write
$$
 |\mathcal Q|=n^{t+o(1)},\qquad
 r(Q)=|\{y\in Y:Qy\in Z\}|=n^{1-\delta+o(1)}
 \quad(Q\in\mathcal Q),\qquad
 e=t-2\delta>F_\gamma(\tau).
$$
Since $\sum_Q r(Q)\le |Y|n^{\tau+o(1)}$, we have $t-\delta\le\tau$ and $0\le\delta\le\tau-e$.

For each such rotation and match $y,Qy$, take every $x\in X$ whose block $A$ is separated from the block $B$ of $Qy$. This gives $\gg m$ choices per match since at most $3b$ are excluded. The total span of these choices **per match** is at most
$$
 b\sum_Aw(A,B)\le bnH ,
$$
by (4), because $Qy\in Z\subseteq P^\sharp$. Therefore among the $n^{2+t-\delta+o(1)}$ triples $(Q,x,y)$ we may retain at least half with $w(A,B)\le W_1$, for an integer $1\le W_1\ll 1+bnH/m=n^{a+o(1)}$. The exponent does not involve $\delta$.

For fixed $Q$ the pairs of blocks $(D,B)$ occupied by $y,Qy$ number $O(J)$. Indeed split by both block parities. In the same parity class, two pairs with both block indices different have witnesses separated by long gaps in both input and output. Read them in increasing input order. The dot product of the input increment with its rotated increment has the sign of the cosine of the rotation angle; by the cone hypothesis it is strictly positive for increasing output order and strictly negative for decreasing order. Reverse the output order if the cosine is negative. If it is zero no such pairs exist. Entries with one index shared are already comparable. Thus each class forms a chain in the product order with at most $2J-1$ members.

Sort retained triples into cells $(A,D)$, the blocks of $x,y$ before rotation. In each cell let $p_{A,D}$ count distinct pairs $(Q,|x-Qy|^2)$ from retained triples. At a fixed $Q$ and occupied block pair $(D,B)$ each $A$ allows at most $W_1+1$ ranks. Hence
$$
 \sum_{A,D}p_{A,D}\ll J^2 |\mathcal Q|(W_1+1).
 \tag{5}
$$

Translate $u$ to zero and choose a reference rotation $Q_0$ for which no $Q Q_0^{-1}$ has angle $\pi$ modulo $2\pi$ in this finite class. Write $z$ for the tangent of half the relative angle and $y'=Q_0 y$. Each record becomes the point $(z,(1+z^2)|x-Qy|^2)$ injectively. For fixed $(x,y)$ its graph is
$$
 (|x|^2+|y|^2)(1+z^2)-2(x\cdot y')(1-z^2)+4z\det(x,y').
$$
These graphs belong to a fixed three-dimensional projective linear family and are irreducible as equations linear with unit coefficient in the vertical variable; horizontal graphs are allowed. Their coefficients determine $|x|^2+|y|^2,x\cdot y',\det(x,y')$, hence $|x|^2|y|^2$. Thus there are at most two candidate values of $|x|^2$, including ties. Per cell this gives at most $2n^\gamma$ choices of $x$; each determines $y$ since $x\ne0$.

Weight each graph by its number of pairs in the cell, with total weight at most $b^2$ and maximum $R_0=2n^\gamma$. Each pair at one angle counts at most once. By 1809 (11) with family dimension three, the triple count in a cell of support size $p$ is at most a constant depending on $\varepsilon>0$ times
$$
 p^{2/3}b^{4/3}R_0^{1/3}
 +n^{2\varepsilon}p^{6/11}b^{18/11}R_0^{2/11}
 +pR_0+b^2.
$$
By (5) and concavity, the total is bounded by $O_\varepsilon(J^2)$ times this expression at $p=|\mathcal Q|(W_1+1)$. Subtract $2+t-\delta$ from each power, multiplying the first difference by three and the second by eleven. The resulting upper excesses are
$$
 \gamma-t+3\delta,\quad
 2a+2\gamma-5t+11\delta+22\varepsilon,\quad
 \gamma-a+\delta,\quad\delta-t .
$$
Since $t=e+2\delta$ and $\delta\le\tau-e$, these are bounded above by
$$
 \gamma+\tau-2e,\quad
 2a+2\gamma+\tau-6e+22\varepsilon,\quad
 \gamma-a+\tau-e,\quad -e .
$$
All are negative at sufficiently small fixed $\varepsilon>0$, a contradiction. Letting the fixed $\gamma$ decrease to $\gamma_0$ proves (1) by continuity; equivalently any hypothesized positive power excess survives one sufficiently close fixed choice.

**Use in families of maps.** If $D_i\subseteq g_i(P)$ for $f$ isometries, replacing $D_i$ by $D_i\cap g_i(P^\sharp)$ loses only $O(fm/H)$ total incidences. In particular $H=\log^8(2n)$ preserves a lower density $\gg\log^{-3}(2n)$ up to constant factors, before any further pinning or cropping. Nothing here asserts that a preassigned common pin survives an arbitrary deletion.

**Reproduction.** Run `python3 -B verify.py` with assertions enabled and compare with [replay.txt](replay.txt). Finite checks cover the removed output blocks, matches from discarded input locations into the retained set, angle order reversals, ties and constant graphs, the circumradius bound and exponent identities. They are not the analytic proof.
