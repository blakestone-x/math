# Exact limiting switch power at every order

**Proposed theorem.** For scalar order $n\ge2$ let $\rho=\sqrt{n/2}$ and choose the unique $0<m\le1/2$ with $K(1-m)/K(m)=\rho$. The complete elliptic integrals use the parameter convention
$$
 K(m)=\int_0^{\pi/2}(1-m\sin^2 u)^{-1/2}\,du,\qquad
 E(m)=\int_0^{\pi/2}(1-m\sin^2 u)^{1/2}\,du.
$$
Then
$$
 \boxed{\displaystyle
 R_n=\frac{\pi}{(2-m)K(m)}\left[
 E(1-m)-\rho E(m)+\rho K(m)\frac{2-3m}{2-m}\right].}
 \tag{1}
$$
Here $R_n$ is the maximal scalar mass-to-spread ratio. By the fixed-order transfer, the optimal reciprocal switch at determinant pole count $2n$ or $2n+1$ has leading power coefficient $2K_*R_n$.

Use the notation of the [elliptic height proof](height.md). In particular $B=x^2-1$, $W=Q^2/(P^2+Q^2)$ has mean zero and standard deviation $1/\sqrt3$, $\kappa=2\tau_n$, $w=\kappa^2=16m^2(1-m)/(2-m)^4$, and
$$
 T=e^{it}=\lambda\Delta^\#/\Delta,\quad
 \kappa\sin t=B\frac{2PQ}{P^2+Q^2},\qquad t(1)=0.
$$

## 1. The power reduces to one derivative

Choose a continuous real phase $s$ by
$$
 e^{is}=(P+iQ)/(P-iQ),
 \qquad s'=2(PQ'-P'Q)/(P^2+Q^2).
$$
Then $W=(1-\cos s)/2$ and $B W'=\tau_n\sin t\,s'$. Let $L(x)=x^3/3-x$. The normalization gives
$$
 \int_{\mathbb R}B W\,dx=-\tfrac43 R_n
 =-\int_{\mathbb R} L W'\,dx
 =-\tau_n\,\operatorname{Im}\operatorname{PV}\!
   \int_{\mathbb R}\frac{L}{B}T s'\,dx .
$$
The boundary term vanishes by $W=O(x^{-4})$. Crucially
$$
 T s'=2\lambda(PQ'-P'Q)/\Delta^2
$$
is analytic in the upper half-plane and $O(x^{-3})$ at infinity. The rational integrand therefore decays at least quadratically. Its principal-value integral is $i\pi$ times the sum of the residues at $\pm1$ by upper contour closure. The residue of $L/B$ at each point is $-1/3$. Also $T(-1)=(-1)^{n+1}$ and $s'(-1)=(-1)^{n+1}s'(1)$. Consequently
$$
 R_n=-\frac{\pi\tau_n}{2}s'(1)=-\frac{\pi w}{4}\Psi'(1).
 \tag{2}
$$
The second equality uses (5) of the height proof near $x=1$. There $s$ may be taken as $2\arctan(Q/P)$, so $\kappa\Psi(x)=s(x)+O((x-1)^2)$.

## 2. A differentiated boundary integral

Set $a=\sqrt{1-\kappa}$. Write $p(u)=\operatorname{Im}\Psi(u)$ for $u>0$ and $q(v)=\operatorname{Re}\Psi(iv)$ for $v>0$. The height proof gives
$$
 \begin{aligned}
 p(u)&=-\frac{2}{1-u^2}K\left(1-\frac{w}{(1-u^2)^2}\right)
 \quad(0<u<a),\qquad p(u)=0\quad(u>a),\\
 q(v)&=-\frac{n-1}{1+v^2}K\left(\frac{w}{(1+v^2)^2}\right).
 \end{aligned}
$$
Apply the Cauchy formula to $\Phi(\zeta)=\sqrt\zeta\,\Psi(\sqrt\zeta)$ in the upper half-plane and its conjugate reflection below, taking the principal square root above. The decay $O(|\zeta|^{-1/2})$ at infinity and at most logarithmic singularity at $a^2$ suffice. Explicitly
$$
 \Phi(\zeta)=\frac1\pi\int_{\mathbb R}
     \frac{\operatorname{Im}\Phi(t)}{t-\zeta}\,dt\qquad(\operatorname{Im}\zeta>0).
$$
The boundary density is $\sqrt t\,p(\sqrt t)$ for $t>0$ and $\sqrt{-t}\,q(\sqrt{-t})$ for $t<0$. Substitution extends the following identity through $x=1$ since the density vanishes there:
$$
 \Psi(x)=\frac{2}{\pi x}\left[
 \int_0^a\frac{u^2p(u)}{u^2-x^2}\,du
 -\int_0^\infty\frac{v^2q(v)}{v^2+x^2}\,dv\right]
 =\frac{2x}{\pi}\left[
 \int_0^a\frac{p(u)}{u^2-x^2}\,du+
 \int_0^\infty\frac{q(v)}{v^2+x^2}\,dv\right].
$$
The last equality uses $\int p=\int q$ from the period relation. Differentiating and applying (2) yields
$$
 R_n=C_A(w)-\frac{n-1}{2}C_B(w),
 \tag{3}
$$
where
$$
 \begin{aligned}
 C_A(w)&=w\int_0^a
 \frac{1+u^2}{(1-u^2)^3}K\left(1-\frac{w}{(1-u^2)^2}\right)du,\\
 C_B(w)&=w\int_0^\infty
 \frac{1-v^2}{(1+v^2)^3}K\left(\frac{w}{(1+v^2)^2}\right)dv .
 \end{aligned}
$$

## 3. Primitives of the two periods

Regard $w\in(0,1)$ as a free variable again. The two periods $\mathcal A,\mathcal B$ are defined by (8) of the height proof. One has
$$
 C_A=w\mathcal A+\frac34\int_w^1\mathcal A(t)\,dt,\qquad
 C_B=w\mathcal B-\frac34\int_0^w\mathcal B(t)\,dt .
 \tag{4}
$$

For $C_A$ take the Mellin transform with exponent $s-1$, $s>0$, on $(0,1)$. The substitution $r=1-u^2$ and integration first in $w$ gives
$$
 \frac{\widehat C_A(s)}{\widehat{\mathcal A}(s+1)}
 =\frac{2\operatorname{Beta}(2s,1/2)-\operatorname{Beta}(2s+1,1/2)}
        {\operatorname{Beta}(2s+2,1/2)}
 =\frac{s+3/4}{s}.
$$
Indeed both integrals have the same remaining factor from $K(1-w/r^2)$. This proves the first identity by uniqueness, or by equality of all polynomial moments and continuity in the open interval. For $C_B$ expand $K$ as a power series. At each $j\ge0$ the ratio of the coefficient of $w^{j+1}$ in $C_B$ to that of $w^j$ in $\mathcal B$ is
$$
 \frac{\int_0^\infty (1-v^2)(1+v^2)^{-2j-3}\,dv}
      {\int_0^\infty (1+v^2)^{-2j-1}\,dv}
 =\frac{j+1/4}{j+1},
$$
by the beta integral. This is the second identity.

At the selected value of $w$, $\mathcal A=(n-1)\mathcal B/2$ by (8) of the height proof. Also $\int_0^1\mathcal A(t)dt=4/3$ by its Mellin transform at one. Thus (3) gives the alternative exact formula
$$
 1-R_n=\frac34\int_0^w\left(\mathcal A(t)-\frac{n-1}2\mathcal B(t)\right)dt .
 \tag{5}
$$
The integrand is positive before its single zero at $w$ since $\mathcal A/\mathcal B$ decreases strictly.

## 4. Evaluation in closed form

Write $\vartheta=w\,d/dw$. For any solution $Y$ of $\mathcal L Y=0$ from the height proof define
$$
 G(Y)=-\frac{32}3(1-w)\vartheta^2Y+\frac{16}3 w\vartheta Y+2wY.
$$
Direct differentiation gives $dG(Y)/dw=Y$. Now $G(\mathcal B)(0)=0$ and $G(\mathcal A)(0)=-4/3$ by the leading terms of the convergent logarithmic expansions at zero. Put
$$
 f=\sqrt{1-m/2}\,K(m),\quad h=\sqrt{1-m/2}\,K(1-m),\quad
 Y=\mathcal A-(n-1)\mathcal B/2=h^2-\rho^2f^2 .
$$
Treat $\rho=\sqrt{n/2}$ as constant in differentiation. At the selected $w$ we have $h=\rho f$ and $Y=0$, so (5) becomes
$$
 R_n=-\frac34G(Y)
 =8(1-w)\vartheta^2Y-4w\vartheta Y
 =16(1-w)((\vartheta h)^2-\rho^2(\vartheta f)^2).
$$
For the last step use $\vartheta^2 h=p\vartheta h+q h$ and the same equation for $f$, with $p=w/(2(1-w))$. The Wronskian satisfies
$$
 f\vartheta h-h\vartheta f=-\frac{\pi}{8\sqrt{1-w}} .
$$
Indeed its derivative under $\vartheta$ is $p$ times itself and its limiting value is $-\pi/8$. Factoring the difference of squares gives
$$
 R_n=-2\pi\frac{\sqrt{1-w}}{f}\,\vartheta(h+\rho f).
$$
Finally $\sqrt{1-w}\,\vartheta=m(1-m)(2-m)^{-1}d/dm$. Substitute $f,h$ and the derivative
$$
 \frac{dK(m)}{dm}=\frac{E(m)-(1-m)K(m)}{2m(1-m)}
$$
to obtain (1).

## 5. Precise loss at high order

Set $s=\pi\sqrt{n/2}$. The nome expansion gives $m=16e^{-s}+O(e^{-2s})$ and $w=256e^{-2s}(1+O(e^{-s}))$. At $t\downarrow0$ write $L_t=\log(1/t)$. The periods have the expansions
$$
 \mathcal B(t)=\pi^2/4+O(t),\qquad
 \mathcal A(t)=(L_t/4+\log4)^2-\pi^2/8+O(\sqrt t(1+L_t^2)).
$$
In (5) subtract the values of both periods at $w$, which cancel exactly. With $t=w u$, the integrals of $\log(1/u)$ and $\log^2(1/u)$ on $[0,1]$ are one and two. Consequently
$$
 1-R_n=\frac34 w\left[\frac{L_w}8+\frac{\log4}2+\frac18+
 O(\sqrt w(1+L_w^2))\right]
 =48e^{-2s}\left[s+\frac12+O(s^2 e^{-s})\right].
$$
The scalar optimum approaches one at a quantified rate. In particular, if $L=\log(1/\varepsilon)$, the least switch determinant budget obeys
$$
 d_{\rm sw}(\varepsilon)=\frac{(L+\log L+\log24)^2}{\pi^2}+O(\log L).
$$
Indeed with $y=\pi\sqrt{2n}$ the loss is $24e^{-y}(y+1+o(1))$. Consecutive $y$ differ by $O(1/y)$, so the least adequate order has $y=L+\log L+\log24+O((\log L)/L)$. Each scalar order takes two determinant poles.
