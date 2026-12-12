# A grid estimate and a linear layer count for Erdős–Pach #132

Let $r(n)$ be the minimum, over sets of $n$ distinct planar points, of the number of positive distances occurring on at most $n$ unordered pairs. Call these distances rare and all other realized distances rich.

**Explicit theorem.** Write $\gamma=(\log_2 3)/2$. For every integer $K\ge1$,
$$
\log_2 n\ \ge\ 3^{21}K^\gamma(1+\log_2 K)
\quad\Longrightarrow\quad r(n)>K.
$$
In particular
$$
r(n)=\Omega\!\left(\left(\frac{\log n}{\log\log n}\right)^{2/\log_2 3}\right).
$$
Here $2/\log_2 3$ is about $1.262$. Section 5 gives a separate, non-explicit improvement using a stronger unit-distance theorem. The displayed cutoff is designed for growth in $K$, not to optimize $K=1$.

**Dependencies.** This is a classical extension of [the shared-support argument, batch 1204](../effective-mixed-rigidity-1204/theorem.md) ([pinned text](https://github.com/blakestone-x/math/blob/c3f2fbaf3c637eaa403bd6ef23e76881087c7062/Erdos-132-convex-lattice/effective-mixed-rigidity-1204/theorem.md)) and [batch 1199's numerical extraction](../effective-mehta-threshold-1199/theorem.md) from [Dwij Mehta's proof](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/README.md). The two changes are a local estimate on the support of the shortest rich distance and a sharper summation in the few-layer estimate. Neither this extension nor the shared-support argument is being claimed as Lean-verified. No priority claim is made, and this is not a solution for every finite size.

## 1. Localizing a rich distance

Assume a set $A$ of $n$ points has at most $K$ rare distances. Let $\delta$ be its smallest rich distance, when one exists. Let $T$ be the set of endpoints of all $\delta$-pairs and put $m=|T|$. We claim
$$
m>\frac{n}{48\sqrt K}. \tag{1}
$$
Use a grid of half-open squares of side $h=2\sqrt2\,\delta$, translated uniformly over $[0,h)^2$. A $\delta$-pair with absolute coordinate differences $x,y$ lands in one square with probability
$$
(1-x/h)(1-y/h)
=1-t/h+(t^2-\delta^2)/(2h^2),\qquad t=x+y .
$$
This decreases up to $t=\sqrt2\,\delta<h$ on the feasible interval, so the probability is at least $(1-1/4)^2=9/16$. By expectation fix a translate containing more than $9n/16$ internal $\delta$-pairs.

Let $m_i$ count points of $T$ in each occupied square. Subdivide each into $4\times4$ half-open squares of side $\delta/\sqrt2$ with counts $m_{ij}$. Any two points of a subcell are **strictly** closer than $\delta$, since both coordinate differences are strictly less than the side. All such pairs therefore belong to at most $K$ rare distance classes, with at most $Kn$ pairs in total. Cauchy–Schwarz yields
$$
\sum_i m_i^2\le16\sum_{i,j}m_{ij}^2
\le16(m+2Kn)\le48Kn . \tag{2}
$$
[Ágoston and Pálvölgyi, Theorem 1](https://arxiv.org/pdf/2006.06285v3#page=1) bound the number of unordered unit pairs on $u$ planar points by $(29/4)^{1/3}u^{4/3}<2u^{4/3}$ for $u>0$. Rescale by $1/\delta$ in each square. Hölder gives
$$
9n/16 < 2\sum_i m_i^{4/3}
\le 2\left(\sum_i m_i\right)^{2/3}\left(\sum_i m_i^2\right)^{1/3}
\le2 m^{2/3}(48Kn)^{1/3}.
$$
Cubing proves (1), since $48(32/9)^3<48^2$.

## 2. Linear rather than quadratic dependence on layer count

Write $B_i$ for the first $i$ extreme-vertex peeling layers of $A$ together, $R(i)=n-|B_i|$, and $\Lambda$ for the largest $J$ distinct distances. In each band take $3\le I<J$, $K\le J$, and $n\ge 2^{51000}J^{27000}$. By batch 1204 §1, there are more than $J$ distances, so $\Lambda$ and $\delta$ exist.

The number of unordered pairs in $B_I$ at lengths in $\Lambda$ is at most
$$
(C I J^{2/3}+1/2)n,\qquad C=16\cdot2916=46656. \tag{3}
$$

Here are the details of the changed summation. Set $N=2916 I$, $s=J^{2/3}$, $c=1/(2(4NJ^2+1))$ and $e=1/(2(32N^2J^2+1))$. These are exactly the [few-layer inputs](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/FewAuxMain.lean#L332-L349) at error $1/2$, with the [arc cover](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/FewAuxArcs.lean#L222-L232) and 36 directions as in batch 1199. In particular the same size hypotheses supply the heavy-circle exclusion at $c$, the long-edge bound, the arc-pair estimate at $e$, and $n\ge256N^2Js$.

Partition $B_I$ by assigning each point to one covering arc, discarding other points of the arcs and empty parts. This leaves at most $N$ disjoint arcs: [the arc conditions](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/FewAuxBasic.lean#L166-L171) are hereditary, including strict convex position, and the width bound remains true. **Recompute** the ranks and boundary points in each new arc, not in the old cover.

Follow [the ordered pair decomposition](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/FewAuxMain.lean#L208-L289). At most $2J$ points per arc are boundary points. Each has at most $Jcn$ partners by the circle bound. Thus at most $4NJ^2cn$ ordered pairs have a boundary end. All other pairs join arcs satisfying the separation condition by the same interior-edge argument, applied to the new arcs. For each such ordered pair of arcs $(X,Y)$ the [arc-pair estimate](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/FewAuxPair.lean#L185-L194) gives at most
$$
16s(|X|+|Y|)+64Js+16J^2 e n
$$
ordered pairs. Keep the actual sizes in the first term. Over all ordered pairs of arcs, $\sum_{X,Y}(|X|+|Y|)\le 2Nn$ by disjointness, so the total ordered count is at most
$$
32 Nsn+4NJ^2cn+64N^2Js+16N^2J^2 e n\le 32Nsn+n.
$$
The three error terms are at most $n/2,n/4,n/4$ respectively. Dividing by two proves (3). This does not require a new separation theorem or a change in the per-cell estimates.

## 3. Quantitative contraction

Set
$$
L=\lceil96\sqrt K\rceil,\quad \alpha=1/L,\quad
I_0=3,\quad M=\lceil\log_2 L\rceil .
$$
For each $0\le t<M$ take
$$
I=I_t,\qquad W=L(6CI+K+3),\qquad J=I_{t+1}=W^3,\qquad
\epsilon=1/(64LJ).
$$
Thus $J>I$, $J\ge K$, $J\ge L$ and $J-K\ge72\cdot8\cdot12L$ since $W\ge100L$ and $K\le W$. We verify the simultaneous size requirement in §4.

By (1), $|T|>2\alpha n$. The marked-point argument of batch 1204 §1 is unchanged: on a chain of length at most $\delta$ all pair distances are among at most $K+1$ values, hence there are at most $2(K+1)^2+2\le10J^2$ points. Chain selection and sparse anchors at density $\alpha/(24J)$ give
$$
|T\cap B_J|<6J\frac{\alpha n}{24J}+2J\le\alpha n/2,
\qquad R(J)>\tfrac32\alpha n . \tag{4}
$$
For the anchor and exceptional-site thresholds the only needed upper bounds on these parameters are $24LJ\le432J^2$, $64LJ\le2^{11}J^2$ and $8JL\le n$, all valid since $L\le J$. Thus the shared-support estimates of batch 1204 §§2–4 apply without any change to their geometry.

To spell out the transfer, let $R_t=R(I_t)$ and consider any rich $d\in\Lambda$. Write $e_d,v_d$ for its 2-core edge and vertex counts. Its edges lie in $B_J$, so $e_d-v_d>R_{t+1}$ by deleting isolated vertices and leaves. Write $a_d$ for all $d$-edges in $B_I$, $x_d$ for the number of core vertices outside $B_I$, and $b_d$ for the sum of positive excess over degree two on the nonexceptional such vertices. By batch 1204 §§3–5,
$$
x_d\le R_t-R_{t+1},\qquad
e_d\le a_d+2x_d+b_d+8J\epsilon n,\qquad
\sum_{d\in\Lambda} b_d\le72\cdot8n .
$$
Here $b_d$ is defined also for non-rich lengths. Among the at least $J-K$ rich lengths the mean of $b_d$ is at most $\alpha n/12$. The mean of $a_d$ is at most $\alpha n/6$ by (3), since
$$
J-K-6L(C I J^{2/3}+1/2)=L(K+3)W^2-K-3L>0 .
$$
Subtract $v_d\ge x_d$ and average. As $8J\epsilon=\alpha/8$, we obtain
$$
R_{t+1}<\tfrac12 R_t+\tfrac{3}{16}\alpha n .
$$
Consequently $R_M<2^{-M}n+3\alpha n/8\le11\alpha n/8$, contradicting (4).

## 4. Explicit simultaneous size

Put $x=\log_2 K$. From $L\le97\sqrt K$ and $97(6C+4)<2^{25}$,
$$
I_{t+1}\le 2^{75}K^{9/2}I_t^3,\qquad
\log_2 I_M\le\left(2+\frac{75+(9/2)x}{2}\right)3^M
\le40(1+x)3^M .
$$
The second bound sums a geometric series with initial logarithm below two. Since $97<2^7$, $M\le8+x/2$. Thus
$$
51000+27000\log_2 I_M
\le (51000+27000\cdot40)(1+x)3^M
<3^{21}(1+x)K^\gamma
$$
using $51000+27000\cdot40<3^{13}$. This supplies every band threshold and proves the explicit theorem.

For the inversion let $y=\log_2 n$. For sufficiently large $y$ take
$$
K=\left\lfloor\left(\frac{y}{3^{22}(1+\log_2 y)}\right)^{1/\gamma}\right\rfloor .
$$
Then $K\ge1$, $\log_2 K\le2\log_2 y$ since $\gamma>1/2$, and $3^{21}K^\gamma(1+\log_2 K)\le y$. This proves the stated order of growth.

## 5. Transfer from a stronger unit-distance exponent (separate, non-explicit)

Suppose the number of unordered unit pairs among $u$ planar points is at most $D u^\beta$ for constants $D>0$ and $1<\beta\le4/3$. Set
$$
a=(\beta-1)/(2-\beta),\qquad \theta=a\log_2 3 .
$$
Then $r(n)=\Omega_{D,\beta}((\log n/\log\log n)^{1/\theta})$.

Indeed the same grid and interpolation give
$$
9n/16<D\sum_i m_i^\beta
\le Dm^{2-\beta}(48Kn)^{\beta-1},
\quad m>c_* n K^{-a},\qquad
c_*=\left(\frac{9}{16D\cdot48^{\beta-1}}\right)^{1/(2-\beta)} .
$$
Replace $L$ by $\lceil(2+2/c_*)K^a\rceil$, keeping the same $W,M$ definitions. Then $m>2n/L$ and $L\le J$ as required. Now $M\le a\log_2 K+O_{D,\beta}(1)$, and the same cubic recursion gives $\log_2 I_M=O_{D,\beta}((1+\log K)K^\theta)$. Hence $\log n\ge C_{D,\beta}(1+\log K)K^\theta$ suffices; choosing $K$ a sufficiently small constant times $(\log n/\log\log n)^{1/\theta}$ and rounding down proves the transfer.

[OpenAI's planar unit-distance theorem](https://github.com/openai/math/blob/231fff3d84657fd4e36282e32c099d048bbe6b68/lean/OAI/Geometry/UnitDistances/Main.lean#L126-L136) states that such constants exist with $1\le\beta<4/3$, with [unordered positive unit pairs defined on the Euclidean plane](https://github.com/openai/math/blob/231fff3d84657fd4e36282e32c099d048bbe6b68/lean/OAI/Geometry/UnitDistances/Basic.lean#L3-L25). If necessary increase the exponent strictly above 1 while keeping it below $4/3$. Applying this additional external result gives $\theta<\gamma$, hence
$$
r(n)=\Omega\big((\log n)^{2/\log_2 3+\eta}\big)
\quad\text{for some }\eta>0 :
$$
take any $0<\eta<1/\theta-1/\gamma$ to absorb the log-log loss. This last consequence does not supply a numerical $\eta$, and the explicit theorem in §§1–4 does **not** require the power saving.

**Replay.** Run **python3 verify.py** for exact constant and inequality checks. It checks arithmetic, not the geometric or external proofs.

