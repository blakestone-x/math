# The exact sublinear-dimension threshold for finite Euclidean sets in ℓ∞

[Read the paper (PDF)](manuscript.pdf) · [TeX source](manuscript.tex)

Let $N_D(k)$ be the worst-case target dimension for embedding $k$ Euclidean points into $\ell_\infty$ at distortion at most $D$. Then:

- If $1\le D\le\sqrt2$, the dimension is $\Theta(k)$, including the critical value.
- If $D>\sqrt2$ is fixed, $N_D(k)=O_D(k^{1/(D^2-1)}(\log(2k))^{3/2})=o(k)$.
- At every fixed distortion, worst-case dimension is at least polynomial in $k$; the sharp exponent above the threshold is unresolved.

The critical lower bound uses antipodal vectors with strictly negative mutual inner products. The upper bound uses a Gaussian Lipschitz infimum envelope, exact at one endpoint with controlled probability. It answers the qualitative sublinear phase in MO489709, beyond the prior Fréchet bound formalized by faddat in LeftToSolve PR205800.
