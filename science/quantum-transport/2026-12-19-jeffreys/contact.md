# Exact entropy cost of a one-mode Fermi contact

Let $F(x)=1/(1+e^x)$, $w(x)=F(x)(1-F(x))$ and $M=\int x^2w(x)\,dx=\pi^2/3$. All integrals are over the real line. For real measurable $z$ write
$$
 u=\int x[F(x)-F(z(x))]\,dx,\qquad
 J(u)=\inf_z\int (z(x)-x)[F(x)-F(z(x))]\,dx
$$
at fixed finite $u$. The upper endpoint of finite heat is $M/2$, since the greatest possible positive integrand uses the zero-temperature step. The exact contact calculation applies to either sign of heat.

## 1. The optimizer for every $u<M/2$

For $-1<\lambda<\infty$, put $h=\tanh(x/2)$ and choose $d=d_\lambda(x)$ by
$$
 d+\sinh d+h(\cosh d-1)=\lambda x. \tag{1}
$$
The left derivative with respect to $d$ is $1+\cosh d+h\sinh d>1$. Set $z=x+d$. Then $u=u(\lambda)$ is a strictly increasing smooth bijection onto $(-\infty,M/2)$ and
$$
 J(u(\lambda))=\int d[F(x)-F(x+d)]\,dx,\qquad J'(u(\lambda))=\lambda .
$$
The optimizer is unique almost everywhere and odd in $x$. In particular its particle current vanishes exactly.

Indeed for $p=F(z)$, $a=F(x)$, the cost density $g_x(p)=(z-x)(a-p)$ has
$$
 g_x''(p)=\frac{p+a-2pa}{p^2(1-p)^2}>0.
$$
The minimizer of $g_x(p)-\lambda x(a-p)$ solves $d+(a-p)/w(z)=\lambda x$. The identity
$$
 \frac{F(x)-F(x+d)}{w(x+d)}=
 (1-F(x))(e^d-1)+F(x)(1-e^{-d})
$$
gives (1). Pointwise comparison proves optimality and uniqueness. The same comparison or differentiation gives the derivative formula.

For $x>0$ the sign of $d$ is the sign of $\lambda$, and $|d|\le|\lambda|x$. In particular $z\ge\min(1,1+\lambda)x$. For $-1<\lambda<0$, also $z\le(1+\lambda)x+2$ because $(F(z)-F(x))/w(z)\le1/(1-F(z))\le2$. These bounds give $u\to-\infty$ as $\lambda\downarrow-1$. As $\lambda\to\infty$ the step limit gives $u\to M/2$. Strict monotonicity follows by differentiating (1). For smoothness, every derivative of order at least two of the left side of (1) with respect to $d$ has magnitude at most its first derivative. Thus the inverse derivatives of every fixed order are uniformly bounded by implicit differentiation. On each compact subinterval of $(-1,\infty)$, derivatives of the thermal integrands are dominated by a polynomial times an exponentially decreasing function of $|x|$. This justifies Taylor expansions to arbitrary finite order.

## 2. Best affine Fermi profile

Even allowing both bias and temperature, a single Fermi profile $z=Ax+B$ with $A>0$ costs at least
$$
 J_{\rm F}(u)=u\left((1-2u/M)^{-1/2}-1\right).
$$
Indeed direct integration gives particle flow $B/A$ and
$$
 u=\frac{M}{2}(1-A^{-2})-\frac{B^2}{2A^2},\qquad
 \int g_x(F(Ax+B))\,dx=(A-1)u+B^2/A .
$$
These identities also follow by differentiating in $B$ and using symmetry at $B=0$. At fixed $u$ the cost is $(M-u)A-u-M/A$, strictly increasing in $A$. Its minimum occurs at $B=0$, $A=(1-2u/M)^{-1/2}$. The inequality $J_{\rm F}(u)>J(u)$ is strict for every nonzero $u$. In fact, if $d=cx$ in (1), comparison at zero gives $\lambda=2c$. For $c>0$ the exponential growth at infinity contradicts (1). For $-1<c<0$ the second term $(F(x)-F(x+d))/w(x+d)$ remains bounded as $x\to\infty$, forcing $\lambda=c$.

## 3. First nonzero gain

Normalize $y=u/M$, $j(y)=J(My)/M$ and $j_{\rm F}(y)=J_{\rm F}(My)/M$. Then
$$
 \begin{aligned}
 j(y)&= y^2+\tfrac32 y^3+
 \frac{615-7\pi^2}{240}y^4+
 \frac{2235-56\pi^2}{480}y^5+O(y^6),\\
 j_{\rm F}(y)-j(y)&=
 \frac{7\pi^2-15}{240}y^4+
 \frac{56\pi^2-135}{480}y^5+O(y^6).
 \end{aligned}
$$
The normalized quartic coefficient is $0.22536346170\ldots$. The expansion holds on both sides of zero.

There is a short derivation of the quartic gap. Write $t=\lambda/2$. From (1),
$$
 d=t x-\tfrac14 t^2 h x^2+O(t^3|x|^3),\qquad
 y=t-\tfrac94 t^2+O(t^3).
$$
For the latter identity use $(F(x)-F(x+d))/w(x)=d-hd^2/2+O_x(d^3)$ and $\int w h x^3=3M$. The best affine displacement at this heat is $d_{\rm F}=x(t-3t^2/4)+O(t^3|x|)$. The two heats coincide, so subtract the pointwise minima after including the Lagrange term. In the displacement coordinate the second derivative of $(d-\lambda x)(F(x)-F(x+d))$ at $d=\lambda=0$ equals $2w(x)$. Therefore
$$
 J_{\rm F}-J=\frac{t^4}{16}\int w(x)(h x^2-3x)^2\,dx+O(t^5).
$$
The Taylor remainder is integrable by the estimates following (1), also along the segment between the displacements. Now $w''=w-6w^2$, $h^2=1-4w$ and $\int x^4w=7\pi^4/15$. Integration by parts gives the squared integral $7\pi^4/45-M$, as claimed.

### Coefficients to all finite orders

Use $G(d)=(d+\sinh d+h(\cosh d-1))/2$ and $R(d)=(F(x)-F(x+d))/w(x)$. Since $G(d)=tx$, ordinary series reversion gives
$$
 [t^k]y=\frac{1}{kM}\int x^{k+1} w(x)
 [d^{k-1}]\frac{(d/G(d))^k}{(\cosh(d/2)+h\sinh(d/2))^2}\,dx .
$$
The denominator accounts for $R'(d)$. The coefficients inside the integral are polynomials in $h$. Put $W_{k,j}=\int x^kwh^j/M$. Then integration by parts gives
$$
 W_{k,j+1}=\frac{2k W_{k-1,j}+jW_{k,j-1}}{j+2}.
$$
At $j=0$ the last term is absent. For positive even $k$, $W_{k,0}=2(1-2^{1-k})k!\zeta(k)/M$ by the alternating exponential series, and odd moments vanish. A second series reversion followed by $j'(y)=2t$ gives the costs. This provides finite Taylor expansions without a convergence assumption.

Run **python3 -B series.py** with SymPy for ten exact orders, and **python3 -B check.py** with mpmath for independent quadrature on both signs.

## 4. Consequence for a two-contact entropy equation

This paragraph is algebraic and conditional on additive contact costs. Assume the engine is governed by
$$
 \frac{w_C}{T_C}-\frac{q}{T_H}
 =T_H J(q/T_H^2)+T_C J(-w_C/T_C^2),
$$
where $w_C>0$ is heat rejected and $q>0$ is heat drawn. Put $r=T_C/T_H$, $Y=q/(M T_H^2)$, $Z=w_C/(M T_H T_C)$. The equation is $Z-Y=j(Y)+rj(-Z/r)$. Its left side after moving $rj(-Z/r)$ is strictly increasing in $Z$ because $j'>-1$. In particular there is a unique small solution. For fixed $r$ and $K=(7\pi^2-15)/240$,
$$
 \begin{aligned}
 Z={}&Y+(1+1/r)Y^2+
 (3/2+2/r+1/(2r^2))Y^3\\
 &+\big[5/2+4/r+3/(2r^2)-K(1+r^{-3})\big]Y^4+O_r(Y^5).
 \end{aligned}
$$
The affine-only equation has the exact solution
$$
 Z_{\rm F}=\frac{Y^2/r+Y\sqrt{1-2Y+Y^2/r^2}}{1-2Y}.
$$
Thus the additional power divided by $M T_H^2$ is
$$
 r(Z_{\rm F}-Z)=K(r+r^{-2}) Y^4+O_r(Y^5).
$$
This comparison concerns the scalar contact equations. An engine realization and an argument excluding double counting on a direct contact are separate requirements.
