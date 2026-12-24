# A pulse duration proportional to the cube of log degree

24 December 2026 · Candidate lemma

Use the finite passive port, hypotheses and variables of [port.md](port.md), including the decay and regularity of [barrier.md](barrier.md) at the horizon. No assumption on the exterior beyond the sensor is needed. Use a compact interval of scaled carriers $s=\omega/k>\sqrt{U(d)}$, with $\sqrt{U_p}$ in the interior. Write $h=1/k$, $m=\log k$. Below, work uniformly for $s^2\ge U_p-Ah$ in that interval, with $A$ any fixed positive constant.

Freeze $a,b$ as in port.md for each carrier. Use the following drive and recording rule independent of the return time. Put $\sigma=s/m^2$, $L=m^3/s$. On $[-L,L]$ send the unit incident energy version of
$$
  \chi(t/L)\exp(-\sigma^2t^2/2)\exp(-i\omega t),
$$
where $0\le\chi\le1$ is smooth, equal to one on $[-1/2,1/2]$ and supported in $(-1,1)$. The two real quadratures are separate drives. Start from zero, and integrate reflected power throughout the same interval. A time translation makes the start zero. Define $D_k(\omega)$ to be one minus that reflected energy fraction.

Let $\Gamma_k(\nu)$ be the stationary deficit with the local flux frame for the full potential at each frequency separately, as in barrier.md. Use an arbitrary bounded extension between zero and one where that frame is undefined. Then
$$
 D_k(\omega)=
 \int_{\mathbb R}\frac{e^{-t^2}}{\sqrt\pi}
 \Gamma_k\big(\omega(1+ht/m^2)\big)\,dt+O(h/m^2+h^2).              \tag{1}
$$
The energy missed beyond the record is $O_N(h^N)$ for each $N$. These are fixed-background estimates. The average in (1) must be retained. Its difference from the value at the carrier may greatly exceed the signal being measured.

## Local frequency analyticity on the scale $1/m$

For arbitrary large fixed $N$, truncate the exponentially decaying horizon tail at $x_0=d-C_N m$ as in port.md. On a unit real frequency interval around the carrier its reflection coefficient differs by $O_N(h^N)$ from the true one. Outside this interval both are contractions by flux. Use the same frozen settings at all frequencies. The truncated coefficient extends holomorphically with uniformly bounded modulus to $|z-\omega|\le c_N/m$ for some fixed $c_N>0$.

Here is a direct verification. Use the real carrier transfer bounds of port.md on every subinterval of $[x_0,d]$ in the indicated frames $(\sqrt q\,v,hv'/\sqrt q)$, with $q$ evaluated once at the real carrier. In particular $\int dx/q\le C_N' m$. In the original coordinates $(v,hv')$ the change of the first-order matrix is the single entry $-h(z^2-\omega^2)$ at position $(2,1)$. In the fixed frames it has norm at most $C|z-\omega|/q(x)$ for $|z-\omega|\le1$. Duhamel iteration around the real transfer bounds the change in endpoint transfer by $C(\exp(C_N''m|z-\omega|)-1)$ using ordered integrals. Jumps between frame conventions do not create extra terms since each real propagator already connects the appropriate endpoint frames. The left outgoing datum can be taken as $(1,-ihz)$ with no phase at $x_0$. Both this datum and the right port coefficient functionals are bounded and analytic there, varying by $O(h|z-\omega|)$. Indeed the right frame uses $bhz$ near a fixed positive range, so it has a consistent square root. The incoming coefficient at the real carrier is bounded below by flux since $h\omega=s$ is bounded away from zero. Choose $c_N$ small enough to keep the denominator away from zero in the whole disk. This proves the assertion without analyticity of the spacetime in $x$.

## Time tails and the local mismatch

Temporarily omit the cutoff and use the unit Gaussian on the line. Its transform at offset $v=\nu-\omega$ has magnitude $\pi^{-1/4}\sigma^{-1/2}\exp(-v^2/(2\sigma^2))$, extended by that same analytic expression. By contraction the omitted time cutoff, including normalization, costs $O(\exp(-c m^2))$ in output norm. Replacing the multiplier by the truncated one costs $O_N(h^N)$ in that norm by the preceding real bound and Gaussian tails.

In the inverse transform restrict to $|v|\le r=c_N/(3m)$. Omitted spectral tails have $L^2$ cost $O(\exp(-c' m^2))$. For time $t>L$ deform this segment to imaginary part $-r/2$ and include its two vertical sides. On the horizontal side the modulus of the integral is bounded by
$$
 C r\sigma^{-1/2}\exp(r^2/(8\sigma^2)-rt/2).
$$
Its $L^2(t>L)$ norm is superalgebraically small since $rL/2$ is proportional to $c_N m^2$ while the positive term is proportional to $c_N^2 m^2$. Reduce $c_N$ further, uniformly for the compact range of $s$. Each vertical side is bounded by $C\sigma^{-1/2}\exp(-3r^2/(8\sigma^2))/t$ by integrating $\exp(-yt)$ in $0\le y\le r/2$. This too suffices. For negative times reverse the contour. As $N$ is arbitrary, returning to the actual input proves the claimed tail estimate.

Plancherel now gives the full-line Gaussian power average for the true frozen port. For $|\nu-\omega|\le1$, its frame momentum $bh\nu$ differs from $\sqrt{h^2\nu^2-U(d)-h^2V(d)}$ by $O(h|\nu-\omega|+h^2)$. The difference in the real logarithmic derivative correction is bounded by the same order and enters the scaled frame with another factor $h$. Changing the frame by $O(\eta)$ changes the reflection probability by $O(\eta)$ since the incoming amplitude dominates the outgoing one. The Gaussian mean of $|\nu-\omega|$ is $O(\sigma)$. This proves (1), including its error scale.

Only powers are integrated at this boundary. A prescribed passive impedance and angular control are part of the ideal experiment. The result is not a claim about a remote detector that measures unspecified radiation from an astrophysical source.
