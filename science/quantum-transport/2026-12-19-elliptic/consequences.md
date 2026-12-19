# Two consequences of the elliptic height formula

## A constructive all-order representation

Use the notation of the height proof and put
$$
 f(x)=-\frac{2}{1-x^2}K\!\left(1-\frac{\kappa^2}{(1-x^2)^2}\right)\mathbf1_{0<x<a},\qquad
 g(y)=-\frac{n-1}{1+y^2}K\!\left(\frac{\kappa^2}{(1+y^2)^2}\right).
$$
Here $f$ is defined as zero outside the indicated interval. For $x>0$, $x\ne a,b$, put
$$
 V(x)=\frac{2}{\pi x}\left[
 \operatorname{PV}\int_0^a\frac{u^2 f(u)}{u^2-x^2}\,du
 -\int_0^\infty\frac{y^2g(y)}{y^2+x^2}\,dy\right] .
 \tag{1}
$$
Then the optimizer can be recovered without solving a polynomial system. With $B=x^2-1$, let
$$
 R(x)=
 \begin{cases}
 -\operatorname{dn}(|B|V(x)\mid \kappa^2/B^2), & 0<x<a,\\
 \operatorname{cn}(\kappa V(x)\mid B^2/\kappa^2), & a<x<b,\\
 \operatorname{dn}(B V(x)\mid \kappa^2/B^2), & x>b .
 \end{cases}
$$
The Jacobi functions use the parameter convention of the height proof. The optimal profile is $W(x)=(1-R(x))/2$ with its even continuous extension, and $R_n=\int_0^\infty W(x)\,dx$ in the normalized coordinates.

Indeed $\Phi(w)=\sqrt w\,\Psi(\sqrt w)$ is analytic in the upper half-plane with the principal square root. Its boundary imaginary part equals $\sqrt w f(\sqrt w)$ for $w>0$ and $\sqrt{-w}g(\sqrt{-w})$ for $w<0$. It is $O(|w|^{-1/2})$ at infinity and locally bounded apart from the integrable logarithm at $a^2$. Applying the Cauchy formula to $\Phi$ in the upper half-plane and to its conjugate reflection in the lower half-plane recovers $\Phi$ as the Cauchy integral of its imaginary part, with coefficient $1/\pi$. Taking a boundary real part gives (1) as $V(x)=\operatorname{Re}\Psi(x)$.

For $x>b$ invert (4) of the height proof by the Jacobi amplitude. For $a<x<b$ use (5). For $0<x<a$ the real part of the first term in (6) of that proof is $2K(\kappa^2/B^2)/|B|$ by the same split of the complete integral. Hence $|B|V$ differs from the incomplete integral of $t(x)$ by one full period of $\operatorname{dn}$, namely $2K(\kappa^2/B^2)$. The negative sign in the first case uses $R<0$ there. This proves the representation. Numerical inversion need not be well conditioned at very large order or close to a turning point.

## Refined power loss and pole requirement

The height formula implies the asymptotically exact equivalent
$$
 \boxed{1-R_n \sim 48\pi\sqrt{n/2}\,\exp(-\pi\sqrt{2n}) .}
 \tag{2}
$$
In fact with $s=\pi\sqrt{n/2}$ one has $1-R_n=48\,e^{-2s}(s+O(1))$.

For the proof use $\int W=2R_n$, $\int x^2 W=2R_n/3$ and subtract the ideal window as in the scalar order argument. This gives
$$
 \frac43(1-R_n)=\int_{\mathbb R}|B|\left|W(x)-\mathbf1_{[-1,1]}(x)\right|dx.
$$
The two transition regions $|B|\le2\kappa$ cost at most $O(\kappa^2)$ for small $\kappa$. Elsewhere the sign of $R$ is the sign of $B$ and (1) of the height proof gives
$$
 |B|\left|W-\mathbf1_{[-1,1]}\right|
 =\frac{\kappa^2}{4|B|}\sin^2 t(x)+O(\kappa^4/|B|^3).
$$
The remainder integrates to $O(\kappa^2)$, while $\int_{|B|>2\kappa}dx/|B|=2\log(1/\kappa)+O(1)$.

It remains essential to show cancellation of the oscillation in $\sin^2 t=(1-\operatorname{Re} T^2)/2$. The analytic function $T=\lambda\Delta^\#/\Delta$ is bounded by one in the upper half-plane. At $z=1+i\rho$ for $\kappa\le\rho\le1/4$,
$$
 |T(1+i\rho)|\le C(\kappa/\rho)^c
 \tag{3}
$$
with constants independent of $n$. Indeed $P/\Delta,Q/\Delta$ are bounded by one there, with boundary powers $1-W,W$. On $[1+\rho,1+2\rho]$ one has $W\le C(\kappa/\rho)^2$. On $[1-2\rho,1-\rho]$ the same bound holds for $1-W$, because these intervals lie outside the transition and $|B|\ge\rho$. The two intervals each have fixed positive harmonic measure at $1+i\rho$. The logarithmic Poisson inequality gives the power bound separately for both amplitudes there. Since $T=\lambda((P/\Delta)^2+(Q/\Delta)^2)$, this proves (3).

Integrate $T(z)^2/(z^2-1)$ on the two real segments of distances between $\kappa$ and $1/4$ on either side of 1. Each integral is bounded independently of $n$, by contour rotation to the vertical segment and (3). The two circular arcs cost only a bounded amount by $|T|\le1$. Changing either near cutoff from distance $\kappa$ to the point $|B|=2\kappa$ also costs $O(1)$. The negative endpoint follows by reflection, and away from the endpoints the absolute integral is bounded. Thus the oscillatory part contributes $O(\kappa^2)$ to the defect.

Combining these estimates proves
$$
 1-R_n=\frac{3\kappa^2}{16}\left(\log(1/\kappa)+O(1)\right).
$$
Substitute $\kappa=16e^{-s}(1+O(e^{-s}))$ from the elliptic nome expansion to obtain (2).

For $L=\log(1/\varepsilon)$ the required determinant budget of the two-pair switch therefore satisfies
$$
 d_{\rm sw}(\varepsilon)=\frac1{\pi^2}
   \left(L+\log L+\log24\right)^2+O(\log L).
$$
Indeed with $y=\pi\sqrt{2n}$ the loss is $24e^{-y}(y+O(1))$. At the neighboring orders straddling the target, consecutive $y$ differ by $O(1/y)$. Thus $y=L+\log L+\log24+O((\log L)/L)$, and each order takes two determinant poles. This conclusion uses the exact fixed-order switch transfer.
