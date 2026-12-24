# Numerical checks of stationary absorption

Both scripts solve the full separated ordinary differential equation on the horizon side of a finite detector. Neither uses a barrier approximation to calculate absorbed flux. They are floating-point diagnostics with a bracketed crossing search, not proofs of convergence, uniqueness of a crossing, or feasibility of a source at infinity.

In [test_power.py](test_power.py), set the Schwarzschild mass to one, $k^2=\ell(\ell+1)$ and $f=1-2/r$. Write $x$ for tortoise distance and $w=r/2-1$. For the scalar mass $\mu=0.61$ set $g=1$, and for Maxwell set $g=0$. The equations are
$$
 u_{xx}+Q u=0,\qquad Q=\omega^2-f[k^2/r^2+g(2/r^3+\mu^2)].
$$
With $D=w\partial_w=r\partial_x$ and $u=e^{-i\omega x}H(w)$ the ingoing series normalized by $H(0)=1$ satisfies
$$
 (1+w)^2D^2H-[w(1+w)+4i\omega(1+w)^3]DH
 -[k^2 w(1+w)+g(w+4\mu^2w(1+w)^3)]H=0.
$$
The coefficient of $H_n$ at order $n\ge1$ is $n(n-4i\omega)$. The script uses this recurrence through order 60 at $w=0.04$ and drops an irrelevant common phase. The last-term check alone is no tail certificate. It then integrates $u,u_x$ with DOP853 in $\log w$. At the detector, $p=\sqrt Q$ and the incoming and outgoing basis vectors are $p^{-1/2}(1,-Q_x/(4Q)\mp i p)$. The basis vectors carry unit current in magnitude. For $z=i(u_x+Q_xu/(4Q))/p$, the powers are $P_{\rm in}=p|u+z|^2/4$ and $P_{\rm out}=p|u-z|^2/4$. The code uses $1-P_{\rm out}/P_{\rm in}$ and independently checks the current difference against $\omega$.

The [output](power-results.txt) uses the center variable $\omega^2-k^2/27$. At degree 96, changing to order 72 at $w=0.017$ and reducing the solver relative tolerance from $3\cdot10^{-10}$ to $6\cdot10^{-12}$ changed the difference of the two half-power centers by roughly $10^{-10}$. Moving the detector from 10 to 14 changed it by about $1.3\cdot10^{-7}$. The largest measured current defect was below $3\cdot10^{-9}$. Those numbers concern the tested settings only.

## Test of sensitivity to the inner geometry

[test_power_shell.py](test_power_shell.py) replaces the metric by $\Omega^2 g_{\rm Schw}$, with $\Omega=C=0.75$ in the inner vacuum and 1 in the outer vacuum. On the transition $(a,b)$ let $y=\log(r/a)/\log(b/a)$ and
$$
 \phi=\log\Omega=\frac{\log C}{1+\exp(1/(1-y)-1/y)}.
$$
This is smooth through both endpoints and $R=\Omega r$ increases since $\Omega$ is nondecreasing. Both the optical coordinate and $J^2=f/r^2$ are unchanged. The horizon area scales by $C^2$. Since $t=\log r$ gives $\partial_x=(f/r)\partial_t$ on radial profiles,
$$
 R''/R=2f(1+\phi_t)/r^3+f^2(\phi_{tt}+\phi_t+\phi_t^2)/r^2 .
$$
The rest-mass term is now $\mu^2 f\Omega^2$. The ingoing series uses $C\mu$, whereas the detector uses $\mu$. There is **no** proof that a physical matter distribution realizes these synthetic backgrounds.

The [second output](power-shell-results.txt) compares two different placements of this transition. From each difference of half-power centers subtract the known common geometric contribution $2/81$ and divide by the similarly corrected undeformed difference. At degree 12 the resulting ratios differ substantially between placements. At degree 96 both are within $0.00008$ of $0.5625$. This checks sensitivity to the conformal scale despite identical light propagation.

Run both scripts with Python, NumPy and SciPy, with assertions enabled. They require no data downloads.
