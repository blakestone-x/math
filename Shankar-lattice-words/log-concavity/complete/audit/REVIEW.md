# Independent review of the full Shankar 9.3 argument

**PASS · 12 December 2026 · Internal mathematical and computational review**

The corrected proof establishes strict ordinary log-concavity at every interior index of the three-letter $321$-avoiding lattice-word descent rows in the stated sense. I found no uncovered indices or unresolved defects after the two draft corrections below. The all-row binomial normalization is a stronger problem and remains open here. External specialist review, formal verification and priority are separate questions.

## Corrections during review

1. The first working draft converted $r=3k-2j-2$ into $L=(r+4)/2$. The correct conversion is **$L=(r+2)/2$**. The actual finite certificate covers $r\le192$. Thus $r\ge193$ gives $L\ge97.5$, and $j\ge101$ gives $t\ge102$. The revised proof uses $t,L\ge97$ and $K\ge430$. Its remaining margin is $97\cdot333-75\cdot430=51>0$. The revised arithmetic guard checks precisely this margin. The correction preserves coverage.
2. The grid only asserts the two variance lower bounds for cells where the enlarged center interval is entirely inside $z\le1$. The revised wording limits this certification to where the lower moment bound is used. On a cell meeting the exterior the lower weight can be set to zero. The code already used that convention.

## Combinatorics and telescoping

I checked the four-list construction against the [fixed-cut manuscript](https://github.com/blakestone-x/math/blob/main/Shankar-lattice-words/log-concavity/cuts/cut.tex). Once the negative middle height is dropped, all remaining slot conditions are prefix inequalities on chosen slots at fixed size. Pointwise extrema of feasible prefix counts still have increments zero or one. They delimit precisely the allowed paths. The lattice path matroid result and Brändén–Huh's Lorentzian specialization apply to the basis generating polynomial and its dual. Their bivariate degrees are $k+y-1$ and $k+x-1$, so the smaller degree is $D_x$. Positive support through this degree remains intact and the empty marks supply degree zero.

For a failure set $m=|P\cap[x-1]|$, $l=|Q|$, $r=m-l\ge0$. The final bit of $P$ becomes the extra terminal position in the primed second list. The new list lengths on the right are $j-l$ and $j-m$, so the prefix condition at $y$ follows from $m\ge l$. The left and right reflection factors therefore have exactly the stated parameters. At $x=k$ the only feasible case is $m=l=j$, giving the artificial binary endpoint. In the unreflected product,
$$
\sum_x\binom{x-1}{m}\binom{k-x}{j-l}=\binom{k}{j+r+1},
\qquad
\sum_l\binom{k-1}l\binom{k}{j-r-l}=\binom{2k-1}{j-r}.
$$
Either reflection shifts the first lower index up one and the second down one. End terms outside range vanish. Thus the contribution at fixed $r$ is $H_r-2H_{r+1}+H_{r+2}$, and telescoping leaves $H_0-H_1$. My audit directly enumerates the four lists through $k=9$ and checks 409 individual second differences before telescoping, including both endpoints.

The two ballot-bit splits are Pascal identities with zero contributions when the height difference is zero. Summing the free positions over the two bits gives sample sizes $s=j+1$ in populations $U,D$ and the factor $u_+v_+/(xy)$. In the two sample updates, a nonzero product of changes comes from simultaneous increases or simultaneous decreases. On positive initial differences neither new value can be negative. For a deletion the cross term is $(HH'+II')/s^2$. For an addition the two mean drifts have the opposite $2d$ corrections stated in the paper. Discarding the favorable correction gives (3), also at the last supported size where the next mass vanishes.

## Swap estimate and tilted differences

The counts $H,I$ are independent. Given them, raising $H$ reduces the remaining sample size producing $I'$, while lowering $I$ increases the size producing $H'$. Hence the conditional mean of $v_+$ increases in $H,-I$. Conditioning independent log-concave lattice counts on their sum has the required monotonicity. When the sum increases by one, each marginal has a right-shifting support and increasing likelihood ratio. Coupling $H$ by the same quantile and $-I$ by its reversed quantile gives both increases simultaneously, so neither increase can exceed one. The two covariance applications therefore justify (5).

Reversing a swap gives the stated expectation identity, and $\lambda_--\lambda_+=Uu+2dI$. On $u>0$ lowering $H$ to $I$ either lowers the first term or makes it nonpositive. At the interior minimum, $|b-1/2|\le a\le1/2$ implies $(1-2a)b(1-b)\ge(1/2-a)^2$. The endpoints are sufficient too. The test functions $(u-1)_+$ and $(u-1)_+^2$ give the two identities. The second uses $f^2-f\ge0$ for integral $f=u_+$. Cauchy–Schwarz then bounds $\mathbb E f^2/\mathbb E f$ by $J_s$. The covariance with $I$ has the correct negative sign. Combining the first identity with (5) gives (4).

From (3) the two errors are bounded by $h^2G_n$ and $h^2(2+G_t)$ after dividing by the indicated masses. Cut curvature gives the deficit $(K-d-1)/(t(L-d))$ when $S_t>0$. Rewriting $r+s-2$ via $rs-1$ keeps the product of the two errors, with the additional $\beta h^2$ term from replacing $S_t$ by $B$. For $S_t=0<S_n$ the inequality $h^2G_n\ge1$ suffices. The scaled factor of the cut is precisely $\omega N_n(d)W/N_0^*$.

## Weight bounds and interval arithmetic

The hypergeometric variances and mean swap counts give the stated dimensionless quantities on substituting $n=t-1$, $d/L=zh$, $\mu=tL/K$. The characteristic-function argument applies to differences of independent hypergeometric counts by factoring their real-rooted generating polynomials. The trigonometric integral yields the lower factor $\sqrt{2/\pi}(1-1/(4v_0))>0.78$ at variance at least 16. Swapping $H>I$ preserves feasibility because the count in the smaller population has the larger lower support endpoint. The denominator in the mass ratio is at most $U-n=L+1+d$. Conditioning on the inclusion of a specified first-color object in the second sample changes $u$ by zero or one. This gives both small-$Y$ estimates, including the event $u=0$ in the probability bound. For (7), $G_nW\le GW$ implies $-\beta W\le-\beta G_nW/G$, with the sign needed for the second upper estimate.

The binomial ratios in (8) telescope over the same parity of cuts. The lower exponential is used only where $z\le1$. The half-cell enlargement covers a step-function contribution from either parity and every negative cell lies in a region with an actual supported interior cut. The original 480,000-cell certificate reproduced with signed overflow trapping and separately with undefined-behavior sanitization. Its worst half-integral is $-15947423/2000000000$.

I independently implemented the inequalities using direct one-sided integer bounds, scale $10^{11}$ and 16 squarings for the exponential enclosure. This uses 48 by 20 parameter rectangles and 1,250 spatial cells apiece. The new worst half-integral upper bound is **$-223374523307/25000000000000$**, below $-0.0089$. The certificate is independent of the original mesh and interval class.

In the tail $z\ge4.94$, the two variance weights give $W\le4$ and $G\le7z^2$. Substitution bounds the half-tail by the displayed integrable exponential, decreasing at a logarithmic rate greater than eight. The two binary endpoints together cost under $10^{-6}$. For $t\le k$ the correction satisfies $B_t^*/2\le C_t\le B_t^*$ and $B_{t-1}^*/(\rho B_t^*)>1$. Discarding $-\rho C_{t+1}$ therefore costs at most $1.5B_t^*$. The scaled bound $0.012$ is less than the double-grid saving even after adding both half-tails and endpoints. For $t>k$ the correction cannot cost a positive amount.

## Finite rows and both infinite edges

The last-letter recurrence agrees with direct word generation. Descents are disjoint under $321$ avoidance. Their types occur in the order $21,31,32$, so paired letter totals determine all three multiplicities. The unpaired indices and cut reconstruct the descending pairs and the sorted intervening blocks even for unequal counts. I checked 67,476 distinct encodings of all legal prefixes with at most six ones. Since block shifts are nonnegative, reducing the packed integer modulo the retained block power respects the recurrence, including temporary subtraction. The last block may retain $R+1$ unpaired positions. The two bounds require at most 858 and 918 bits, safely below 896 and 960.

Both runs were rebuilt from source and run to exactly the required sizes, 285 full rows and 586 upper rows. Both hashes match. I checked all 60,492 ordinary interior comparisons in the complete rows. For fixed $j$ the enlarged ballot products have degree at most $2j$ in $k,x$ before summing over $x$. The correction has degree at most $2j+1$. For fixed $r$ the vacancies sum to $r+2$ and determine $x-y$ with the required parity. At $k\ge r+4$ the two cut sizes are positive, $j>k$ kills the endpoints and correction, and the two cancellations with $xy$ reduce degree to $r$.

I independently interpolated from the last available degree-plus-one values in each column and evaluated directly in the binomial basis. Offset $194$ needs exactly 195 values at $198,200,\ldots,586$. Offsets $r\pm2$ have the same parity and line up at the same $k$. The first upper test row is 286 for even $r$ and 287 for odd $r$. The 20,500 lower and 37,245 upper Newton coefficients are all positive. The upper interior offsets start at 2 for even $k$ and 3 for odd $k$. For $k\ge286$ every index outside the two checked bands satisfies the corrected margin in item 1. Together with the vacuous small supports this covers the entire stated conjecture.

## Reproduction

The supplied grid, finite and small-model transcripts all reproduced. The rebuilt fourteen-page PDF has identical extracted layout. The reviewed package hashes are in **inputs.sha256**. With the regenerated **full.txt** and **top.txt** in the working directory run the following additional checks, keeping assertions enabled.

~~~sh
g++ -O3 -std=c++17 -fsanitize=undefined -fno-sanitize-recover=all grid_audit.cpp -o /tmp/shankar-independent-grid
/tmp/shankar-independent-grid | diff -u grid_audit.txt -
python3 -B finite_audit.py | diff -u finite_audit.txt -
~~~
