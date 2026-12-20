# Load current and reservoir work during a cycle

The [four-center construction](two.md) supports a stronger instantaneous statement. Define $I_H,I_C$ positive out of the two fixed reservoirs, and let $V=\mu_C-\mu_H>0$. In addition to the load convention $P_L=V I_H$, consider the total electrical work rate delivered to the fixed reservoirs,
$$
              P_R=-\mu_H I_H-\mu_C I_C .
$$
During charging, $I_H+I_C$ is the time derivative of total probe particle inventory, so $P_L-P_R=\mu_C(I_H+I_C)$. The two rates have equal averages over each period. The instantaneous rate $P_R$ depends on the energy reference during charging.

At the auxiliary Hopf point put $h=D_y I_H(0)q$ and $c_1=D_y I_C(0)q$ in the notation of the four-center proof. To obtain $c_1$ replace each hot fraction $\rho$ by $(m-f_H)/(f_C-f_H)$ in its lead-response formula. The [integer interval check](readout.py), reproduced by running `python3 -B readout.py` in the same folder as `two.py`, gives the [enclosure](readout.txt)
$$
           -0.00218 < \Im(\bar h c_1)< -0.00215.
$$
The two complex leading harmonics are therefore linearly independent over the reals. After taking the bifurcation parameter sufficiently close on the periodic side, the two first Fourier coefficients remain independent since each is its leading coefficient times the same small amplitude plus a smaller-order term, up to a common choice of phase. Thus **every nonzero real linear combination** of the two lead currents oscillates, including both power conventions for any fixed choice of energy reference. This also survives the direct gate, which adds constants in the point model, and passage to the actual devices by continuity of the period, the orbit and the scaled observables. Nonvanishing of the area is a strict condition.

For net positive output choose the direct particle increment $D_0>\max_t\{-I_H(t),I_C(t)\}$ using the original currents. Then both currents after the addition have the signs for generation, positive at $H$ and negative at $C$. With the displayed reference $\mu_H<0<\mu_C$, both $P_L$ and $P_R$ are strictly positive at every phase, with positive hot heat as in the four-center proof. For any other fixed reference one can instead further increase $D_0$ until $P_R+VD_0>0$ along the original orbit. At the exact zero-average tuning both conventions take both signs over the cycle, since each has zero mean and is nonconstant. This statement makes no assertion that the signs coincide at each instant.

## A phase measurement from the two currents

In fact the time-ordered pair $(I_H,I_C)$ determines the phase uniquely modulo a period on the selected small orbit. In the point model subtract the equilibrium readings and divide both signals by twice the Hopf amplitude. Use a phase with leading eigenvector $q$ at $+i\omega$. The resulting closed curve converges in $C^1$ on the phase circle to
$$
 \begin{pmatrix}\Re h&-\Im h\\ \Re c_1&-\Im c_1\end{pmatrix}
 \binom{\cos\theta}{\sin\theta}.
$$
The derivative convergence follows as well from the equation for the orbit in rescaled time and the smoothness of the observables. The displayed real matrix has determinant $-\Im(\bar h c_1)>0$. Apply its inverse. Every sufficiently $C^1$-close curve then stays away from zero, has positive angular derivative everywhere and winds once by straight-line homotopy to the unit circle. Thus it traverses each ray exactly once. The original current pair traces a simple counterclockwise loop and has no repeated point within a period.

Translations and common positive rescalings do not affect this property. For each selected sufficiently small orbit there is a strict $C^1$ margin, so the conclusion persists through the added gate and the passage to actual swap intervals and weak rational resonances. Indeed after the constant time and current scalings, $C^1$ convergence of the field and observables gives $C^1$ convergence of the period-parametrized readings on the continued periodic orbit. The result concerns noiseless simultaneous measurements. The separation between phases need not remain appreciable as the orbit shrinks.
