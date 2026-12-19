# The locations of the perfect transmission and rejection points

Use the assumptions and notation of the elliptic [height proof](../2026-12-19-elliptic/height.md) and [profile inversion](../2026-12-19-elliptic/consequences.md). This analysis concerns zeros of the two amplitudes on the real axis. It does not locate the complex resonance poles. Write
$$
 s=\pi\sqrt{n/2},\qquad \kappa=2\tau_n=16e^{-s}(1+O(e^{-s})),\qquad
 h=\frac{1-x}{1+x},\qquad r=|h|.
$$
The positive roots inside the window are the points of perfect transmission, the zeros of $P$. Outside they are the points of perfect rejection, the zeros of $Q$. Index each list starting from the edge $x=1$ and moving away from it. Thus $|t(x_j)|=j\pi$ by the phase identity. The inner list has $\lfloor n/2\rfloor$ entries and the outer list has $\lfloor n/2\rfloor-1$. Set $\epsilon=+1$ for the inner list and $\epsilon=-1$ for the outer list, so $x_j=(1-\epsilon r_j)/(1+\epsilon r_j)$.

**Results.** For indices $j$ tending to infinity, uniformly in the admissible orders and both lists, set $r_0=\exp(-s+\pi\sqrt j)$. Then
$$
 \boxed{\displaystyle
 \log(r_j/r_0)=\frac{\pi^2/2-4\operatorname{Re}\operatorname{Li}_2(1+\epsilon r_0)}
                      {2\pi\sqrt j-4\epsilon r_0 \log r_0/(1+\epsilon r_0)}+O(j^{-3/2}).}
 \tag{1}
$$
Here the dilogarithm is on the principal branch, using its continuous real part at the cut. In particular, if $2j/n\to\alpha\in(0,1)$ then $-\log r_j/s\to 1-\sqrt\alpha$. For the smallest positive inner root and largest outer root,
$$
 x_{\min,\mathrm{in}}\sim 1/x_{\max,\mathrm{out}}\sim
 \begin{cases} \pi^2/(8s),& n\text{ even},\\
               \pi^2/(4s),& n\text{ odd}.
 \end{cases}
$$
These follow by inserting the last index of each list into (1), with $\operatorname{Re}\operatorname{Li}_2(2)=\pi^2/4$.

For any fixed $j\ge1$, the paired inner and outer roots obey
$$
 \lim_{n\to\infty}\frac{|x_j^2-1|}{\kappa}=z_j,
 \qquad
 \frac2\pi\int_0^1\frac{K(1-u^2)}{u+1/z_j}\,du=2j K(z_j^{-2}),
 \qquad z_j>1 .
 \tag{2}
$$
The first three $z_j$ are approximately $4.46166$, $17.60701$, $49.49645$. As $j\to\infty$ they are asymptotic to $\exp(\pi\sqrt{j-1/6})/4$. The common limit in (2) means that the distance of the first perfect-transmission point from the edge and the distance to the first perfect-rejection point are each asymptotic to $\kappa z_1/2$.

## 1. A uniform phase approximation

Write $B=x^2-1$, $a=\sqrt{1-\kappa}$, $V=\operatorname{Re}\Psi$ and
$$
 F(t;m)=\int_0^t (1-m\sin^2\theta)^{-1/2}\,d\theta .
$$
Outside the transition interval $|B|\le\kappa$, formulas (4) and (6) of the height proof give
$$
 F(|t(x)|;\kappa^2/B^2)= B V(x)+
 \mathbf1_{x<1}\,2K(\kappa^2/B^2).
 \tag{3}
$$
The second term uses the real part of the continued $K$ as in the profile inversion. From the integral for $V$ we get
$$
 B V(x)=\frac{4x}{\pi}\operatorname{PV}\int_0^a
 \frac{K(1-\kappa^2/(1-u^2)^2)}{u^2-x^2}\,du
 +\frac{2x(n-1)}\pi\int_0^\infty
 \frac{K(\kappa^2/(1+v^2)^2)}{v^2+x^2}\,dv .
 \tag{4}
$$
Indeed in the Cauchy kernels one can use $\int p=\int q$ for the two boundary densities $p,q$ of the height proof, by its period identity. Then expand $B=(u^2-1)-(u^2-x^2)$ and $B=(v^2+x^2)-(1+v^2)$. The second integral with prefactor is $\pi(n-1)/2+O(n\kappa^2)$ uniformly in $x>0$.

For $d=\min(1,|x-1|)\ge 8\kappa$, replace the numerator of the principal value integral including the cutoff at $a$ by
$$
 \ell(u)=\log(4(1-u^2)/\kappa),\quad 0\le u<1.
$$
The resulting error **including** the factor $4x/\pi$ is $O(\kappa/d)$. Here are details. Extend both numerators evenly to $[-1,1]$, so the integral uses $2/\pi$ times the kernel $1/(u-x)$. The difference of numerators has $L^1$ norm $O(\kappa)$ by the standard expansion
$$
 K(1-v^2)-\log(4/v)=O(v^2(1+|\log v|)),\qquad 0<v\le1,
$$
taking $v=\kappa/(1-u^2)$ for $|u|<a$. Indeed integrating the bound from endpoint distance of order $\kappa$ to one gives $O(\kappa)$, and the discarded logarithmic tip has integral in absolute value $O(\kappa)$. Thus only $x<1$ with $|u-x|<d/2$ needs care. On this symmetric interval the derivative of the difference is $O(\kappa^2(1+\log(d/\kappa))/d^3)$ by the differentiable elliptic expansion. Subtract its value at $x$ under the principal value and integrate. The error is $O((\kappa/d)^2(1+\log(d/\kappa)))$, as required.

In $\ell(u)=s+\log((1-u^2)/4)+O(\kappa)$ the constant part contributes
$(2s/\pi)\log r+O(\kappa|\log r|)$, where the error is $O(\kappa/d)$. The remaining integral is
$$
 4x\operatorname{PV}\int_0^1
 \frac{\log((1-u^2)/4)}{u^2-x^2}\,du
 =\log^2 r+4\operatorname{Re}\operatorname{Li}_2(1+h)
 -\pi^2\mathbf1_{h>0}.
 \tag{5}
$$
To verify this, extend the even integrand to $[-1,1]$ with half the prefactor. Use $v=(1-u)/(1+u)$ so that $2x\,du/(u^2-x^2)=d\log|(h-v)/(1-hv)|$. The logarithm in the numerator becomes $\log v-2\log(1+v)$. Reversing the limits gives
$$
 -\operatorname{PV}\int_0^\infty[\log v-2\log(1+v)]
 \left(\frac1{v-h}-\frac1{v-1/h}\right)dv .
$$
The $\log v$ term is zero by inversion. For positive $A,B_0$ the integral of $\log(1+v)[1/(v+A)-1/(v+B_0)]$ is $\operatorname{Li}_2(1-A)-\operatorname{Li}_2(1-B_0)$, by differentiation in $A$ and integration by parts. Continue in $A,B_0$ off the negative real axis, taking boundary real parts for principal values. Set $A=-h,B_0=-1/h$ and use
$$
 \operatorname{Li}_2(1-A)+\operatorname{Li}_2(1-1/A)=-\tfrac12\log^2 A
$$
on the slit plane, immediate by differentiation and the value at one. This proves (5).

Combining (3)–(5) yields the right side of
$$
 |t(x)|=\frac{(s+\log r)^2}{\pi}-\frac\pi2+
 \frac4\pi\operatorname{Re}\operatorname{Li}_2(1+h)
 +O(\kappa/d).
 \tag{6}
$$
Initially the left side is $F(|t|;\kappa^2/B^2)$. Since $r$ is comparable to $d$ and $s+\log r=\log(16r/\kappa)+O(\kappa)$, this gives $|t|\le F=O(1+\log^2(d/\kappa))$. Thus $F-|t|=O((\kappa/d)^2(1+\log^2(d/\kappa)))=O(\kappa/d)$, proving (6). All constants in these bounds are absolute for sufficiently large $n$.

At $d=8\kappa$ the phase is bounded on either side, so every sufficiently large $j$ is covered by (6) using phase monotonicity. At a root, $s+\log r_j=\pi\sqrt j+O(1/\sqrt j)$ by (6), taking the positive square root since $r\ge d/3$. Hence $\kappa/d$ is exponentially small in $\sqrt j$. The function $\operatorname{Re}\operatorname{Li}_2(1+\epsilon r)$ has bounded derivative in $\log r$ for $0<r\le1$, including the one-sided limit at one, since that derivative is $-\epsilon r\log r/(1+\epsilon r)$. Its second derivative is also bounded, by direct differentiation or by analyticity at $\epsilon r=-1$. Set $C(r)=\pi^2/2-4\operatorname{Re}\operatorname{Li}_2(1+\epsilon r)$ and $\delta=\log(r_j/r_0)=O(1/\sqrt j)$. Then
$$
 2\pi\sqrt j\,\delta=C(r_0)+\delta\,r_0 C'(r_0)+O(j^{-1}).
$$
This gives (1), using the continuous value of the denominator at $\epsilon r_0=-1$.

## 2. Fixed index near the edge

Take $z>1$ fixed and $x=\sqrt{1+\kappa\xi}$ with $\xi=z$ or $-z$. Instead of expanding the first-kind integral in (4), use the original profile inversion with the substitution $u=\kappa/(1-v^2)$ on its bounded interval. Then
$$
 B V(x)=\frac{2}{\pi x}\operatorname{PV}\int_\kappa^1
 \frac{\sqrt{1-\kappa/u}\ K(1-u^2)}{u+1/\xi}\,du +O_z(n\kappa).
$$
The imaginary-axis integral is bounded after removing the factor $n-1$. Passing to the limit gives
$$
 \frac{2}\pi\operatorname{PV}\int_0^1\frac{K(1-u^2)}{u+1/\xi}\,du .
$$
For $\xi<0$, subtract the numerator value at $u=1/z$ on a fixed symmetric interval about the pole, using local $C^1$ convergence. Off that interval use domination by an integrable logarithm. For positive $\xi=z$ denote the resulting integral by $L(z)$.

To compare the two sides, set $J(Z)=(2/\pi)\int_0^1 K(1-u^2)/(1+Zu)\,du$. For $|Z|<1$,
$$
 J(Z)+J(-Z)=2K(Z^2)
$$
by comparing series. Indeed the Mellin integral from the height proof gives
$$
 \int_0^1 u^{p-1}K(1-u^2)\,du=
 \frac{\pi\Gamma(p/2)^2}{4\Gamma((p+1)/2)^2}
 \quad(p>0),
$$
and the even coefficients use $p=2k+1$. Continue from above to $Z=z>1$ and take real parts using $\operatorname{Re}K(z^2+i0)=K(z^{-2})/z$. Thus $B V$ tends to $L(z)$ at $\xi=z$ and $L(z)-2K(z^{-2})$ at $\xi=-z$. Equation (3) now gives
$$
 \lim_{n\to\infty} F(|t(\sqrt{1\pm\kappa z})|;z^{-2})=L(z).
$$
The value at $|t|=j\pi$ is $2jK(z^{-2})$. This decreases strictly from infinity to $j\pi$ as $z$ increases from one to infinity, whereas $L(z)$ is strictly increasing, finite at one, and unbounded by monotone convergence. Its unique crossing therefore brackets the $j$th root on either side, using monotonicity of $|t|$ in the distance from the edge. This proves (2). Finally, in (1) fix any sufficiently large $j$ and let $n\to\infty$. Then $r_j\sim4z_j e^{-s}$, $r_0\to0$, and $C(r_0)\to-\pi^2/6$. Hence
$$
 \log(4z_j)=\pi\sqrt j-\frac{\pi}{12\sqrt j}+O(j^{-3/2})
 =\pi\sqrt{j-1/6}+O(j^{-3/2}).
$$

## 3. The universal edge and its first correction

There is also a finite-order correction to (2) that separates the two lists. For $z\ge0$ define
$$
 \mathcal D(z,v)=
 \begin{cases}
 \operatorname{cn}(v\mid z^2),&z\le1,\\
 \operatorname{dn}(zv\mid z^{-2}),&z\ge1.
 \end{cases}
$$
The definitions agree at one. With $\delta_n=\kappa(s+1)/\pi$ one has uniformly on every bounded interval in $z\ge0$,
$$
 1-2W(\sqrt{1\pm\kappa z})
 =\pm\mathcal D(z,J(z)\mp\delta_n)+O(\kappa^2s).
 \tag{7}
$$
In particular,
$$
 W(1)=\frac12-\frac{\kappa(s+1)}{2\pi}+O(\kappa^2 s),
 \qquad W'(1)\sim-\frac2{\pi\kappa}.
$$
The derivative follows from (2) in the alternative [power proof](../2026-12-19-elliptic/alternative.md), since $R_n\to1$ and $2PQ/(P^2+Q^2)\to1$ at $x=1$.

Write $x_{1/2}$ for the unique positive solution of $W(x)=1/2$. It lies in the transition interval, with
$$
 1-x_{1/2}=\frac{\kappa^2(s+1)}4+O(\kappa^3 s^2),
 \qquad
 \frac{1-x_{1/2}}{1-R_n}\longrightarrow\frac43 .
 \tag{8}
$$
For the individual roots of (2) put
$D_j=(d/dz)[L(z)-2jK(z^{-2})]_{z=z_j}>0$. Then
$$
 \frac{|x_j^2-1|}{\kappa}=z_j-
 \epsilon\frac{z_j}{D_j}\delta_n+O_j(\kappa^2s^2),
 \tag{9}
$$
again with $\epsilon=+1$ for the inner list. The edge profile is symmetric to leading order under simultaneous reflection of the signed scaled coordinate and exchange of transmission with reflection. Its next correction moves both roots toward larger $x$ relative to the leading formula in $x^2$.

To prove these statements let $x=\sqrt{1+\kappa\xi}$ with real bounded $\xi$, put $A(u)=K(1-u^2)$, $\chi(u)=\sqrt{1-\kappa/u}$, and use the integral for $V$ as in section 2. Define
$$
 I(x)=\int_0^\infty\frac{v^2 K(\kappa^2/(1+v^2)^2)}{(1+v^2)(v^2+x^2)}dv,
 \qquad \mathcal B=\int_0^\infty\frac{K(\kappa^2/(1+v^2)^2)}{1+v^2}dv .
$$
Then $I(x)=\mathcal B/(1+x)+O(\kappa^2)$ by replacing $K$ by $\pi/2$ in both integrals. For $\xi\ne-1$, using principal values when necessary,
$$
 \begin{aligned}
 \frac\pi2(\kappa V(x)-\operatorname{Re} J(\xi))
 &=-\int_0^\kappa\frac{A(u)}{1+\xi u}\,du\\
 &\quad+\frac{\kappa}x\left[
 (n-1) I(x)-\int_\kappa^1\frac{A(u)}{u(\chi(u)+x)}\,du\right].
 \end{aligned}
 \tag{10}
$$
Indeed $(\chi(u)-x)/(1+\xi u)=-\kappa/[u(\chi(u)+x)]$, canceling any pole in the difference. The height period identity reads
$$
 (n-1)\mathcal B=\int_\kappa^1\frac{A(u)}{u\chi(u)}\,du .
$$
Substituting this in (10), then taking $v=\chi(u)$, turns the second line including its prefactor into
$$
 \frac{2\kappa}{1+x}\int_0^a
 \frac{A(\kappa/(1-v^2))}{(1+v)(v+x)}\,dv+O(n\kappa^3).
$$
Set $H=\log(4/\kappa)$. In this last integral replace $x$ by one at a cost $O(\kappa^2s)$ including the prefactor. Replace the numerator with its logarithmic approximation on $[0,1]$ with $O(\kappa^2)$ error, by the $L^1$ estimate of section 1. This gives
$$
 \kappa\int_0^1\frac{H+\log(1-v^2)}{(1+v)^2}\,dv
 =\kappa(H/2+1/2-\log2).
$$
The integral uses the substitution $(1-v)/(1+v)$. The first line on the right in (10) is $-\kappa(H+1)+O(\kappa^2s)$. Combining and using $H=s-\log4+O(\kappa)$ gives
$$
 \kappa V(x)=\operatorname{Re} J(\xi)-\delta_n+O(\kappa^2 s).
 \tag{11}
$$
The bound is uniform even approaching $\xi=-1$ because the difference in (10) has no singular integrals left.

Apply profile inversion to (11). At $\xi=-z$ with $0<z<1$ use $J(-z)=2K(z^2)-J(z)$ and $\operatorname{cn}(2K-v)=-\operatorname{cn}(v)$. For $z>1$ use $z\operatorname{Re}J(-z)=2K(z^{-2})-zJ(z)$ and the even periodicity of $\operatorname{dn}$. These give (7), including the limit at $z=1$ by continuity. The derivatives of $\operatorname{cn},\operatorname{dn}$ in their first argument are bounded by one for real arguments and parameters in $[0,1]$. For the fixed roots of section 2, insert (11) in (3) before applying Jacobi functions. This gives $L(z)-2jK(z^{-2})=\pm z\delta_n+O_j(\kappa^2 s)$, with the positive right-hand sign on the exterior. Taylor expansion about the simple root $z_j$ proves (9).

The half-power point is unique since $P/Q>0$ increases strictly on $[a,\sqrt{1+\kappa}]$ by the root locations and parity, and there are no such crossings outside. In this interval (5) of the height proof identifies the crossing by $\kappa V=K(\xi^2)$. Near zero,
$J(\xi)-K(\xi^2)=-2\xi/\pi+O(\xi^2)$ by the Mellin integral. Thus (11) brackets the crossing at $\xi=-\pi\delta_n/2+O(\kappa^2s^2)$. Expanding $x=\sqrt{1+\kappa\xi}$ yields (8), using $1-R_n\sim48s e^{-2s}$ for the last limit.
