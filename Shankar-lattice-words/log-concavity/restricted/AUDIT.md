# Audit notes for the restricted descent exponents

13 December 2026 · Author's checks and suggested review

## Comparisons and upper edge

1. The first omission is $r=3$, with $r=3k-2j-2$. It removes only the odd penultimate comparisons. The even penultimate pair $(2,1)$ has $B_1=4$, $R_1=9$. The pair $(4,2)$ has $B_2=2$, $R_2=84^2/(22\cdot96)=147/44$. The [finite checker](finite.py) computes all three binomials for each interior index. The log enclosures use exact rational arithmetic.
2. On $r=5,7,9$ the adjusted target uses the limiting ratio times $((j+1)/j)^{7/4}$. The limiting binomial base is $(r+1)/(r-1)$. At $(3,1)$ the adjusted target fails, yet $R_1=25/4>3^{5/3}$ and the sharp exponent for $r=5$ is below $5/3$. This position is removed with $O_2$ before any higher exponent is asserted. At $(5,2)$ the arithmetic–geometric mean relaxation fails while the fourth-power test passes.
3. In the upper progression $k=r+4+2i$, the left neighbor uses $(r+2,i-1)$ and the right one $(r-2,i+1)$. At each adjusted offset the degree-$2r+2$ term vanishes. Check all $12+16+20=48$ lower coefficients. For fixed lower $j$, the degree of the ordinary difference on each parity is at most $4j+4$. The [previous proof](../complete/proof.pdf) supplies the degree bounds and row algorithm. This run reused the two integer files after checking SHA-256 and their overlap.
4. The [independent vacancy calculation](model.py) uses $(a,b,f),(e,c,g)$ as the two unsampled triples summing to $r+2$. The cut is fixed by $2d=a+b+f-e-c-g$. Each of the six color sizes is $k/2+O_r(1)$. The leading weight is $(c-a)_+(b-e)_+/(2^r a!b!f!e!c!g!)$ after dividing by $xy$. This calculation bypasses interpolation.

## Central estimates

* Pages 10–11 give the new local estimates. Both $u$ and $-v$ are shifted sums of independent Bernoulli variables with nonpositive means. Under the exponential change of measure the variance multiplier of each summand lies between $\exp(-\xi)$ and $\exp(\xi)$. The improved Fourier constant $0.45$ requires tilted variance at least four. The code uses the sufficient test $s(1-\xi)\ge4h^2$. Its subtraction takes positive parts, which cannot activate the test incorrectly for actual $h>0$.
* In summing strictly positive atoms the factor $\exp(\xi/2)$ cancels against the denominator of the geometric series. The atom at zero and the second moment retain the bound $1/(1-\xi/2)$. If the denominator cannot be certified positive, the old bounds remain in force. Positive-tail and second-moment tests require $c>1/2$.
* The conditional variance cap is $\min(t,L)/2$. Given $A,C$, the remaining color counts have at most $2t$ total draws and $2L$ total vacancies. The bound on $V_*$ uses $d/K=qzh\le zh$ in the covariance cost. At $v=0$ the mean of $u$ given $B,E$ is nonpositive. The direct rational checks include 1,012 tilted atoms, 458 strict tails and 21,878 conditional states.
* The central target $\sigma=1-0.89M$ produces costs $1.78$ and $3.80$ on pages 12–14. Since $D-j+1=L-\epsilon$ with $\epsilon=0,1/2$, convexity gives $B_j^{-7/4}\ge1-(7/4)(150/149)M>\sigma^2$. Check the direction after multiplying the two neighbors by reciprocal tilts.
* Of 4,320 rectangles, 125 miss the necessary constraints $qM\le1/102$ or $pM\le2/195$. Of the rest, 3,527 use enlarged integration intervals and 668 sum possible centers by parity. A negative term requires $z\le1$ where the cut exists. Negative sums use the lower spacing endpoint. The [recorded bound](grid.txt) is $-1474256/2500000000$ at strip 29. Suppressing the new moment refinements makes the bound positive in rectangle $(24,47)$.
* The surplus uses $\mu^{3/2}/q^4=t^4/\mu^{5/2}$, $t\ge102$ and $\mu\ge75$. The two tails, both endpoints together and one correction cost at most $3\cdot10^{-6}+0.0002$. Double the signed half-integral before adding them.

These checks support a computer-assisted proof proposal. The all-row conclusion also needs the stated combinatorial and analytic arguments. No formal or external certification is claimed.
