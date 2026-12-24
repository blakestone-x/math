# A local drive and power measurement with a predetermined duration

Candidate lemma · 24 December 2026

## Experiment

Work in fixed length and time units on $-\infty<x\le d$. Use the real master equation
$$
 u_{tt}-u_{xx}+P_h u=0,\qquad
 P_h=h^{-2}U+V,\qquad U=J^2,\qquad h=1/k.
$$
Assume smooth real coefficients with $U,V$ and their first two derivatives exponentially decaying at the horizon $x\to-\infty$. Assume $P_h\ge0$ for sufficiently small $h$. For example this holds if $U>0$ and $V/U$ is bounded below, including the massive and massless scalar cases with a Schwarzschild inner end and a fixed regular compact intervening region. Assume $U$ has a unique global maximum $U_p>0$ at an interior point $x_p$ with $U''(x_p)<0$, $U(d)<U_p$ and $U'(d)\le0$.

Use a positive carrier $\omega$ with $E=h^2\omega^2=U_p+h\lambda$, $|\lambda|\le A$ for any fixed $A$. Define $p=\sqrt{E-U}$ near the detector and **freeze**
$$
 a=p'(d)/(2p(d)),\qquad b=p(d)/(h\omega)
$$
for the whole run, prime denoting spatial derivative. These use the local optical data, independent of $V$. With zero past data, impose and read
$$
 u_x+a u+b u_t=2b g,\qquad y=u_t-g\qquad (x=d).
$$
This requires a controllable spherical boundary, or equivalent control of the selected mode. The reading is reflected power in this calibrated port. Raw field intensity at one point does not supply it.

At frequency $\omega$ in the convention $\exp(-i\omega t)$ let $v$ solve the stationary equation purely inward at the horizon. Define
$$
 c_\pm=\tfrac12\left(\sqrt{p(d)}\,v(d)\ \pm\
                  \frac{h(v'(d)+a v(d))}{i\sqrt{p(d)}}\right).
$$
Then $|c_+|^2-|c_-|^2=h\operatorname{Im}(\bar v v')<0$. Substitution gives the harmonic ratio $y/g=c_+/c_-=r_h(\omega)$. The stationary absorbed fraction is $\mathcal T_h=1-|r_h|^2$. Replacing $p^2$ by $E-U-h^2V$ also in the derivative changes the frame and probability by $O(h^2)$ for bounded $\lambda$. In contrast, dropping $a$ generally changes the frame by $O(h)$, which can compete with the desired effect.

For a fixed real $\chi\in C_c^\infty(0,1)$ with unit $L^2$ norm drive with $g(t)=L^{-1/2}\chi(t/L)e^{-i\omega t}$, implemented by two real trials whose powers are summed. Set $L=h^{-2}$. The claim is
$$
 \left\|y-r_h(\omega)g\right\|_{L^2(0,L)}
       =O_A(h^2\log(1/h)),\qquad
 1-\int_0^L |y|^2dt=\mathcal T_h+O_A(h^2\log(1/h)).
$$
The uncollected reflected energy after $L$ is $O_A(h^4\log^2(1/h))$. These estimates require no arrival-time estimate or fitting of a late tail. Duration grows with angular degree. The estimates also apply uniformly on $E\ge U_p-Ah$ for the fixed background.

## Passivity and real frequencies

Use
$$
 \mathscr E(t)=\tfrac12\int_{-\infty}^d
     (|u_t|^2+|u_x|^2+P_h|u|^2)\,dx+\tfrac a2 |u(d)|^2 .
$$
Integration by parts gives $\mathscr E'=b(|g|^2-|y|^2)$ since $u_x+a u=b(g-y)$ at $d$. Energy is nonnegative since $a\ge0$ and $P_h\ge0$. Finite propagation removes the horizon boundary at every finite time. For existence use the two characteristic equations for $u_t\pm u_x$ with source $-P_hu$, integrating $u_t$ for $u$. At $d$ the inward characteristic $u_t+u_x$ equals $[(1-b)(u_t-u_x)+4bg-2au]/(1+b)$. Integrating on short strips gives a contraction after expressing the outward trace by the interior source and previous slice. Indeed each dependence on the unknowns then has a time integration and coefficients bounded at fixed $h$. Iteration gives causal solutions up to any finite time, smooth by differentiating in time and using the equation. Thus $\|y\|_2\le\|g\|_2$ on the full time line with both traces zero before the experiment.

The real-frequency relation is
$$
 \widehat y(\nu)=r_h^{a,b}(\nu)\widehat g(\nu),
$$
where $r_h^{a,b}$ uses the **same** $a,b$ and substitutes $b h\nu$ for $p(d)$ in the amplitude formula at frequency $\nu>0$. Use conjugation at negative frequency. To see this, Laplace transform with factor $e^{izt}$, $\operatorname{Im}z>0$. Indeed $u_t,u_x$ have bounded slice norms and $\|u\|_2$ grows at most linearly. The transformed field is the square-integrable inward solution of $v''+(z^2-P_h)v=0$ up to a factor. The normalized horizon solution is $v=e^{-izx}m$ with
$$
 m(x)=1+\int_{-\infty}^x
       \frac{e^{2iz(x-s)}-1}{2iz}P_h(s)m(s)\,ds .
$$
For fixed $h$ the integrable tail gives convergence of the successive integral series and continuity through every real $\nu\ne0$ for $m,m'$ at $d$. Uniqueness up to scale follows from the constant Wronskian and square integrability of both functions and derivatives at the horizon. No nonzero decaying homogeneous boundary mode exists in the upper half-plane by the energy identity applied to $e^{-izt}v$, with the vanishing boundary term at the horizon following from exponential decay. On the real axis the incoming denominator is nonzero by flux. Passing to the limit on compact intervals away from zero and using $L^2$ convergence of the damped traces gives the relation almost everywhere. The multiplier has modulus at most one even outside the useful frequency window.

## Frequency variation through the barrier

Let $|\nu-\omega|\le1$, $E_\nu=h^2\nu^2$, $\lambda_\nu=(E_\nu-U_p)/h$. For small $h$ we have $E_\nu\ge U_p-A'h$ for some fixed $A'$ (also when the carrier ranges higher). Take $x_0=d-C_0\log(1/h)$. Replace $P_h$ by zero to its left, matching the function and derivative at $x_0$. Given $M>0$ choose $C_0$ so large that $\nu^{-1}\int_{-\infty}^{x_0}|P_h|\,dx=O(h^M)$. The integral equation and its derivative then imply that the true incoming Cauchy vector at $x_0$ differs from the free one by relative $O(h^M)$ in the frame $(\sqrt{h\nu}\,v,hv'/\sqrt{h\nu})$. Normalize to unit inward flux and omit the common plane phase there. This is a comparison of stationary coefficients only.

Here are uniform transfer details. At each point use the scaled vector $(\sqrt q\,v,hv'/\sqrt q)$ with positive local weight $q$. On $|x-x_p|\ge B\sqrt h$ set $q=\sqrt{E_\nu-U(x)}$ with $B$ sufficiently large. In the middle use $q=\sqrt h$ when $E_\nu\le U_p+h$. The weights at the two joins are comparable with constants depending on $A',B$. The middle interval in $(x-x_p)/\sqrt h$ has bounded length and the scaled system has bounded coefficients, hence bounded transfer. For $E_\nu>U_p+h$ use $q=\sqrt{E_\nu-U}$ everywhere.

On the allowed pieces the two columns $q^{-1/2}\exp(\pm i\int q\,dx/h)$ and their $h$-scaled derivatives form a uniformly conditioned frame in the scaled vector since $h|q'|/q^2$ is bounded. Their determinant in unscaled variables is $2i$ up to sign. Substitution bounds the integral of the variation-of-constants matrix norm by
$$
 C h\int\left(\frac{|q''|}{q^2}+\frac{|q'|^2}{q^3}+\frac{|V|}{q}\right)dx .
$$
Near the maximum, $q^2\gtrsim (x-x_p)^2+h$ on those pieces, $|q'|\lesssim1$ and $|q''|\lesssim1/q$. The displayed integral with its $h$ factor is bounded. Away from the maximum use the fixed positive separation and exponential tails. Thus every subinterval transfer between the indicated endpoint frames is bounded by Gronwall. The endpoint $x_0$ frame is comparable to the free frame and at $d$ the frozen port frame has bounded change of coordinates. In particular the real reflection ratio differs from the truncated one by $O(h^M)$ because the incoming coefficient for unit inward flux has magnitude at least one.

Differentiate the **unscaled** propagator for $(v,hv')$ in $\lambda_\nu$. Duhamel's formula inserts the matrix with sole nonzero entry $-1$ at position $(2,1)$. In the local frames at the insertion this costs $1/q$. Consequently the derivative contribution in $\nu$ is bounded by
$$
 C(2h\nu)\int_{x_0}^d dx/q(x)=O(\log(1/h)).
$$
The near-maximum integral grows at most logarithmically for bounded $E_\nu$, and for $E_\nu\ge 2U_p$ use $q\gtrsim h\nu$ everywhere. Derivatives of the initial free normalization and final frozen port frame cost $O(1/\nu)$ in their own coordinates. There is no derivative of the interior frame or its joins in this argument. Flux again bounds the denominator in the reflection ratio away from zero. We have proved
$$
 |r_h^{a,b}(\nu)-r_h(\omega)|
   \le C|\nu-\omega|\log(1/h)+C_M h^M .
$$

## Pulse and power

In the unitary Fourier convention with positive exponent the input is $\sqrt L\,\widehat\chi(L(\nu-\omega))$. Its first frequency-offset moment in $L^2$ is $\|\chi'\|_2/L$, and its $L^2$ tail outside the unit interval about $\omega$ is $O_M(L^{-M})$. Plancherel, the last estimate and off-window passivity give the claimed norm estimate on the **full line** with $M\ge3$. Restriction, Cauchy–Schwarz and the exact support of $g$ give the power and tail assertions. The finite-record deficit includes stored energy. Its interpretation as absorbed fraction is justified to the displayed order by comparison to stationary flux.

For each fixed $h$ the finite-record deficit is continuous in the positive carrier on the propagating port range by continuous dependence in the boundary equations. Uniform $o(h)$ accuracy transfers any bracketing by stationary values separated from one-half by fixed multiples of $h$. It need not imply that a finite-pulse curve is strictly monotone.
