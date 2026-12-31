# Complete arithmetic outer-norm differential criterion in dimension two

Let $g$ be any symmetric gauge on $\mathbb R^2$ and let $N(X)=g(s(X))$. Write $\phi(y)=g(1+y,1-y)$ for $0<y<1$, and at its almost-everywhere second-order expansion points set $\eta=\phi'(y)$, $\zeta=\phi''(y)$ and $\xi=\phi(y)-y\eta$.

Then $X\mapsto N((|X|+|X^*|)/2)$ is a norm on complex $2\times2$ matrices **if and only if** both inequalities hold almost everywhere:

$$\zeta y(y\phi-2\eta)\ge(1-y^2)\eta^2,$$

$$y(\xi^2-\eta^2)\ge3\xi\eta(1-y^2).$$

The result applies to nonsmooth symmetric gauges; no extra condition on a singular part of their second derivative is needed. It is a complete individual-gauge test rather than an explicit one-parameter list. The proof extends the source Hessian calculation to every homogeneous two-variable gauge, removes its auxiliary parameter by exact algebra, and proves global convexity from the almost-everywhere tests using local semiconvexity.

Source: [Bottazzi–Conde arXiv:2612.45539v1](https://arxiv.org/abs/2612.45539), Lemmas 4.5–4.8. The source's quaternion coordinate transformation, Hessian blocks and exact arithmetic Schatten interval $Q_2(1)=[1,4/3]$ are explicitly prior. The contribution is the arbitrary-gauge and nonsmooth necessary-and-sufficient criterion.

[Manuscript (PDF)](manuscript.pdf) · [Verification](VERIFICATION.md)

Two independent nonauthor analytical reviews passed, and all three exact symbolic/rational checkers replayed. No external peer review, machine formalization, intermediate two-dimensional endpoint result, or sharp subadditivity constants are claimed.
