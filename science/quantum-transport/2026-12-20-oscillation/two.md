# Two floating probes suffice for autonomous oscillation

## 1. Result and model

Fix $T_H>T_C>0$ and any $T_C<s<T_H$. Give all reservoirs one channel each. Use the instantaneous constant-density inventory law of [the two-probe model](../2026-12-19-bistability/roots.md), with density one for both floating probes. Lead parameters and elastic scattering are time-independent. Take sufficiently separated chemical potentials. Specifically, after a common energy translation, it suffices that
$$
             \mu_H\le-10 T_H,\qquad \mu_C\ge 13s+10 T_C.
$$

**Proposed theorem.** A fixed reciprocal four-terminal device admits both a hyperbolic attracting periodic orbit of the probe dynamics and an unstable hyperbolic equilibrium. The hot particle current varies along the orbit. Both probe temperatures remain arbitrarily close to $s$ and both potentials strictly between the lead potentials. One may use eight disjoint intervals of deterministic swaps or a symmetric rational inner scatterer with **four simple determinant poles**. In the latter case the probability of leaving any incident port can be bounded by any prescribed $\alpha>0$, uniformly in energy.

The basic device consumes electrical power. A fifth pole or ninth interval suffices to obtain positive heat drawn from the hot lead and strictly positive electrical output throughout the orbit, with nonconstant current. Another tuning gives both signs of instantaneous electrical output during each cycle with exactly zero average output, still at strictly positive hot heat. These output variants use a direct lead-to-lead contact. The probe count is minimal for nonconstant periodic motion. No minimality in pole count is asserted.

A state with chemical potential $\mu$ and temperature $T$ has occupation $F((E-\mu)/T)$, $F(r)=1/(1+e^r)$. For one reciprocal point contact of weight $w$ between reservoirs $i,j$ at $E$, the outgoing particle current at $i$ is $w(f_i-f_j)$, and the energy current is $E$ times this. Finite sums of such contacts are auxiliary models. For ordinary scattering integrate with $w$ replaced by the transmission probability. The inventory derivatives are the negatives of the corresponding outgoing currents. Hot heat uses multiplier $E-\mu_H$, and the electrical output convention is $(\mu_C-\mu_H)I_H$ with $I_H$ the outgoing hot particle current. This is the load power for the voltage difference referenced to $C$. In particular its period average agrees with the average $-\mu_H I_H-\mu_C I_C$ by conservation over a whole cycle.

For one probe of density $a>0$, let $v=(1,E)^\top$, $\theta=(-\mu/T,1/T)^\top$. In the same units, its inventory vector $X$ has derivative
$$
 D_\theta X=-a\int vv^\top F(\theta^\top v)[1-F(\theta^\top v)]\,dE
$$
which is negative definite. With any fixed reference $\theta_0$ in the positive-temperature domain the potential
$$
 \Phi(\theta)=\int\sum_j P_{ij}(E)
       \int_{\theta_0^\top v}^{\theta^\top v}(f_j(E)-F(t))\,dt\,dE
$$
has gradient $\dot X$. Here $P_{ij}$ is transmission from fixed lead $j$ to the probe, and reflection contributes nothing. All integrals and derivatives converge by exponential tails along compact segments of logits. Thus $\dot\Phi=\dot\theta^\top D_\theta X\dot\theta$ is strictly negative off equilibrium. This excludes nonconstant periodic motion even for directional scattering with a single probe.

## 2. A four-center point model

Use $s$ as energy unit, $x=E/s$. The trial states are $(\mu_A,T_A)=(0,s)$ and $(\mu_B,T_B)=(9s,s)$. Write $M_A=0$, $M_B=9$, $r_i=x-M_i$, $f_i^0=F(r_i)$ and $c=\pi^2/3$. Use normalized inventory displacements
$$
 u_i=\mu_i/s-M_i,\qquad v_i=\tfrac12[u_i^2+c((T_i/s)^2-1)].
$$
Indeed the inventory components relative to a filled sea at energy $sM_i$ are $su_i$ and $s^2(v_i+c/2)$, with centered energy multiplier $E-sM_i$. In an auxiliary time unit absorbing $1/s$, the vector $y=(u_A,v_A,u_B,v_B)$ therefore obeys
$$
 (\dot u_i,\dot v_i)=-\sum w(1,r_i)(f_i-f_j),\qquad
 f_i=F\left(\frac{r_i-u_i}{\sqrt{1+(2v_i-u_i^2)/c}}\right).
 \tag{1}
$$

Put internal contacts $AB$ at $(x,w)=(13,1),(-8.8,94)$. Define
$$
 (N,I)=\sum_{AB}w(1,x)(f_A^0-f_B^0),\quad
 a=I/N,\quad d=6.3,\quad j=(dN-I)/(13-d).
$$
Add the following external contacts. $J$ denotes the required signed **incoming** particle current from both leads at the trial state.

| Probe | $x$ | $J$ | $k$ |
|:---:|---:|---:|---:|
| $A$ | $a$ | $N$ | $1$ |
| $B$ | $13$ | $j$ | $1.1$ |
| $B$ | $d$ | $-N-j$ | $1.2$ |

All decimal inputs are exact. For each row let
$$
 W=\frac{k|J|}{F(-\operatorname{sgn}(J)r_i)},\qquad
 m=f_i^0+\frac{J}{\lambda W},\qquad
 \rho=\frac{f_C-m}{f_C-f_H}.
$$
Use weight $\lambda W\rho$ to $H$ and $\lambda W(1-\rho)$ to $C$. Their effective occupation is $m$. The table exactly cancels the internal outgoing particle and first moments of both probes, so $y=0$ is an equilibrium for every nearby $\lambda$. These weights are fixed once $\lambda$ is chosen. At the bifurcation described below the three $m$ lie strictly in $(.002,.985)$ and $3.39479<a<3.39480$. At the external centers $0<f_H<.0001$ and $.9999<f_C<1$ by the lead conditions, so every weight is positive in an open parameter neighborhood.

## 3. Interval certificate of a supercritical Hopf bifurcation

Let $D$ be the linearization of (1) at zero, and write
$$
 \det(zI-D)=z^4+A_1z^3+A_2z^2+A_3z+A_4,
 \qquad H=A_1 A_2 A_3-A_3^2-A_1^2 A_4 .
$$
The [integer interval checker](two.py) with [transcript](two.txt) verifies $H(L)<0<H(U)$ for
$$
             L=1.09900052968,\qquad U=1.09900052969,
$$
and $H'>0$, $A_i>0$ throughout $[L,U]$. At the unique crossing $\lambda_*$ the factors are
$$
  (z^2+\omega^2)(z^2+A_1 z + A_4/\omega^2),
  \qquad \omega=\sqrt{A_3/A_1}.
$$
Thus $\pm i\omega$ are simple and the other two roots have negative real parts. The continuation of $z=i\omega$ has $\Re z'<0$ by differentiating the characteristic polynomial. The checker gives $.0271930<\omega<.0271932$ and $-.090<\Re z'<-.089$ at the crossing.

Here are the nonlinear checks. Expand the vector field as $Dy+P_2(y)+P_3(y)+O(|y|^4)$ with homogeneous $P_i$. For each source occupation, omit the probe subscript and set $f=F(r)$, $g=f(1-f)$ and
$$
 \begin{aligned}
 l&=-u-rv/c,\\
 b&=ru^2/(2c)+3rv^2/(2c^2)+uv/c,\\
 h&=-u^3/(2c)-3uv^2/(2c^2)-3rvu^2/(2c^2)-5rv^3/(2c^3).
 \end{aligned}
$$
These are the first three orders of the logit change in (1). The corresponding orders of the occupation change are
$$
 -g l,\qquad g[-b+(1-2f)l^2/2],\qquad
 g[-h+(1-2f)lb+(6g-1)l^3/6].
$$
Use them in (1), with zero change for a lead. The linear matrix $D$ is affine in $\lambda$, since the two external weights add to $\lambda W$.

Use a right eigenvector $q$ of $D$ at $i\omega$ with first component one, and a **row** $p$ satisfying $pD=i\omega p$, $pq=1$. Let $B$ and $C_3$ denote the symmetric multilinear second and third derivatives, extended complex linearly. Thus
$$
 \begin{aligned}
 B(x,y)&=P_2(x+y)-P_2(x)-P_2(y),\\
 C_3(x,x,y)&=P_3(x+y)-P_3(x-y)-2P_3(y).
 \end{aligned}
$$
The standard first Lyapunov coefficient in the Hopf theorem, with the indicated eigenvector normalization, satisfies
$$
 \begin{aligned}
 l_1=\frac{1}{2\omega}\Re\, p\big[&
 C_3(q,q,\bar q)-2B(q,D^{-1} B(q,\bar q))\\
 &+ B(\bar q,(2i\omega I-D)^{-1}B(q,q))\big]
 \in(-4,-3.8).
 \end{aligned}
$$
For example see Y. A. Kuznetsov, [Andronov–Hopf bifurcation](https://doi.org/10.4249/scholarpedia.1858), equation (2) for this sign test. The normalization of $q$ only affects the magnitude by a positive factor.

Consequently for $\lambda<\lambda_*$ sufficiently close to $\lambda_*$, the equilibrium is hyperbolic with two unstable directions and a hyperbolic attracting periodic orbit approaches zero. The leading harmonic of the small orbit is proportional to $q e^{it}+\bar q e^{-it}$ after parametrizing by phase. At the crossing the checker verifies
$$
 -.122 < \Re\,D_y I_H(0) q
 =\Re\left[-\sum_{\rm ext} \lambda W\rho\,
             f_i^0(1-f_i^0)(q_{u_i}+r_i q_{v_i}/c)\right]<-.121
$$
uniformly in the stated lead occupation ranges. Thus the hot current is nonconstant on these orbits. Each hot contact has negative outgoing particle current at zero and hence throughout the sufficiently small orbit. The cold contacts have positive outgoing particle current there.

### Reproducing the check

Run `python3 two.py` in this directory. Only Python’s standard library and the sibling [interval arithmetic module](../2026-12-19-nine-poles/exact.py) are needed. All input, operations and inequalities use integer or rational arithmetic, with rectangular complex intervals rounded out to the $10^{-50}$ grid. For $|x|<20$ exponentiation uses degree 60 on $x/32$ with error at most $3/61!<10^{-75}$, followed by five squarings. Square roots use outward integer square roots. The characteristic coefficients and their derivatives are sums of principal minors of $-D$ and their product-rule derivatives. Linear solves use interval elimination, checking each pivot excludes zero. In particular for either eigenvector the trailing three-by-three block is verified invertible, so at the root the omitted first equation follows by singularity. The checker encloses the expressions at the crossing using its whole bracket.

## 4. Fixed scattering matrices

Fix one sufficiently small orbit and its unstable equilibrium. Each of the eight contact pairs can be replaced by a deterministic swap on an interval of physical width $\epsilon$ times its weight. At a shared energy put the swaps side by side. For small $\epsilon$ these intervals have disjoint interiors. Dividing currents by $\epsilon$ gives convergence to the point model in $C^1$ on compact state neighborhoods, including the lead observables, by smoothness of the integrands. This division only changes the time unit. The unstable hyperbolic equilibrium and attracting hyperbolic orbit persist by the implicit function theorem for zeros and for fixed points of a transverse return map, respectively. The strict signs, nonconstancy and interior conditions persist as well.

For the rational construction each distinct center has a star of contacts. The center $13$ is special. Its star has hub $B$, with leaves $A,H,C$ and the three prescribed weights to those leaves. The other centers each have one probe as hub and one or two leaves. At a star with weights $w_j$, $R=\sum_j w_j$, set
$$
 b=(1+\delta)/2,\qquad X_{\rm hub}=bR/\delta,\qquad X_j=bw_j,
 \qquad 0<\delta<1.
$$
Give unlisted ports zero weight. Use one row per star, with physical centers $E_k=s x_k$,
$$
 V_{ki}=\sqrt{\epsilon X_{ki}/(2\pi)},\qquad
 S(z)=I-2i V^\top(zI-\operatorname{diag}(E_k)+iVV^\top)^{-1}V .
$$
This is [the weak-coupling realization](../2026-12-20-multistability/poles.md), with one extra leaf allowed. At fixed $\delta$ it is symmetric rational inner with one simple determinant pole near each center for sufficiently small positive $\epsilon$. The currents divided by $\epsilon$ converge in $C^1$ to those of separate rows with pair weights $2X_iX_j/\sum_l X_l$. The isolated-row proof there works unchanged with four active entries. The other rows perturb the real Cayley matrix near each center by $O(\epsilon)$, giving integrated probability errors $O(\epsilon^2\log(1/\epsilon))$. Outside fixed disjoint center intervals the off-diagonal probabilities are $O(\epsilon^2/(1+E^2))$ and the occupation differences and their state derivatives have exponential tails.

The limiting hub-to-leaf weights are exactly $w_j$. Each extra leaf pair has weight $\delta w_iw_j/R$. **This includes extra probe contacts** at center $13$. They perturb the point dynamics and observables by $O(\delta)$ in $C^1$, so choose $\delta$ sufficiently small first and then $\epsilon$ sufficiently small. The largest isolated-row leakage is at most $4\delta/(1+\delta)^2$, since the dominant port fraction is $1/(1+\delta)$ and every other fraction is at most $\delta/(1+\delta)$. Uniform convergence to the isolated rows locally and to zero leakage elsewhere gives the prescribed strict bound after these choices. The same persistence argument proves the claims for four poles.

## 5. Optional output tuning

Choose one extra physical energy $E_0>13s$ above the crossing of the two lead logits, so $f_H(E_0)>f_C(E_0)$. In the point model a direct $HC$ weight $D_0/(f_H(E_0)-f_C(E_0))$ adds any chosen constant $D_0>0$ to $I_H$ and adds $(E_0-\mu_H)D_0$ to the hot heat. It leaves the probe orbit unchanged. Write $I_H=-\sum h_j<0$ before adding the gate, with each $h_j>0$ and its energy $E_j\le13s$. The new hot heat is
$$
 (E_0-\mu_H)(D_0+I_H)+\sum_j(E_0-E_j)h_j.
$$
For $D_0>\max(-I_H)$ both hot heat and output are positive throughout the orbit. For $D_0=-\langle I_H\rangle$, the period mean output is zero and the nonconstant instantaneous output takes both signs. The heat stays strictly positive here too if the original orbit is small enough. Indeed as it shrinks to the Hopf point the first term tends uniformly to zero and the second tends to a positive constant.

Both variants persist for actual swaps and rational devices using one additional distinct center. For the exact zero mean, bracket the point tuning by two nearby positive gate strengths with strict opposite average signs while retaining positive heat and nonconstancy. Over this compact bracket the scattering approximations above are uniform in the strength. The hyperbolic periodic orbit continues continuously along the bracket in the same small return-map neighborhood. Its period averages vary continuously, giving an exact zero by the intermediate value theorem. The strict oscillation persists through this adjustment.

These claims concern the ideal instantaneous inventory model. They give no lower bound on physical frequency or delivered power. The return time diverges under the last common shrinking of widths and the direct compensating weight before scaling can be very large. No time modulation is used.

This is an AI-assisted mathematical result for independent review.
