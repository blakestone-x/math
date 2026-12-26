# Variance enclosures for the random tree, 26 December 2026

Run `python3 check-fluctuations.py | diff -u fluctuation-checks.txt -` with Python 3.10 or later, without disabling assertions. [Output](fluctuation-checks.txt) uses inclusive bounds in billionths. Weights are listed starting at zero offspring, then divided by their sum. All examples have mean two. The active value is expressed in original units.

For every integer $k$ we track a triple with common denominator representing

$$E[(1,Z_n,Z_n^2)\mathbf1_{\{2X_n=k\}}].$$

The marked population starts at one. Under independent addition of the two pairs the product of triples is

$$(a,b,c)(d,e,f)=(ad,bd+ae,cd+2be+af).$$

The convolution adds the resource indices before the toll maps their sum $s$ to $\max(0,s-2)$. Mixing by offspring law finishes the recursion. The three total numerators are checked at each stage against the mass one, mean population $2^n$ and second moment $4^n+\operatorname{Var}(D)2^n(2^n-1)/2$, all multiplied by the denominator. This last identity follows by conditioning on the previous population.

Set $F_n=2^{-n}E X_n$. The toll is in $[0,1]$, so $0\le F_n-F\le 2^{-n}$. Write $\sigma_n=2^{-n/2}\operatorname{sd}(X_n-F Z_n)$. For the centered normalized residual at step $j$, the error relative to the centered sum over the independent subtrees is

$$2^{-j/2}\left((E X_{j-1}-2^{j-1}F)(D-2)-L_j+E L_j\right),$$

where $0\le L_j\le1$ is the actual deduction. The normalized subtree sum has standard deviation $\sigma_{j-1}$. The reverse triangle inequality and $\operatorname{sd}(L_j)\le1/2$ give, after summing over $j>n$,

$$|\sqrt v-\sigma_n|\le (\sqrt{\operatorname{Var}(D)}+1/2)(\sqrt2+1)2^{-n/2}.$$

Changing $F$ to $F_n$ in $\sigma_n$ costs at most $2^{-n/2}\sqrt{\operatorname{Var}(D)/2}$ by the population variance. The new residual has zero mean. Its squared norm is computed using the three marked sums. Integer square root after scaling by $10^{28}$ and rounding down, then adding one before dividing by $10^{14}$, bounds each square root from above with error at most $10^{-14}$. Both error terms are rounded up. The lower endpoint for $\sqrt v$ also accounts for the excess in the square root of the measured variance. Endpoints are clipped at zero, squared and rounded outwards.

All five intervals certify $v>0$. In the last case the free-energy interval itself includes zero. The bounds test the computation of the limiting variance for these inputs. No finite list of enclosures proves a critical exponent.
