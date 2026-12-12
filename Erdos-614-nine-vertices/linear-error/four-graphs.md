# Four forbidden graphs suffice for the cubic upper bound

**12 December 2026 · Supplement to the [linear error proof](proof.pdf)**

For fixed $t\ge2$, let $\Theta_{a,b,c}$ consist of three internally disjoint paths of the displayed lengths with common endpoints. Put

$$
\mathcal G_t=\{K_{2,t},C_9,\Theta_{2,4,4},\Theta_{2,2,6}\}.
$$

**Proposed corollary.** With $\rho(n)^3+\rho(n)+2=n/2$, for all sufficiently large $n$ depending on $t$,

$$
\operatorname{ex}(n,\mathcal G_t)<\frac n2(1+\rho(n)).
$$

The case $t=7$ relaxes the nine-vertex condition. The generalized quadrangles in [A, §4](../proof.pdf) avoid all four graphs, so the same lower bound along a subsequence applies. The extra $\Theta_{2,2,6}$ is used in the square argument below. The three-graph bound of [A, §7](../proof.pdf) alone has error $O_t(n^{7/6})$.

## Reduction to a dense core

Write [A](../proof.pdf) for the leading-term proof and [B](proof.pdf) for the linear error proof. The bipartite bound in B §§1–4 uses only the exclusion of $C_4$ and $\Theta_{2,4,4}$. We check the reduction in B §5 without assuming stability for the larger class.

Suppose a sequence of $\mathcal G_t$-free graphs reaches the displayed bound. Set $a=2^{-4/3}$ and remove vertices of current degree below $a n^{1/3}/4$ as in B §5. The bound in A §7 gives $N=n-O_t(n^{5/6})$ remaining vertices by comparing $a n^{4/3}$ with $a N^{4/3}+O_t(n^{7/6})+(a/4)n^{1/3}(n-N)$. Since the derivative of $x(1+\rho(x))/2$ is asymptotic to $(4a/3)x^{1/3}$, the remaining graph $H$ reaches the same target at $N$ and has $(a+o(1))N^{4/3}$ edges.

## The core is bipartite

By A §7, $H$ has maximum degree $\Delta=O_t(N^{1/3})$. The number of oriented three-edge walks other than paths unique for their ordered endpoints is $O_t(N\Delta^{5/2})=o(N^2)$. The same estimates hold for any subgraph on these vertices with minimum degree at least a fixed positive multiple of $N^{1/3}$. Let $L$ join the endpoint pairs of unique three-edge paths. The count in A §7 gives $e(L)\ge N^2/4-o(N^2)$ since the mean degree in $H$ is $(2a+o(1))N^{1/3}$.

Take $X$ to be the neighborhood of a maximum-degree vertex in $L$, with complement $Y$. The exclusion of $C_9$ gives $e_L(X)=O(N\Delta^2)=o(N^2)$ by the triangle count in A §3. Since $e(L)\le e_L(X)+|X||Y|-e_L(Y)$, there are $o(N^2)$ internal edges of $L$. Only $o(N^2)$ three-edge walks in $H$ have same-side endpoints. Recolor each vertex simultaneously by the majority color among its neighbors. Each edge whose ends receive the same new color accounts for $\Omega(N^{2/3})$ such walks via its middle edge. A maximum cut $J$ of $H$ therefore retains $(a+o(1))N^{4/3}$ edges. It has at least half the degree of $H$ at each vertex since moving one vertex cannot improve the cut.

For this bipartite $J$ the same unique-path count gives $N^2/2-o(N^2)$ ordered endpoint pairs. Its sides are balanced up to $o(N)$. Let $T$ be its adjacency matrix and $K$ that of the complete bipartite graph on the same sides. Then $\sum_{ij}|(T^3-K)_{ij}|=o(N^2)$ and each absolute row sum is $O_t(N)$. As in A §6, for a vector $z$ bounded by one with sum zero on each side we get $\|T^3z\|_2=o(N^{3/2})$ from the product of the 1-norm and the maximum norm. Spectral interpolation gives $\|Tz\|_2\le\|T^3z\|_2^{1/3}\|z\|_2^{2/3}=o(N^{5/6})$. Subtracting side averages from indicator vectors gives the expected edge count under uniform density, up to $o(N^{4/3})$. In particular, any two opposite subsets of linear size have an edge between them.

The expansion proof in A §6 applies to $J$ with codegree bound $p=t-1$. Given three disjoint successive classes avoiding the start in which each step has at least $h$ choices, take $h$ first neighbors and $h$ second neighbors per first vertex. Each second vertex occurs at most $p$ times by codegree with the start. Assign one parent to each distinct second vertex and take $h$ third neighbors per second vertex. At least $h^3/p$ paths remain. Pairs reaching the same endpoint through different first vertices cost $O_t(h^2)$ by the local six-cycle estimate of A §7 in the selected graph, since the initial degree is $h$ and each first neighbor has degree at most $h+1$. For one first vertex and one endpoint the codegree bound allows at most $p$ paths. Thus at least $h^3/(2p^2)$ different endpoints are reached for large $h$.

If an edge $xy$ of $H$ is internal to the cut, randomly partition all remaining vertices into seven classes. By a binomial tail bound and a union bound, every vertex has $\Omega(N^{1/3})$ neighbors of $J$ in each class for some partition. The seventh class can also be required to contain linearly many vertices on the side of $x,y$. From $x$ use the first three classes and from $y$ the next three. Each reaches linearly many opposite vertices. All but $o(N)$ vertices on the original side have a neighbor in each of these two sets by the mixing estimate. Choose such a vertex in the last class. Together the paths, the two new edges and $xy$ form a forbidden nine-cycle. This proves $H=J$.

## Squares and the final bound

By the endpoint count for $J$, the exceptional set $B$ of B §5 has size $o(N)$. The proof that each square has an edge within $B$ uses only the codegree bound $p$, the exclusion of $\Theta_{2,4,4}$ to force intersection among four-edge detours and the exclusion of $\Theta_{2,2,6}$ for the final six-edge detour. The induced graph on $B$ has $O_t(|B|^{4/3})$ edges by A §7. The absorption argument of B §5 and its square-free bipartite bound now give the same contradiction. This finishes the proof.

The estimate does not settle the sharp linear error, or give that error bound for the three-graph family without $\Theta_{2,2,6}$.

