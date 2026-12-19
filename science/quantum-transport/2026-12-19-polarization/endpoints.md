# The two ends of the resonance density curve

## 1. Result and one-dimensional evaluation

Take the coefficient in the [transition theorem](transition.md) with $\lambda>0$,
$$
 C(\lambda)=6\inf_{\int_0^1\rho(t)\,dt=\lambda/6}
                 \int_0^1 t\,G(\rho(t))\,dt ,
 \qquad  G(\rho)=\frac{\rho}{S(1/\rho)},
$$
where $S(h)=\sum_{j\in\mathbb Z}\log\coth(|j+1/2|h/2)$.
Densities are positive almost everywhere. The [lattice inequality](lattice.md), Section 5, gives $G'<0$, $G''>0$. The two ends satisfy
$$
 \boxed{\begin{aligned}
 C(\lambda)&\sim\frac{\lambda}{4e}\exp(3/\lambda)
                                      &&(\lambda\downarrow0),\\
 C(\lambda)&=\frac6{\pi^2}+\frac{64\log2}{\pi^4\lambda}
                  +o(1/\lambda)      &&(\lambda\to\infty).
 \end{aligned}}                                                    \tag{1}
$$
These are asymptotics of the **limiting coefficient**. The approximation of degree by $C(\lambda)L^2$ in the fixed-ratio limit does not by itself give uniform error bounds for a moving $\lambda$.

Write $J(\rho)=-G'(\rho)$, a decreasing bijection onto $(0,\infty)$. Parametrize the optimizer by its density $R$ at $t=1$:
$$
 \rho_R(t)=J^{-1}(J(R)/t),\quad 0<t\le1,\qquad
 A(R)=\int_0^1\frac{J(R)}{J(Rs)}\,ds .
$$
Then
$$
 \begin{aligned}
         \lambda(R)&=6R(1-A(R)),\\
         C(\lambda(R))&=3\big(G(R)+R J(R) A(R)\big),\\
         C'(\lambda(R))&=-J(R).
 \end{aligned}                                                      \tag{2}
$$
In particular $C$ is smooth, strictly decreasing and strictly convex.

Indeed $0<\rho_R\le R$ and its integral increases continuously from zero to infinity by pointwise monotonicity and the behavior on $[1/2,1]$. Its cost is finite because it minimizes $tG(\rho)+J(R)\rho$ pointwise and a fixed positive test density has finite integral. Strict convexity gives uniqueness almost everywhere with its own mean constraint. Integrate the area below the graph of $\rho_R$ by horizontal slices to obtain the first formula in (2). For the second use
$$
 G(\rho_R(t))=G(R)+\int_{\rho_R(t)}^R J(x)\,dx .
$$
After multiplying by $t$ and integrating, a given $x$ contributes over $0<t\le J(R)/J(x)$. This gives the stated result without endpoint boundary terms. Since $R A(R)=J(R)\int_0^R 1/J(x)\,dx$, differentiation now gives
$$
    \lambda'(R)=-6J'(R)\int_0^R\frac{dx}{J(x)}>0
$$
and the last identity in (2).

## 2. Few locations per logarithmic interval

Write $r=\lambda/6$ and $\phi(x)=\log(x/4)+1/(2x)$. As $x\downarrow0$,
$$
               \log G(x)=\phi(x)+o(1)
$$
by the [lattice estimate](lattice.md). For any $\eta>0$ take $0<\delta<1$ so the error is at most $\eta$ for $0<x\le\delta$. Since $\phi''(x)=(1-x)/x^3>0$ there, for small $r$ we have
$$
          \log G(x)\ge\phi(r)+\phi'(r)(x-r)-\eta
                         \qquad(0<x<\infty).
$$
Indeed at $x=\delta$ the right side tends to $-\infty$ as $r\downarrow0$, then decreases for larger $x$, while $G(x)\ge2/\pi^2$. Jensen's inequality for the logarithm, applied to any finite-cost competitor, gives
$$
          \log\int_0^1 tG(\rho(t))\,dt
                \ge\int_0^1\log t\,dt+\phi(r)-\eta
                =-1+\phi(r)-\eta .
$$
The logarithm is integrable by the affine lower estimate and finite cost.

For an upper estimate use
$$
             \rho(t)=\frac{r}{1+2r(-\log t-1+4r)}.
$$
Its integral is at most $r$ for small $r$. To see this put $Y=-\log t-1+4r$, of mean $4r$ and second moment $1+16r^2$ under uniform $t$. Expanding $1/(1+2rY)=1-2rY+4r^2Y^2/(1+2rY)$ gives mean at most $1-8r^2+4r^2(1+16r^2)/(1-2r)\le1$. Any unused budget can be added uniformly, reducing the cost. Since $\sup\rho\to0$ and $t\exp(1/(2\rho(t)))=\exp(1/(2r)-1+4r)$, the trial cost is at most
$$
         (1+o(1))\,\frac{6r}{4}\,\exp(1/(2r)-1+4r).
$$
Together with the lower estimate for arbitrary $\eta$ this proves the first part of (1).

## 3. Many locations per logarithmic interval

Write $g_0=2/\pi^2$, $b=4\log2/\pi^4$. By the same lattice estimate, $x(G(x)-g_0)\to b$ as $x\to\infty$. For any $0<\eta<b$ one can choose $B>0$ with
$$
             G(x)-g_0\ge\frac{b-\eta}{x+B}
                      \qquad(x>0)
$$
by positivity and monotonicity on the remaining bounded range. Cauchy–Schwarz therefore gives
$$
 C(\lambda)-3g_0
        \ge\frac{6(b-\eta)}{r+B}\left(\int_0^1\sqrt t\,dt\right)^2 .
$$
For $r>1$ choose $\rho(t)=\sqrt r+\tfrac32(r-\sqrt r)\sqrt t$, which has mean $r$ and grows uniformly to infinity. Then
$$
 C(\lambda)-3g_0
        \le\frac{6(b+o(1))}{r-\sqrt r}
                 \left(\int_0^1\sqrt t\,dt\right)^2 .
$$
Since $\int_0^1\sqrt t\,dt=2/3$, these bounds give the second part of (1).

## 4. Higher-order terms

The parameterization gives the refinements
$$
 \begin{aligned}
 C(\lambda)
  &=\frac{\lambda e^{3/\lambda}}{4e}
     \left(1+\frac{\lambda}{3}-\frac{2\lambda^2}{9}
                            +O(\lambda^3)\right)
                                  &&(\lambda\downarrow0),\\
 C(\lambda)
  &=\frac6{\pi^2}
     +\frac{64\log2}{\pi^4(\lambda-12\log2/\pi^2)}
     +O(\lambda^{-4})             &&(\lambda\to\infty).
 \end{aligned}                                                       \tag{3}
$$

For the first, put $u=1/(2R)$ and take $u\to\infty$. The series for $S(2u)$ is $4e^{-u}(1+O(e^{-2u}))$ and the derivative in $u$ is $-4e^{-u}(1+O(e^{-2u}))$ by the odd exponential series. Hence
$$
 G(R)=\frac{e^u}{8u}(1+O(e^{-2u})),\qquad
 J(R)=\frac{(u-1)e^u}4(1+O(e^{-2u})).
$$
Changing variables $z=1/(2x)$ and integrating by parts gives
$$
 \begin{aligned}
 I(R):=\int_0^R\frac{dx}{J(x)}
 &=2\int_u^\infty\frac{e^{-z}}{z^2(z-1)}(1+O(e^{-2z}))\,dz\\
 &=\frac{2e^{-u}}{u^3}\left(1-\frac2u+\frac9{u^2}+O(u^{-3})\right).
 \end{aligned}
$$
In detail, expand $1/(z^2(z-1))=z^{-3}+z^{-4}+z^{-5}+O(z^{-6})$ and integrate each term up to order $u^{-5}e^{-u}$. Since $R A(R)=J(R)I(R)$ we find
$$
 A(R)=u^{-1}-3u^{-2}+11u^{-3}+O(u^{-4}),
 \qquad X:=3/\lambda=u+1-2/u+6/u^2+O(u^{-3}).
$$
Thus $u=X-1+2/X-4/X^2+O(X^{-3})$. Substitution into
$C=3e^u(1-2/u+7/u^2+O(u^{-3}))/(4u)$ from (2) gives (3).

For the second put $a=\pi^2/2$, $b=\log2$ and $s=S(1/R)$, where now $R\to\infty$. Then
$$
     s=aR-b+O(e^{-4aR}),\qquad ds/dR=a+O(e^{-4aR}).
$$
Indeed (6)–(7) of the [lattice argument](lattice.md) with $m=1-e^{-4s}$ give $ds/dR=2m\mathcal K(1-m)^2$. As $s=aR-b+o(1)$, the series for $\mathcal K$ at zero gives the derivative estimate, which integrates to the stated remainder. Write $X=aR-b$. We obtain
$$
 G(R)=R/s,\quad J(R)=\frac{R\,ds/dR-s}{s^2}
        =\frac{b}{X^2}\big(1+O(R e^{-4aR})\big),\qquad
 I(R)=\frac{X^3}{3ab}+O(1).
$$
The last remainder follows by integrability of the difference between $1/J$ and its quadratic approximation at infinity. Formula (2) now gives
$$
 \lambda=6b/a+4X/a+O(X^{-2}),\qquad
 C=3/a+4b/(aX)+O(X^{-4}),
$$
which proves the large-$\lambda$ expansion.

## 5. Evaluation and diagnostics

Run [endpoints.py](endpoints.py) with Python 3 and assertions enabled. No extra packages are needed.

~~~sh
python3 endpoints.py
python3 endpoints.py 0.5 1 2 6 30
~~~

The [saved run](endpoints.txt) reports $\rho(1)=R$, $C$, its natural logarithm, the ratio to the small-$\lambda$ equivalent in (1), and the ratio of $C-6/\pi^2$ to the large-$\lambda$ correction in (1). For example the numerical values of $C(1),C(2),C(6)$ are about $2.23576116,0.99519243,0.69621540$. The computational range is $10^{-3}\le\lambda\le10^6$.

The code uses (2), with the integrand $J(R)/J(Rs)$ evaluated by subtracting logarithms. For $\rho<4$ it factors $4e^{-u}$ out of the odd exponential series for $S(2u)$ and its negative derivative with $u=1/(2\rho)$. Above this range it uses $S(1/\rho)\approx a\rho-b$ and $J(\rho)\approx b/(a\rho-b)^2$ as justified in Section 4. It computes the excess above $6/\pi^2$ separately for high densities. Diagnostics compare with a direct sum over lattice sites, compare quadrature orders, verify the budget residual and check the derivative identity by central differences. All evaluations are floating-point illustrations. The proofs use no numerical thresholds from the program.

This is an AI-assisted mathematical derivation for independent review.
