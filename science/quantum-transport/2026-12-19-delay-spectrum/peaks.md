# Edge profiles, peak heights and peak locations

Use the [finite-order delay notation](products.md). Set
$$
 s=\pi\sqrt{n/2},\qquad \kappa=2\tau_n\sim16 e^{-s},\qquad
 \varepsilon=\frac{\kappa(s+1)}{\pi},\qquad p=2/\pi.
$$
For the commuting realization, let $M_1,M_{-1}$ be $\kappa$ times the largest and smallest proper delays respectively. Let $M_0=\kappa\operatorname{tr}\mathcal Q_{S_0}/4$. These are functions of $x$. The peak trace and largest proper delay in unscaled delay units satisfy
$$
 \max_x\operatorname{tr}\mathcal Q_{S_0}\sim4/\kappa,
 \qquad \max_x\lambda_{\max}(\mathcal Q_{S_0})\sim(1+2/\pi)/\kappa .
$$
By the pointwise comparison, these are the least possible peaks for any rational, causal implementation of the same prescribed switch powers.

More precisely for $\rho\in\{-1,0,1\}$ put
$$
 c_\rho=3p^2-1+\rho p/3,\qquad
 b_\rho=\tfrac12\kappa(1+\rho p)-(2p+\rho)\varepsilon .
$$
For all sufficiently large $n$, each $M_\rho$ has a unique maximizer $x_\rho$ on the positive half-axis. The other peak is at its reflection. Then
$$
 \boxed{\begin{aligned}
 x_\rho&=1+\frac{\kappa b_\rho}{2c_\rho}+O(\kappa^3 s^2),\\
 \max M_\rho&=1+\rho p R_n-\frac{\varepsilon^2}2+
             \frac{b_\rho^2}{2c_\rho}+O(\kappa^3s^3).
 \end{aligned}}
 \tag{1}
$$
Each peak moves inward. The correction from the displacement of the maximizing energy has the same leading scale as $\varepsilon^2$. Evaluating only at $x=1$ misses this term. The curvature constant $c_{-1}$ is small, so its expansion may need high orders to be accurate.

## 1. Which channel carries each pole?

Let $z_{j,n}$ be the upper first-quadrant root with label $j$ in the [pole map](../2026-12-19-geometry/pole-map.md), including the imaginary-axis point $j=(n+1)/2$ at odd order. The Abel path to $T=0$ in [section 1 of the pole analysis](../2026-12-19-geometry/poles.md) has second coordinate $(-1)^j\kappa/2$ at its endpoint. In scalar channels that coordinate is
$$
 \lambda B(P^2-Q^2)/\Delta^2=\lambda B(u_+^2+u_-^2)/2 .
$$
By the spectral identity at a zero, this equals $-\kappa/2$ when $u_-=0$ and $+\kappa/2$ when $u_+=0$. Thus odd labels belong to $u_-$, even labels to $u_+$. The reflected zeros preserve the channel for odd $n$ and exchange the two channels for even $n$ by parity.

Let $Y_j$ be the universal scaled heights from the pole analysis. In particular
$$
 \frac{z_{j,n}-1}{\kappa/2}\longrightarrow iY_j\quad(j\text{ fixed}),\qquad
 \frac{\kappa}{\operatorname{Im} z_{j,n}}\le C e^{-\pi\sqrt j}.
 \tag{2}
$$
For the uniform bound use (1) there for large $j$ and (2) there for bounded $j$, enlarging $C$ for finitely many small orders. The axis point is included by the same large-index estimate.

In the linear edge coordinate $q=2(x-1)/\kappa$ the following convergences are uniform for $x\ge0$, as are their derivatives of every fixed order with respect to $q$,
$$
 \begin{aligned}
 \kappa d_-(1+\kappa q/2)&\longrightarrow
 H_-(q)=4\sum_{j\ \mathrm{odd}}\frac{Y_j}{q^2+Y_j^2},\\
 \kappa d_+(1+\kappa q/2)&\longrightarrow
 H_+(q)=4\sum_{j\ \mathrm{even}}\frac{Y_j}{q^2+Y_j^2}.
 \end{aligned}
 \tag{3}
$$
Indeed each pole contributes one translated Lorentzian from its scalar all-pass factor. For fixed $j$ the scaled first-quadrant term tends to the displayed summand uniformly on the whole line and its reflection tends to zero uniformly on $x\ge0$. A scaled derivative of order $k$ of either term is bounded by $C_k(\kappa/\operatorname{Im} z_{j,n})^{k+1}$, summable by (2). This proves (3). With the left sides set to zero outside $x\ge0$ the functions also converge in $L^r(dq)$ for each $1<r<\infty$. The same argument uses the summable bound $C_r(\kappa/\operatorname{Im} z_{j,n})^{1-1/r}$ on each norm.

Both limiting profiles are even, decay to zero and decrease strictly for $q>0$. By the exact edge values in the delay paper $H_-(0)=1+p$ and $H_+(0)=1-p$. Thus every maximizing point on $x\ge0$ for either ordered delay or their average has $q\to0$. In a fixed neighborhood of zero the larger delay is $d_-$, and the smaller is $d_+$, for all large orders.

## 2. The local phases

Write $T_n(q)=t(1+\kappa q/2)$ for the unwrapped real phase, and $A_n(q)=\pi/2-\gamma(1+\kappa q/2)$. These local names distinguish the phases from their exponentials. Let $A(q)$ and $T(q)$ now denote the analytic functions near zero defined by
$$
 \int_0^{A(q)}\frac{du}{\sqrt{1-q^2\cos^2u}}
 =\mathcal H(q),\qquad T(q)=\arcsin(q\cos A(q)),\qquad
 \mathcal H(q)=\frac2\pi\sum_{k\ge0}\left(\frac{(2k)!!}{(2k+1)!!}\right)^2 q^{2k+1}.
 \tag{4}
$$
Here $0!!=1$ and both phases vanish at zero. The following local expansions hold uniformly with any fixed finite number of derivatives on a sufficiently small real interval,
$$
 \begin{aligned}
 A_n(q)&=A(q)+\varepsilon \cos T(q)+\tfrac14\kappa q^2 A'(q)+O(\kappa^2s^2),\\
 T_n(q)&=T(q)-\varepsilon q\sin A(q)+\tfrac14\kappa q^2 T'(q)+O(\kappa^2s^2).
 \end{aligned}
 \tag{5}
$$

To see this, put $\xi=q+\kappa q^2/4$, so $x=\sqrt{1+\kappa\xi}$. The [real-axis analysis](../2026-12-19-geometry/roots.md) gives
$$
 \kappa\Psi(x)=J(\xi)-\varepsilon+O(\kappa^2 s),
 \qquad J(\xi)=\frac2\pi\int_0^1\frac{K(1-u^2)}{1+\xi u}\,du.
$$
The same error is uniform on a small complex disk $|\xi|<1/2$. Indeed (10) there continues in $\xi$ with $V,J$ replaced by the analytic $\Psi,J$ and without taking a real part. All denominators stay uniformly away from zero except the already integrated endpoint singularities in the real integration variables, and the same absolute estimates apply. Cauchy's estimate on a smaller disk justifies differentiation of the remainder. The Mellin integral from that analysis gives $K(\xi^2)-J(\xi)=\mathcal H(\xi)$ by expanding the odd powers.

The transition identity (5) of the [height proof](../2026-12-19-elliptic/height.md) therefore reads
$$
 \int_0^{A_n(q)}\frac{du}{\sqrt{1-\xi^2\cos^2u}}
 =\mathcal H(\xi)+\varepsilon+O(\kappa^2 s).
$$
Inversion is analytic near zero. Its first derivative in the right side at the limiting value is $\sqrt{1-q^2\cos^2 A(q)}=\cos T(q)$. Since $T_n=\arcsin(\xi\cos A_n)$ locally, the first-order response of this second phase is $-q\sin A(q)$. Expanding in $\varepsilon$ and $\xi-q$ yields (5).

## 3. Maximizing the ordered delays

On this edge neighborhood $M_\rho=T_n'+\rho A_n'$ by the definitions and the order of the channels. The limiting phases have expansions
$$
 A(q)=pq-\frac{p}{18}q^3+O(q^5),\qquad
 T(q)=q+\left(\frac16-\frac{p^2}2\right)q^3+O(q^5)
$$
by (4). Thus $M_\rho''(0)=-c_\rho+O(\kappa s)$, with all three $c_\rho>0$ (even the smallest is positive by $\pi<22/7$). Equation (5) gives $M_\rho'(0)=b_\rho+O(\kappa^2s^2)$. All derivatives in this paragraph refer to $q=0$, i.e. $x=1$. The exact endpoint value and (5) give
$$
 M_\rho(0)=\cos A_n(0)+\rho p R_n
 =1-\varepsilon^2/2+\rho p R_n+O(\kappa^3s^3).
$$
Uniform local convergence of the second derivatives and strict negativity at zero give strict concavity on a fixed neighborhood for large $n$. The localization from (3) now ensures uniqueness and Taylor expansion gives the maximizing $q=b_\rho/c_\rho+O(\kappa^2s^2)$ and the height (1). The ordered spectra are even by parity. This completes the peak comparison.
