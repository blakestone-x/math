---
title: "The geometry of optimal rational energy windows"
subtitle: "Resonance locations, reciprocal interlacing and the limiting edge"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
colorlinks: true
---

**AI-assisted research draft for independent review.** For the reciprocal thermoelectric switch, the scalar optimal power fraction is known in this project as a function of rational order $n$. Here we ask where an optimal filter puts its real transmission extrema and complex resonances. The proposed answer gives an exact analytic indexing of every resonance, proves that all lie strictly inside the circle through the real half-transmission points and describes the exponential scale of the narrowest resonance.

![](geometry.png)

The plot shows numerical profiles and conjugates of the lower resonances. The dashed arc has radius one in the normalized energy coordinate. The edge scale is $\kappa\sim16\exp(-\pi\sqrt{n/2})$. The closest pole is asymptotically at distance $1.32702\,\kappa$ from the real axis. Some poles overlap at this plot scale. The locations through order 20 also have independent integer certificates with disk radii $10^{-15}$.

The four parts use local equation numbering. They treat real extrema, complex asymptotics, exact pole indexing, and finally the strict disk bound and its consequences, including an endpoint evaluation. A closing section describes the finite certificates. The analytic results depend on previous work on this optimizer. They make no claim about attainability in a specific material.

\newpage

# Normalization and inputs

The [preceding elliptic study](../2026-12-19-elliptic/README.md) considers real rational probabilities $0\le W\le1$ of degrees at most $2n$ with positive integral $M_0$ and finite second moment. Write $\sigma$ for the standard deviation of $W/M_0$. The optimizer of $M_0/(2\sqrt3\,\sigma)$ has an even normalization with mean zero and $\sqrt3\sigma=1$. For each integer $n\ge2$ take that normalization and put
$$
 W=\frac{Q^2}{P^2+Q^2},\quad R=1-2W,\quad
 \Delta\Delta^\#=P^2+Q^2,\qquad
 \Delta^\#(z)=\overline{\Delta(\bar z)}.
$$
Here $P$ is monic of degree $n$ with parity $n$, $Q$ is even of degree $2\lfloor n/2\rfloor-2$ and $Q(0)>0$. All roots of $P,Q$ are real and simple, with $P$ roots inside $(-1,1)$ and $Q$ roots outside $[-1,1]$. The monic factor $\Delta$ has only lower half-plane zeros. In the commuting switch the scattering determinant is $(\Delta^\#/\Delta)^2$. The scalar power fraction is $R_n=M_0/2$. Under a physical rescaling the pole locations and widths must be transformed by the same affine map as the profile.

Use $K(m)=\int_0^{\pi/2}(1-m\sin^2 u)^{-1/2}du$, with $m$ the squared modulus. Write $s=\pi\sqrt{n/2}$. For $K(1-m_0)/K(m_0)=s/\pi$, $0<m_0\le1/2$, the [height result](../2026-12-19-elliptic/height.md) gives
$$
 \kappa=\frac{4m_0\sqrt{1-m_0}}{(2-m_0)^2},\quad
 B=z^2-1,\quad
 \kappa\sin t(x)=B(x)\frac{2P(x)Q(x)}{P(x)^2+Q(x)^2}.
$$
Here $T(x)=e^{it(x)}=\lambda\Delta^\#(x)/\Delta(x)$, $\lambda=e^{i(n-1)\pi/2}$, and $t$ is strictly increasing, with $t(0)=-(n+1)\pi/2$, $t(1)=0$, $t(+\infty)=(n-1)\pi/2$. In the first quadrant the height result defines $\Psi$ as the integral of $du/(iy)$ from $(1,B)$ to $(T,TBR)$ on the curve
$$
 y^2=B^2u^2+\kappa^2(u^2-1)^2/4
$$
using the continuation specified there. Its analytic continuation, real and imaginary boundary values and period relation are inputs throughout. For $x>0$, $x\ne a=\sqrt{1-\kappa}$, the [inversion formula](../2026-12-19-elliptic/consequences.md) gives
$$
 \operatorname{Re}\Psi(x)=\frac2{\pi x}\left[
 \operatorname{PV}\int_0^a\frac{u^2p(u)}{u^2-x^2}\,du-
 \int_0^\infty\frac{v^2q(v)}{v^2+x^2}\,dv\right],
$$
where $p(u)=-2K(1-\kappa^2/(1-u^2)^2)/(1-u^2)$ for $0<u<a$ and zero above $a$, while $q(v)=-(n-1)K(\kappa^2/(1+v^2)^2)/(1+v^2)$. Their integrals on the positive axis agree. The previous [power proof](../2026-12-19-elliptic/optimum.md) gives $1-R_n\sim48s e^{-2s}$.
