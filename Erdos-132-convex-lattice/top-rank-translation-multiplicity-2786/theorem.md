# Translation multiplicities on the endpoints of the largest planar distances

Let $P$ be a finite set of at least two distinct points in the Euclidean plane. List its distinct positive distances as $D_1>\cdots>D_m$. For $1\le k\le m$ let $U_k$ be all endpoints of pairs at any of the $k$ largest distances. For a nonzero vector $v$ put
$$
       R_{k,l}(v)=|\{X\in U_k:X+v\in U_l\}|.
$$
We count repetitions of one **vector**, not all pairs of a given length.

**Theorem 2786.** For $1\le k,l\le m$,
$$
 R_{k,l}(v)\le (k+l)(k+l-1).
$$
In particular
$$
      R_{k,k}(v)\le 4k^2-2k,\qquad R_{2,2}(v)\le 12\quad(m\ge2).
$$
The order in $k$ is best possible: for each $k$ there are examples with $R_{k,k}(v)=k^2$. We do not claim optimal constants.

More precisely, define
$$
 b_j(v)=\#\{a<j : D_j^2+|v|^2<D_a^2,\quad D_a\le D_j+|v|\}.
$$
Then
$$
 R_{k,l}(v)\le 2kl+2\sum_{j=1}^k b_j(v)+2\sum_{j=1}^l b_j(v). \tag{1}
$$
Thus if $|v|^2\ge D_1^2-D_{\max(k,l)}^2$ the bound is $2kl$, including equality in the scale condition.

## Proof

Partition $P$ by **eccentricity**: put $X$ in $C_i$ if its farthest distance to a site of $P$ is $D_i$. Then $U_k=C_1\cup\cdots\cup C_k$. For every $X\in C_i$ choose any witness $W_X\in P$ at distance $D_i$ from $X$. Write $n_X=X-W_X$.

Two basic facts will be useful.

* For any $Y\ne X$ in $C_h$ with $h\ge i$, we have $|Y-W_X|\le D_h\le D_i$ by the eccentricity of **$Y$**, with no assumption on the eccentricity of $W_X$. Expanding squares,
$$
             n_X\cdot(X-Y)\ge |X-Y|^2/2>0 .                   \tag{2}
$$
In particular $n_X$ strictly exposes $X$ in its own class.
* A witness vector $W_X-X$ identifies $X$ uniquely. Indeed its norm identifies $D_i$. If two distinct sites in $C_i$ have the same witness vector $w$, the two squared cross-distances have sum $2|w|^2+2|X-X'|^2>2D_i^2$, although each is at most $D_i^2$.

Consider ordered pairs $X,Y=X+v$ with $X\in C_i,\ Y\in C_j$. First count those satisfying
$$
                n_X\cdot v\le0\le n_Y\cdot v.                  \tag{3}
$$
For fixed $i,j$, both $n_X$ and $n_Y$ strictly expose $X$ in the set of starts of these pairs: use (2) within the first class and translate the second class back by $v$. If either normal is perpendicular to $v$, use that normal. Otherwise a positive linear combination is perpendicular to $v$ and still strictly exposes $X$. It cannot vanish if there is another start, because the strict inequalities add. If there is just one start the bound is trivial. There are only two unit directions perpendicular to $v$, each admitting at most one strict maximizer, so there are at most two such pairs for these indices. This also proves the same-class translation bound, since (2) then gives both strict signs in (3). No smoothness of a hull or strict concavity of a polygon's width is needed.

For a mixed pair, the earlier class (smaller index) automatically has the required sign by (2). Suppose first $i<j$ and (3) fails at $Y$. Then
$$
           |X-W_Y|^2=D_j^2+|v|^2-2n_Y\cdot v>D_j^2+|v|^2 .
$$
Thus $|X-W_Y|=D_a$ for some $a$ counted by $b_j(v)$, using the triangle inequality too. For each such $a$, the vector $w=W_Y-Y$ satisfies
$$
                  |w|=D_j,\qquad |w+v|=D_a .
$$
The two circles have distinct centers, hence at most two intersections, including the tangent and empty cases. Each choice of $w$ determines at most one $Y$ by witness-vector uniqueness, hence at most one starting point $X$. This bounds the exceptions by $2b_j(v)$ for that $j$ **over all** earlier $i$, not per $(i,j)$. In case $j<i$ reverse the pair and replace $v$ by $-v$; the same bound applies with later index $i$. A zero dot product belongs to (3), not to these exceptions.

Summing (3) over class pairs and adding both exceptional counts gives (1). Use $b_j(v)\le j-1$ for the stated uniform estimate. $\square$

## Quadratic lower construction

Fix $K\ge1$ and $v=(1,0)$. Set
$$
 a_i=100+(K-i)/(10K)\quad(1\le i\le K),\qquad
 x_{ij}=(a_j-a_i-1)/2,\qquad
 X_{ij}=(x_{ij},\sqrt{a_i-x_{ij}^2}).
$$
Take the origin and, for **every ordered** $i,j$, the two sites $X_{ij}$ and $X_{ij}+v$. Their squared distances to the origin are respectively $a_i,a_j$. All first coordinates of starts are in $(-.55,-.45)$ and those of ends in $(.45,.55)$, with all heights in $(9,11)$. Hence the two groups are disjoint; each start determines $i$ by its norm and then $j$ by its first coordinate, and translation is injective. All nonorigin sites have mutual distance less than three. Thus the $K$ largest positive distances are precisely $\sqrt{a_1},\ldots,\sqrt{a_K}$, and these are the farthest distances for the corresponding nonorigin sites. The only shifts by $v$ are the displayed pairs. Consequently $R_{k,l}(v)=kl$ simultaneously for all $1\le k,l\le K$.

The dimension matters. In three dimensions take the origin and the points
$$
                 (\sqrt{99-t^2},t,\pm1)
$$
for arbitrarily many distinct $t\in[0,1]$. All have norm 10 and mutual distances less than three away from the origin. Even $R_{1,1}((0,0,2))$ is unbounded there.

## Two consequences

For $u=|U_k|$, the number of ordered quadruples in $U_k$ with $X-Y=Z-W$ is at most
$$
                   u^2+(4k^2-2k)u(u-1).
$$
Indeed the zero vector contributes $u^2$ and the nonzero multiplicities sum to $u(u-1)$.

For a finite input set $S$ of size $s>0$, a fixed orthogonal map $Q$, distinct translations $t_i$, ranks $k_i$ and nonnegative weights $a_i$, put
$$
 B_i=\{z\in S: Qz+t_i\in U_{k_i}\},\qquad M=\sum_i a_i |B_i|.
$$
Then
$$
 \frac{M^2}{s}
 \le (\max_i a_i)M+\sum_{i\ne j}a_i a_j R_{k_i,k_j}(t_j-t_i).
$$
This follows by Cauchy–Schwarz on input loads: on a common input the first output determines the input and translates to the second. In particular with all $k_i=2$ the off-diagonal term is at most $12(\sum_i a_i)^2$ without partitioning the output set.

**Context and checks.** This is a vector bound, separate from scalar large-distance bounds such as [Vesztergombi](https://doi.org/10.1016/0012-365X(87)90027-6) and the layer estimates of [Clemen, Dumitrescu and Liu](https://arxiv.org/abs/2505.04283). Compare the translation-sparsity hypothesis in [2518](../translation-sparse-convex-covers-fifth-power-2518/theorem.md) and the separate output classes in [2758 §3](../b-cycle-angle-energy-2758/theorem.md). The proof uses no imported theorem. No priority or rare-distance resolution is claimed.

Run `python3 -IB verify.py` and compare [replay.txt](replay.txt). The script checks (1) for every nontrivial subset of a $4\times3$ grid and every realized nonzero displacement and rank pair there, plus the lower construction through $K=64$ with exact squared heights. These are supplementary checks, not an exhaustive proof of the theorem.
