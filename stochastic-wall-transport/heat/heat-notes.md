# Finite-mode transport checks

Run the following in this directory with Python, NumPy, SciPy and mpmath. Tested with Python 3.12.16, NumPy 2.3.5, SciPy 1.17.0 and mpmath 1.3.0.

```sh
python heat.py
python crosscheck.py
python cutoff.py
```

The saved console output is in heat-results.txt, crosscheck-results.txt and cutoff-results.txt. All logs are natural. Each mode has bottom profile $f_k=kz^2(1-z)^2e^{-kz}$ and a separately driven reflection at the top. Energy $E$ sums both walls' integrals of $k^2f_k^2+2(f'_k)^2+(f''_k)^2/k^2$. Each profile is multiplied by $A=B/\sqrt E$. The code evaluates the reduced resistance formula $1/Nu=\int_0^1 [1+(A^2/2)\sum f_k^2]^{-1}dz$ with both walls included. It does not simulate stochastic trajectories.

## Finite sums and integration

The energy integral on one wall is

$$
2/k-12/k^2+48/k^3-108/k^4+108/k^5
-e^{-2k}(2/k+12/k^2+48/k^3+108/k^4+108/k^5).
$$

This follows by extending the polynomial times exponential to infinity and subtracting the shifted tail. The program integrates directly below k=16 to avoid cancellation, sums inverse powers by digamma and Hurwitz zeta differences above that threshold, and omits exponentially small corrections for k>40 (less than $4\times10^{-36}$ for both walls).

For $r=e^{-2z}$ and $h=1-r$, the finite series is

$$
\sum_{k=1}^K k^2r^k =
\frac{r(1+r)-r^{K+1}[(Kh)^2+2Kh+1+r]}{h^3}.
$$

For $2Kz<1$, the program uses the degree-18 Taylor expansion of $e^{-2kz}$, with normalized power sums computed by telescoping. The exponential has absolute truncation error at most $1/19!$ on this range. For $2Kz\ge60$, the omitted geometric tail relative to the infinite sum is at most $(60^2+120+2)e^{-60}$. For K≤32 the sum is evaluated directly. Changing variables to $u=-\log(2z)$ on the lower half and using symmetry gives an integral for $A^2/Nu$. The omitted tail beyond $u=\max(0,\log A^2)+45$ is at most $e^{-45}$. Reported quadrature errors are estimates from adaptive integration with this tail added. They are not certified total error bounds.

## Independent checks

At four small K, including B=10000 and K=128, direct summation and direct quadrature in z agree with the transformed results to within $10^{-10}$ relative error. The separate crosscheck.py uses 55 decimal digits, original energy integrals through k=40, an algebraically different series expression, and fixed 40-point Gauss–Legendre quadrature on intervals of width 4 in u. It checks B equal to $10^6,10^{40},10^{150}$ at both cutoffs. The observed maximum relative difference is below $8\times10^{-16}$. The two implementations share the reduced formula, the large-k energy moments, and the logarithmic substitution. Neither uses the predicted leading constant to compute Nu.

Both $K=B^2$ and $K=\lfloor B^2/\log B\rfloor$ show slow convergence of $256(\log B)^2 Nu/B^2$ toward one. At B=100, a single mirrored frequency at k=6 achieves 7.52, higher than either cutoff's 3.57 or 4.20. At B=1000, the two cutoff values rise to 114.33 and 134.30, while the best mirrored single-frequency result over k=1 through 128 is 44.74 at k=10. The benchmark uses equal energy and the same wall envelope. It does not optimize over other shapes or all integer frequencies.

## Exploratory cutoff search

For $K=\lfloor cB^2/\log B\rfloor$, the rescaled wall coordinate $t=A^2z/8$ gives $2Kz=\alpha t$ where $\alpha=16K/A^2\to128c$. The finite-sum correction near the wall involves $P(y)=1-e^{-y}(1+y+y^2/2)$. Relative to the infinite series, the formal change in the scaled resistance $A^2/(16Nu)$ is

$$H(\alpha)=\int_0^\infty\left(\frac1{1+tP(\alpha t)}-\frac1{1+t}\right)dt.$$

Accounting for the $4\log K$ energy cost suggests minimizing $\log\alpha+H(\alpha)$ at the next order. Differentiating with respect to $\log\alpha$ gives

$$1-\int_0^\infty\frac{y^4 e^{-y}}{2(\alpha+yP(y))^2}dy.$$

This expression is strictly increasing and vanishes numerically at $\alpha\approx1.11446098$, or $c\approx0.00870673$. The code truncates that integral at 100 and searches separately for a finite-budget optimum in $-10\le\log c\le1$. The returned c decreases from 0.01029 at B=$10^3$ to 0.008802 at B=$10^{150}$. The search uses floating-point K before rounding down and bounded scalar optimization. These values are exploratory. They certify neither a global optimum nor the validity of a uniform next-order expansion.

## Sparse grid

Run `python sparse.py` and `python sparse_check.py` in this directory. Their saved outputs are sparse-results.txt and sparse-check-results.txt. Put $b=B^2/2$, $L=\log b$, $D=L-\log L$ and $a=2\pi^2/(\log L+5\log\log L)$. Choose radii by rounding $e^{na}$ to the nearest integer for $n=0,\ldots,\lfloor D/a\rfloor$, retaining multiplicity in the sums. The code generates the integer grid at elevated precision. Each wall profile is $w_k=\chi(z)(kz)^2 e^{-kz}/\sqrt{2k}$ in its own wall coordinate. Set $S=2\sum E_k(w_k)$ for one copy of the grid and use $q=\sum w_k^2/S$ summed over both copies. Thus $Nu^{-1}=\int_0^1(1+bq)^{-1}dz$.

The smooth plateau cutoff equals one below $z=1/2$ and zero above $z=3/4$. On the transition interval use $s=4z-2$ and $\chi=[1+\exp(1/(1-s)-1/s)]^{-1}$. The polynomial variant uses $\chi=(1-z)^2$ throughout. The plateau incurs substantial derivative energy at small k. Its finite-budget performance is sensitive to including a repeated low radius. The polynomial variant keeps the same frequency grid and changes both the wall profile and the resulting normalization. For this variant the one-wall energy equals $k/2$ times the single-wall energy used in heat.py.

The first computation uses adaptive integration in log-distance, cross-checked with fixed quadrature at the endpoints of the budget sweep. It drops terms with $kz\ge60$, uses the half-line plateau energy above k=99, and neglects the reflected polynomial contribution at $z\le10^{-10}$ on the lower half. The check script shares the integer grid and recomputes each profile's energy by integrating $(w''/k-kw)^2$, an identity obtained by integration by parts. It evaluates the resistance directly in z on dyadic panels using 48-point Gauss–Legendre rules, including both walls throughout. Across the two profiles and B equal to $10^3$ and $10^{150}$, the results agree within $5\times10^{-14}$ relative error. These are numerical checks, with no interval certification.

In sparse-results.txt, p is the base-ten exponent of B, radii counts distinct integers, and leading_count is $L\log L/(2\pi^2)$, which ignores the substantial $5\log\log L$ correction. The all-mode comparator uses the polynomial profile of heat.py with $K=\lfloor B^2/\log B\rfloor$. The columns ending in scaledR give $b/(32D^2 Nu)$ and those ending in remainder give $(b/Nu-32D^2)/L$. At $B=10^6$ the 12-radius polynomial grid achieves about 0.894 times the comparator. The 552-radius grid at $10^{150}$ achieves about 0.99998 times that comparator. Both ratios refer only to this particular dense cutoff choice.

## Finite budgets and comparisons

Run comparison.py, weighted.py and check_finite.py from this directory. The first compares the five-log-log grid with a smooth cutoff, a polynomial envelope, the dense family at two cutoffs and the best single member over k=1 through 128 when p≤20. The fixed smaller dense cutoff is 8707/1000000 times the integer cutoff in heat.py, rounded down with a minimum of 1. It was chosen using a cutoff study on the same family and gives a substantially better benchmark for moderate budgets.

The second script keeps the sparse node count from the five-log-log formula but spaces nodes from 5 to max(6, floor(B²/(100 log B))). It refits the energy shares by constrained minimization on a fixed set of quadrature points. Each column in the normalized variance is the two reflected squares divided by their total cost. The convex linearization gap is the inner product of the shares with the gradient minus its minimum entry, divided by the objective. It measures approximate optimality on those quadrature points and those columns only. It excludes numerical uncertainty and interpolation error. The separate comparison integral uses adaptive integration in z, re-evaluating the costs with a different integrand. The actual near-minimizers, energy shares and residuals are in weighted-designs.json. To redraw the figure after weighted.py, run figure.py with matplotlib.

The additional budgets in check_finite.py were evaluated after the rule was fixed. The rule still solves for weights separately at each budget. They are further numerical examples of a deterministic formula, with no statistical generalization claim. The bounded scalar search on dense cutoffs is local and does not prove global optimality. The single-radius benchmark covers only the listed profiles and radii. Shape and weight tuning can change the comparison. The unrestricted optimum remains bounded by analysis rather than computed exactly.
