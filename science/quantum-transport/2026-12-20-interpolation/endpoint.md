# Exact exponent range through one

Consider the [power companions](power.md) for $\alpha>0$ and $0<|\beta|\le 1$. The **universal** extended Chebyshev property, for every choice of positive shifts and multiplicities, holds exactly when
$$
                    |\beta|<1,\qquad |\beta|\le\alpha .
$$
Negative exponents follow by a common positive multiplier. Only the endpoint and necessity need proof.

## 1. The boundary term for $\beta=\alpha<1$

Keep $\alpha$ fixed and increase $\beta$ to $\alpha$ in (1) of the power proof. The identity persists. Indeed, in the two series the coefficients are continuous and $O((1+k)^{-1})$ uniformly near the limit by the uniform gamma ratio estimate. The kernel is bounded by a constant times $1+|\log|1-t||$ on $(0,2)$ and bounded on $(2,\infty)$. The differentiated factor is $O(t^{\alpha-1})$ at zero and $O(t^{-2})$ at infinity, also after taking any finite number of $r$ derivatives on compact positive ranges. Thus (2) there holds by domination.

The change is that $H(t)\to B_0>0$ at infinity. Integration by parts at a common zero now gives
$$
 \int_0^\infty R(x)\partial_z^l K(x,p)\,dx
            + R_\infty B_0\partial_p^l p^{-\alpha}=0,\qquad
 R_\infty=\lim_{x\to\infty} x^\alpha R(x).
$$
Here the differentiated scalar $z^{-\alpha}$ in (2) is included in the integration by parts, and all local truncation estimates are as before. The limit exists by the formula for $R$. Equivalently integrate the two determinant families over the half-line with one extra unit atom at its right end. Use $R_\infty$ for the first family there and $B_0 z^{-\alpha}$ for the kernel in the second.

On finite arguments the large-ratio series for $K$ now starts at $k=1$ since the constant term differentiated away. Its coefficients are positive for every $k\ge1$. All minor signs therefore persist, including strictness on the open region of large finite arguments. A determinant using the new last evaluation in the first family has the same weak sign by a positive rescaled limit from finite arguments. For the second family take the positive rescaled limit of its last row **before** passing to $\beta=\alpha$. Indeed for $\beta<\alpha$ and $x\to\infty$,
$$
       \frac{x^{1-\beta} K(x,z)}{\alpha-\beta}
                      \longrightarrow B_0(\beta) z^{-\beta}
$$
with all required $z$ derivatives by the series. Now let $\beta$ rise to $\alpha$. Thus the new atom cannot cause cancellation in the determinant integral, and the finite part is strictly nonzero. The same proof gives the zero bound and quadrature.

## 2. Necessity from four functions

If $\beta=1$, a single shift of multiplicity two gives linear dependence, since $r=(r+p)-p$. Now take $0<\alpha<\beta<1$. Use two simple shifts $0<p<q$, and divide out the first unpaired function. Up to order the four functions are
$$
       1,\quad u=r^\beta,\quad
       v=\left(\frac{r+p}{r+q}\right)^\alpha,\quad uv .
$$
For a smooth function $f$ with nonzero derivative write $S f=f'''/f'-(3/2)(f''/f')^2$ for its Schwarzian derivative. In the coordinate $u$, the Wronskian of these four columns is $3v_{uu}^2-2v_u v_{uuu}=-2v_u^2 S_u v$. By the chain rule its vanishing is equivalent to $S_r v=S_r u$, or
$$
            (1-\alpha^2)\left(\frac{r(q-p)}{(r+p)(r+q)}\right)^2
                            =1-\beta^2 .
$$
The left side tends to zero at $r=0$ but at $r=\sqrt{pq}$ tends to $1-\alpha^2$ as $q/p$ tends to infinity. Choose a finite large ratio and apply continuity. A vanishing Wronskian supplies a nontrivial combination vanishing through its third derivative, violating the desired bound.

This classifies the property in the stated exponent range. No assertion about noninteger exponents larger than one is needed.
