# Sharp coefficient asymptotics for exponential-polynomial superposition

**Status:** two independent internal analytic audits passed; external review and priority remain provisional.

For the Hilbert space with reproducing kernel $(1-z\bar w)^{-\beta}$, $\beta>0$, and any fixed nonconstant polynomial $P$ with nonnegative real coefficients, the largest $n$th coefficient of $\exp(P(f))$ over the ball of radius $R$ satisfies

$$\sup_{\|f\|\le R}|[z^n]e^{P(f(z))}|\sim\frac{e^{P(\lambda)-n\log r}}{\sqrt{2\pi}\sigma}.$$

Here $t=(1-r^2)^{-1}$, $\lambda=Rt^{\beta/2}$, $\mu=\beta(t-1)$, the unique saddle solves $n=\mu\lambda P'(\lambda)$, and $\sigma^2=\sum_j a_j\lambda^j(j\beta(t^2-t)+j^2\mu^2)$.

For nonnegative-coefficient sequences, asymptotic equality holds exactly when $P(\lambda)-P(f(r))\to0$. Normalized reproducing kernels attain the leading asymptotic. The proof uses a compound Poisson representation and a uniform Fourier local limit theorem for the near-optimal region. An explicit complex phase example illustrates why the positive-coefficient stability criterion does not extend by absolute values alone.

**Attribution:** [Jihua Sun, arXiv:2612.46316v1](https://arxiv.org/abs/2612.46316), Proposition 6.10, already gives the affine case on Hardy/Bergman spaces with stronger error and complex-phase statements. The polynomial degree at least two is the new scope. No arbitrary entire exponent, output-window theorem, or arbitrary complex phase characterization claimed.

See `manuscript.tex` and `VERIFICATION.md`.

[Compiled manuscript](manuscript.pdf).
