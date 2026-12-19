---
title: "The first crossover correction at unbounded mode product"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
---

Use the notation of [the leading proof](leading.md) and [the correction for bounded products](correction.md). Let $\lambda=N\delta\to\infty$, $\delta\downarrow0$. The same expansion holds at unbounded mode product,
$$
 \boxed{\displaystyle P_N(\delta)
   =\delta\Phi(\lambda)+\delta^2 E_\infty+o(\delta^2),\qquad
 E_\infty=\lim_{\lambda\to\infty}
       \mathcal E(v_\lambda,\lambda).}
 \tag{1}
$$
This statement concerns unrestricted switching. It supplies the remaining regime for the two-term power expansion. It does not require $\log\lambda$ to grow slowly compared with $1/\delta$.

In the correction notation put $D(v,p)=T(1-2\alpha/c)+G_1$ and $\tau=cT_H/\Delta=T_C^{-1}$. The limit in (1) exists and equals
$$
 E_\infty=\lim_{v\to\infty,\ p\to C_\infty}\frac{D(v,p)}{\tau}.
 \tag{2}
$$
Indeed $T=\tau p$, $G=T p/C(v)$, and at the scalar maximizer $v_\lambda$ the quantity $L$ is $O(v_\lambda^{-2})$ by the leading stationarity formula and $2L/(3cU)=1-p/C(v_\lambda)$. Therefore $B=O(L/v_\lambda)$, $B_1=O(L)$ and $J=O(v_\lambda^3e^{-v_\lambda})$. The factor $p/(G+B)$ tends to $1/\tau$. The functions $\alpha,G_1$ have finite limits by their explicit expressions. Substitution in (2) gives, with $r=T_C/T_H$,
$$
 E_\infty=C_\infty\frac{r^2-4r-1}{2r(1+r)}.
$$

## 1. Upper bound

It suffices to treat $p=P/\delta\ge\Phi(\lambda)-C_0\delta$ for a fixed sufficiently large constant $C_0$. The leading proof implies $p\to C_\infty$ and $v\to\infty$. Both contacts are sharp in (5) of that proof up to $o(\delta^2)$, since the sum of their leading bounds already equals the entire available entropy to that accuracy. In the local coordinates $x_H$ and $x_C$, respectively,
$$
 x_A-x_H=\delta h(E)+o(\delta),\qquad x_C-x_B=\delta k(E)+o(\delta)
 \tag{3}
$$
in the two affine coefficients. To see this, repeat the contact square argument in Section 1 of the correction proof. The weighted outgoing particle and logit moments, oriented to the right, are $(I,vI)+o(\delta)$ by (3) of the leading proof. The affine functions $h,k$ have bounded coefficients in the local lead coordinates and converge there to nonzero linear functions. Hence the transmission-weighted Gram matrices on fixed local intervals have uniformly positive least eigenvalue. The square estimate gives (3).

The estimate using $\int x_A j_{AB}$ at the end of Section 3 of the leading proof holds without any boundedness assumption on $\lambda$. Retain the sharper tail there. The common logit at crossing is $v+O(\delta v)$ by (3). The test with $t=\epsilon/\delta$ and fixed sufficiently small $\epsilon$ therefore gives
$$
 1\lesssim \lambda v^3\exp[-v+C\delta v].
 \tag{4}
$$
In particular $v=O(\log\lambda)=O(v_\lambda)$. The sharper exponential follows since the entire logit segment on the test interval differs from $v$ by $O(\delta v)$.

Use the price identity (5) of the correction proof, temporarily replacing $L$ there by any $0\le L'\le C v$. The ordinary contact maximum expansion (6) there remains uniform with remainder $O(\delta^4)$, by local lead coordinates and bounded coefficients of $h,k$. Each of $HC,HB,AC$ can pay positively only on $|E-U|=O(\delta v)$. Indeed its slope gap is bounded away from zero, the logit difference at $U$ is $O(\delta v)$ and the price is $O(\delta(v+|E-U|))$. On that interval the two logits are $v+O(\delta v)$ by (3). Thus the three total positive contributions cost at most
$$
 O\left(\delta^3 v^3 e^{-v+C\delta v}\right)=o(\delta^3).
$$
We may also allow all $N$ internal channels without subtracting displaced ordinary contacts for this upper bound.

If $\delta v$ stays bounded below on a subsequence, use $L'=0$ to obtain
$$
 G-T\le\delta D(v,p)+o(\delta).
$$
Hence $p\le C(v)+\delta E_\infty+o(\delta)$ by convexity of $G-T$, whose derivative at $C(v)$ is $\tau$. Since $v_\lambda\gtrsim v\gtrsim1/\delta$, the leading expansion gives $C_\infty-\Phi(\lambda)=O(v_\lambda^{-2})=o(\delta)$. This proves the desired upper bound in this case.

In the other case $\delta v\to0$, take $L'=L=\sqrt{2c p/(V\lambda g(v))}$. By (4), $L=O(v)$. Over the profitable internal region $0<d_{AB}<\delta L$, the slope is $c+O(\delta)$ and the mean density is $g(v)(1+O(\delta v))$, since $|(\log g)'|\le1$. Thus
$$
 N\int[S_{AB}]_+=\delta^2 B(1+O(\delta v)),
$$
and the price identity gives
$$
 G+2B-T\le \delta D(v,p)+O(\delta v B)+o(\delta). \tag{5}
$$
Absorb the $O(\delta v B)$ term first. Since $G=T p/C(v)$, $C(v)\le C_\infty$, and $p\ge\Phi(\lambda)-C_0\delta$, this shows
$$
 B=O(\delta+v_\lambda^{-2}),\qquad
 L=O(v\delta+v/v_\lambda^2)=o(1).
$$
In particular $\delta v B=o(\delta)$. The convex left side of (5) vanishes at $p(v,\lambda)$, with derivative tending to $\tau$, since $p\to C_\infty$ and $L=o(1)$ imply $p(v,\lambda)\to C_\infty$. Indeed at any fixed positive power the square-root term of the scalar equation tends to zero. The supporting tangent now gives $p\le p(v,\lambda)+\delta E_\infty+o(\delta)$ and hence the desired upper bound. Subsequences cover all escapes.

## 2. Exact lower construction

Take
$$
 v=\min(v_\lambda,\delta^{-2/3}),\qquad p_0=p(v,\lambda).
$$
Then $v\to\infty$, $\delta v\to0$, $L(v,\lambda,p_0)=o(1)$ and $p_0=\Phi(\lambda)+o(\delta)$. For the clipped case note that $v g(v)$ is decreasing at large $v$ and $p_0\le\Phi$, so $L(v,\lambda,p_0)\le L(v_\lambda,\lambda,\Phi)=O(v_\lambda^{-2})$. Therefore $1-p_0/C(v)=O(L/v)$ and $C_\infty-p_0=O(v^{-2})=o(\delta)$ if the clip is active.

Fix $\epsilon>0$ and take $p=p_0+\delta(E_\infty-\epsilon)$, $I=\delta p/V$ and $Q=UI/(1-\delta)$. Use the exact all-energy contact states and one mode at each probe as in Section 4 of the leading proof. The logit gaps are now $\delta h,\delta k$ plus $O(\delta^2)$ in their local affine coefficients. This follows by expanding the explicit temperatures and potentials, since $I,Q=O(\delta)$ and $vI=O(\delta)$. The contact scores agree with their integrated maxima to $O(\delta^4)$ by the Taylor estimate underlying (6) of the correction proof.

Let $s=d_{AB}(Q/I)$ be the logit gap at the required mean energy. Since $d_{AB}$ is affine, $I s$ is the internal entropy required by the target moments. In fact accounting for the two contact scores as in (5) of the correction proof with $L'=0$ gives
$$
 I s=\delta^2(T-G)+\delta^3 D(v,p)+O(\delta^4). \tag{6}
$$
This identity uses only the prescribed moments. It holds before any internal windows have been chosen.

Reserve $N-1$ internal channels. Starting from the crossing, use full transmission on $0<d_{AB}<w$ until the total particle current is $I$. On an interval of twice the predicted gap $\delta L$, where $L=L(v,\lambda,p)=o(1)$, the mean Fermi density is $g(v)(1+O(\delta v))$ and the slope is $c+O(\delta)$. Thus the required $w$ exists by continuity and
$$
 w=\delta L(1+O(\delta v+1/N)),\qquad
 \sigma_{\rm band}=2\delta^2 B(1+O(\delta v+1/N))
                 =2\delta^2 B+o(\delta^3).
$$
The last statement uses $vB=O(L)=o(1)$ and $1/N=o(\delta)$.

Now $G+2B-T$ as a function of $p$ vanishes at $p_0$, has derivative tending to $\tau$ there, and has bounded second derivative near it. Equation (6) gives
$$
 I s-\sigma_{\rm band}=\delta^3(\tau\epsilon+o(1))>0.
$$
Also $s=O(\delta L+\delta^2 v)=o(1)$. Increase the band endpoint until the mean logit gap equals $s$. This is possible because the mean increases continuously from $\sigma_{\rm band}/I$ and, at endpoint $2s$, is $(4/3+o(1))s$ by the same mean-density estimate. Thin transmission by a common factor to restore current $I$. The affine gap then forces the mean energy to be exactly $Q/I$. This realizes the target with disjoint swaps and exact balances. Letting $\epsilon\downarrow0$ proves (1).
