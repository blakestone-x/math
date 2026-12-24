# One massive test field, two power thresholds and the area

24 December 2026 · Candidate theorem

## Hypotheses

Fix one smooth static spherical black hole exterior
$$
 g=N^2(-dt^2+dx^2)+R^2d\Omega^2,\qquad U=N^2/R^2,
$$
in fixed units with $G=c=\hbar=1$. Use a known local spherical port at $x=d$, with $U'(d)\le0$, and a regular inner Schwarzschild vacuum of mass $m_b>0$ extending from the horizon to **strictly beyond** $R=3m_b$. Inside that vacuum $N=c\sqrt{1-2m_b/R}$ and $R'=c(1-2m_b/R)$ for an unknown constant $c>0$. Require the orbit $R_p=3m_b$ to give the unique highest value $U_p$ on $(-\infty,d]$ and to lie strictly inside the detector radius. Other extrema strictly lower than this one cause no difficulty. In the port problem nothing beyond $d$ is used. For incidence from infinity instead impose the two infinite-end hypotheses of [barrier.md](barrier.md) and the same unique highest peak on the full line.

Probe with **one** neutral minimally coupled test scalar of fixed known mass $\mu>0$. There is no direct material coupling or backreaction. The radial variable $u=R\Phi_{\ell m}$ for a Klein–Gordon harmonic satisfies
$$
 u_{tt}-u_{xx}+(k^2 U+V)u=0,\qquad
 k=\sqrt{\ell(\ell+1)},\quad V=R''/R+\mu^2 N^2.
$$
Indeed in the covariant equation the radial divergence is $R^{-2}\partial_x(R^2\partial_x\Phi)$ after multiplication by $N^2$. At the finite port the stated regularity and Schwarzschild end imply all bounds on the potentials needed below, including nonnegativity of $k^2U+V$ for large $k$. The port needs local $U,U'$ and control of this master variable. There is no use of ray travel times, a reference gravitational waveform or relative phase between species.

## Experiments and estimator

Let $h=1/k$, carrier frequency $\omega>0$, $s=\omega/k$, $B=\omega^2$. Choose one of three experiments.

1. Stationary incoming partial waves, measuring the power deficit $1-|r|^2$ in a flux-normalized frame at infinity or the first derivative corrected local frame of barrier.md.
2. A finite run at the passive boundary of [port.md](port.md), duration $k^2$ in fixed units, with the energy of the reflected drive integrated on that same interval. Use the carrier-dependent impedance specified there, frozen for that trial.
3. The shortened driven experiment of [short-record.md](short-record.md), duration $2(\log k)^3/s$ per trial, with the same recording interval as the drive. Use both real quadratures and the given smooth window. The required numerical reference includes spectral averaging.

For a scan over $s$ on any fixed compact interval $[s_-,s_+]$ with
$\sqrt{U(d)}<s_-<\sqrt{U_p}<s_+$ (at infinity use $0<s_-<\sqrt{U_p}$), define $B_k$ as the **highest** half-power crossing, expressed as a squared frequency. Choosing a coarse bracket is part of the protocol. Only normalized return energies enter the search. Each trial starts from rest. This ideal continuous definition has a finite sampling version below.

Compute numbers $A_k$ once using a **numerical reference**, a massless minimally coupled scalar on Schwarzschild with mass $1/\sqrt{27}$ in the reference units. Its peak value is one. Let $\Gamma_k^*(\omega)$ be its stationary flux deficit, either at infinity or with the calibrated local split at a fixed point outside the maximum. For 1 and 2, $A_k$ is the squared frequency of its half-power crossing near the maximum. For 3, use the crossing of
$$
 \mathcal F_k^*(A)=\int_{\mathbb R}\pi^{-1/2}e^{-t^2}
 \Gamma_k^*\big(\sqrt A(1+ht/(\log k)^2)\big)\,dt                    \tag{1}
$$
instead. One may truncate to $|t|\le\log k$ without renormalizing in (1), and use that convention to define the root uniquely near the peak. In 1 and 2 write $\mathcal F_k^*(A)=\Gamma_k^*(\sqrt A)$. No massless field has to be sent into the unknown system.

The assertion is
$$
 \boxed{ B_k=U_p A_k+\mu^2 N_p^2+o(1),\qquad N_p=N(x_p). }         \tag{2}
$$
In particular choose $\ell' = 2\ell$ and use the corresponding $k'$. Form
$$
 S=\frac{B_{k'}-B_k}{A_{k'}-A_k},\qquad
 C=B_k-S A_k,\qquad
 \mathcal A_{\rm est}=\frac{16\pi C}{9\mu^2 S}.
$$
Then $S\to U_p$, $C\to\mu^2 N_p^2$, and $\mathcal A_{\rm est}\to16\pi m_b^2=A_H$. The input is one power threshold per degree, each located by a frequency search. Two individual pulse energies alone are not the stipulated measurements. An arbitrarily long degree sequence, with two separated degrees used for each estimate, is allowed. A constant change of the time unit scales $S,C$ equally. The ratio recovers an area in the units set by the known mass.

## Proof of the calibration

Let $y=\sqrt{U_p}(x-x_p)$ and $r=R/m_b$. In the vacuum $U_p=c^2/(27m_b^2)$ and
$$
 dr/dy=\sqrt{27}(1-2/r),\qquad
 U/U_p=27(1-2/r)/r^2,\qquad
 (R''/R)/U_p=(2/r)U/U_p .
$$
Thus the massless radial potential in $y$ coincides **exactly** on a fixed open neighborhood of zero with that in the computed reference. The maximum is nondegenerate by the displayed profile. For the actual geometry momentarily set $\mu=0$ as a mathematical comparison. Its flux deficit at $B$ agrees with $\mathcal F_k^*(B/U_p)$ in the unsmoothed convention up to $O(h^2)$ on bounded $\lambda=h(B-k^2U_p)$, by locality in barrier.md. The flux ratio is unchanged by the coordinate dilation since both fluxes acquire the same factor.

Write $\Gamma_k$ for the actual massive stationary deficit as a function of frequency, $W_p=\mu^2N_p^2$ and $L(\lambda)=(1+\exp(-\pi\lambda/\sqrt a))^{-1}$ with $a=-U''(x_p)/2$. Apply the differentiated transition estimate of barrier.md to $W=\mu^2N^2$. Uniformly for bounded $\lambda$,
$$
 \Gamma_k(\sqrt B)=\Gamma_k^*(\sqrt{B/U_p})
                          -h W_p L'(\lambda)+o(h).                \tag{3}
$$
Only the local power frame is used for this comparison if the right side of the spacetime has been cut at the detector. No derivative of the locality error is needed. The calculated reference, as a function of $\lambda$ via $A=(k^2U_p+k\lambda)/U_p$, converges in $C^1$ on compact sets to $L(\lambda)$ by the same theorem and the coordinate scaling.

In experiment 2 the power error relative to (3) is $o(h)$ by port.md. In experiment 3 average (3) as specified in short-record.md. On $|t|\le\log k$ the frequency offsets are $O(1/\log k)$, so the offsets in $\lambda$ also tend to zero uniformly. Moreover the derivative of the shifted $\lambda$ in the central $\lambda$ is $(1+ht/(\log k)^2)^2$. The discarded tails are smaller than any power of $h$ in value. Consequently in every case the measured deficit satisfies
$$
 D_k(\sqrt B)=\mathcal F_k^*(B/U_p)-hW_p L'(\lambda)+o(h),          \tag{4}
$$
and the chosen reference on the right still converges in $C^1_\lambda$ to $L$. The relative bandwidth in (1) is crucial. Equal absolute bandwidths in the two coordinate systems would in general correspond to different smoothing.

Since $L(0)=1/2$ and $L'(0)>0$, the reference crossing has $A_k=k^2+o(k)$. In particular $A_{k'}/A_k\to4$. Put $\lambda_* = h U_p (A_k-k^2)=o(1)$. At $B=U_p A_k+W_p\pm\epsilon$ the values in (4) differ from $1/2$ by $\pm h\epsilon L'(0)+o(h)$ for every fixed $\epsilon>0$. Continuity gives a crossing between. Every crossing at bounded $\lambda$ has $\lambda\to0$, and the mean value theorem applied to the reference in (4) gives (2) for each. Finally the slope error from fitting two points is $o(k^{-2})$, hence the intercept error is $o(1)$. Numerical reference errors $o(1)$ in $A_k$ also suffice.

## Why a search from above finds the right branch

For $E=s^2\ge U_p+Ah$ with $A$ sufficiently large, $p^2=E-U-h^2V$ is strictly positive. Put $\Delta=E-U_p$. The variation matrix estimate in barrier.md gives
$$
 Ch\int(|p''|/p^2+|p'|^2/p^3)\,dx\le C h/\Delta+C h .
$$
Near the peak this follows from $p^2\gtrsim\Delta+|x-x_p|^2$, $|p'|\le C$, $|p''|\le C/p$. Away from it the gap is fixed and the required derivatives are integrable. The transfer in the traveling bases is therefore close to identity for large $A$, with arbitrarily small reflected amplitude by taking $A$ large and then $h$ small. This puts the deficit strictly above $1/2$ by a fixed margin. For the finite records use port.md or the same average as in (1), keeping a margin by doubling $A$. The omitted frequencies have negligible weight. This rules out a higher extraneous crossing anywhere in the scan. There is no assumption of global monotonicity below the transition.

A finite version uses a grid of spacing at most $h$ in **squared frequency** across the bracket and picks the largest grid value whose recorded deficit is at most $1/2$. By the fixed margins above, the uniform expansion on bounded $\lambda$, and strict reference derivative in a fixed neighborhood of zero, this value obeys (2) even with uniform $o(h)$ errors in the deficits. In detail, no grid value above the predicted crossing by any fixed $\epsilon>0$ qualifies, and every grid value between $\epsilon/2$ and $\epsilon$ below it qualifies eventually. This crude construction can require order $k^3$ separate trials on an evenly spaced grid. The short duration is per trial. A coarse scan in frequency from above and refinement of a sign bracket are natural alternatives. No total observing-time bound independent of $k$ is implied.

## Resolution and scope

The signal separating different intercepts at the transition is of order $1/k$ in power. For fixed distinct candidate geometries with a common $U_p$ and different $N_p$, (4) gives a difference $-h\mu^2\Delta(N_p^2)L'(\lambda)+o(h)$ throughout bounded $\lambda$. Consequently errors of order $h$ with sufficiently large constant can obscure the scale in those readings. Subtracting two nearly equal large numbers is intrinsic to the intercept. This proof has no uniform error estimate over arbitrarily many material shells.

The area conversion uses the connected inner vacuum. For example, consider a smooth static distribution of massive collisionless particles with compact phase support outside a black hole, satisfying the Einstein–Vlasov equations. The inner vacuum is Schwarzschild. If the population is nonempty, let $r_1$ be the smallest radius in its support. A timelike particle trajectory through such a point has zero radial velocity and nonnegative radial acceleration, since the closed support is invariant. In the boundary vacuum, the timelike radial equation with finite squared specific angular momentum $L$ gives
$$
 0\le -m_b/r_1^2+L/r_1^3-3m_b L/r_1^4,
 \qquad r_1>3m_b .
$$
Thus the inner photon orbit lies in vacuum. If there is only one photon orbit and the detector is outside it, the vacuum condition used here holds. A single maximum **alone** does not suffice for general matter, as [the counterexample](hidden-power.md) shows. For two species of distinct known squared masses, the simpler equal-power difference in barrier.md gives $(\mu_1^2-\mu_0^2)N_p^2$ even without a vacuum template. Combined with $U_p$ this identifies the orbit area, which is not generally a horizon observable.
