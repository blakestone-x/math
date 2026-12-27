# A sieve on boxes with several length scales

The one-sided selection of prime ideals is motivated by [Price, §§26–27](https://hexagonmath.org/2612.03581v1). We give the argument for exclusions that may change with the shorter coordinates. All estimates are independent of the excluded residues themselves.

## Setting and bounds

Fix dimension $r$, a bound $s$ for the number of bands and a constant $D$. Use integer boxes with side cardinalities comparable to $N_1,\ldots,N_r$, with $N=\prod N_j$. Fixed enlargements are allowed. Write $U_1<\cdots<U_s$ for scales tending to infinity. For band $i$ the active indices are exactly $I_i=\{j:N_j\ge U_i\}$, and the other indices are short. In particular $I_1\supseteq\cdots\supseteq I_s$. There is at least one active index per band. Use disjoint lists of rational primes $p\le U_i^\theta$ in the respective bands. An exclusion at $p$ may depend arbitrarily on the exact short entries of the **difference** $x-y$. With those fixed it excludes a subset of active residues modulo $p$, of density $g_p\le D/p$ independent of the short entries. A smaller excluded set can be padded to the indicated number of residues. Let $W$ be the indicator of passing all tests and $\Omega=\prod_p(1-g_p)$.

For fixed $\delta>0$, choose a sufficiently large fixed minimum prime $H$ and sufficiently small $\theta>0$. For subsets $A,B$ of the box of size at least $\delta N$,

$$
 \sum_{x\in A,y\in B} W(x-y)\gg_\delta\Omega N^2 . \tag{1}
$$

The following upper bounds hold with constants independent of the chosen primes and of any further decrease of $\theta$.

* If every tested prime exceeds $P\ge H$, for arbitrary $A,B$ in fixed enlargements the sum is at most
$$
 C\Omega\big(|A||B|+N^2/P\big).
 \tag{2}
$$
* Impose also one auxiliary condition in band $i$, at a prime $p$ not tested in any band. For fixed short entries let this condition have density at most $b$ modulo $p^k$ in the active entries, with $p^k\le U_i^\lambda$ for a sufficiently small fixed $\lambda=\lambda(r,s)>0$. The resulting sum is at most $C b\Omega N^2$. A test at that prime may first be dropped at bounded cost. A prime below $H$ is allowed for the auxiliary condition.

All estimates are for sufficiently large scales. In the one-band version in [rank two](rank-two.md) allow moduli $p^{a_p}$ instead of $p$, where $a_p=1$ except at a fixed finite set with fixed exponents and $g_p\le D/p^{a_p}$. The minimum modulus then replaces the minimum prime. We may prescribe any fixed positive exponent for the polynomial denominator bound below by reducing $\theta$.

## One band

Freeze all short entries. On uniform active residues the events in the band are independent by the Chinese remainder theorem. Put $X=U_i^\theta$ and group the primes into intervals $(X^{2^{-j-1}},X^{2^{-j}}]$ for $j\ge0$. The sums of $g_p$ in individual blocks are at most a constant $C_0$ by the Chebyshev prime bound and partial summation. We may assume every $g_p\le1/2$. Thus each block survival probability $\mu_j$ is at least $c_0=\exp(-2C_0)$.

Use the even inclusion-exclusion polynomial $U_j'$ through degree $2(M+j)$ in the bad event indicators of block $j$. Use the positive elementary symmetric polynomial $E_j'$ at the next degree. For the block survival indicator $W_j$, Bonferroni gives $0\le W_j\le U_j'$ and $U_j'-W_j\le E_j'$. Write $u_j,e_j$ for the respective means of the polynomials. Then

$$
 \mu_j\le u_j\le\mu_j+e_j,\qquad
 e_j\le C_0^{2(M+j)+1}/(2(M+j)+1)! .
$$

For the band define $U=\prod_j U_j'$ and $E=\sum_j E_j'\prod_{l\ne j}U_l'$, skipping empty blocks. Both are nonnegative. They satisfy $0\le U-W_{\rm band}\le E$. Choose $M$ so $\sum e_j/c_0\le \eta$ for a small fixed $\eta>0$. The means obey

$$
 \Omega_i\le \widehat U(0)\le e^\eta\Omega_i,\qquad
 0\le\widehat E(0)\le\eta\widehat U(0),\qquad
 \Omega_i=\prod_{p\text{ in band }i}(1-g_p).
$$

The means are constant in the short entries. In particular $L=U-E$ is a minorant with mean at least $0.9\Omega_i$ for $\eta\le1/10$.

Use characters $e^{2\pi i\xi\cdot z}$ and probability-normalized coefficients. A nontrivial frequency in one block has nonempty prime support $S$. In either block polynomial its coefficient has modulus at most $e^{C_0}\prod_{p\in S}g_p$, by summing over all supersets of the support. Each term factors by the Chinese remainder theorem. For a frequency nontrivial in $t\ge1$ blocks, the coefficient in $U$ or $E$ is bounded by

$$
 \widehat U(0)(1+t+\eta)\left(\frac{D e^{C_0}}{c_0 P}\right)^t\ll \Omega_i/P.
$$

Here the summands in $E$ using $E'_j$ at a trivial block have total relative cost at most $\eta$. Every frequency has a common coordinate denominator at most $X^{\sum_{j\ge0}(2(M+j)+1)2^{-j}}$ times a fixed factor for prime powers if applicable. Choose $\theta$ small enough that this is at most $U_i^\lambda$. For the auxiliary condition multiply $U$ by the indicator after padding to the largest allowed integer cardinality. By coprimality its mean is constant at most $b e^\eta\Omega_i$. All coefficients are bounded in modulus by this number by nonnegativity. Its denominator bound is $U_i^{2\lambda}$.

## Several bands

Consider a product of nonnegative factors, one per band, each equal to $U$ or $E$, allowing one $U$ with auxiliary condition. When estimating an upper bound normalize the auxiliary factor by dividing by $b>0$ (zero is immediate). Each band factor has a constant mean $m_i\le e^\eta\Omega_i$ on its active residues. Nonzero coefficients are at most $C\Omega_i/P$ for ordinary factors, and at most $C\Omega_i$ for the normalized auxiliary factor.

We claim the pair sum for this product equals

$$
 |A||B|\prod_i m_i+O\left(N^2\Omega/P\right)
 \tag{3}
$$

without auxiliary factor. With the normalized auxiliary factor use $O(N^2\Omega)$ error. Remove the largest band first. Fix the short entries of both endpoints. The lower-band product $R$ is now a nonnegative trigonometric polynomial in the current active differences, since all its short entries are fixed and the other frozen entries merely translate characters. Let $r_0$ be its constant coefficient in these variables. Every coefficient has modulus at most $r_0$. The top factor times $R$, minus $m_s R$, has frequencies with coefficients at most $C r_0\Omega_s/P$ in the ordinary case. All contributing top frequencies are nonzero and their decomposition from lower frequencies is unique by disjoint prime supports. With the auxiliary factor the same argument works with $1/P$ replaced by 1.

On these active entries put $V=\prod_{\rm active}N_j$. The frequency denominators are individually at most $Q=U_s^{2s\lambda}$. There are $O_r(Q^{r+1})$ possible frequencies, separated in some coordinate by $Q^{-2}$. The character Gram matrix on the active box has diagonal $O(V)$ and off-diagonal entries $O(V Q^2/U_s)$ by geometric summation. Choose $2s\lambda(r+3)<1$. The absolute row sums are $O(V)$, hence for any slice $A'$,

$$
 \sum_\xi\left|\sum_{a\in A'}e^{2\pi i\xi\cdot a}\right|^2\ll V|A'|.
$$

By Cauchy–Schwarz the error on this slice pair is $O(r_0\Omega_s V^2/P)$. The sum of $R$ over two **full** active boxes is at least a constant times $r_0 V^2$. Indeed each nonzero frequency contributes at most $O(r_0 V^2 Q^2/U_s)$ even by summing just one endpoint nontrivially, and the sum is $o(r_0 V^2)$. Thus the sum of $r_0 V^2$ over all short pairs is bounded by a constant times the full-box lower-band sum, which by induction is $O(N^2\prod_{i<s}\Omega_i)$. The main term after removing the top factor is its constant mean times the original pair sum for lower bands. This proves (3) by induction, starting with the empty product. Constants can be bounded uniformly for $0<\eta\le1/10$.

The product of upper factors majorizes $W$, giving (2) and the auxiliary estimate. Subtracting the sum of products with one $U$ replaced by $E$ gives a pointwise minorant by telescoping. Its main term in (3) is at least $(1-s\eta)\Omega|A||B|$. Choose $\eta<1/(10s)$ and then $H$ sufficiently large in terms of $\delta$ to prove (1).

## Small sets of displacements

Suppose $S$ in a fixed enlargement has $m$ coefficient vectors and $|S-S|\le C_*m$. Then

$$
 \sum_{v\in S}W(v)\ll_{C_*}\Omega N(m/N)^{1/2}. \tag{4}
$$

For $0<m\le N$, drop tests at primes up to $P=H(N/m)^2$. The new product is at most $O(\Omega(1+\log(N/m))^{C_D})$ by the reciprocal prime sum bound, with $H$ fixed. Each surviving $v$ is represented $m$ times as $a-b$ with $a\in S,b\in S-S$. Apply (2) to these sets and divide by $m$. Absorb the logarithmic power into $(N/m)^{1/2}$. For $m>N$ use the same argument without dropping tests. The tests are defined on all integer vectors, including the enlarged boxes.
