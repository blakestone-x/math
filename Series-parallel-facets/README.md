# Exact facet maxima for symmetric edge polytopes of series-parallel graphs

**Status.** AI-assisted proof proposal. External review and priority confirmation are pending.

For a connected simple graph $G$ on $n\ge2$ vertices, let $N(G)$ count the facets of its symmetric edge polytope

$$
P_G=\operatorname{conv}\{\pm(e_u-e_v):uv\in E(G)\}.
$$

**Theorem.** Among connected simple graphs with no $K_4$ minor, the maximum of $N(G)$ is

$$
\begin{cases}
6^k & n=2k+1,\\
2\cdot 6^{k-1} & n=2k.
\end{cases}
$$

At odd order every block must be a triangle for equality. At even order exactly one block must be a bridge or a diamond ($K_4$ with one edge removed), and every other block must be a triangle. All such graphs attain the stated maxima.

This settles the optimization problem in this class at every order. At odd order every maximizer has $3k$ edges, so imposing that additional edge count leaves the maximum and equality cases unchanged. These are the series-parallel cases of Braun and Bruegge's Conjectures 2(1) and 36. Both conjectures for arbitrary graphs are outside the proof. The even-order maximum here concerns a smaller class than their Conjecture 2(2), whose proposed extremal construction uses $K_4$.

The key estimate is that in this class every two-connected block other than a cycle has at most $2\cdot6^{(n-2)/2}$ facets, with equality only for the diamond. We prove it by choosing two terminals that split the block into at least three parallel branches. Two norm bounds on the numbers of labelings of individual branches control their product.

## From facets to labels

The facet criterion of Higashitani, Jochemko and Michałek counts integer labels on the vertices, up to a common translation. Adjacent labels differ by at most one, and the *tight* edges, whose labels differ by exactly one, must span a connected graph.

Indeed, pin one label to zero to realize the polar by the inequalities $|x_u-x_v|\le1$. The active edge equations at a vertex must have full rank after pinning. Their homogeneous solutions are constant on each tight component, so full rank is equivalent to tight connectivity. It also implies integrality by propagation from the pinned vertex. This proves the criterion directly.

When two graphs meet only at a cut vertex, the tight graph is connected precisely when it is connected on each side. Pinning the common vertex shows that facet counts multiply. Consequently it suffices to treat the blocks, since $n-1$ adds under this operation.

We use the standard series-parallel characterization of blocks without a $K_4$ minor (Duffin). Each is a two-terminal network formed from single edges by series and parallel composition. In series, the second terminal of the first child is identified with the first terminal of the next. In parallel, all first terminals are identified and all second terminals are identified. There are no other intersections. Flatten consecutive operations of the same type. Then each internal node has at least two children. In a simple graph a parallel node has at most one single-edge child.

## Counting with both terminals pinned

Put $q=\sqrt6$. For a network $H$ with $h$ vertices and ordered terminals $s,t$, define $U_H(j)$ as the number of integer labelings with $x_s=0$, $x_t=j$, adjacent differences at most one and **every tight component meeting a terminal**, divided by $q^{h-2}$. Isolated vertices count as components. This finite sequence is symmetric by sign reversal, meaning $U_H(j)=U_H(-j)$. Let $A_H(j)$ count the connected case with the same normalization, and let $B_H=U_H-A_H$. Then

$$
 N(H)=q^{h-2}\|A_H\|_1\le q^{h-2}\|U_H\|_1.
$$

In parallel, restrictions to children are independent for fixed terminal labels, giving $U=\prod U_i$ pointwise. In series there may be at most one child whose terminals are disconnected by tight edges. Two such children would trap a tight component between them. Conversely, at most one disconnection suffices. Therefore, writing $*$ for convolution, in a series of $a$ children we have

$$
 A=q^{1-a} A_1*\cdots*A_a,
 \qquad
 U=q^{1-a}\left(A_1*\cdots*A_a+
 \sum_{i=1}^a A_1*\cdots*B_i*\cdots*A_a\right),
$$

where the $i$th summand replaces just $A_i$ by $B_i$. The factor accounts for the $a-1$ additional internal junctions. In particular **permuting series children preserves both sequences**. We will use the upper bound $U\le q^{1-a} U_1*\cdots*U_a$ only after grouping all single-edge children into one path using the exact formula.

## Norm estimates

Write $C(u)=u(-1)^2+u(0)^2+u(1)^2$. We prove the following statements by induction on the flattened decomposition.

1. Every node has $\|U\|_\infty\le1$.
2. At a series node,

$$
 \|U\|_2^2<q,\qquad \sum_j U(j)^3<2,\qquad C(U)\le2.
$$

Equality for $C$ occurs only for a path of length two.

3. At a parallel node, $\|U\|_1\le q$ and $\|U\|_2^2\le2$.

A single edge has sequence $E=\mathbf1_{\{-1,0,1\}}$, proving its required bound.

### Paths

For a path of length $r$ the terminal condition allows at most one zero increment. Counting the positions of the up steps gives

$$
 U_r(j)=q^{1-r}\left[\binom{r}{(r+j)/2}
 +r\binom{r-1}{(r-1+j)/2}\right],
$$

where a nonintegral or out-of-range lower index gives zero. The terms have disjoint parities. The largest normalized entry from the first term is at most $(2/q)^{r-1}$ by Pascal's identity. For the second let $b_r=r\binom{r-1}{\lfloor(r-1)/2\rfloor}/q^{r-1}$. We have $b_1=1$, $b_2=2/q$, and

$$
 \frac{b_{r+2}}{b_r}=
 \begin{cases}
 2(r+2)/(3(r+1)) & r\text{ odd},\\
 2(r+1)/(3r) & r\text{ even}.
 \end{cases}
$$

Both ratios are at most one. For the squared norm, the sum of squared binomial coefficients gives

$$
 M_r=\|U_r\|_2^2=6^{1-r}\binom{2r-2}{r-1}(4-2/r+r^2).
$$

It decreases strictly, since with $D_r=4-2/r+r^2$,

$$
 6D_r-(4-2/r)D_{r+1}
 =\frac{2[r^2(r-1)^2+7r-3]}{r(r+1)}>0.
$$

Thus $M_r\le M_2=7/3<q$ for $r\ge2$. For $r\ge4$, $M_r\le M_4=65/36<2$, which also bounds the sum of cubes and the sum of squares at any three indices. The remaining cases are

$$
 U_2=(1,2,2,2,1)/q,\qquad U_3=(1,3,3,6,3,3,1)/6
$$

centered at zero. Directly both sums of cubes are below two, and the sum of squares at any three distinct indices is at most two. Equality occurs only for $U_2$ at $\{-1,0,1\}$.

### Series step

Let $r$ count the single-edge children. Each other child is a parallel node with sequence $u$ satisfying $\|u\|_1\le q$, $\|u\|_2^2\le2$ and $\|u\|_\infty\le1$ by induction. Hence $u/q$ is a nonnegative kernel of mass at most one.

**At least two edges.** Group them into the path of length $r$ by the permutation property. The sequence $U$ is bounded above by the convolution of $U_r$ with the remaining kernels. A nonnegative kernel of mass at most one cannot increase any $\ell^p$ norm for $p\ge1$, since convolution is a weighted sum of translates. This works also for the maximum Euclidean norm restricted to three distinct indices. If $r=2$ and there is an additional kernel, equality in $C(U)\le2$ would require a kernel of mass one with every shift in its support mapping the maximizing triple to the same three indices. The maximizing triple is unique and a kernel with entries bounded by $1/q$ cannot place unit mass at a single shift.

**One edge.** Group all the parallel children into a single sequence $u$ by convolving their sequences with a factor $1/q$ per join. It is symmetric, has mass at most $q$ and entries at most one. It suffices to estimate $v=E*u/q$, which dominates $U$. Then $v(0)\le1$, and for $j\ne0$,

$$
 v(j)\le\frac{q+u(0)}{2q}\le c:=\frac{q+1}{2q}<\frac1{\sqrt2},
$$

since the three indices contributing to $v(j)$ lie on one side of zero, possibly including zero. Hence $C(v)\le 1+2c^2<2$. Also $\|v\|_1\le3$, giving

$$
 \sum_j v(j)^3\le v(0)^3+c^2(3-v(0))\le1+2c^2<2,
$$

where the middle expression is convex in $v(0)\in[0,1]$ and maximized at one. Two distinct translates of $E$ overlap in at most two positions, so

$$
 \|v\|_2^2\le\frac{3\sum_i u_i^2+4\sum_{i<j}u_i u_j}{6}
 =\frac{\sum_i u_i^2+2(\sum_i u_i)^2}{6}
 \le\frac{q+12}{6}<q.
$$

**No single edges.** With at least two parallel factors, the normalized convolution $w$ dominating $U$ has mass at most $q$ and supremum at most $2/q$ by Cauchy–Schwarz on the first two factors and contraction by the remaining kernels. Thus $\|w\|_2^2\le2<q$ and $\sum_jw(j)^3\le4/q<2$. If $C(w)=2$, the three central entries would all be $2/q$ and carry the full mass $q$. But then every factor before normalization has mass $q$ and at least three support points. A sum of two finite subsets of the integers of size at least three has at least five elements. Hence three entries cannot carry all the mass, proving strictness.

### Parallel step

The pointwise product preserves the supremum bound. If an edge is present, choose one series child with sequence $u$. All other factors are at most one, so $\|U\|_2^2\le C(u)\le2$ and $\|U\|_1\le\sqrt{3C(u)}\le q$.

Without an edge choose any two series children $u,v$. Cauchy–Schwarz gives $\|U\|_1\le\|u\|_2\|v\|_2<q$, and

$$
 \|U\|_2^2\le\left(\sum_j u(j)^4\sum_j v(j)^4\right)^{1/2}<2
$$

by the cube bounds and the supremum bound. This proves the simultaneous induction.

## Blocks with at least three parallel branches

Every two-connected series-parallel block other than a cycle admits a flattened decomposition with at least three children at the parallel root. Indeed, a series root would have a cut vertex. If the parallel root has only two children and they are both paths, their union is a cycle. Otherwise one child is a series chain with a parallel factor. Use the terminals of that factor as the new terminals. Its own children form at least two parallel branches. The remainder forms another branch, following the preceding part of the chain backwards, the other original branch and the succeeding part backwards, omitting empty parts. Reversing a two-terminal network preserves its series-parallel form. Flattening at the new root can only increase the number of branches.

If no branch is an edge, choose any three series branches. By Hölder and the bound on cubes,

$$
 \|U\|_1\le\sum_j u(j)v(j)w(j)
 \le\|u\|_3\|v\|_3\|w\|_3<2.
$$

If an edge is present, choose two other branches. Then

$$
 \|U\|_1\le\sum_{j=-1}^1u(j)v(j)\le\sqrt{C(u)C(v)}\le2.
$$

Equality requires both branches to be paths of length two. The same holds for every pair chosen. Since the three central entries of $U_2$ are all $2/q<1$, any further such branch forces strict inequality. Thus equality requires the diamond. In that graph the direct edge and two paths of length two have normalized product of mass two. All counted labelings have connected tight edges. For terminal difference zero each path is fully tight, and for difference one in absolute value the direct edge is tight. This proves the block estimate and its equality case.

## Cycles and the global maximum

A cycle with connected tight graph has at most one zero increment. The signed sum of increments around the cycle is zero, forcing no zeros at even length and exactly one at odd length. Thus

$$
 N(C_{2t})=\binom{2t}{t}<2\cdot6^{t-1}\quad(t\ge2),\qquad
 N(C_{2t+1})=(2t+1)\binom{2t}{t}\le6^t\quad(t\ge1).
$$

The successive ratios in the even formula are below four. In the odd formula they equal $4+2/(t+1)<6$ from $t=1$ on, giving equality only for the triangle.

For a block on $h$ vertices divide its count by $q^{h-1}$. The ratio is one for a triangle. For every other block it is strictly less than one. For a block of even order we have the stronger bound $2/q$, with equality only for a bridge or diamond. The parity qualification matters since the five-cycle has ratio $30/36>2/q$. Multiplication over blocks now shows that a graph on $2k+1$ vertices attains $6^k$ exactly when every block is a triangle. A graph on $2k$ vertices needs at least one block of even order, since the sum of the quantities $h-1$ over its blocks is odd. It attains $2\cdot6^{k-1}$ exactly in the stated cases. The constructions exist by joining triangles at single vertices and, at even order, adjoining a bridge. This proves the theorem.

## References and scope

* A. Higashitani, K. Jochemko and M. Michałek, [Arithmetic aspects of symmetric edge polytopes](https://arxiv.org/abs/1807.07678), Theorem 3.1, *Mathematika* **65** (2019), 763–784.
* R. J. Duffin, [Topology of series-parallel networks](https://doi.org/10.1016/0022-247X(65)90125-3), Theorems 1 and 2, *Journal of Mathematical Analysis and Applications* **10** (1965), 303–318. In Duffin's construction of a block, the first subdivision of the initial loop produces two parallel edges. Subsequent edge replacements give a two-terminal construction.
* B. Braun and K. Bruegge, [Facets of symmetric edge polytopes for graphs with few edges](https://cs.uwaterloo.ca/journals/JIS/VOL26/Braun/braun6.html), *Journal of Integer Sequences* **26** (2023), Article 23.7.2, Conjectures 2 and 36.
* The [earlier bicyclic result](https://itsdavis.com/solved-conjectures/results/braun-bruegge-bicyclic-facets/proof/) optimizes a different fixed-edge problem. The argument above handles an unrestricted number of series and parallel operations. A targeted literature search found no earlier proof of the class-wide maxima. That search cannot certify priority.

## Verification

Run `python3 check.py`. The independent enumeration generates the 995 connected simple graphs of orders two through seven up to isomorphism. It tests for a $K_4$ minor by branch sets and counts facets by pinned labels. All 320 eligible graphs agree with the maxima and equality classification. It also checks the path estimates for lengths 2 through 200. No finite enumeration is needed for the proof.
