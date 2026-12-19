---
title: "Global return to the optimal two-probe equilibrium"
date: "19 December 2026"
geometry: margin=0.85in
fontsize: 11pt
---

Fix the [optimal reciprocal device](../2026-12-19-two-probe-optimum/README.md), including the voltage and all eight routing boundaries. Allow both probes to change temperature and potential. The heart of the problem is the internal swap. It can give a negative term in the usual dissipation test at a nonequilibrium steady state. Here a separate bound on each probe's possible contribution reduces a global four-dimensional problem to two small two-dimensional calculations.

**Proposed computer-assisted theorem.** The four integrated balance equations have a unique solution over all positive probe temperatures and all real probe potentials. No heat cap, power constraint or initial proximity is required. For instantaneous currents and any fixed probe densities of states bounded above and bounded away from zero on the real line, this equilibrium is globally exponentially stable in the four temperatures and potentials of the two probes. Constant densities are a special case. The decay bound below uses the chosen physical time and density units, with $k_B=h_{\rm Planck}=1$.

# 1. Fixed spectra and the dissipation inequality

The reference state is the first five coordinates of the [certified stationary root](../2026-12-19-local/frontier.md). Write $v$ for its fixed bias, $x=E-2v$ and $F(z)=(1+\exp z)^{-1}$. The lead logits are $z_H=v+x/2$ and $z_C=v+x$. The reference probe logits are $z_A^*=a+bx$ and $z_B^*=d+ex$ with
$$
 (v,a,b,d,e)\simeq(1.51406920,1.19473009,.87075590,1.65639133,.52779863).
$$
Use the exact root throughout. Let $I_A,I_B$ be the energy sets for $AC,HB$ respectively, and $J$ the set for $AB$. The direct exchange $HC$ has no effect on the balance equations once the leads are fixed. Full swaps and reflection give the following approximate sets, with exact endpoints as in the local theorem.

| Set | Intervals in $x$ |
|:---:|:---|
| $I_A$ | $(-\infty,-2.694826),\ (-2.470822,.181193),\ (16.834403,\infty)$ |
| $I_B$ | $(-\infty,-5.224781),\ (-5.119753,.181193),\ (16.834403,\infty)$ |
| $J$ | $(1.346119,5.140352)$ |

An arbitrary probe state has $z_i=(x-\nu_i)/T_i$, where $\nu_i=\mu_i-2v$, $T_i>0$ and $i=A,B$. Set $f_i=F(z_i)$ and use stars at the reference. With $u=(1,x)^\top$, the outgoing current vectors are
$$
 \mathcal F_i=\int_{I_i}u(f_i-f_{l_i})\,dx+\int_J u(f_i-f_j)\,dx,\qquad
 l_A=C,\quad l_B=H ,
$$
where $j$ is the other probe. Denote by $d_i$ the two coefficients of the affine difference $p_i=z_i-z_i^*=d_i^\top u$, and put $r_i=\|d_i\|_\infty$. We prove
$$
 \boxed{\displaystyle
 D:=-\sum_i d_i^\top\mathcal F_i
       \ \ge\ \frac1{20}\sum_i\min(r_i^2,4r_i).}
 \tag{1}
$$
This immediately proves uniqueness, since both vectors vanish at the reference by the local theorem.

Subtract the zero reference currents. With $h_i=f_i^*-f_i$ this gives
$$
 D=\sum_i\int_{I_i}p_i h_i\,dx+
              \int_J(p_A-p_B)(h_A-h_B)\,dx .
 \tag{2}
$$
Each external term is nonnegative pointwise. We charge any negative internal term to one probe at that energy.

# 2. Four sign cases on the internal interval

On $J$ put $A=z_A^*$, $B=z_B^*$, $r=A-B$ and $R=F(B)-F(A)$. Here $A\ge B>0$ and $r,R\ge0$. These signs follow from the lower endpoint of $J$ being the reference occupation crossing and $b>e$. Write $g=-F'=F(1-F)$ and $\bar g(w)=g(\max(0,w))$. The following charges use only the argument of the indicated probe, at each fixed $x$:
$$
\begin{aligned}
 C_A(s)&=\min(g(B)s^2/4,Rs) &&(s\ge0),\\
 C_A(-s)&=\min(\bar g(B-s)s^2/4,r^2/16) &&(s\ge0),\\
 C_B(s)&=0 &&(s\ge0),\\
 C_B(-s)&=Rs\,\mathbf1_{\{s>A+B\}} &&(s\ge0).
\end{aligned}                                                        \tag{3}
$$
Then $-(p_A-p_B)(h_A-h_B)\le C_A(p_A)+C_B(p_B)$.

Indeed, opposite signs of $p_A,p_B$ give a nonnegative term in (2) because each $h_i$ has the sign of $p_i$. Equal perturbations give zero. Otherwise write $s>t\ge0$ for the larger and smaller magnitudes.

* If $p_A=s,p_B=t$, then $h_B\le t g(B)$ and $h_A\ge0$. Also $f_B\ge f_A$ and $h_B-h_A=R-(f_B-f_A)\le R$. Multiplying by $s-t$ proves the first charge.
* If $p_B=s,p_A=t$, then $h_B\ge h_A$ because the occupation drop over a positive logit increment decreases with the starting point on the positive half-line. No charge is needed.
* If $p_A=-s,p_B=-t$, then $h_A-h_B\le-h_B\le t\bar g(B-s)$. A charge is needed only when $f_B-f_A>R$, which forces $r-(s-t)>0$. Then $f_B-f_A\le(r-(s-t))/4$. The quadratic $(s-t)(r-(s-t))/4$ is at most $r^2/16$.
* If $p_B=-s,p_A=-t$, then $h_B-h_A\le R$ since $f_B\ge f_A$. A charge is needed only when $s>A+B$. To see this, $F(w-s)-F(w)$ is the integral of $g$ over an interval of length $s$ centered at $w-s/2$. It decreases with the absolute center. If $s\le A+B$ then $|A-s/2|\ge|B-s/2|$, so the increase starting at $A$ with decrement $t$ is no larger than the increase starting at $B$ with decrement $s$.

Thus it suffices to check, separately at each probe,
$$
 \int_{I_i}p_i h_i\,dx-\int_J C_i(p_i)\,dx
 \ge \tfrac1{20}\min(r_i^2,4r_i).                                  \tag{4}
$$

# 3. Compact two-dimensional verification

For the probe being checked write $p_i=\tau w(x)$ with $\tau=r_i>0$ and $w(x)=p+qx$, $\max(|p|,|q|)=1$. Zero radius gives equality in (4). Take all four faces of this unit square, including directions corresponding to inadmissible final slopes. Only compact intervals are used for the lower bound, so no convergence of currents is needed for those directions. Divide by $\tau^2$ for $0<\tau\le4$, and by $4\tau$ for $\tau\ge4$.

## A lower bound from the fixed external lead

Let $z=z_i^*(x)$ and take an increment of magnitude $s\ge0$. Put $c=1-F(z)$ for a positive increment and $c=F(z)$ for a negative one. The occupation change in absolute value is
$$
 g(z)\frac{\exp(s)-1}{1+c(\exp(s)-1)}
 \ge s g(z)\frac{2+s}{2+cs(2+s)} .
$$
This follows by inserting the quadratic lower bound for $\exp(s)$. The last ratio has derivative of the sign of $2-c(2+s)^2$, so its minimum on an interval starting at zero is at an endpoint.

On an energy cell times an angular interval take a lower bound $k$ on $|w|$, using zero if the sign is not fixed. For $\tau\le v_1\le4$ a lower bound for the normalized external integrand is
$$
 k^2 g_{\min}
 \min\left(1,\frac{2+v_1 k}{2+c_{\max}v_1 k(2+v_1 k)}\right).       \tag{5}
$$
First reduce the magnitude of $w$ to $k$, since the exact product of the magnitude and occupation change increases. Then use the preceding estimate on $0\le s\le v_1 k$. For $\tau\ge4$, after division by $4\tau$, the exact product is still increasing in $\tau$ because the occupation change grows. Formula (5) with $v_1=4$ therefore suffices.

Use just the following subsets of the external intervals, ignoring the rest of their nonnegative contributions:
$$
 [-12,-2.70]\cup[-2.47,.18]\subset I_A,\qquad
 [-12,-5.23]\cup[-5.11,.18]\subset I_B.
$$

## Upper bounds for the charges

Cover $J$ by $[1.34,5.15]$. Let $P,N$ be upper bounds on $[w]_+,[-w]_+$ respectively over the cell and angular interval. Use upper bounds on $R,r$, clipped from below at zero on cells overlapping an endpoint of $J$. Write $B_-$ and $m>0$ for lower bounds on $B$ and $A+B$.

For $u_1\le\tau\le v_1\le4$, divide (3) by $\tau^2$. For probe $A$ take the larger of
$$
 \min(\bar g(B_-)P^2/4,RP/u_1),\qquad
 \min(\bar g(B_--v_1 N)N^2/4,r^2/(16u_1^2)).
 \tag{6}
$$
Omit the terms dividing by $u_1$ when $u_1=0$. For probe $B$ use zero if $v_1 N\le m$. Otherwise use $RN/u_1$ for positive $u_1$ and $RN^2/m$ if $u_1=0$, since a positive charge requires $\tau N>m$.

For $\tau\ge4$ divide (3) by $4\tau$. For probe $A$ use $\max(RP/4,r^2/256)$ and for probe $B$ use $RN/4$. These bounds cover the entire unbounded interval without any restriction on the probe potentials or temperatures.

## Replay and integer arithmetic

Run the [checker](check.py) with the [local root file](../2026-12-19-local/root.txt). The local proof encloses its twelve root coordinates within $10^{-19}$ of the decimal entries. The checker confirms the logit coefficient enclosures at scale $10^5$ and verifies that the angular and energy checks use valid subsets and supersets. For the crossings it evaluates the root box corners with rational arithmetic. Each crossing ratio is fractional linear in each variable separately, with denominator of fixed strict sign, so this suffices. The hot price intercept in those ratios is $v(1-2\lambda)$.

The energy cells have width $1/X$ with $X=100$. The angular coordinates and radii use scale $P_0=1024$ in the code's integer arithmetic, making the scales for $w$ and $\tau w$ respectively $H=P_0 X$, $M=P_0 H$. For each affine range take separate interval bounds on its two terms. The checker rounds probe logits outward to multiples of $1/Z$, $Z=10^4$.

The occupation table at these grid points uses scale $G=10^8$. Bound $\exp(-1/Z)$ by alternating Taylor sums of orders seven and six. Using scale $10^{21}$, round the powers outward and convert to $F$ at scale $G$, explicitly verifying an error of at most two units for each rounded lower value. Reflect to negative logits. At a nonnegative grid argument the corresponding rounded-down $Gg$ is a lower bound, since $f(1-f)$ increases on $[0,1/2]$. Adding four units gives an upper bound by its Lipschitz constant one. Monotonicity and symmetry now bound all values required in (5) and (6).

Both integrals are accumulated at scale $X H^2 G$. For instance, let $n$ be the integer representing $v_1 k$ at scale $M$ and $c$ the upper bound on $c_{\max}$ at scale $G$. The coefficient compared with 1 in (5) becomes the rational number
$$
 \frac{(2M+n)GM}{2M^2G+c n(2M+n)} .
$$
The lower integrands are rounded down. Upper integrands use integer floor plus one unit. All operations use Python integers or exact fractions.

Each face starts with a rectangle for the angular parameter and radius $[0,4]$ and a separate angular interval for the whole unbounded range. A failed comparison leads to bisection of the longer coordinate and examination of both closed children. The [recorded run](check.log) accepts 503 boxes. Its smallest certified margin has numerator $5{,}244{,}129{,}772{,}049{,}743{,}720$ at scale $104{,}857{,}600{,}000{,}000{,}000{,}000$, strictly exceeding $1/20$ in physical units. This proves (4) and hence (1).

# 4. Thermodynamic storage and a uniform decay estimate

Use the instantaneous inventory law of the [earlier stability calculation](../2026-12-19-fixed-heat/stability.md). Here each probe has a fixed measurable density of states $\rho_i$ satisfying
$$
 0<m\le\rho_i(x)\le M<\infty
$$
almost everywhere on the full line. The constants $m,M$ below concern storage, independently of the integer scales in Section 3. Put $y_i=(\nu_i/T_i,-1/T_i)$, so $z_i=-y_i^\top u$. The inventory and its evolution are
$$
 n_i=\int_{\mathbb R}\rho_i(x)u\big(f_i-\mathbf1_{x<0}\big)\,dx,
 \qquad \dot n_i=-\mathcal F_i .
 \tag{7}
$$
The fixed subtraction makes particle and relative-energy inventories finite. This model has no delay, feedback, change of the spectra or extra heat current. The density bounds are assumptions on the reservoirs.

Let $\mathcal K(p,q)=p\log(p/q)+(1-p)\log((1-p)/(1-q))$. Use
$$
 \mathcal B=\sum_i\int\rho_i(x)\mathcal K(f_i,f_i^*)\,dx,\qquad
 \mathcal B_0=\sum_i\int \mathcal K(f_i,f_i^*)\,dx .
$$
The derivative of $\mathcal K(f_i,f_i^*)$ in its first argument is $-p_i$, so by (7)
$$
 \dot{\mathcal B}=\sum_i d_i^\top\mathcal F_i=-D .
$$
All differentiations under the integral on compact subsets of the state space are justified by exponential decay. For unit density a direct integration gives
$$
 \mathcal B_0=
 \sum_i\frac{(\nu_i-\nu_i^*)^2/2+\pi^2(T_i-T_i^*)^2/6}{T_i^*}.
 \tag{8}
$$
For example, the unit-density inventory is $(\nu,\nu^2/2+\pi^2 T^2/6)^\top$. Split at $x=\nu$, use $F(-x)=1-F(x)$ and $\int_0^\infty x F(x)\,dx=\pi^2/12$. The differential of the unit divergence is $-d_i^\top dn_i$, which integrates to (8) with value zero at the reference.

To obtain a rate independent of the initial size, we add a large-state bound to (1). At an external contact the identity
$$
 (z_i-z_i^*)(f_{l_i}-f_i)
 =\mathcal K(f_i,f_i^*)-\mathcal K(f_{l_i},f_i^*)
      +\mathcal K(f_{l_i},f_i)
$$
holds pointwise. The middle cost integrated over the full line is below 10 for each probe by (8) applied to the corresponding lead. Indeed all reference and lead temperatures are in $[1,2]$ and all shifted potentials are in $[-4,0]$. The missing region $\mathbb R\setminus I_i$ lies in $[-6,17]$, where $\mathcal K(f_i,f_i^*)\le\log(1+\exp(|z_i^*|))<20$. On $J$ the actual contribution to $D$ before subtracting reference currents satisfies
$$
 ((z_A-z_B)-(z_A^*-z_B^*))(f_B-f_A)\ge-|z_A^*-z_B^*|>-2.
$$
Its length is below 4. Combining these estimates gives
$$
 D\ge\mathcal B_0-1000.                                           \tag{9}
$$

If $\mathcal B_0\ge2000$, (9) yields $D\ge\mathcal B_0/2$. If $\mathcal B_0\le2000$ and either $r_i\ge1/4$, (1) gives $D\ge1/320$. In the remaining case $T_i<4$ since both reference inverse temperatures exceed $1/2$. Also
$$
 |T_i-T_i^*|\le T_i T_i^* r_i,\qquad
 |\nu_i-\nu_i^*|\le T_i(1+|\nu_i^*|)r_i .
$$
Formula (8) then gives $\mathcal B_0\le400\sum_i r_i^2$. In all cases
$$
 D\ge10^{-6}\mathcal B_0,\qquad
 \mathcal B(t)\le\mathcal B(0)\exp(-10^{-6}t/M)
 \tag{10}
$$
as long as the solution exists, since $m\mathcal B_0\le\mathcal B\le M\mathcal B_0$. The decay constant is conservative. For constant density at each probe, the storage is exactly the weighted sum in (8) with those two densities as weights.

# 5. No freezing or finite-time escape

In the $y_i$ coordinates the derivative of inventory is the positive definite matrix $\int\rho_i g(z_i)uu^\top dx$. Hence (7) is a smooth local ordinary differential equation for every pair of positive temperatures. Equations (8) and (10) bound the temperatures from above and confine the shifted potentials to a compact interval depending on the initial state. We must still exclude reaching zero temperature.

The particle derivatives stay bounded on this region. For instance $\int|f_i-\mathbf1_{x<0}|\,dx\le|\nu_i|+2T_i\log2$ and similarly for each lead. To estimate the heat derivative at probe $i$, replace its current occupation by $\mathbf1_{x<\nu_i}$ while keeping the other reservoirs unchanged. The internal term in the inflow $(\dot n_i)_2-\nu_i(\dot n_i)_1$ is then nonnegative, and the external term is
$$
 \int_{I_i}(x-\nu_i)\big(f_{l_i}(x)-\mathbf1_{x<\nu_i}\big)\,dx .
$$
It is strictly positive for every finite $\nu_i$ and continuous, hence has a strictly positive minimum on the compact interval. Restoring the actual probe occupation costs at most $\pi^2 T_i^2/6$, the integral of $|x-\nu_i|\,|f_i-\mathbf1_{x<\nu_i}|$ on the full line. Here the two incident bands are disjoint. Thus this heat inflow exceeds some $c>0$ whenever $T_i$ is sufficiently small.

In physical coordinates a change of variable $s=(x-\nu_i)/T_i$ gives
$$
 \begin{pmatrix}
 (\dot n_i)_1\\ ((\dot n_i)_2-\nu_i(\dot n_i)_1)/T_i
 \end{pmatrix}
 =
 C_i
 \begin{pmatrix}\dot\nu_i\\\dot T_i\end{pmatrix},
 \quad
 C_i=\int g(s)\rho_i(\nu_i+T_i s)
 \begin{pmatrix}1&s\\s&s^2\end{pmatrix}ds.
$$
In the positive definite order $m\,\mathrm{diag}(1,\pi^2/3)\preceq C_i\preceq M\,\mathrm{diag}(1,\pi^2/3)$. The inverse has bounded entries with its second diagonal bounded away from zero. Thus $\dot T_i$ is positive for all sufficiently small $T_i$ by the heat and particle estimates. This gives a positive lower bound for each temperature along the trajectory. The solution stays in a compact subset of the open state space and extends uniquely for all future times.

Finally write $E(t)$ for the Euclidean distance to the reference in $(\mu_A,T_A,\mu_B,T_B)$. Equations (8) and (10) imply, for all initial states,
$$
 E(t)\le\sqrt{8M/m}\ \exp(-10^{-6}t/(2M))\, E(0).
$$
This is global exponential attraction for the stated law. It provides no such claim for a finite band of storage states, a density approaching zero in a tail, a spectrum that varies with the probe states, delayed currents or a microscopic transient outside local Fermi equilibrium. The static uniqueness proof does not use a storage model.

This is an AI-assisted research proposal for independent review.
