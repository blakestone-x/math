# Independent review of the sharp Shankar exponents

**13 December 2026 · AI-assisted internal review · No blocking error found**

The proposed exponents are correct conditional on the earlier cut representation, support, row recursion and polynomial degree lemmas used by the manuscript. I checked these inputs against the prior argument, replayed all three submitted transcripts, and tested the main new steps separately. I reused the two integer row files with their prescribed SHA-256 digests. I did not rerun the large row-generation jobs.

## Bases, omissions and sharpness

For positive interior coefficients, dividing by $\binom Dj^\eta$ changes the comparison to $R_j\ge B_j^\eta$ with

$$
R_j=\frac{Q_j^2}{Q_{j-1}Q_{j+1}},\qquad
B_j=\frac{(j+1)(D-j+1)}{j(D-j)}>1.
$$

At $(k,j)=(3,2)$ the row $(1,10,16,6)$ gives $R_j=64/15$ and $B_j=3$. This forces the first upper bound. When $r=3k-2j-2=3$ one has $j=(3k-5)/2=D-1$, $k$ odd, and $B_j=2(j+1)/j$. The cleared polynomial $\Delta_*$ tests exactly $R_j>(9245/3288)((j+1)/j)^{3/2}$. All quantities before squaring are positive. With $\eta_1=\log_2(9245/3288)$, this gives strictness at $\eta_1$ because $(j+1)/j>1$ and $\eta_1<3/2$. Integer powers give

$$
(64/15)^3<3^4,\qquad (9245/3288)^3>2^4,\qquad (9245/3288)^2<2^3.
$$

Thus $\eta_0=\log_3(64/15)<4/3<\eta_1<3/2$. Every other comparison is strict at $\eta_0$, including those adjacent to the exceptional index. Omitting that comparison leaves the same coefficients in the other tests. The limiting ratio below and $B_j\to2$ then rule out every exponent above $\eta_1$ even though no remaining comparison is an equality there.

## Independent calculation of the upper edge

I computed the three leading terms directly from the six vacancies in the two samples. Write the tuples as $(b,c,f)$ and $(e,a,g)$, with $u=a-b>0$, $v=c-e>0$, total $r+2$ and $x-y=f-g+v-u$. Since $x,y=k/2+O_r(1)$, each tuple contributes the following coefficient of $k^r$ after dividing by $xy$.

$$
\frac{uv}{2^r b!\,c!\,f!\,e!\,a!\,g!}.
$$

| $r$ | Contributing tuples | Sum |
|---:|---:|---:|
| 1 | 4 | $2$ |
| 3 | 28 | $43/24$ |
| 5 | 108 | $137/240$ |

The ratio $(43/24)^2/(2\cdot137/240)=9245/3288$ agrees with the manuscript. I evaluated the full six-binomial sums for each matching $k$ from $r+4$ through 586 and obtained every recorded entry in those columns. Using the sums alone, $\Delta_*$ already has fifteen positive forward differences of orders 0 through 14 in steps of two **starting at $k=9$**, followed by a zero difference of order 15. Its constant Newton coefficient there is $191487725195296379904$ and the order-14 coefficient is $173067739197085097164800$. This verifies the infinite part of that column independently. The two remaining odd tests at $5,7$ also pass.

## Finite rows and the edge bands

A separate row audit checked 67,476 prefix encodings through multiplicity six, the four-list surplus calculation through nine and 60,492 exact integer comparisons through 285. The bit bounds for the earlier row jobs are 858 and 918, within the allocated 896 and 960. I reconstructed the polynomial columns from their last available degree-plus-one values, tested every redundant difference, and extended by direct binomial-basis evaluation. I obtained 41,400 positive lower-band Newton coefficients, 37,618 ordinary upper-band coefficients and 15 exceptional ones. The degree-15 term vanishes in the latter case.

At fixed $j$ the degree bound $2j+1$ gives degree at most $4j+4$ after squaring and multiplying by the two affine factors on each parity. At fixed $r$ the degrees of the neighbors are bounded by $r+2,r-2$, so the ordinary cleared degree bound is $2r+2$. The adjacent upper offsets use indices $i-1,i+1$ in that order. The last needed interpolation point for $r=194$ is exactly $586$. For the remaining positions $t\ge102$, $L\ge97.5$, $K\ge430$ and $97(430-97)-75\cdot430=51>0$. The central estimate therefore covers the complement of the bands.

## Thinning and tilted estimates

Conditional on $C$, the number of marked objects removed is hypergeometric with $C$ draws among $U$ slots marked in $2d$ positions. A separate proof of the marginal law is to take falling factorial moments. Conditional thinning multiplies the order-$i$ moment of $C$ by $(V)_i/(U)_i$, leaving $(t)_i(x)_i/(U)_i$ as required. The coupling is independent of $A$. The covariance between $H$ and $u_+$ is nonpositive because the conditional mean of $H$ increases with $C$ while the conditional mean of $u_+$ decreases, and the marks are independent of $A$. The variance bound follows from the conditional variance and $\operatorname{Var} C\le\mathbb E C$.

I independently enumerated the exact joint thinning counts for **13,740** triples $(k,x,t)$ through $k=40$ with $x\ge k/2$, $x<k$, $1\le t<V$. I checked the full thinned distribution, the mixed moment sign, $2(\mathbb E u_+)^2\le\mathbb E u_+^2$, and the second-moment inequality before replacing $\mathbb E u_+$ by its square-root bound. Completing the square gives the two positive parts in $S_*$. Direct conditional subtraction gives $y((t-C)/(V-x)-(t-A)/(U-x))$ for the mean of $v$. The factor $V-x$ cancels after applying $t-\mathbb EC=t(V-x)/V$.

I checked the signs of the swap products, the boundary maximum, the two negative covariances and the tilted binomial ratios. In particular the second difference has coefficient $r_-$ and $F_t-F_{t+1}$ has coefficient $r_--r_+$. The tilt $\sigma=1-0.76M$ gives $1.52$ in the central cost and $3.54$ in the one-sided estimate. With $\epsilon=0,1/2$ according to parity, $D-j+1=L-\epsilon$, $qM=1/t$ and $pM=1/L$. Hence $B_j^{-1}\ge1-(150/149)M$ and convexity gives $B_j^{-3/2}\ge1-(225/149)M>\sigma^2$ using $M\le1/75$. Arithmetic–geometric mean applied to the tilted pair gives the desired strict comparison.

## Second interval enclosure and final margin

The submitted 4,622,686 boxes reproduced the worst half-integral bound $-4011804/2500000000$. I also adapted the prior independent interval implementation to the new thinning, cost and one-sided bounds. This calculation used fixed-point units of $10^{-10}$, 128-bit products, verified integer square roots and 65,536 in the exponential approximations. It formed the signed upper endpoint of the cost minus gain before choosing the moment bound. The mesh had 96 strips in $p$ and 52 in $h$ through $0.116$. For rectangles with spacing lower endpoint below $1/25$, it enlarged 1,280 integration intervals by half the maximum spacing. Elsewhere it summed possible centers separately for each parity, counting the center at zero with half weight.

| Method | Boxes | Largest half-integral upper bound |
|---|---:|---:|
| Enlarged intervals | 4,611,840 | $-3797541749/2560000000000$ |
| Centers by parity | 239,111 | $-9402335158/2560000000000$ |

Negative contributions in either calculation require $z\le1$, a genuine interior cut, and a whole cell inside the interval apart from the half cell at zero. For negative sums the lower spacing endpoint gives the upper integral bound. Positive tails use the opposite exponential inequality. Even the weaker of my two bounds is below $-0.00148$.

I independently obtained the two surplus comparison factors $(1-2/k)((t-1)/(t+1))(1+1/L)/A$ and $(1-2/t^2)(A-2/L+1/L^2)/(1+1/L)$ as lower bounds when both neighbors exist. At $t=k$ the forward numerator vanishes as required. The sum exceeds $1.89$ by $0.94/A+A-0.041\ge2\sqrt{0.94}-0.041$. The remaining positive correction after scaling is below $0.00088$. Combining this once with both tails and the two endpoints gives at most $-2(0.00148)+0.00088+3\cdot10^{-6}<0$.

I found no required correction. The independent computations and this audit supplement the submitted argument. They do not constitute proof-assistant verification or an external priority review.
