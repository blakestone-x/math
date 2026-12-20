# An incompatibility between periodic passivity and stable Fermi feedback

## 1. Result and scope

Suppose a time-dependent reservoir is modeled by an independently prepared one-channel covariance, followed by a fixed causal scattering operator. Use the local particle and energy fluxes of [the thermal clock proof](thermal_clock.md), that is, the diagonal and the symmetric first energy derivative of the incident minus outgoing kernel. There is no detector delay in this note.

**Proposed theorem.** Under the assumptions below, the following two requirements are incompatible.

1. For every smooth periodic drive of the reservoir near equilibrium and every fixed passive one-port rational inner filter, the measured Clausius expression is nonnegative.
2. On connecting that source as a floating probe through a constant reciprocal swap to an identical fixed lead, the linearized instantaneous flat-inventory feedback has no growing real exponential mode for some positive finite density.

It suffices in the first test to use arbitrarily small sinusoidal variations of chemical potential and temperature, using rational approximations of pure delays and a single passive pole at variable detuning. The obstruction is a forced term in the **incident energy response**. In normalized units at $\mu=0,T=1$ the first test requires the temperature-to-energy response to be exactly
$$
                     c-\frac{1}{48\pi^2}\frac{d^2}{dt^2},
                       \qquad c=\pi^2/3 .                       \tag{1}
$$
The same term appeared in [the thermal clock calculation](thermal_clock.md), Section 6, where it was computed from a particular preparation. Here it is forced by the sign test and chemical phase covariance, without specifying the temperature prescription.

This is a restriction on effective feedback models. The test includes externally imposed time-dependent temperatures and potentials and omits additional preparation or driving costs. It is stronger than requiring a sign only on autonomous cycles. The result uses instantaneous local fluxes and the unmodified flat inventory as stated. It does not exclude models with different storage, measurements, spectral domains or injection laws.

## 2. Assumptions on the source

Use $h=1$ and Fourier convention $e^{-2\pi i E t}$ for a wave of energy $E$. The source rule is independent of the subsequent scatterer. At $\mu=0,T=1$ its stationary frequency occupation is $F(E)=(1+e^E)^{-1}$. Chemical potential acts by the usual multiplication on the time axis,
$$
                    M_\mu(t)=\exp\left(-2\pi i\int_0^t\mu(r)\,dr\right)
$$
on the left of the covariance, and by its conjugate on the right. Only this rule for the derivative at fixed temperature one is needed. No analogous rule is assumed for temperature.

At each ordinary temporal frequency $q>0$ use real input perturbations with small parameter $a$ and arbitrary complex amplitudes $m,b$,
$$
 \mu(t)=2a\Re(m e^{-2\pi iqt}),\qquad
 T(t)=1+2a\Re(b e^{-2\pi iqt}).
$$
Assume the covariance response is linear and time-translation invariant at this equilibrium. In the harmonic $e^{-2\pi iqt}$, write its first variation from frequency $y-q/2$ to frequency $y+q/2$ as
$$
                C_1(y)=m w_q(y)+b\,r_q(y).
$$
Precisely, the corresponding kernel term is
$$
      \int C_1(y)e^{-2\pi i[(y+q/2)t-(y-q/2)s]}\,dy
$$
plus its Hermitian adjoint for the opposite harmonic. Assume $\int(1+|y|)^4 |r_q(y)|\,dy<\infty$ at each fixed $q$. Assume differentiation gives the corresponding first flux variations, uniformly on one period up to $o(a)$. Assume period-averaged energy conservation for one-port scattering, so the mean measured energy flux is zero. For example this follows by time averaging a periodic covariance relative to the fixed sea and using unit modulus of the filter on the stationary symbol. Both preparations treated below have this property.

Chemical phase covariance gives
$$
          w_q(y)=\frac{F(y-q/2)-F(y+q/2)}q
                =\frac1q\int_{-q/2}^{q/2}g(y+u)\,du,\qquad
                                  g=-F'.
$$
Indeed the derivative of $M_\mu$ at the selected harmonic is $m/q$ and the derivative of its conjugate is $-m/q$. Thus $w_q$ is even with
$$
         \int w_q=1,\qquad \int y w_q=0,\qquad
         \int y^2 w_q=c+q^2/12 .                                 \tag{2}
$$
This is the sum of the logistic and uniform variances.

For the feedback implication we assume in addition that the linearized incident moment variations on general histories are convolutions with finite sums of distributional derivatives of finite measures supported on nonnegative delays. This allows differential and delayed terms and makes the frequency responses continuous. Equivalently for the proof one needs a linear time-invariant response determined by its ordinary frequency values, acting also on real exponentials growing from a decaying past. All moments here are differences from equilibrium.

## 3. A single pole as a test of the source

Let $S$ be a scalar rational inner function and define
$$
                  U_q(y)=S(y+q/2)\overline{S(y-q/2)} .
$$
The harmonic of the flux derivative, in particle and energy order, is
$$
               \int (1,y)(1-U_q(y)) C_1(y)\,dy .                  \tag{3}
$$
Indeed the covariance transforms by the two indicated multipliers. The symmetric energy derivative gives their frequency midpoint $y$. Let
$$
       \Sigma=-\left\langle\frac{J^e(t)-\mu(t)J^n(t)}{T(t)}
                    \right\rangle .
$$
The equilibrium fluxes vanish and $\langle J^e\rangle=0$ exactly. Thus only the first response enters the quadratic coefficient,
$$
   \lim_{a\to0}\frac{\Sigma}{2a^2}
        =\Re\int (\bar m+y\bar b)(1-U_q(y))
                       (m w_q(y)+b\,r_q(y))\,dy .                \tag{4}
$$
In particular no second derivative of the source is needed.

Fix $\gamma>0$ and send the resonance location $R$ to either infinity using
$$
            S_R(E)=\frac{E-R-i\gamma}{E-R+i\gamma}.
$$
With $D_R=(y-R)^2+\gamma^2-q^2/4$ we have
$$
               1-U_q(y)=\frac{-2i\gamma q}{D_R-i\gamma q}.
$$
Write $B(y)=(\bar m+y\bar b)(m w_q+b\,r_q)$ and $A_j=\Im\int y^j B(y)\,dy$ for $j=0,1$. The right side of (4) is
$$
              \frac{2\gamma q}{R^2}A_0+
              \frac{4\gamma q}{R^3}A_1+o(|R|^{-3}).               \tag{5}
$$
On $|y|\le |R|/2$ expand the reciprocal to the first two orders, with remainder bounded by $C(1+y^2)/R^4$ at fixed $q,\gamma$. Outside use $|1-U_q|\le2$ and the integrable third absolute moment of $B$ to get $o(|R|^{-3})$ including the two expansion terms.

### Forcing two exact identities

First, the test for rational inner filters implies (4) is nonnegative for a pure delay $d\ge0$. Indeed
$$
             \left(\frac{1+i\pi E d/n}{1-i\pi E d/n}\right)^n
                    \longrightarrow e^{2\pi i E d}
$$
uses rational inner functions, and dominated convergence applies in (4). Hence
$$
           \Re\left[(1-e^{2\pi iqd})\int B(y)\,dy\right]\ge0
$$
for every phase. Taking phases of both signs near zero forces $A_0=0$. Next apply (5) for both signs of $R$ to conclude $A_1=0$. If the incident linear response is already known to have $A_0=0$, only the single moving resonance is needed.

With $b=1$ the two identities are
$$
 \begin{split}
 0&=\Im\left(\bar m\int r_q+\int y r_q\right),\\
 0&=\Im\left(m(c+q^2/12)+\bar m\int y r_q+\int y^2 r_q\right).
 \end{split}
$$
Each must hold for all complex $m$. The coefficients of its two real coordinates give
$$
                      \int r_q=0,\qquad
                      \int y r_q=c+q^2/12.                     \tag{6}
$$

## 4. The feedback contradiction

Equations (2) and (6) fix the full incident moment response at every frequency. It is diagonal with entries one and $c+q^2/12$. Negative frequencies follow by reality and zero by continuity. Fourier uniqueness for tempered distributions gives (1), since the second derivative on the chosen harmonic acts by $-4\pi^2q^2$. These identities apply as well to a real exponential history, by the convolution assumption. For example one can smoothly truncate the exponential in its remote decaying past and pass to the limit in each finite-measure convolution and each derivative.

A constant swap with an identical fixed lead has zero probe reflection. Therefore the probe flux variations equal just its incident variations. The particle equation is uncoupled. In the thermal equation a perturbation $\delta T(t)=e^{st}$ gives
$$
                   N c s+c-\frac{s^2}{48\pi^2}=0 .
$$
Here $N>0$ is the common flat probe density, using particle and energy inventories $N(\mu,(\mu^2+cT^2)/2)$. The left side is positive at zero and negative for all sufficiently large positive $s$. Thus there is a positive real mode. This proves the incompatibility at the linearized level, without assuming the derivative feedback has any nonlinear well-posedness or stability property.

## 5. Two contrasting source prescriptions

### The thermal clock

Use [the thermal clock](thermal_clock.md) with $G=F$. At zero chemical potential the unitary change of time variable acts by composition with $u(t)$ and multiplication by $\sqrt{u'(t)}$. For temperature perturbation of harmonic amplitude $b$, the primitive varies by $-b e^{-2\pi i q t}/(2\pi i q)$ up to a constant. Thus the change of the unitary on a frequency $E$ in this harmonic has coefficient $b(1/2+E/q)$ into frequency $E+q$. Differentiating the conjugation of $F(D)$ gives
$$
                              r_q(y)=y w_q(y).
$$
Indeed the two frequencies supply the difference $F(y-q/2)-F(y+q/2)$ times $y/q$. The calculation holds first on smooth frequency test functions and the resulting coefficients have exponential tails. It also follows by varying the explicit kernel in Section 2 of that proof. For smooth periodic drives, this kernel after fixed-sea subtraction has bounded first time derivatives and differentiates uniformly through the diagonal and causal convolutions. On bounded lags this follows from the removable singularity there, and on large lags from the explicit hyperbolic sine formula with temperature bounded below. The incident local linear response, obtained from the same diagonal Taylor expansions as in Sections 5–6 there, consists of the identity in potential and (1) in temperature. Thus this construction realizes the periodic inequality, including its required second derivative response.

### A mixture of thermal phases, without detector delay

Now consider the phase-mixture source
$$
       C=\int_{\mathbb R}g(v) M_v\Pi M_v^*\,dv,\qquad
       M_v(t)=\exp\left(-2\pi i\int_0^t(\mu(s)+vT(s))\,ds\right)
$$
with $\Pi$ the negative-frequency projection. This is a positive contraction and has exact static Fermi occupations. Here we still use the **local** fluxes, with no smoothing in measurement time.

At lag $t-s$ its incident kernel is that of the stationary Fermi function evaluated at the averages of $\mu,T$ over the interval between the two arguments. Indeed the phase factor multiplying the kernel of $\Pi$ uses precisely those averages. The delta term is unchanged, and after subtracting a fixed stationary Fermi reference what remains is the ordinary Fourier transform of a Fermi difference at the indicated averages. This is smooth for smooth bounded positive-temperature inputs with bounded derivatives. For periodic perturbations near equilibrium its first time derivatives and their amplitude derivatives are bounded uniformly, by exponential tails of the energy integrands and their derivatives. Rational causal convolution thus permits termwise first variation. The local incident moments relative to reference are $\mu$ and $(\mu^2+c T^2-c)/2$, using the first-order diagonal expansion. The mean energy flux vanishes for a scalar all-pass because the period average of the reference-subtracted covariance is stationary and bounded as an operator. Any stationary frequency multiplier commutes with a scalar all-pass, so the averaged difference is zero.

The harmonic temperature variation of $M_v$ is the phase variation with amplitude $v b$ in place of $m$, acting on the frequency step at $v$. Hence
$$
            r_q(y)=\frac1q\int_{-q/2}^{q/2}(y+u)g(y+u)\,du .
$$
This follows as for $w_q$ by differencing the two occupations of each shifted step. Equivalently it is averaging the derivative of the static temperature profile over the frequency interval. Here $\int r_q=0$, $\int y r_q=c$ and $\int y^2 r_q=0$. This last integral vanishes by oddness.

We can exhibit a strict sign failure directly. For **any** $q>0$ take $m=1,b=i$, so $\mu(t)=2a\cos(2\pi qt)$ and $T(t)=1+2a\sin(2\pi qt)$. From (2) and the last three identities one has $A_0=0$ and $A_1=-q^2/12$. Thus for each $\gamma>0$ the one-pole test gives
$$
          \lim_{R\to+\infty} R^3
                 \lim_{a\to0}\frac{\Sigma}{a^2}
                       =-\frac{2\gamma q^3}{3}<0 .              \tag{7}
$$
First choose a large finite positive detuning and then a sufficiently small amplitude. This is a negative measured Clausius expression for arbitrarily slow harmonic driving, allowing the filter to depend on the drive frequency. It concerns externally prescribed histories, not an autonomous engine. A sufficiently narrow but nonzero smooth detector window retains this strict sign at the fixed chosen parameters by uniform convergence of temporal averaging of the local fluxes on a smooth periodic input. The effect therefore does not require a long detector lag.

This is an AI-assisted mathematical derivation for independent review.
