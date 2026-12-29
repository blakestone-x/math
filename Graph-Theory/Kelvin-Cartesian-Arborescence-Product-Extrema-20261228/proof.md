# Proof

## Statement and dependencies

The two inequalities in the README hold for direct Cartesian products of regular tournaments (odd factor orders), normalized by the undirected spanning-tree count times $2^{1-nm}$ as in [Gilman, arXiv:2612.00800v1, §1.3–2](https://arxiv.org/html/2612.00800v1). This extends the [existing repository narrow-aspect result](../Gilman-Cartesian-Complete-Graphs-Arborescence-Extrema-20261228/README.md) in a restricted, explicitly defined class. The one-factor determinant polynomial follows from the Pfaffian prior [Bandekar et al., Lemma 3.1](https://arxiv.org/html/2409.17893). All logarithms are natural.

## 1. Exact normalized product formula

Let $H,V$ be real skew sign adjacency matrices of the two regular tournaments, with zero row sums, off-diagonal entries $\pm1$, and orders $n,m$. Put $s=n+m$. The skew matrix of their Cartesian product is $I_m\otimes H+V\otimes I_n$, and its directed Laplacian is $(L-M)/2$, where $L$ is the undirected product Laplacian and $M$ the skew matrix. The graph is connected and Eulerian, thus strongly connected (a source component of the condensation would otherwise have net positive outgoing flux). The directed matrix-tree cofactor equals the product of nonzero eigenvalues divided by $nm$.

Decompose into constant and contrast sectors in each factor; $L$ is $n,m,s$ on the two axes and tensor contrast, respectively. The undirected tree count is $n^{n-2}m^{m-2}s^{(n-1)(m-1)}$, giving the stated $A$. Let $i\alpha_i$ and $i\beta_j$ be the factor contrast eigenvalues of $H,V$, with multiplicities, including any extra zeros. Both signed real multisets are symmetric under negation; their squared sums are $n(n-1)$ and $m(m-1)$. Write
$$D_H(c)=\log\det(I-H/c)=\tfrac12\sum_i\log(1+(\alpha_i/c)^2),$$
and similarly $D_V$. Exact diagonalization gives
$$F=D_H(n)+D_V(m)+Q,\qquad
Q=\tfrac12\sum_{i,j}\log(1+((\alpha_i+\beta_j)/s)^2).$$
Axes are nonnegative and their sum is at most $1-1/(2n)-1/(2m)$ by $\log(1+t)\le t$.

## 2. Uniform bounded interaction

Set $x=\alpha_i/s,y=\beta_j/s$, so $|x|,|y|\le1$ by the row and column bounds. Symmetry in $y$ replaces each logarithm in $Q$ by one quarter the log of $(1+(x+y)^2)(1+(x-y)^2)$ in the sum. Let $a=1+x^2+y^2,b=x^2y^2$. The product is $a^2-4b\ge1$, while $(1+x^2)^2(1+y^2)^2=(a+b)^2$. Their difference is $b(2a+b+4)\le11b$. Consequently
$$0\le(m-1)D_H(s)+(n-1)D_V(s)-Q
 \le\tfrac{11}{4}\frac{n(n-1)m(m-1)}{s^4}\le \tfrac{11}{64}.$$
The last step uses $nm/s^2\le1/4$. Thus $F$ is the weighted sum of single-factor log determinants plus an error in $[-11/64,1)$.

## 3. Minimum to absolute error less than 1

For any skew tournament matrix $K$ of order $k$, every even principal Pfaffian is an odd integer, since the Pfaffian has an odd number of signed $\pm1$ products. Its square, the corresponding determinant, is at least 1, while odd principal determinants vanish. The principal-minor expansion gives
$$\det(I-tK)\ge b_k(t):=\tfrac{(1+t)^k+(1-t)^k}{2}.$$
The transitive skew sign tournament has every even principal Pfaffian 1 by the first-row alternating recurrence. Alternating diagonal sign conjugation gives $U_{ij}=(-1)^{i+j}$ above the diagonal and skew below. It is regular for odd $k$: the alternating left and right sign sums cancel in every row. The principal determinants remain 1, so the bound is attained simultaneously at every $t$ by $U_k$. This single-factor fact is credited to the prior cited above.

Choose $U_n,U_m$ jointly. For $t=1/s$, $s\ge6$, the elementary bounds
$$\pm t-\frac{t^2}{2(1-t)}\le \log(1\pm t)\le\pm t$$
give $\log\cosh(k/s)-k/[2s(s-1)]\le\log b_k(1/s)\le\log\cosh(k/s)$. The weighted total deficit is at most $s/[4(s-1)]\le3/10$. Replacing weights $m-1,n-1$ by $m,n$ costs at most $\log\cosh(n/s)+\log\cosh(m/s)\le\log\cosh1<1/2$, by convexity and $\tanh u<u$ for $u>0$. Adding the interaction lower deficit $11/64$, total lower error is strictly below 1. The upper error from the chosen pair is below 1 by the axes. This proves the uniform minimum bound without asserting that $U_n,U_m$ exactly minimize at any particular finite orders.

## 4. Maximum at uniform absolute error

For every product, $Q\le\tfrac12\sum_{i,j}((\alpha_i+\beta_j)/s)^2=(n-1)(m-1)/(2s)$, using zero odd moments. Adding axis upper bounds gives $F\le nm/(2s)+1/2$.

For the lower bound use a regular circulant tournament at each odd order $k$. Let $P$ be the cyclic shift and $A_d=P^d-P^{-d}$ for $1\le d\le(k-1)/2$. Set $K=\sum_d\epsilon_d A_d$ with independent uniform signs. This is a skew regular tournament matrix. The matrices commute, $\sum_d A_d^2=J-kI$ (doubling permutes the nonzero residue pairs), and $\operatorname{Tr}A_d^4=6k$ since no $2d$ or $4d$ is zero modulo odd $k$. Expand the fourth moment:
$$\mathbb E\operatorname{Tr}K^4
=3\operatorname{Tr}((\sum_d A_d^2)^2)-2\sum_d\operatorname{Tr}A_d^4
=3k(k-1)(k-2).$$
Thus some deterministic regular circulant tournament at each order has sum of signed eigenvalue fourth powers at most $3k^3$. Choose these separately at $n,m$. Then
$$\sum_{i,j}(\alpha_i+\beta_j)^4
=(m-1)\sum_i\alpha_i^4+(n-1)\sum_j\beta_j^4
+6\sum_i\alpha_i^2\sum_j\beta_j^2\le3mn s^2.$$
Division by $s^4$ gives at most $3/4$. The inequality $\log(1+t)\ge t-t^2/2$, $t\ge0$, now bounds $Q$ below by $(n-1)(m-1)/(2s)-3/16$. Axes are nonnegative, giving $F\ge nm/(2s)-11/16+1/(2s)$. This proves the stated maximum bound uniformly for arbitrary odd aspect ratios, even when a side is fixed.

For balanced orders the range follows by subtraction; positivity is strict since $\log\cosh(1/2)<1/8$. The global Eulerian range is at least this product range; we do not prove a matching global upper constant.

## 5. Fixed odd side refinement

For fixed odd $m$ and $n\to\infty$ odd,
$$\max_{\rm product}F\to m/2+\max_{V}D_V(m),\qquad
\min_{\rm product}F\to m\log\cosh1+\log b_m(1/m).$$
Indeed $(n-1)D_V(s)=O(1/n)$ uniformly over the finite set of fixed-side regular tournaments, and the interaction deficit above is $O(n^2m^2/s^4)=o(1)$. The $H$-axis and $m-1$ copies of $D_H(s)$ attain their limiting minima together on $U_n$ by the principal-minor polynomial, and their limiting maxima together on the fourth-moment-bounded circulants by the quadratic estimates. The independent $V$-axis is then optimized in the finite fixed-side class. For $m=3$ it contributes $\log(4/3)>0$ at either extremum, so a uniform $o(\min(n,m))$ error without both sizes tending to infinity would be incorrect.

## 6. Finite exact obstruction to global product extremality

Exhaustive enumeration of all Eulerian orientations on labeled $K_3\square K_3$ gives the histogram:

| Arborescences rooted at a vertex | Labeled orientations |
|---:|---:|
| 96 | 36 |
| 103 | 24 |
| 108 | 4 |
| 127 | 72 |
| 144 | 12 |

All four directed products of regular 3-tournaments have count 108. Hence the product subclass neither globally minimizes nor maximizes at these finite orders. The complete enumeration is independently reproducible with the adjacent checker. This finite obstruction does not settle whether the leading global balanced-aspect constant agrees with the product constant.

The theorem is pure mathematical prose, internally cold-reviewed twice; no Lean theorem or external review is asserted.
