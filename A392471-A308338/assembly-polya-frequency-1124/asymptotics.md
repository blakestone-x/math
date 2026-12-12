# Nested cycles: an explicit marked equivalent and a mode window

Write $A=e^{-\gamma}$, $a=\sqrt A$, $B=A(1/2-\log 2)-1$, and
$$
Q(z)=\prod_{m\ge1}(1+z^m/m)-1,\qquad Z_n(u)=[z^n]\exp(uQ(z)).
$$
Then [A308338](https://oeis.org/A308338) equals $n!Z_n(1)$, and the component count $K_n$ in a uniform labeled nested-cycle partition has probability generating function $Z_n(u)/Z_n(1)$ by [A392471](https://oeis.org/A392471).

**Theorem.** Uniformly on a sufficiently small fixed complex neighborhood of $u=1$, using the branches real on the positive axis,
$$
Z_n(u)=\frac{e^{2\sqrt{uAn}+uB}}{2\sqrt\pi}
 n^{uA/2-3/4}(uA)^{1/4-uA/2}
 \left(1+O(n^{-1/2}\log^2 n)\right).                                        \tag{1}
$$
Consequently, with $H_n=a\sqrt n+(A/2)\log n-A\log(2a)$,
$$
\mathbb E K_n=H_n-3/4+O(n^{-1/2}\log^2 n),\qquad
\operatorname{Var} K_n=\tfrac a2\sqrt n+\tfrac A2\log n-A\log(2a)-1-A/2
 +O(n^{-1/2}\log^2 n).
$$
Every mode $m_n$ satisfies
$$
|m_n-(H_n-1)|\le 1/2+o(1).                                                   \tag{2}
$$
Thus, away from the rounding boundary, the mode is the nearest integer to the mean **minus a quarter**. This does not settle possible ties near half-integers.

## Product expansion

For $\Re t>0$ set
$$
R(t)=\sum_{m\ge1}\left(\log(1+e^{-mt}/m)-e^{-mt}/m\right).
$$
On closed subsectors $|\arg t|\le\pi/2-\epsilon$ as $t\to0$, $R(0)=-\gamma$ by telescoping and absolute convergence, and
$$
R'(t)=\sum_{m\ge1}\frac{e^{-2mt}}{m+e^{-mt}}
=-\log(1-e^{-2t})-\sum_{m\ge1}\frac{e^{-3mt}}{m(m+e^{-mt})}.
$$
The last sum differs from $\sum 1/(m(m+1))=1$ by $O(|t|\log(1/|t|))$: up to $m\le1/|t|$ use $|1-e^{-jmt}|\le jm|t|$ and comparable denominators, then bound the tail by $O(\sum m^{-2})$. In particular $m=1$ is harmless near zero. Integrating radially,
$$
R(t)=-\gamma-t\log(2t)+O(|t|^2\log(1/|t|)).
$$
Since $1+Q(e^{-t})=e^{R(t)}/(1-e^{-t})$, we obtain
$$
Q(e^{-t})=A/t-A\log t+B+O(|t|\log^2(1/|t|)).                          \tag{3}
$$
On slightly smaller sectors the error can be differentiated any fixed number $j$ of times at cost $O(|t|^{-j})$ by Cauchy's estimate.

## Uniform coefficient estimate

Set $s=\sqrt{uA/n}$, $p=\Re s\asymp n^{-1/2}$. Use the coefficient integral along $t=s+i y$, $-\pi\le y\le\pi$, with weight $\exp(nt+uQ(e^{-t}))\,dy/(2\pi)$. For a fixed small $\eta>0$ restrict first to $|y|\le\eta p$. Here (3) applies and
$$
nt+uA/t=2ns-ny^2/(s+i y).
$$
The real loss is at least $c n y^2/p$. On $|y|>\eta p$ the integral is exponentially negligible relative to the main term. Indeed shrink the neighborhood so $|\Im s|<\eta p/2$. The distribution with weights $q_j e^{-pj}/Q(e^{-p})$ has characteristic function bounded by $\rho<1$ at angles of distance at least $\eta p/2$ from $2\pi\mathbb Z$, by the uniform-block argument in [Section 1](theorem.md). Hence the real exponent is at most
$$
np+\rho |u|Q(e^{-p})=np\left(1+\rho |s|^2/p^2\right)+O(\log n).
$$
Shrink once more to make $\rho |s|^2/p^2<1-c$. The bound $\rho$ depends on $\eta$, not on the neighborhood.

On the local arc extract $e^{2ns+uB}s^{-uA}$, put $y=w\sqrt{p/n}$ and truncate at $|w|\le\log n$ by the Gaussian bound. Relative to $e^{-(p/s)w^2}$ the remaining integrand is
$$
1+i n y^3/s^2-i uA y/s
 +O\left(n^{-1/2}(1+|w|^6+\log^2 n)\right).
$$
This is Taylor expansion of $-ny^2/(s+i y)$ and $(1+i y/s)^{-uA}$, using (3); both displayed odd terms integrate to zero. The leading Gaussian integral gives $\sqrt{s/n}/(2\sqrt\pi)$ including the measure. This proves (1). Its analytic relative error can be logged and differentiated on a smaller disk by Cauchy's estimate. Applying $(u\partial_u)^j$ at one to $\log Z_n(u)$ gives all fixed cumulants; the first two are as stated. In particular the centered variable divided by its standard deviation tends to a standard Gaussian, by Taylor expansion of the log moment generating function (third derivative $O(\sqrt n)$ uniformly near zero).

## Adjacent ratio and the mode

Restrict to integer $k=a\sqrt n+O(\log n)$. Choose the positive $t$ with $-\partial_t\log Q(e^{-t})=\mu=n/k$. For the tilted variable $J$ from [Section 1](theorem.md) let $V$ and $\kappa_3$ be its variance and third cumulant. Then
$$
\frac{T(n,k+1)}{T(n,k)}
=\frac{Q(e^{-t})}{k+1}\left[1+\frac1k\left(
 -\frac{V+\mu^2}{2V}+\frac{\mu\kappa_3}{2V^2}\right)+o(1/k)\right].        \tag{4}
$$
To see this, divide the two scalar coefficient integrals, factoring off $Q(e^{-t})/(k+1)$. In the difference of the normalized integrals the extra multiplier is $\phi(y/L)-1$, where $L=\sqrt{kV}$. Uniformly for $|y|\le\log k$ it is
$$
i\mu y/L-(V+\mu^2)y^2/(2L^2)+O(|y|^3 k^{-3/2}).
$$
The centered common weight is
$$
e^{-y^2/2}\left(1-i\kappa_3 y^3/(6\sqrt{k}V^{3/2})+O((y^4+y^6)/k)\right)
$$
by Taylor expansion, since standardized fourth moments stay bounded. The omitted tails are smaller than any inverse power of $k$ by the Gaussian and Parseval estimates in the main proof. The odd term vanishes and the second and fourth Gaussian moments are 1 and 3, proving (4). As $t\to0$ the moments of $tJ$ converge to those of a mean-one exponential, so the parenthesized correction tends to $-1+1=0$.

Put $t_0=k/n$ and $D(t)=-\log t+B/A$. By (3),
$$
\log Q(e^{-t})=\log(A/t)+tD(t)+O(t^2\log^2 t),\qquad
1/t_0=1/t-D(t)+1+O(t\log^2 t).
$$
First $t\sim t_0$, then $t=t_0(1+t_0(1-D(t_0))+O(t_0^2\log^2 t_0))$ by substitution. Therefore
$$
\log\frac{T(n,k+1)}{T(n,k)}
=\log(An/k^2)+t_0(2D(t_0)-1)-1/k+o(1/k)
=\frac{2(H_n-3/2-k)+o(1)}{a\sqrt n}.
$$
The errors are uniform on every fixed window of the indicated logarithmic size. Ratios immediately on either side of $H_n-3/2$, at distance bounded below by any fixed positive number, have the corresponding strict signs in the logarithm. The eventual strict log-concavity from the main theorem makes these signs global on their respective sides. Letting that distance tend to zero proves (2).

**Scope.** This refines [the earlier mean computation](../nested-cycle-square-root-1025/proof.md) for [Riedel's model](https://combinatorialsums.risc.jku.at/papers/ncp-comp2.pdf). The general expansive-SET literature, notably [Panagiotou–Ramzews](https://arxiv.org/abs/2208.00925), already supplies leading distributional results. The explicit constants, mode window and row inequalities are the focus here, without a claim of exhaustive novelty.
