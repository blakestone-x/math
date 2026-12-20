# Reaching the density threshold with reciprocal contacts

This proves the constructive estimate in [the density theorem](density.md). Use the notation of [the alternating mode design](../2026-12-20-programmed/relay-modes.md) and [the unit construction](../2026-12-20-programmed/relay.md). For small $t>0$ choose parameters
$$
      \sqrt t\le D\le C_0 t^{6/13},\qquad
        R=D^2,\qquad k=t/R .
$$
Here $D$ is an error scale, distinct from the direct power function. We have $0<k\le1$ and $k\gtrsim t^{1/13}$. We construct a programmed reciprocal cycle with relative power loss $O(D)$ at relative Carnot deficit $(2h/(3v))t(1+O(D))$. The regular probes have density one and the alternating probe has density
$$
                             N_B=D^5/t.
$$
The idea is to operate for much longer than in the first alternating example, and to move the auxiliary state along a path with two usable lead crossings. This limits the cost of transferring the auxiliary inventory.

## 1. States and scales

For each lead $l$ put $\sigma=1$ on the hot side and $\sigma=-1$ on the cold. The regular probe in each group is denoted here simply by $A_l$. Use the group-specific cross loads $A_0,B_0$ of the mode design, and put $\rho=A_0/B_0$. In particular $B$ has the smallest probe count. During each phase when $B$ is present on this side use
$$
 \begin{aligned}
    x_{A_l}&=x_l+t\alpha+\sigma R s z,\\
    x_{B_l}&=x_l-t\rho a+2\sigma R s_0 z .
 \end{aligned}
$$
Here $a>0$ and $s_0>0$ are fixed separately for each group. Choose $a$ so $0,a,-\rho a$ have pairwise separations larger than three. We later choose $s_0$ sufficiently large. The regular probe keeps this formula in both phases, with $\alpha$ constant near $a$ and $s$ varying near $s_0$. Start at $s=s_0$. The two intercepts $\alpha$ will be chosen to close the cycle.

During the two phases use the same groups and contacts as in the mode design. Use all cross intervals with width exactly $t$ and full pair multiplicities. Normalize currents by $j_*t^2$, $j_*=w(v)/2$, and $z$-moments by $k j_* t^2$. Each cross contact then has current its multiplicity times $1+O(R)$ and moment $O(R)$, since its center is $O(t)$ and its slope gap $1+O(R)$. Intervals sharing a terminal are disjoint by the choice of offsets, also for nearby $\alpha$.

Keep the internal orientations of the mode design. The three internal centers divided by $k$ are
$$
             U=-\sigma\alpha/s,\qquad
             V=\sigma\rho a/(2s_0),\qquad
             W=\sigma(\alpha+\rho a)/(2s_0-s).
$$
Use one-sided intervals with widths $kD$ times positive factors. They fit since in units of $k$ the internal centers are separated from each other and zero, while cross intervals stay within $O(R)$ of zero. The internal slope gaps are nonzero multiples of $R$. The normalized particle currents have finite nonzero limits for fixed positive factors since $R(kD)^2=t^2$. The normalized moment equals its scaled center times the normalized particle current up to $O(D)$.

These statements have smooth extensions to $D=0$ uniformly for $0\le k\le1$, including $k=0$ in the divided formulas. Indeed cross positions and widths have a common factor $t=kD^2$, while each internal position and width has a common factor $k$. Substitution on each interval as in Section 2 of the unit proof cancels the factors in the normalized integrals. At $D=0$ each internal signed current is a nonzero constant times its squared width factor, with either sign available and coefficients depending smoothly on the centers and parameters. The limiting weights $w(x_l(kU))$, for example, are uniformly positive by compactness.

## 2. Balancing the auxiliary probe and controlling regular intercepts

Write $X,Y,Z$ for the normalized currents on the three internal contacts in a phase. Use $Y=Z=0$ when $B$ is absent. In the phase when $B$ is present its two limiting balances are
$$
        Y+Z=B_0,\qquad VY+WZ=0 .
$$
These determine $Y,Z$ since $V\ne W$. At $\alpha=a,s=s_0$ they give $Z=-A_0/(2+\rho)$ and $Y=B_0-Z$. The two corresponding widths are positive with nonsingular balance Jacobian, so we can solve the exact balances at each instant by smooth continuation. The same uniform continuation applies throughout this section on smaller neighborhoods of the design parameters, by compactness in $k$ and local uniqueness.

Write $J_l$ for the sum of productive capacities at the regular probe in the current phase. Its normalized outward current and moment $P_l,Q_l$ at $D=0$ are
$$
          P_l=\sigma(J_l+Z-X),\qquad
          Q_l=\sigma(WZ-UX).
$$
With $G$ as in the unit proof, a constant regular intercept requires exactly $P_l=(G_{12}/G_{22})kQ_l$. Let $\gamma_l$ be the value of this matrix ratio at the lead. At zero this condition gives
$$
         (1-\gamma_l kU)X=J_l+Z-\gamma_l k WZ .                  \tag{1}
$$
At the initial design $J_l+Z>0$. Indeed, when $B$ is present, $|Z|< B_0\le J_l$ since the regular probe has at least as many modes as $B$. In the other phase $Z=0$. Choose $s_0$ large enough that the coefficient and right side of (1) are uniformly positive at the design and hence nearby. This determines a positive first-contact current with nonsingular width derivative. Solving the exact scalar equation gives a smooth width rule to freeze the intercept.

## 3. Closing the two slope motions

Take each operating phase to have duration
$$
                      T_*=\eta R^2/t^3
$$
for a small fixed $\eta>0$. With time rescaled to $[0,1]$ on each phase the regular slope satisfies
$$
               \frac{ds}{d\tau}=\eta\sigma j_* Q_l/G_{22} .
$$
This follows from the second inventory equation and $k=t/R$. The right side is smooth in the state and parameters after continuation. In each transition between phases the regular probes are isolated. Therefore for small $\eta$ the states stay in the designated neighborhoods, and their final slope changes divided by $\eta$ have smooth extensions to $\eta=0$ by integrating the displayed equation without its $\eta$ factor.

At $\eta=D=0$ the two extended equations decouple. By (1) each divided slope change is a positive constant times
$$
               \frac{WZ-U(A_0+Z)}{1-\gamma_l kU},
$$
where $Z$ is from the phase with $B$ present and $J_l$ was summed over both phases. The numerator vanishes at $\alpha=a$. Its derivative there is $\sigma A_0/s_0$. Indeed $U'=-\sigma/s_0$, $W'=\sigma/s_0$, $Z'=-W'Z/(W-V)$ and $W-U=2(W-V)$ at that point. Hence the two equations are nonsingular in the two intercepts uniformly over $k$. The implicit function theorem gives exact closure for all sufficiently small fixed $\eta$ and all small $D$. The intercepts remain close to their starting design, preserving all interval separations. This completes the operating phases.

## 4. An inexpensive transition of the auxiliary inventory

Take duration $D T_*$ for each transition. In normalized transition time $u\in[0,1]$, use the following path from hot to cold, and reverse it to go back:
$$
 \begin{aligned}
      x_B&=x_H+y z-f,\\
      y&=(1-u)2s_{0,H}R+u(1-2s_{0,C}R),\\
      f&=(1-u)t\rho_H a_H+u t\rho_C a_C+u(1-u).
 \end{aligned}
$$
Its endpoints are exactly the assigned auxiliary states. It remains in a compact positive-temperature region. Its required net current and moment in $dz$, now without normalization, are $O(t^2)$ by
$$
                         N_B/(D T_*)=t^2/\eta.
$$
Let $p=\min(u,1-u)$. The two crossings with the leads and their separation satisfy
$$
       Z_H=f/y,\qquad Z_C=-f/(1-y),\qquad
       b=Z_H-Z_C=\frac f{y(1-y)}\asymp \frac{t+p}{R+p} .
$$
Indeed $f\asymp t+p$ and $y(1-y)\asymp R+p$. Both crossings are bounded and $b\gtrsim k$.

For $l=H,C$ let $d_l=y,1-y$ respectively. Use a window of width
$$
                        L_l=M t/\sqrt{b d_l}
$$
on **each** side of its crossing, with fixed large $M$. The widths are $O_M(\sqrt t)=o(b)$ since $b d_l\gtrsim t$ and $k\gtrsim t^{1/13}$. The two leads' contact regions thus do not overlap. Label the two sides by the sign of the auxiliary outflow. Give the positive and negative sides transmissions $(1+x_l')/2$ and $(1-x_l')/2$, respectively, where $x_l'$ is a control in $[-1/2,1/2]$. Each is realized by a reciprocal unitary as in the unit design.

After division by $M^2 t^2/b$, the two full-transmission current vectors for lead $l$ are
$$
             \pm \frac{w(x_B(Z_l))}{2}(1,Z_l)^T+O(L_l).
$$
The coefficient matrix for the two controls therefore has inverse norm $O(1/b)$ since the limiting columns have determinant of magnitude at least a constant times $b$, and both errors are $o(b)$. The constant term has norm $O(\max_l L_l)$, and the required vector is $O(b/M^2)$ with a constant independent of $M$. The exact controls have norm $O(M^{-2})+o(1)$, so choosing $M$ first and then $t$ small gives admissible solutions. Thus the trajectory is realized exactly and can be recorded as a periodic schedule.

The entropy cost per unit time is bounded by a constant times
$$
         \sum_l d_l^2 L_l^3\ \lesssim\ t^3 b^{-3/2}.
$$
Its mean over the transition is $O(t^3)$, since
$$
    \int_0^1 b^{-3/2}\,du\lesssim 1+
             R^{3/2}\int_0^{1/2}(t+p)^{-3/2}dp
                 \lesssim 1+R^{3/2}/\sqrt t=O(1).
$$
A lead particle current has magnitude $O(t^2/b)$, likewise averaging to $O(t^2)$.

## 5. Output and choice of parameters

The operating current on the productive contacts sums to $Cj_*t^2(1+O(R))$. Their entropy rate is $Cw(v)t^3(1+O(R))/3$. Each internal entropy rate is $O(R^2(kD)^3)=O(t^3D)$. The operating current sum gives the operating hot current in the phase average by the closure of both regular probes and exact balance of the auxiliary in each phase. Transitions have fraction $O(D)$, so the preceding estimates give
$$
      gJ=C j_* t^2(1+O(D)),\qquad
      g\Sigma=C w(v)t^3(1+O(D))/3 .
$$
Thus the deficit is $(2h/(3v))t(1+O(D))$ and $P=\Delta vJ$.

For $B\le\delta^{-17/13}$ the [unit-density construction](../2026-12-20-programmed/programmed.md) suffices in (1) of the density theorem. Otherwise set
$$
      D_0=\max(\sqrt\delta,(\delta/B)^{1/5}),\qquad
      t=\frac{3v}{2h}\delta(1-A D_0),\qquad
      D=\max(\sqrt t,(t/B)^{1/5})
$$
with $A$ sufficiently large and fixed. Then $D\asymp D_0$ with constants independent of $A$ once $A D_0<1/2$, and the required range for $D$ holds with fixed $C_0$. Also $1/B\le N_B=D^5/t<1$. The deficit is at most $\delta$ by the uniform error bound after choosing $A$ sufficiently large. The power is $CK_*\delta^2(1+O(D_0))$, proving the proposed estimate.

## 6. Attraction

The metric proof of [the stability note](../2026-12-20-programmed/relay-stability.md) applies with changed scales. In operation each probe has an internal contact with its own lead of width comparable to $L=kD=t/D$. Thus the integrated affine square gives damping at least a positive constant times $L^3$ on each probe variation. The occupation weights differ by $O(t)$ on every active pair, giving an error $O(t^2 L)=o(L^3)$. The metric derivative coefficients are $O(t^2)$, also $o(L^3)$ since $D^3/t\to0$.

During transitions only the auxiliary moves. On symmetric intervals of radii $L_l$ about $Z_l$ the transmissions are at least $1/4$ and the weights are bounded below. Since $L_l\gtrsim t$, the integrated affine square controls $t$ times the sum of the squared values at the two centers. Those values control the squared inventory variation times $b^2$ by the two-point affine inverse. This gives damping at least a constant times $t b^2\gtrsim t^{1+2/13}$, dominating the auxiliary metric derivative term $O(N_B/(DT_*))=O(t^2)$. Thus the recorded schedule is locally exponentially attracting at each fixed small parameter.

This is an AI-assisted mathematical derivation for independent review.
