# Rare ties: a distributional refinement

Use the notation and estimates of the [accompanying late-growing permutations note](theorem.md). For a uniformly shuffled deck let $T$ count the starting positions that give a weakly admissible cyclic shift. Equivalently it is the number of maxima of the centered partial sum process at indices $0,\ldots,N-1$. Positions, not distinct rotated words, are counted. The ratio studied in the main note is $\mathbb E T$ by rotation invariance.

Set $\epsilon=r\bmod 2$, $C=C_\epsilon$, and
$$
F(z)=e^{(C-\epsilon)z}(1+\epsilon z/b)^b.
$$
**Theorem.** For every fixed integer $t\ge2$, uniformly in multiplicity $b\ge1$ as $r\to\infty$,
$$
\Pr(T=t)=\frac{(t-1)!}{r^{t-1}}[z^{t-1}]F(z)
+O_t\left(r^{-(t-1)-1/5}\log^{t-2}r\right).
$$
The same estimate holds for $\Pr(T\ge t)$. In particular for three good starts the leading numerator is $C_0^2$ for even alphabets, but $C_1^2-1/b$ for odd alphabets. The first correction to the mean is insensitive to multiplicity; the triple tie detects it.

## Fixed cycle counts

With $K=\lfloor r^{2/5}\rfloor$, for every fixed $j\ge2$ we claim
$$
R_j=\frac{[z^{j-1}]F(z)}{r^{j-1}}
+O_j\left(r^{-(j-1)-1/5}\log^{j-2}r\right).
$$
As in the main note put a largest block last. If another block has length $k>K$, expose that one first (a choice of at most $j-1$ positions). Since $k\le N/2$, summing its probability with harmonic weight costs $O(1/(r\sqrt K))$ by the full-deck local bound. The other $j-2$ nonfinal blocks each cost at most $Q(j/r)$. This gives the stated error contribution.

Otherwise the largest block is unique for large $r$, so its position supplies exactly a factor $j$ in the ordered sum. Put $m=j-1$ and $s=k_1+\cdots+k_m\le mK$. It suffices to balance the first $m$ blocks, paying a factor $N/(N-s)=1+O_j(K/N)$ in place of the largest block's harmonic weight times $N$. Consider first sampling independent labels with replacement. Denote the corresponding one-block target probability by $h_k$. By the midpoint and density estimates in the main note,
$$
\sum_{2\le k\le K} h_k/k=(C-\epsilon)/r+O(r^{-6/5}).
$$

Suppose $a$ of the $m$ short blocks are singletons. In the independent model require all blocks balanced and the singleton labels mutually distinct. This has probability
$$
(\epsilon/r)^a\frac{(b)_a}{b^a}\prod_{i:k_i\ge2}h_{k_i},
$$
where $(b)_a$ is the falling factorial, zero for $a>b$, and the factor for $a=0$ is one. Indeed only an odd alphabet has a central value, and only $b$ copies are available.

Passing to sampling without replacement changes this last expression by at most $O_j(s^2/(Nr^m))$. To see this, demand that all $s$ labels be distinct and divide by their distinctness probability $1-O(s^2/N)\ge1/2$. The displayed probability is at most $r^{-m}$ by fixing one variable per block. Among forbidden collisions not already excluded, each fixed pair coincides with probability $1/N$; given that coincidence all balances have joint probability at most $r^{-m}$. Indeed, within a block the collapsed draw has coefficient two there and every block retains an independent determining variable. For a cross-block collision at least one affected block has an additional draw. Solve first the other affected block using the shared draw and then that block using its additional draw, conditioning on all remaining nonpivot draws. These bounds and the union bound prove the assertion.

Summing the error with product harmonic weights costs
$O_j(K^2(1+\log K)^{m-1}/(Nr^m))$ since $s^2\le m\sum_i k_i^2$. This is within the claimed remainder. Summing the main term over singleton locations and all other lengths gives, before the $1/m!$ factor,
$$
\sum_{a=0}^m\binom ma (\epsilon/r)^a\frac{(b)_a}{b^a}
\left((C-\epsilon)/r+O(r^{-6/5})\right)^{m-a}.
$$
The omitted factor $1+O_j(K/N)$ changes the result by $O_j(r^{-m}K/N)$, also negligible. This proves the claim by binomial expansion.

## Inversion

Use a commuting variable for each label with its square set to zero. Let $P$ be the polynomial whose subset coefficients count strictly admissible nonempty pieces from the main note. A single zero-sum cycle has polynomial $L=\sum_{h\ge1}P^h/h=-\log(1-P)$ by the maximum-height cuts. Thus the coefficient of the full label product in $L^j/j!$ is $(N-1)!R_j$, and that in $P^t/t$ is $(N-1)!\Pr(T=t)$: a circular order has $t$ cuts exactly when it has $t$ strict pieces. These are finite formal identities.

Expanding $P=1-e^{-L}$ gives
$$
\Pr(T=t)=(t-1)!\sum_{j\ge t}(-1)^{j-t}S(j,t)R_j,
$$
where $S(j,t)$ counts partitions of $j$ objects into $t$ nonempty blocks (equivalently expand by inclusion-exclusion of missing boxes). Since $t!S(j,t)\le t^j$, the main note's two bounds for $R_j$ give a total error from $j>t$ of $O_t((\log(er)/r)^t)$: a geometric series up to $r/2$, then a factorial tail. For the tail probability subtract the analogous formulas for $1\le h<t$ from $1=R_1$. The coefficients for $j<t$ cancel and that for $j=t$ is $(t-1)!$ since summing $P^h/h$ over all $h$ gives $L$; for $j>t$ coefficients are again bounded by $O_t(t^j)$. The fixed cycle estimate now gives both assertions. $\square$
