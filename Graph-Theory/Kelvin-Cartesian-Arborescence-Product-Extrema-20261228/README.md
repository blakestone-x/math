# Uniform sharp logarithmic extrema for Cartesian regular-tournament orientations

For odd $n,m\ge3$, put $s=n+m$ and
$A=n^{n-2}m^{m-2}s^{(n-1)(m-1)}2^{1-nm}$.
Let $F=\log(\operatorname{arb}/A)$ for genuine Cartesian products of two regular tournaments on $K_n$ and $K_m$. We prove the following **uniform absolute-error** bounds, valid for all odd sizes:

$$
\left|\min_{\mathrm{product}}F-
[m\log\cosh(n/s)+n\log\cosh(m/s)]\right|<1,
$$

$$
\frac{nm}{2s}-\frac{11}{16}+\frac1{2s}
\le \max_{\mathrm{product}}F \le
\frac{nm}{2s}+\frac12.
$$

In the balanced case $n=m$, this gives product-class log range $(1/4-2\log\cosh(1/2))n+O(1)$. It supplies a lower bound for the full Eulerian log range but **not** matching global asymptotics. An exhaustive exact $K_3\square K_3$ enumeration shows that both global finite extrema lie outside the product class: 96 and 144 versus 108 for every product orientation.

[Proof](proof.md) · [Independent audit and exact evidence](audit.md) · [Reproducible Python check](check.py)

Two independent cold reconstructions passed, including the strengthened uniform maximum via quartic Rademacher moment. Prior one-factor Pfaffian minima and individual matrix-tree ingredients are credited. This is a product-class extension, not a complete solution to [Gilman's unrestricted question](https://arxiv.org/abs/2612.00800), not formally verified, and not externally peer reviewed. Priority remains provisional.
