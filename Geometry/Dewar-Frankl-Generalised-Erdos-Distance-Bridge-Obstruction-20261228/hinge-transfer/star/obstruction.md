# Why path counts alone do not settle the three-arm star

**Research note for review.** This is a counterexample to an abstract implication. Its points are affinely independent in growing dimension. The planar question stays open.

Write $A_{(x,x'),(y,y')}$ for the indicator that $xy$ and $x'y'$ are nonloops of equal length. For $X$ in the point set let $m_r(X)$ count its ordered nonloops of length $r$. Put $R_x=\{d(x,y): y\ne x\}$. A record lists the lengths of the labeled edges of an injective copy of a graph.

## Statement

For arbitrarily large $n$ there is a Euclidean set of $n$ points with $t\asymp n^{1/7}$ having all the following properties.

* Each $|R_x|\asymp n/t$. Each length occurs at most $O(t)$ times at each pin and $O(n)$ times globally. Any two distinct pins with prescribed radii have at most two common targets.
* Every subset $X$ satisfies $\sum_r m_r(X)^2\ll |X|^3$.
* The matrix satisfies $\|A\|_{2\to 2}\ll n$. For $S,T$ in the ordered pair space with $1\le s=|S|\le u=|T|$, it satisfies
  $$
  \langle 1_S,A1_T\rangle\ll
  n\sqrt{su}\big((s/u)^{1/6}+(u/n^2)^{1/6}\big).
  $$
  This even drops the logarithmic term from the restricted pair estimate in the hinge argument.
* For every fixed $k\ge1$ and $\alpha>0$, every undirected subgraph of at least $\alpha n^2$ edges gives $\gg_{k,\alpha} n^k$ records of the $k$-edge path. In particular the hinge has $\gg n^2$ records. Each fixed cycle of length $k\ge3$ has $\gg_k n^{k-1}$ records on the whole set.
* Yet for every fixed $k\ge3$, the number of $k$-arm star records is at most
  $$
  \left|\bigcup_x R_x^k\right|\ll_k n^k/t^{k-2}.
  $$

In particular, even a polynomial deficit for the three-arm star can coexist with linear distinct distances in **every** positive-density segment family and a bounded normalized distance energy. Any proof forcing the opposite implication in the plane will have to use more than these estimates.

## 1. Random palettes

Start with $N$ vertices, $t=\lfloor N^{1/7}\rfloor$, split as evenly as possible into $t^2$ groups. Each of $N$ colors belongs to each group palette independently with probability $1/t$. Fix palettes with all the following properties. Every intersection of $a$ distinct palettes for $1\le a\le4$ has size in $[N/(2t^a),2N/t^a]$, and each color occurs in at most $2t$ palettes. These hold simultaneously with high probability by binomial concentration and a union bound.

Independently color each undirected edge uniformly from the intersection of its endpoint palettes. This uses just one palette for an edge within a group. Each color probability is at most $p=2t^2/N$. Each color is eligible at at most $4N/t$ vertices, so its expected degree at each vertex is at most $8t$. With high probability all these degrees are at most $32t$, again by a Chernoff bound. It follows that all global color multiplicities are $O(N)$.

For now interpret $A$ using equality of colors, before modifying this coloring. All expectations below condition on the fixed palettes.

## 2. Mean and fluctuations of the comparison matrix

For each unordered edge $e$ write $I_e$ for its set of endpoint groups. For distinct edges $e,f$, independence gives
$$
 \Pr(c(e)=c(f))\le 8t^{|I_e\cap I_f|}/N
$$
by the intersection bounds. For $e=xy$, $f=x'y'$, the exceptional case $e=f$ costs at most $2N$ per row and column. The remaining probabilities are bounded by a constant times the sum of the following matrices.

1. The all-ones matrix times $1/N$.
2. For each of the four possible group matches between endpoints of $e,f$, its indicator times $t/N$.
3. For each of the two full matchings of the endpoints by group, its indicator times $t^2/N$.

The cases in item 3 and the two cross matches $x\sim y'$ or $y\sim x'$ in item 2 have row and column sums $O(N)$ by the group size bound $2N/t^2$. They cost $O(Ns)$ on $S\times T$. The other two terms of item 2 restrict the row or the column to at most $2N^2/t^2$ indices. Each has rank one with norm $O(N)$, and their costs are bounded by
$$
 \frac{t}{N}\left(\min(s,2N^2/t^2)u+s\min(u,2N^2/t^2)\right)\ll \sqrt{su}\sqrt u .
$$
Item 1 also has norm $N$ and costs at most $\sqrt{su}\sqrt u$. Thus $\|\mathbb E A\|\ll N$, with restricted sum $\ll Ns+\sqrt{su}\sqrt u$.

We claim that with high probability
$$
 \|A-\mathbb E A\|\ll t\sqrt{N\log N}=o(N^{2/3}). \tag{1}
$$
Write $A=\sum_r A_r\otimes A_r$ in terms of the color adjacency matrices. Expose the edges in fixed order. For the edge $e$ now exposed let $B_e$ be its symmetric adjacency matrix and $P_e=B_e^2$ the diagonal projection on its endpoints. Write $p_{e,r}$ for its color probabilities and $M_r$ for the conditional expected adjacency matrix of color $r$ on **all other edges** given the previous exposures. The Doob martingale difference for $A$ is
$$
 X_e=B_e\otimes C_e+C_e\otimes B_e,\qquad
 C_e=M_{c(e)}-\sum_r p_{e,r}M_r.
$$
Indeed the self-comparison term $B_e\otimes B_e$ is deterministic, and the other unexposed colors are independent of $c(e)$.

Multiply each difference by the predictable indicator that all color degrees so far, immediately before exposing $e$, are at most $32t$. For each active increment $\|M_r\|\le32t+8t$ by the row sums on exposed and unexposed edges. Consequently the stopped differences $Y_e$ satisfy
$$
 Y_e^2\preceq C t^2(P_e\otimes I+I\otimes P_e).
$$
Here $(U+V)^2\preceq2U^2+2V^2$ for self-adjoint matrices. These deterministic upper bounds sum to at most $2C(N-1)t^2 I$. Apply [Tropp, Theorem 7.1, matrix Azuma](https://arxiv.org/pdf/1004.4389#page=27) in dimension $N^2$ to both signs. The stopped sum has the asserted bound with high probability, and with high probability there is no stopping. This proves (1).

The restricted error in (1) is $o(N^{2/3})\sqrt{su}$, absorbed by $N\sqrt{su}(s/u)^{1/6}$ since $s/u\ge N^{-2}$. The mean estimate is stronger than needed. This proves both matrix claims before modification.

## 3. Uniform control on subsets

Fix $X$ of size $m$, with group counts $x_i$, and put $z=\sum_i x_i^2\le\min(m^2,2Nm/t^2)$. By the three types of terms above, including the $O(m^2)$ identical-edge pairs,
$$
 \langle 1_{X^2}, (\mathbb E A) 1_{X^2}\rangle
 \ll m^2+(m^4+tm^2z+t^2z^2)/N\ll m^3.
$$
For $m\ge N^{2/3}$, (1) contributes at most $o(N^{2/3})m^2$. This gives the energy claim simultaneously for these subsets.

For $m<N^{2/3}$ count unordered edges. Fix a large integer $b$, for instance $b=500$. With high probability no such $X$ has $bm$ edges in a set of $b$ colors. Indeed the event is impossible for $m\le 2b$. For each larger $m$ its probability is at most
$$
 N^{m+b}\binom{\binom{m}{2}}{bm}(bp)^{bm}
 \le N^{m+b}(e m p)^{bm}\le N^{m+b-bm/22}
$$
for sufficiently large $N$, since $m p\le 2N^{-1/21}$. These bounds are summable with total $o(1)$. Thus fewer than $b$ colors have multiplicity at least $m$ on $X$, and together they carry fewer than $bm$ edges. Their sum of squares is at most $b^2m^2$, and all other colors contribute at most $m\binom m2$. Passing to ordered edges multiplies this estimate by four.

## 4. Limiting the number of common targets

A bad pattern has two distinct centers $x,x'$ and three distinct common targets $y_1,y_2,y_3$, all five vertices distinct. Its colors $c(xy_j)$ are constant in $j$, as are $c(x'y_j)$. For a target triple occupying $a$ groups, the probability of constancy at one center is at most $16t^{5-a}/N^2$. Indeed the three palette intersections in the denominator have total group count six if the center's group is new and at most five otherwise. Their union of group indices has size $a+1$ or $a$, respectively. Apply the palette bounds to the probability of one common color, summed over all colors. The two centers use disjoint edges, hence the joint probability is $O(t^{10-2a}/N^4)$. There are $O(t^{2a}(N/t^2)^3)$ ordered target triples with this value of $a$. Summing over the centers gives $O(Nt^4)$ expected bad patterns.

Fix a realization satisfying all preceding high probability events with $O(Nt^4)$ bad patterns, possible by Markov's inequality. Mark every edge in any such pattern. Delete vertices incident to more than $t^5$ marked edges, losing $O(N/t)$ vertices. On the surviving $n=N-O(N/t)$ vertices greedily color the marked edges properly from $2t^5$ new colors. No bad pattern survives on old colors, and a new color can occur at most once at a pin. This enforces the common-target limit.

Each new color has global multiplicity at most $n$. On any subset of size $m$ these proper colors contribute at most $m^3$ to the ordered energy. Their comparison matrix has row and column sums at most $2t^5=O(n)$, so it costs $O(ns)$ on any rectangle. Old-color comparisons only decrease entrywise, preserving their norm bound by nonnegativity and their other bounds directly.

## 5. Realization and records

Give the colors distinct distances in $(1,1+1/(20n))$. This is Euclidean in dimension $n-1$. With vertex $0$ as origin, the Gram matrix on the other vertices has entries $(d_{i0}^2+d_{j0}^2-d_{ij}^2)/2$. At equal unit distances it is $(I+J)/2$ for the all-ones matrix $J$. Each entry changes by less than $1/(4n)$, so it remains positive definite.

Each pin sees at least $(n-1)/(32t)$ lengths by the degree cap. Its lengths lie within one group palette augmented by the new colors, of size at most $2N/t+2t^5=O(n/t)$. There are at most $t^2$ such augmented palettes. Taking their Cartesian powers proves the star bound.

Finally, any graph with at least $\alpha n^2$ edges contains a subgraph of minimum degree at least $\alpha n/2$ with $\gg_\alpha n$ vertices by successive deletion. It gives $\gg_{k,\alpha} n^{k+1}$ injective paths of length $k$ for large $n$. Equal-record path pairs are at most $1^t A^k1\le n^2\|A\|^k$. Cauchy–Schwarz proves the path claim. For a cycle on the whole set the corresponding collision bound is $\operatorname{tr}(A^k)\le \|A\|^{k-2}\operatorname{tr}(A^2)\ll_k n^{k+1}$, since $\operatorname{tr}(A^2)=\sum_r m_r(P)^2$. Apply Cauchy–Schwarz to the $\asymp_k n^k$ injective copies.
