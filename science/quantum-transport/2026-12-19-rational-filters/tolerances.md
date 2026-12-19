---
title: "When imperfect resonance matching erases the gain"
date: "19 December 2026"
geometry: margin=1in
fontsize: 11pt
---

**Status.** Proposed asymptotic sensitivity bounds in the two-pole switch
model. This note uses the definitions and hypotheses of the accompanying
two-pole paper. The perturbations below describe a specific coherent
all-pass implementation with sector phase noise. They are not bounds on
arbitrary inelastic loss.

# Two physically different errors

Keep $a=\sqrt{2/3}$ and $\gamma=1/\sqrt3$. Replace the half-widths
$\gamma$ of the two all-pass sectors at $+a$ and $-a$ by
$\gamma+\epsilon$ and $\gamma-\epsilon$, where $|\epsilon|<\gamma$.
The physical resonance half-widths are these numbers times the spectral
scale $w$. Each width is the decay parameter in the scattering amplitude.

Allow in addition a random, energy-independent phase $\phi$ on one
sector relative to the other. Assume $\mathbb E\sin\phi=0$ and
$p=(1-\mathbb E\cos\phi)/2\in[0,1/2]$. We average the transmission
probabilities at fixed states and solve for the probes on those mean
currents. This assumes slow probe response and elastic scattering in each
realization. It excludes energy exchange induced by rapid modulation.
Expanding the complex amplitudes of the paper gives the exact spectrum

$$
 D_\epsilon(x)=((x-a)^2+(\gamma+\epsilon)^2)
               ((x+a)^2+(\gamma-\epsilon)^2),
 \qquad
 W=p+(1-2p)\frac{4(\epsilon x+a\gamma)^2}{D_\epsilon(x)}.
$$

Every phase realization remains reciprocal and lossless. $p$ is a
specific modeled floor. An uncalibrated fringe measurement in a different
interferometer does not determine it.

# Sharp orders of the errors

For a nonvanishing power coefficient, meaning
$\liminf P/\delta^2>0$ under the efficiency constraint, necessarily

$$
 |\epsilon|=O(\sqrt\delta),\qquad p=O(\delta^3).
$$

To prove this, pass to any subsequence and apply the compactness argument
of the two-pole paper. The bias stays in a compact positive range.
In $y=(E-E_0)/\lambda$ the limiting denominator must have degree four
and no real roots. Its four roots stay bounded with nonzero distance
from the real axis. Their real parts are $(c-E_0\pm aw)/\lambda$
and their imaginary parts in modulus are
$(\gamma\pm\epsilon)w/\lambda$. Thus $w/\lambda$ stays bounded above
and below, and $(c-E_0)/\lambda$ stays bounded. On any fixed shell
$1<E-E_0<2$, the entropy contribution from $HC$ is at least a fixed
positive multiple of $p$. Total entropy is $O(\lambda^3)$.
If $|\epsilon|/\sqrt\lambda$ were unbounded, take a subsequence
where it diverges. On that shell $|x|$ is of order $1/\lambda$,
so $|\epsilon x+a\gamma|\ge|\epsilon x|/2$ eventually. The resulting
contribution is at least a constant times $\epsilon^2\lambda^2$,
a contradiction. This also proves necessity when the design is retuned.

## Leading efficiency cost

At fixed $v>0$, set $w=s\lambda$, $c=E_0+t\lambda$ with fixed $s,t>0$,
$\epsilon/\sqrt\delta\to\rho$ and $p/\delta^3\to r$. Define

$$
 M=\frac{4\pi}{3\sqrt3},\quad
 H_0=\int(E-E_0)g\,dE
 =(T_H^2-T_C^2)\left(\frac{\pi^2}6+\frac{v^2}2\right),\quad
 A=kM E_0^3 .
$$

Then for the nearby balanced probes

$$
 \frac{P}{\delta^2}\to 2\eta_C A st,\qquad
 \frac{\lambda I-L}{2\delta^3}
 \to A s(t-t^2-s^2)-4\rho^2s^2E_0^2\log(T_H/T_C)-rH_0.
$$

Strict positivity of the last expression ensures feasibility for all
sufficiently small deficits. Strict negativity rules it out along
this scaling. This proves sufficiency at the stated orders for small
enough prefactors. Equality requires higher-order information.

To see the formulas, first compute the two integrals with both cut links
set to the direct occupation difference $g$. The constant term of
$4(\epsilon x+a\gamma)^2$ contributes the ideal limits by domination
since $D_\epsilon(x)\ge C(1+x^4)$ for small $|\epsilon|$. Put
$u=E-E_0$. The linear term contributes $O(|\epsilon|w^2)$ to current
and $O(|\epsilon|w^3(1+|\log w|))$ to $L$. The quadratic term contributes
$O(\epsilon^2w^2(1+|\log w|))$ to current. These bounds follow by
splitting at $|u|=1$, using $|g|\le C|u|$ inside and exponential
decay outside. For the quadratic term in $L$ use

$$
 \int u g \frac{4\epsilon^2x^2}{D_\epsilon(x)}\,dE
 =4\epsilon^2w^2\int\frac{g}{u}\frac{u^2x^2}{w^2D_\epsilon(x)}\,dE.
$$

The last fraction is bounded and tends to one away from $u=0$.
The remaining integral has a simple exact value. With
$h(z)=e^z/(1+e^z)^2$, Tonelli's theorem gives

$$
 \int\frac gu\,dE
 =\int_{1/T_H}^{1/T_C}\int h(v+\beta u)\,du\,d\beta
 =\log(T_H/T_C).
$$

The constant floor contributes $pH_0$ to $L$ per cut link, by the exact
full-line moment identities. Its current is $-pV$ per link. In the probe
map the constant floor multiplies full-line moment differences. The
remaining spectrum has integral $O(w)$. Thus the map still has
derivative $O(\lambda)$ and lead-pair displacement $O(\lambda^2)$.
The probe shifts are $O(\lambda^2)$. Their influence on $I$ is
$O(\lambda^3)$ and on $L$ is $O(\lambda^4)$, since integrating
$W|u|$ against the exponential envelope for occupation derivatives
costs $O(w^2(1+\epsilon^2|\log w|)+p)$. This justifies the two-link
calculation.

For loading fraction $\ell\delta$, control power $C\delta^3$ and
parasitic hot heat $B\delta^3$, replace $P,Q$ by
$P_{\rm net}=(1-\ell\delta)P-C\delta^3$,
$Q_{\rm total}=Q+B\delta^3$. For the leading efficiency test subtract

$$
 \ell A st+\frac{C/\eta_C+B}{2}
$$

from the right side of the slack formula. This follows by expanding
$[P_{\rm net}-(1-\delta)\eta_C Q_{\rm total}]/(2\eta_C\delta^3)$.
The leading coefficient of power itself is unchanged. These are imposed
budget scalings, with no claim that a physical implementation can meet
them.

# General spectral perturbations within the routing class

There is a separate finite-gap stability estimate requiring no all-pass
model. Use centered moments $z_i=(M_i^{(0)},M_i^{(1)}-E_0M_i^{(0)})$
and Euclidean norm in fixed energy units. On two closed convex moment
balls around the lead states, both within the positive-temperature
domain, let $G(E)$ bound every absolute occupation difference across
the two balls. Let $D(E)$ bound the Euclidean norm of every occupation
gradient in these coordinates in either ball. The balls include the
lead states. Put $b(E)=\sqrt{1+(E-E_0)^2}$ and define

$$
 a=\max_{i=1,2}\int b W_i D\,dE,\qquad
 e=\int b\,|W_1-W_2|\,G\,dE .
$$

Suppose the two balance maps send the product of balls into itself and
$a<1$. In the maximum of the two Euclidean norms the fixed points then
differ by at most $e/(1-a)$. Indeed each map changes by at most $e$
at a fixed pair of states, and its own Lipschitz constant is at most
$a$ because each output depends on only one probe. The cut formula gives

$$
 \|(\Delta I,\Delta L)\|\le 2e+2a\,e/(1-a)=2e/(1-a).
$$

Thus the power error is at most $2Ve/(1-a)$ and the error in
$\lambda I-L$ is at most $2\sqrt{1+\lambda^2}\,e/(1-a)$. This is a
sufficient bound given spectral envelopes over the full thermal range.
A few in-band samples alone do not establish its hypotheses. The
quantity $a$ in this section is a Lipschitz bound, independent of the
pole-split notation used earlier.
