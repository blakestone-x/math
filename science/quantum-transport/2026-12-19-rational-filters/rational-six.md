---
title: "Six passive rational filters can beat an ideal rectangular switch"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
---

**Proposed constructive theorem.** The six-band fixed-state counterexample
extends to causal reciprocal scattering matrices with a bounded number
of poles. Six filters with two distinct poles apiece suffice to exceed
the leading coefficient $2K_*$ of the ideal one-window switch. This is
a construction for ideal lossless components, not a tested physical
device. The large width and frequency precision requirements persist.

# Statement

Use the setting of the two-pole paper and the project's fixed-state
six-band construction. Permit **all** six transmission pairs. Each of
the four terminals still has just one mode, with no extra ports for
heat or charge. Keep $T_H>T_C>0$, $\mu_H=0$ and
$\mu_C=V=(T_H-T_C)v>0$. The probes have zero integrated particle
and energy currents separately. For an integer $m\ge2$ let $P^{[m]}$
be the power supremum at efficiency at least $1-\delta$ times Carnot
among the reciprocal rational matrices constructed below. The bias and
probe states may vary in that supremum. These matrices have at most
$6m$ distinct poles with at most $12m$ total pole multiplicity in the
determinant. All poles are below the real axis.

Write

$$
 W_m(x)=\frac1{(1+x^{2m})^2},\quad
 M_j=\int_{\mathbb R}x^jW_m(x)\,dx\quad(j=0,2),\qquad
 \sigma^2=\frac{M_2}{M_0},\quad R_m=\frac{M_0}{2\sqrt3\,\sigma}.
$$

Then

$$
 \liminf_{\delta\downarrow0}\frac{P^{[m]}(\delta)}{\delta^2}
 \ \ge\ 3R_m K_* .
$$

At $m=2$, $R_2=3\pi/(8\sqrt2)$, so $3R_2=2.4991\ldots$.
Even at the **fixed** witness states of the project's six-band paper
with $T_H=2,T_C=1,V=3$, the achievable coefficient exceeds $2K_*$
for $m=2$. As $m\to\infty$, $R_m\to1$. Thus any strict target below
$3K_*$ can be attained with a finite order chosen independently of
the efficiency gap. This does not give a fixed order attaining $3K_*$.

# Crossings and balances

For clarity we reproduce the algebra of the earlier construction.
Set $\beta_i=1/T_i$, $g=\beta_C-\beta_H>0$, $h=\beta_H/g$,
$E_0=T_Hv$, $z=g(E-E_0)$ and $w(x)=e^x/(1+e^x)^2$.
Choose a fixed $0<e<1/10$ and, in order $H,A,B,C$, put

$$
 s=(0,e,2e,1),\qquad r=(0,e^2,-e^2,0),\qquad
 x_i=v+(h+s_i)z+r_i,\quad f_i=\frac1{1+e^{x_i}} .
$$

The exponential here uses Euler's number. These logits fix the two
probe temperatures and chemical potentials, independently of filter
widths. On edge $l=ij$ let $d_l=s_j-s_i>0$, let $z_l$ be the crossing,
and let $X_l=x_i(z_l)$. Then $x_j-x_i=d_l(z-z_l)$.
Define $D=2-3e$ and signed target currents as follows.

| Edge | $z_l$ | $q_l$ |
|---|---:|---:|
| $HC$ | $0$ | $1/2$ |
| $HA$ | $-e$ | $1/3$ |
| $HB$ | $e/2$ | $2/3$ |
| $AC$ | $e^2/(1-e)$ | $(1-e)/D$ |
| $BC$ | $-e^2/(1-2e)$ | $(1-2e)/D$ |
| $AB$ | $2e$ | $-1/(3D)$ |

The six crossings are distinct. The signed net outflows of both $q_l$
and $z_lq_l$ at both probes vanish by substitution, and the hot outflow
of $q_l$ is $J_0=3/2$. The sign of $AB$ matters. Define

$$
 B=\sum_l \sqrt{d_l/w(X_l)}\,|q_l|^{3/2},\qquad b=\sqrt3\,\sigma,\qquad
 h_l^0=\sqrt{\frac{|q_l|}{d_l w(X_l) M_0 b}} .
$$

# Reciprocal cascade

Take a small $t>0$, $h_l$ near $h_l^0$ and
$\xi_l=(z-z_l)/(t h_l)-\mathrm{sign}(q_l)b$.
Let $D_m$ be the monic polynomial with the $m$ lower half-plane roots of
$1+x^{2m}$. In the two coordinates of edge $l$ apply

$$
 U_l(\xi_l)=\frac1{D_m(\xi_l)}
 \begin{pmatrix}
 \xi_l^m+i/\sqrt2 & 1/\sqrt2 \\
 -1/\sqrt2 & \xi_l^m-i/\sqrt2
 \end{pmatrix},
$$

and use the identity on the other two coordinates. Form $P$ by multiplying
these matrices in table order and define the four-port

$$
 S=P P^{\mathsf T}.
$$

The transpose enforces reciprocity even for noncommuting filters.
For real arguments the two rows of the numerator are orthogonal and
each has squared norm $|D_m|^2=1+\xi_l^{2m}$. Thus each $U_l$ and $S$
is unitary on the real line. They are analytic in the upper half-plane
and tend to the identity at infinity. Applying the maximum principle
to scalar matrix elements between arbitrary unit vectors proves
contractivity there. Each $\det U_l$ is the ratio of the monic upper-
and lower-root polynomials. Squaring the product gives the pole count
in the statement.

A model network is a cascade of reciprocal matched stages with forward
matrix $U_l$, reverse matrix $U_l^{\mathsf T}$ and zero same-side
reflections. Four unit reflectors terminate the far end. Orient the
stages so the return product is $P$. The external response is $S$.
Each stage is lossless and causal in this ideal scattering description.
In particular no isolator is assumed. Each two-coordinate forward
matrix is diagonalized by a constant unitary because it has the form
$(\xi^m I+G)/D_m$ with $G^\dagger=-G$ and $G^2=-I$. The eigenvalues
$(\xi^m\pm i)/D_m$ are ordinary all-pass products after cancellation.
This gives static mixers and single-pole phase factors, with transposed
reverse paths. Physical insertion losses and extra modes in a fabricated
network are outside the model.

In isolation the off-diagonal entry of $U_l U_l^{\mathsf T}$ on that
pair is $-i/D_m^2$. The squared transmission is exactly $W_m(\xi_l)$.
The six-filter response is **not** a sum of six independent spectra.
The next step controls their interference.

# Why the tails and overlaps do not spoil the moments

Let $T_l=|S_{ij}|^2$ and define

$$
 (I_l,Z_l)=\int (1,z)T_l(f_i-f_j)\,dz,\qquad
 S_l=\int T_l\,d_l(z-z_l)(f_i-f_j)\,dz .
$$

Take disjoint fixed bounded open intervals about the six crossings.
Throughout the interval about $z_l$, every other factor is
$I+O(t)$, with off-diagonal entries $O(t^m)$. All estimates are uniform
on a small compact positive box of $h_l$ values. In the product defining
$S$, entries connecting a different pair are $O(t^m)$ because at least
one off-diagonal step outside the active pair is required. The active
off-diagonal entry is bounded by
$C[(1+|\xi_l|^m)^{-1}+t^m]\le C'/(1+|\xi_l|^m)$ on this interval.
For each fixed $\xi_l$, the other factors tend to the identity and
$T_l\to W_m(\xi_l)$. Outside all six intervals every off-diagonal entry
is $O(t^m)$, uniformly even at infinity. Thus contributions from
outside an edge's own interval are $O(t^{2m})$ in all three integrals
by integrability of the Fermi differences with polynomial weights.

On the active interval, rescale to $\xi_l$. The bound
$|f_i-f_j|\le d_l |z-z_l|/4$ gives a common integrable majorant
$C(1+\xi_l^2)/(1+|\xi_l|^{2m})$ for the rescaled integrands.
Consequently, writing $\nu_l=\mathrm{sign}(q_l)$,

$$
 \begin{aligned}
 (I_l,Z_l)/t^2&\to
 \nu_l d_l w(X_l) h_l^2 M_0 b(1,z_l),\\
 S_l/t^3&\to d_l^2 w(X_l) h_l^3 M_0(\sigma^2+b^2).
 \end{aligned}
$$

Here $m\ge2$ ensures $t^{2m}=o(t^3)$. Convergence is uniform in
the box, by uniform convergence on bounded $\xi_l$ intervals and the
common tail bound. This step uses fixed $e$ before $t\to0$.

## Exact finite-width balances

Hold the $HC$ and $AB$ widths at their reference factors $h_l^0$.
For the other four factors form the continuous map $F_t$ of the
two signed probe outflows of $(I_l,Z_l)/t^2$. Its uniform limit $F_0$
has a zero at the reference factors. Its derivative $J$ there is
invertible. In fact the two blocks have columns that are nonzero
multiples of $(1,z_{HA}),(1,z_{AC})$ and $(1,z_{HB}),(1,z_{BC})$,
respectively. Each pair is independent.

In a sufficiently small closed ball about that zero the map
$h\mapsto h-J^{-1}F_0(h)$ has derivative norm at most $1/2$.
Uniform convergence implies that $h\mapsto h-J^{-1}F_t(h)$ maps the
ball into itself for all sufficiently small $t$. Brouwer's fixed-point
theorem supplies exact roots, and the same norm bound shows their
distance from the reference point tends to zero. This bypasses any
assumption of differentiability in $t$ at the singular limit.
Since $E=E_0+z/g$, these roots give both physical balances.

## Efficiency and power

At those roots, hot particle current is $I=t^2(J_0+o(1))/g$.
Total entropy production equals $g(Q-E_0 I)$ by affinity linearity,
both probe balances and conservation. The entropy integral gives

$$
 g(Q-E_0 I)=\frac{t^3}{g}(C_m B+o(1)),\qquad
 C_m=\frac{\sigma^2+b^2}{\sqrt{M_0}\,b^{3/2}}.
$$

Thus the relative Carnot deficit is $t(C_m B/(gE_0 J_0)+o(1))$.
For a prescribed $\delta$, choose
$t=(1-\eta)\delta\,gE_0J_0/(C_m B)$ with any fixed $0<\eta<1$.
For sufficiently small $\delta$ the efficiency and positivity conditions
hold. Taking the limit inferior and then letting $\eta\downarrow0$
yields the fixed-state bound

$$
 \liminf_{\delta\downarrow0}\frac{P^{[m]}(\delta)}{\delta^2}
 \ \ge\
 K(v)\frac{J_0^3}{w(v) B^2}\,\frac{8}{9C_m^2}
 =K(v)\frac{J_0^3}{w(v) B^2}\,R_m .
$$

Here $K(v)=(9/8)(V/g)(gE_0)^2w(v)$ as in the two-pole paper.
Now send $e\downarrow0$. The terms of $B\sqrt{w(v)}$ from $HA,HB,AB$
tend to zero and the other three tend to $1/(2\sqrt2)$ each.
Maximizing over $v$ proves the theorem. To evaluate $R_m$, the beta
integral gives $M_j=(\pi/m)(1-r)/\sin(\pi r)$ with
$r=(j+1)/(2m)$. In particular $M_0=3\pi/(4\sqrt2)$,
$M_2=\pi/(4\sqrt2)$ for $m=2$, and the limiting moments as
$m\to\infty$ are $2$ and $2/3$.

# A fixed-state certificate

Take $T_H=2,T_C=1,V=3,e=1/100,m=2$. In table order the six terms of
$B\sqrt{w(3)}$ are strictly bounded above by

$$
 (354,\ 20,\ 78,\ 355,\ 348,\ 8)/1000.
$$

Indeed $|(\log w)'|\le1$ implies
$\sqrt{w(3)/w(X_l)}\le 1/(1-|X_l-3|/2)$. The rest follows by squaring
positive rationals. The sum is below $1.166$. The maximizer $v_*$ of
$K$ lies between $3$ and $13/4$ since $v_*\tanh(v_*/2)=3$ and
$\exp(13/4)>25$. The log derivative $3/v-\tanh(v/2)$ decreases
and is below $2/21$ at $3$ since $\exp(3)>20$. Hence
$K(3)/K_*\ge\exp(-1/42)>41/42$.
With $\pi>3.14,\sqrt2<1.415$, the coefficient divided by $K_*$
is at least

$$
 \frac{41}{42}\frac{(3/2)^3}{1.166^2}
 \frac{3(3.14)}{8(1.415)}>2.016.
$$

These rational inequalities give a strict margin without relying on
optimization or floating-point integration. The finite-gap simulations
test exact balance numerically. Their tiny absolute powers are an
important limitation. The pole count remains bounded as $\delta$
decreases, but all physical linewidths in the fixed-state family
vanish in proportion to $\delta$. The corresponding resonant response
times grow. A finite minimum linewidth or appreciable broadband loss
could remove the gain entirely.

# Transfer to fixed larger terminal budgets

The same construction gives a pole budget for any **finite, separated**
list of affine crossings satisfying the following conditions at fixed
reservoir states.

* Each active terminal pair $l$ has nonzero signed total current $q_l$,
  slope $d_l>0$ in the listed orientation, and multiplicity $n_l$ no
  larger than the smaller endpoint mode count.
* The outflows of $q_l$ and $z_l q_l$ balance at all probes and the net
  hot outflow $J_0$ is positive.
* The two lead edges at every probe are present. More generally the
  linear map from changes of currents to probe particle and moment
  residuals has full row rank.

Make each $U_l$ act on $n_l$ disjoint pairs simultaneously. Reuse those
modes for other stages as required. The number of determinant poles
counted with multiplicity is at most $2m\sum_l n_l$.
Replace $d_l w(X_l)$ by $n_l d_l w(X_l)$ in the reference widths, and
use

$$
 B=\sum_l\sqrt{d_l/(n_l w(X_l))}\,|q_l|^{3/2}.
$$

The local limiting transmissions are $n_l W_m$ for the active pair
and zero for the others. All contributions involving a different
off-diagonal step obey the same bounds with constants depending on
the fixed matrix size. Inactive pairs likewise contribute $O(t^{2m})$
because the occupation differences decay at infinity. The two moment
limits therefore pick up exactly $n_l$. The lead edges guarantee
independent two-column blocks as before. In the general rank formulation
choose a nonsingular column minor, since the derivative with respect
to each width rescales its column by a nonzero constant. The same ball
argument proves exact balances. This proves an achievable coefficient of
$R_m$ times that of the corresponding rectangular-band allocation.

For example, apply this to the project's weighted construction for
$r\ge3$ probes, with $N_k$ counting all terminals having at least $k$
modes, leads included. That construction uses all cross-group edges at
full pair multiplicity, totaling
$C=\sum_k\lfloor N_k^2/4\rfloor$, and $2r-2$ single-mode internal
edges. Its fixed-separation data have the stated rank and balancing
properties. In its vanishing-separation limit $J_0\to C$ and
$B\sqrt{w(v)}\to C$. Thus $2m(C+2r-2)$ determinant poles suffice
for a lower bound $R_m C K_*$. This application uses the weighted
paper's crossing construction in addition to the transfer proved here.
It takes the small-deficit limit first with the number of probes and
all mode counts fixed.

The moment formula gives a quantitative order estimate. Put
$x=1/(2m)$. Then $M_0=2(1-x)\pi x/\sin(\pi x)$ and
$M_2=(2/3)(1-3x)3\pi x/\sin(3\pi x)$. Expanding
$\log R_m=(3\log M_0-\log M_2-\log12)/2$ gives

$$
 R_m=1-\frac{\pi^2-3}{8m^2}+O(m^{-3}).
$$

In particular this is an upper bound of order
$(C+2r-2)/\sqrt{\varepsilon}$ on the required determinant pole count
for a relative loss $\varepsilon$ in the limiting coefficient. A
matching lower bound on necessary order is open. This estimate does
not bound the widths away from zero or provide fabrication tolerances.
