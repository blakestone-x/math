# Sharp Kraft price for Rényi-risk minimum description length

For a countable dominated statistical model, fixed nonnegative Kraft lengths, price $c>0$, and Rényi order $0<\alpha<1$, select a penalized likelihood minimizer of $-\log q(X)+c\ell(Q)$.

For $c>1$, the sharp universal multiplicative coefficient relative to $\inf_Q\{\mathrm{KL}(P\|Q)+c\ell(Q)\}$ is

$$\max\left\{1,\frac{\alpha}{(1-\alpha)(c-1)}\right\}.$$

For $0<c\le1$, there are no finite universal multiplicative and additive coefficients: the risk can diverge while the oracle remains fixed, even in a finite class containing the true law with a unique minimizer at each observation.

The theorem allows an entire trajectory as the observation without assuming independence. It is for deterministic real Kraft lengths and countable dominated models, not data-dependent lengths, continuum-model selection, KL-risk endpoint, or prediction by mixtures.

The strengthened-Kraft unit bound is classical and is credited to Barron–Cover, Kawakita–Takeuchi, and Brinda–Klusowski. [Nembé's recent source, arXiv:2612.45173v1](https://arxiv.org/abs/2612.45173), gives a half-order path-space inequality. The distinct contribution here is the exact universal phase of optimal constants, with strict finite lower examples, not the first unit bound or a new interpolation inequality.

See `manuscript.tex` and `VERIFICATION.md`. The proof and examples are analytic; no computational experiment is needed. Priority is provisional.

[Compiled manuscript](manuscript.pdf).