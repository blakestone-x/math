# Exact leading constant in the A200029 asymptotic

For [OEIS A200029](https://oeis.org/A200029), Paul D. Hanna's generating function satisfies
$$A(x)=1+xA(x)^3+x^2A(x)^2+x^3A(x).$$
Vaclav Kotesovec gave the asymptotic form and numerical growth rate and leading constant in 2013. Le Duy Phuc conjectured the exact radical expression for the leading constant on November 27, 2026.

**Theorem.** Let $d$ be the root in $(7.4064363169229,7.4064363169231)$ of
$$P(d)=4d^9-27d^8-18d^7-11d^6+14d^4+10d^3-3.$$
Then
$$[x^n]A(x)=\sqrt{\frac{Q(d)}{120870152\,\pi}}\,
             d^n n^{-3/2}(1+O(n^{-1})),$$
where
$$Q(d)=15821028d^8-44879319d^7-447020667d^6-596661405d^5
       -422978325d^4-93725181d^3+125291698d^2+194395245d+68124564.$$
This is the conjectured expression with the positive square root.

## The dominant characteristic point

Put $F(x,y)=1+xy^3+x^2y^2+x^3y-y$. For $x>0$, $F$ is strictly convex in $y\ge1$ and grows to infinity. Its minimum on that half-line is continuous in $x>0$ by local uniform coercivity, and strictly increasing because $F_x\ge1$ there. It is negative for small positive $x$ (test $y=2$) and positive at $x=1$. Thus at a unique $\rho\in(0,1)$ this minimum is zero, at an interior point $\tau>1$ since $F(x,1)>0$. Therefore $F(\rho,\tau)=F_y(\rho,\tau)=0$.

Apply [Flajolet and Sedgewick, Theorem VII.3](https://algo.inria.fr/flajolet/Publications/book.pdf#page=484) to $Y=A-1$ and $G(x,Y)=x(1+Y)^3+x^2(1+Y)^2+x^3(1+Y)$. This is a nonnegative polynomial, nonlinear in $Y$, with $G(0,0)=G_Y(0,0)=0$ and a positive characteristic point $(\rho,\tau-1)$. The formal solution is analytic near zero by the implicit-function theorem and has nonnegative coefficients; the consecutive positive coefficients of $x$ and $x^2$ give aperiodicity. The theorem gives a unique dominant singularity and a square-root expansion with coefficient $\gamma=\sqrt{2\rho F_x(\rho,\tau)/F_{yy}(\rho,\tau)}$. The transfer constant is $c=\gamma/(2\sqrt\pi)$ with relative error $O(1/n)$.

## Exact elimination, not a numerical match

Let $d=1/\rho$. Multiplying $F(1/d,y)$ by $d^3$ gives
$$H(d,y)=d^3+d^2y^3+dy^2+y-d^3y.$$
The resultant in $y$ of $H,H_y$ is $-d^4 P(d)$. Define
$$J(d)=\big(7828d^8-41175d^7-113310d^6-78353d^5-27459d^4
       -26602d^3+22411d^2+13122d+729\big)/23322.$$
The exact remainders of $H(d,J(d))$ and $H_y(d,J(d))$ modulo $P(d)$ vanish. The supplied rational isolating interval contains one root; Horner interval arithmetic gives $1<J(d)<2$. Thus this root and $J(d)$ give the unique positive characteristic point just established, so $J(d)=\tau$. In particular $d$ is the growth rate already recorded in A200029.

By evaluating the derivatives,
$$c^2\pi=\frac{\rho F_x}{2F_{yy}}
        =\frac{d^2\tau^3+2d\tau^2+3\tau}{12d^2\tau+4d}.$$
The numerator of the difference after cross-multiplying against $Q(d)/120870152$ and substituting $\tau=J(d)$ has exactly zero remainder modulo $P(d)$. Positivity of $Q$ on the isolating interval is checked over the rationals. This proves the claimed constant exactly.

Run `python3 verify.py` (requires SymPy). It independently uses a resultant, polynomial remainder and rational interval arithmetic, and matches every published term through $n=23$ by direct coefficient convolution. No numerical tolerance is used. The asymptotic form and approximate constants are credited above; the result proved here is Phuc's exact leading-constant conjecture. Targeted searches found no earlier proof of the exact expression, not a priority claim.
