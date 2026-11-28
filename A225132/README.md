# The ratio limit of Kimberling's inverse Thue–Morse sequence

Clark Kimberling asked in 2013 whether the ratio of successive inverse coefficients tends to $-1.405177106052\ldots$. The sequence alternates strictly in sign, the ratio converges exponentially, and the limit is transcendental. [Kimberling's sequence and original convolution](https://oeis.org/A225132) · [Manuscript](ratio.pdf) · [Editable LaTeX](ratio.tex)

Its limit is $-1/\rho$, where $\rho$ is the unique solution in $(0,1)$ of
$$
\prod_{j\ge1}(1-\rho^{2^j})=(1+\rho)^{-2}.
$$
The shifted Thue–Morse series is the one in Kimberling's worked example. After changing the sign of the variable, its reciprocal has a nonnegative numerator and a denominator $1-H(x)$. The coefficients of $x^3$ and $x^5$ in $H$ make the positive simple pole the only one on the convergence circle. Transcendence follows by applying Mahler's theorem at $\rho^2$.

The magnitude lies strictly between `1.405177106052044382954383665084982310` and `1.405177106052044382954383665084982311`. Lean checks the two endpoint comparisons as exact integer inequalities and proves the ratio-limit implication from the coefficient asymptotic. The analytic proof of the pole and the application of Mahler's theorem are in the paper. [Lean certificates](RatioCertificate.lean)

Two independent coefficient formulas reproduce all 1,000 values in Kimberling's table. Run `python3 -B verify.py` or give the downloaded b-file as its argument. [Verifier](verify.py) · [Output](verification.txt) · [Original table](https://oeis.org/A225132/b225132.txt)
