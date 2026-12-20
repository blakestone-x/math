# Closed formulas for the thermal cycle

Use the notation of [the thermal construction](thermal.md), with $K$ fixed sufficiently close to $K_*$ from below. Set
$$
      t_* = \frac{\sqrt{1+8K/K_*}-1}{2},
      \qquad r=\sqrt{1-t_*^2}.
$$
Here $r$ is the amplitude in the transformed coordinate $z=u/(1+u)$. The limiting ellipse selected by the return calculation has level
$$
                  h_*=\frac B2 r^2.
$$
In slow time $\epsilon^3 t$, the leading motion is given by
$$
 z=r\cos\theta,\quad v=\sqrt{B/A}\,r\sin\theta,
 \qquad \sqrt{AB}\,\epsilon^3 t=\theta-r\sin\theta
$$
up to phase and a vanishing error over a cycle. In particular the period in slow time tends to $2\pi/\sqrt{AB}$. The limiting temperature range of $A$ is $[s(1-r),s(1+r)]$. These formulas apply to the auxiliary point model. To recover physical model time multiply its slow-time period by $s/\epsilon^3$, then by $1/\sigma$ in the final narrow-interval limit. No positive uniform lower bound on frequency is implied.

To prove the formulas, on a level $h$ let $r_h=\sqrt{2h/B}<1$ and $t_h=\sqrt{1-r_h^2}$. The ellipse average of $(1-z)^{-2}$ is
$$
 \frac{1}{\pi}\int_0^1\int_0^{2\pi}
       \frac{q\,d\theta\,dq}{(1-r_h q\cos\theta)^2}
   =2\int_0^1\frac{q\,dq}{(1-r_h^2 q^2)^{3/2}}
   =\frac{2}{t_h(1+t_h)} .
$$
The angular identity follows by differentiating the elementary integral of $1/(a-b\cos\theta)$ with respect to $a>|b|$. Thus the normalized return displacement is exactly $C-2J_0/[t_h(1+t_h)]$ at first order. Its only root in this interval satisfies $t_h=t_*$ since $C/J_0=K_*/K$. This concerns the first-order displacement in the range where the asymptotic reduction holds. It gives no global uniqueness statement. In the transformed coordinate, the leading equations are $z'=-Av/(1-z)$ and $v'=Bz/(1-z)$, proving the phase and period formulas. Also $T_A\to s/(1+u)=s(1-z)$.

Let $\rho_0$ be the limit of the hot weight fraction in row $a$ and write $I_H^0$ for the trial hot current. The thermal construction gives, uniformly on the selected cycle of the point model,
$$
     \frac{I_H-I_H^0}{\epsilon^2}
             =\rho_0 b\frac{r\cos\theta}{1-r\cos\theta}+o(1).
$$
The leading modulation has zero time average since the time element is proportional to $(1-r\cos\theta)d\theta$. Consequently
$$
 \frac{\max I_H-\min I_H}{\langle I_H\rangle}
       \sim \epsilon^4\,\frac{\rho_0 b D r}{\ell(1-r^2)} .
$$
Thus a finite leading temperature oscillation can accompany a very weak current modulation. At positive bias the ratio of mean electrical output to mean hot heat behaves as $(\mu_C-\mu_H)\epsilon^2/(s\ell)$. For actual intervals and weak rational scatterers these equivalents are in the successive limits of the thermal proof. At each fixed $\epsilon$ use the rescaled currents and period, first letting $\sigma\downarrow0$, then the parasitic coupling parameter $\delta\downarrow0$ if present, before letting $\epsilon\downarrow0$.

## Independent numerical checks

The [90-digit replay](check.py) uses $T_H=2,T_C=1,\mu_H=0,\mu_C=1$, $s=1.5$, $L=3$, $\ell=1.25$, $K/K_*=0.999$. In the split-contact example set $E_*=5$. The [isolated example](dark.md) sets its origin by the prescribed cold occupation instead. A direct line integral at $0.9r$ and $1.1r$ verifies the change of sign and matches the area formula to absolute error below $10^{-75}$. The program then compares the full first-moment drifts from the two auxiliary contact models against (4) of [the expansion](thermal.md), on 16 phases of the limiting ellipse at five scales. It uses the two displayed terms of $P$ in (3) and the corresponding leading expression for $Q$ in each case. For isolation it checks orthogonality, the two weights sharing the hot center and the effect of the additional contacts. All these tests are numerical diagnostics. See [the output](check.txt).

The maximum sampled drift errors divided by $\epsilon^2$ stay near 0.0161. The two columns agree at the printed precision because the perturbations from the isolation step are much smaller than the retained truncation errors. An earlier scale $\epsilon=1/20$ fails the split-contact bracketing test at $X$ for these choices. The table begins at $1/40$. Neither the sample points nor the limiting orbit certify a particular finite scattering width. The current modulation estimate earlier in this chapter applies only to the original split contacts. For the isolated variant the hot modulation is exponentially smaller.
