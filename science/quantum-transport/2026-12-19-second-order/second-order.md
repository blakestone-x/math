---
title: "The first power loss below the three-channel limit"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
---

**Proposed second-order theorem.** Fix $T_H>T_C>0$. Use one mode
per terminal, two independently balanced Fermi probes, full-line
Landauer currents, reciprocal probabilities and no additional heat
leak. Let $P_{\max}(\delta)$ be the supremum of power over all
measurable unitary scatterers and biases with positive hot heat and
efficiency at least $1-\delta$ times Carnot. The probes may change
with $\delta$. Then, subject to the project's two-probe upper proofs,

$$
 \boxed{\displaystyle
 \frac{P_{\max}(\delta)}{K_*\delta^2}
 =3-\mathcal C\sqrt\delta+o(\sqrt\delta),\qquad
 8.9168636931798<\mathcal C<8.9168636931799 .}
$$

In this normalization the loss coefficient is **independent of both
temperatures**. The same upper bound holds using only symmetric
probabilities with the incident mode constraints. The matching
construction uses six disjoint intervals with exact probe balances.
The construction is measurable, with no claim that a fixed rational
device attains this expansion. The error term has no explicit finite
range of validity.

The main mechanism is the entropy paid for returning charge to the
two probes. At the sharp second order both probe temperatures tend
to the hot lead's temperature, the direct window lies in the middle
of three adjacent windows, and the return crossings have distinct
finite limits. This supplies a reason to study nearly coincident
endpoints when counting poles.

# Definitions and prior inputs

Use $k_B=h_{\rm Planck}=1$, $\mu_H=0$, $\mu_C=V>0$,
$\beta_i=1/T_i$, $c=\beta_C-\beta_H$, $\Delta=T_H-T_C$,
$v=V/\Delta$, $U=T_H v$. Set

$$
 \begin{aligned}
 x_i&=\beta_i(E-\mu_i),&
 f_i&=(1+\exp x_i)^{-1},&
 g(x)&=\frac1{4\cosh^2(x/2)},\\
 M&=v_*^3 g(v_*)=\max_{v>0}v^3 g(v),&
 g_0&=g(v_*),&
 K_*&=\frac98\frac{T_H}{T_C}\Delta^2 M .
 \end{aligned}
$$

The unique maximizer solves $v_*\tanh(v_*/2)=3$. The edge current is
$j_{ij}=T_{ij}(f_i-f_j)$, with $T_{ij}=T_{ji}$ and incident sums at
most one. At each probe the charge and energy moments of its net
outgoing current vanish. At the hot lead the corresponding moments
in $dE$ are $I,Q$. Write $P=VI$. Introduce dimensionless variables

$$
 z=c(E-U),\quad h=\frac{\beta_H}{c},\quad
 \eta=\frac32\frac{cU\delta}{1-\delta},\quad
 \lambda=\frac{\eta}{v},\qquad J=cI.
$$

Then $x_H=v+h z$, $x_C=v+(h+1)z$. Define
$S_{ij}=\int(x_j-x_i)j_{ij}\,dz\ge0$ and $S=\sum_{i<j} S_{ij}$.
The probe balances give $S=c^2(Q-UI)$, so the efficiency condition
becomes $S\le(2/3)\eta J$. Throughout the proof all integrals after
the change of variables use $dz$.

For the upper bound consider any sequence with
$P/(K_*\delta^2)\ge3-O(\sqrt\delta)$. We use the first part of
*Counting resonances at three almost optimal energy windows*
through its window deficit estimate (2), with
$\varepsilon=\sqrt\delta$. That argument uses the project's
*Uniform upper bounds outside a compact crossing problem* and
*An analytic bound for the four nearby crossings*. It does not
require rationality or analyticity. Here are the inputs in the
present units.

* $v\to v_*$, so $\eta\asymp\delta$. One lead, called $0$, and both
  probes form a group $G=\{0,A,B\}$. Their temperatures and chemical
  potentials converge to those of $0$. The other lead is $o$. Use
  $m=1$ if $0$ is hot and $m=-1$ if $0$ is cold. Set
  $h_0=\beta_0/c$ and $s_0=(\beta_0-\beta_H)/c\in\{0,1\}$.
* Each edge $io$, $i\in G$, has an advantageous interval starting at
  its crossing $z_i$ of length $\eta(1+o(1))$, with
  $m(x_o-x_i)=(1+o(1))(z-z_i)$. In the coordinate
  $(z-z_i)/\eta$ the transmission tends in local $L^1$ to
  $\mathbf1_{[0,1]}$. Indeed the weighted estimate (2) there gives
  this convergence off arbitrarily small endpoint neighborhoods.
  The starting points obey $|z_i-z_j|\ge(1-o(1))\eta$ for every
  distinct $i,j$.
* $S_{\rm int}=\sum_{i<j,\ i,j\in G}S_{ij}=O(\eta^{7/2})$.
  Also $S=O(\eta^3)$ and $J=O(\eta^2)$, by the efficiency condition
  and the leading bound.

These imply

$$
 \int m j_{io}\,dz=(g_0/2+o(1))\eta^2,\qquad i\in G. \tag{1}
$$

On bounded scaled intervals this follows by the linearized Fermi
difference at the crossing. The integral of $|j_{io}|$ outside
$|z-z_i|\le R\eta$ is at most $C\eta^2/R$ by $S_{io}$. In addition,
$J=\sum_{i\in G}\int m j_{io}\,dz$ by charge conservation.

# Compactness at the scale of the loss

## Both probes stay within order $\eta$ of one lead

Every nonempty subset of the probes must exchange charge of order
$\eta^2$ with the rest of $G$ by (1) and balance. Hence the internal
edges carrying absolute current $\int|j_{ij}|\,dz\ge c_1\eta^2$
form a connected graph on $G$ for some fixed $c_1>0$. Any disconnected
component missing $0$ would violate this cut condition.

Consider such an edge, writing $x_j-x_i=A z+B$. For large fixed $D$
at least $c_1\eta^2/2$ of the absolute current lies on
$|A z+B|\le D\eta^{3/2}$, by the edge entropy budget. The Fermi
derivative on the segment between the logits is bounded by
$C e^{-\gamma |z|}$ for some fixed $\gamma>0$ because all group slopes
stay bounded away from zero and all intercepts stay bounded.
For $A\ne0$ the absolute current in that region is at most

$$
 C\frac{D^2\eta^3}{|A|}
 \exp\left[-\gamma\frac{(|B|-D\eta^{3/2})_+}{|A|}\right] .
$$

This follows by integrating $|A z+B|$ on that region. Thus
$|A|\le C'\eta$ and
$|B|\le D\eta^{3/2}+\gamma^{-1}|A|\log(C'\eta/|A|)=O(\eta)$,
using boundedness of $u\log(1/u)$ on $[0,1]$. For $A=0$ the
intercept bound is immediate. Connectivity now gives a bounded
parameterization of the three group logits,

$$
 x_i=v+h_0 z+m\eta(a_i z+b_i),\qquad a_0=b_0=0 . \tag{2}
$$

Pass to limits of all $a_i,b_i$, denoting them by the same letters
when no confusion can arise. Since
$z_i=\eta b_i/(1-\eta a_i)$, we have $|b_i-b_j|\ge1$ in the limit.
All external first moments $\int z j_{io}\,dz$ are $O(\eta^3)$ by
(1) and $\int |z-z_i||j_{io}|\,dz=O(\eta^3)$.

## No unobserved energy current at infinity

We need limits of both internal moments. When
$\Delta a=a_j-a_i$ has nonzero limit, the crossing tends to
$Z_{ij}=-(b_j-b_i)/\Delta a$, finite and nonzero.
The entropy estimate gives

$$
 \int |z-Z_{ij}^{\rm actual}|\,|j_{ij}|\,dz=O(\eta^{5/2}),
$$

where $Z_{ij}^{\rm actual}$ uses the prelimit coefficients.
Inside distance $\sqrt\eta$ of this crossing the absolute current
integral is $O(\eta^2)$ by the bounded derivative. Outside, use the
last display to obtain the same bound.

If $\Delta a$ tends to zero, then

$$
 \int (1+|z|)|j_{ij}|\,dz=o(\eta^2). \tag{3}
$$

To prove this, write $\Delta b=b_j-b_i$ and take fixed $R>1$.
Where $|\Delta a z+\Delta b|>R\sqrt\eta(1+|z|)$, the integral
is at most $C\eta^2/R$ by the entropy bound. The tail
$|z|>\eta^{-1/4}$ is negligible by exponential decay. Elsewhere
on a shell $n\le |z|<n+1$, the remaining region satisfies
$|\Delta a z+\Delta b|\le R\sqrt\eta(n+2)=o(1)$ uniformly.
Since $|\Delta b|\ge1/2$ eventually, any nonempty such region
requires $|\Delta a|\ge c_2/(n+2)$. Its length is bounded by
$C R\sqrt\eta(n+2)^2$. The shell's weighted current is therefore
at most $C R^2\eta^2(n+2)^4e^{-\gamma n}$. Each fixed shell
eventually contributes zero. Sum by domination, then send $R$ to
infinity. This proves (3).

## The return network is forced

Let $q_{ij}$ denote the subsequential limits of
$\int m j_{ij}\,dz/(g_0\eta^2/2)$ on internal edges. The energy
moments in the same normalization tend to $Z_{ij}q_{ij}$ for finite
crossings. If the limiting slope gap vanishes, both moments vanish
by (3), and we interpret this product as zero. Put
$u=q_{0A}$, $w=q_{0B}$ and $r=q_{AB}$. The two probe balances
for charge and the two for energy become

$$
 u=1+r,\qquad w=1-r,\qquad
 u Z_{0A}=-w Z_{0B}=r Z_{AB}=F . \tag{4}
$$

Here $F$ cannot vanish. Every nonzero current has a finite nonzero
crossing and $u+w=2$. Hence all three currents are nonzero,
$r\notin\{-1,0,1\}$, and all three crossings are finite.

Substitution of the crossing formulas from (2) into (4) gives
$a_A=-b_A u/F$, $a_B=b_B w/F$ and
$a_B-a_A=-(b_B-b_A)r/F$. Therefore $b_A+b_B=0$. Relabel to put
$b_A=d\ge1$ and $b_B=-d$. The remaining parameters are

$$
 \begin{aligned}
 a_A&=-d(1+r)/F,& a_B&=-d(1-r)/F,\\
 Z_{0A}&=F/(1+r),& Z_{0B}&=F/(r-1),&
 Z_{AB}&=F/r .
 \end{aligned} \tag{5}
$$

Thus the direct window is necessarily the middle one, even before
minimizing the second-order coefficient. The return crossings are
pairwise distinct.


# Sharp entropy cost and the power bound

For an internal pair let $X=v_*+h_0 Z_{ij}$ and let
$\Delta a$ be its nonzero limiting slope difference in (2).
For any real $t$,

$$
 \limsup\frac{t\eta^{3/2}\int m j_{ij}\,dz-S_{ij}}{\eta^{7/2}}
 \le \frac{g(X)|t|^3}{6|\Delta a|}.
$$

In fact the positive part is supported where
$m(x_j-x_i)$ lies between zero and $t\eta^{3/2}$. The derivative
there tends uniformly to $g(X)$ in magnitude. Integrate the
quadratic between its two zeros, with slope magnitude
$\eta|\Delta a^{\rm actual}|$ in $z$. Optimizing over $t$ gives

$$
 \liminf\frac{S_{ij}}{\eta^{7/2}}
 \ge \frac{g_0^{3/2}}{3}
 \frac{|q_{ij}|^{3/2}\sqrt{|\Delta a|}}{\sqrt{g(X)}} . \tag{6}
$$

Use $H(x)=g(x)^{-1/2}=2\cosh(x/2)$ and define, for $f\ne0$ and
$r\notin\{-1,0,1\}$,

$$
 \begin{aligned}
 \Phi(f,r)=\frac1{\sqrt{|f|}}\bigg[
 &(r+1)^2 H(v_*+f/(r+1))\\
 &+(r-1)^2 H(v_*+f/(r-1))\\
 &+\sqrt2\, r^2 H(v_*+f/r)\bigg] .
 \end{aligned}
$$

Equations (5) and (6), summed over the three internal pairs, give

$$
 \liminf\frac{S_{\rm int}}{\eta^{7/2}}\ge
 B:=\frac{g_0^{3/2}}{3}\sqrt{d h_0}\,\Phi(h_0 F,r). \tag{7}
$$

To transfer this cost use the affine prices equal to $s_0$ throughout
$G$, with the other lead priced at $1-s_0$. In the present $dz$
units the signed gains from the rigidity argument sum to

$$
 \sum_{i<j}\int[\lambda(\chi_j x_j-\chi_i x_i)-(x_j-x_i)]j_{ij}\,dz
 \ge\eta J/3 .
$$

Normalize by $Z=\lambda^3 M/6$. The right side becomes
$(1-\delta)^2 P/(K_*\delta^2)$. Each external positive gain is
at most $(1+O(\eta)) Z$ by the quadratic integral estimate (1)
of that argument, now using the order-$\eta$ slope bound in (2).
The internal gains sum to $-(1-\lambda s_0)S_{\rm int}$. Since
$Z/\eta^3\to g_0/6$, we have proved

$$
 \begin{aligned}
 \liminf\frac{3-P/(K_*\delta^2)}{\sqrt\delta}
 &\ge \frac{6B}{g_0}\sqrt{\frac32 cT_H v_*}\\
 &= 2\sqrt{\frac32 v_*g_0}\,
    \sqrt{d\,T_H/T_0}\,\Phi(h_0 F,r).
 \end{aligned} \tag{8}
$$

Here $T_0$ is the temperature of lead $0$.
Since $d\ge1$, $T_0\le T_H$, and $\Phi(f,r)=\Phi(-f,-r)$, this
proves the desired lower bound on loss with

$$
 \mathcal C=2\sqrt{\frac32 v_* g_0}
 \inf_{f>0,\ r\notin\{-1,0,1\}}\Phi(f,r). \tag{9}
$$

The bound holds for any sequence with bounded above normalized
loss in (8). Taking devices approaching the supremum gives the
same bound there. The construction below supplies such sequences.
Equality forces $T_0=T_H$ and $d=1$ in every convergent subsequence.

# Attainment with exact balances

Take lead $0$ hot, $v=v_*$, and fix $d>1$, $f>0$ and an admissible
$r$. Put $F=f/h$ and take the slopes in (5). Set $b_A=d$.
Allow $b_B$ to vary near $-d$ while holding these slopes fixed.
Use (2) exactly. All temperatures are positive for small $\eta$.
Set $s=1-\kappa\sqrt\eta$ with fixed $\kappa>B/g_0$.

On each external edge use full transmission from $z_i$ to
$z_i+\eta s$, with $z_i=\eta b_i/(1-\eta a_i)$. These windows are
disjoint for small $\eta$ and sufficiently small fixed neighborhoods
of the reference parameters. Each carries current
$g_0\eta^2s^2/2+O(\eta^3)$ and entropy
$g_0\eta^3s^3/3+O(\eta^4)$ uniformly. This follows by direct
integration using that the Fermi derivative magnitude there is
$g_0+O(\eta)$.

On each internal pair $ij$ in order $0A,0B,AB$, use a window with
one endpoint at its current crossing
$Z_{ij}=-(b_j-b_i)/(a_j-a_i)$. Let $q$ be an adjustable current
parameter near its nonzero reference value $u,w,r$ respectively.
Its length and direction from the crossing are

$$
 \sqrt\eta\sqrt{\frac{g_0|q|}{g(v_*+h Z_{ij})|a_j-a_i|}},
 \qquad \operatorname{sign}\big(q/(a_j-a_i)\big) .
$$

The three crossings remain separated from each other and from zero.
All six intervals are disjoint eventually. Use the indicated two-mode
swap on each interval and reflection everywhere else. The resulting
matrix is symmetric and unitary at each energy.

Rescaling each return interval by $\sqrt\eta$ gives charge and first
moment $(q,Z_{ij}q)+o(1)$ in units $g_0\eta^2/2$. Its entropy in
units $\eta^{7/2}$ equals the right side of (6) with current parameters,
up to $o(1)$. Indeed the difference of occupations equals
$\eta(a_j-a_i)(z-Z_{ij})[g(v_*+h Z_{ij})+o(1)]$ there. All errors
are uniform on small fixed closed neighborhoods of the four adjustable
parameters.

For completeness, call the three independent return parameters
$\hat u,\hat w,\hat r$. The four charge and moment residuals in
the stated units, choosing their signs for convenience, converge
uniformly to

$$
 \begin{pmatrix}
 \hat u-\hat r-1\\
 \hat w+\hat r-1\\
 \hat u Z_{0A}-\hat r Z_{AB}\\
 \hat w Z_{0B}+\hat r Z_{AB}
 \end{pmatrix}.
$$

At $(u,w,r,-d)$ in the variables
$(\hat u,\hat w,\hat r,b_B)$ this vanishes. After eliminating the
first two equations, the derivative in the last two variables is

$$
 \begin{pmatrix}
 -F/(ur)& F/(2d)\\
 F/(wr)& F/(2d)
 \end{pmatrix},
 \qquad \det=-F^2/(d r u w)\ne0 .
$$

Thus exact zeros exist approaching the reference point. Indeed for
limiting derivative $D$ and actual continuous residual $R_\eta$,
the map $x\mapsto x-D^{-1}R_\eta(x)$ sends a sufficiently small closed
ball about the reference point into itself for small $\eta$. This
follows from uniform convergence and derivative norm at most $1/2$
for the limiting map on that ball. Brouwer's theorem gives fixed
points, whose distances to the center tend to zero by the same estimate.

At those zeros,

$$
 \begin{aligned}
 J&=\tfrac32 g_0\eta^2s^2+O(\eta^3),\\
 S&=g_0\eta^3s^3+B\eta^{7/2}+o(\eta^{7/2}).
 \end{aligned}
$$

Hence $S-(2/3)\eta J=(B-g_0\kappa)\eta^{7/2}+o(\eta^{7/2})<0$.
The hot heat is positive by $I>0$ and $Q=UI+S/c^2$. We obtain

$$
 \frac{P}{K_*\delta^2}
 =\frac{3s^2}{(1-\delta)^2}+O(\eta)
 =3-6\kappa\sqrt\eta+O(\eta).
$$

First take the small-deficit limit, then decrease $\kappa$ to $B/g_0$
and $d$ to one. Taking the infimum in (9) achieves the lower loss
bound from (8), proving the expansion.

# Convexity and certified numerical constant

The four domains are strips with $f>0$ and $r$ in a component of
$\mathbb R\setminus\{-1,0,1\}$. On each, every summand of $\Phi$ is
strictly convex. Up to a positive multiple it has the form

$$
 y^{3/2}k(f/y),\qquad y=|r+j|,\quad
 k(t)=t^{-1/2}H(v_*\pm t),\quad j\in\{-1,0,1\}.
$$

The sign is fixed on the strip. We have $(\log k)''>0$, so
$k''>0$ and $k k''>(k')^2$. For $p=3/2$ the Hessian of
$y^p k(f/y)$ has positive $ff$ entry and determinant
$(p-1)y^{2p-4}[p k k''-(p-1)(k')^2]>0$.
The change from $y$ to $r$ is affine and invertible on each strip.

A minimum exists in each strip. As $f\downarrow0$, the sum of the
three squared coefficients is bounded below and $H\ge2$. For large
$|r|$, the central summand alone is bounded below by a positive
constant times $|r|^{3/2}$, since either function $k$ has a positive
minimum on $(0,\infty)$. With bounded $r$, some $|r+j|\ge1$ and its
summand diverges as $f$ tends to infinity. As $r$ tends to a finite
excluded endpoint with $f$ bounded above and away from zero, the
corresponding summand diverges. Strict convexity then gives uniqueness
within each strip.

The standalone script `second_check.py` encloses the minimum of
$2\sqrt{(3/2)v_*g_0}\,\Phi$ in each strip in an interval of width
$10^{-11}$, with the following lower endpoints.

| Range of $r$ | Certified lower endpoint |
|---|---:|
| $(-\infty,-1)$ | 10.56331502806 |
| $(-1,0)$ | 8.91686369317 |
| $(0,1)$ | 13.56056254609 |
| $(1,\infty)$ | 40.31853513912 |

For each strip the script uses a rational point near a stationary
point, with a small strictly positive $f$ derivative. Convexity makes
its tangent plane a global lower bound on that strip. Minimize the
plane by setting $f=0$ and using the appropriate finite endpoint in
$r$. The script checks the necessary slope signs on the unbounded
strips. The value at the test point gives an upper bound.
All arithmetic uses integers and rational intervals, with explicit
exponential series tails and integer square roots. The winning point
is near $f=1.54790459$, $r=-0.29030316$. The tighter enclosure in
the theorem is checked separately in the same script.

The optional replay `second_demo.py` solves the four nonlinear probe
equations together with efficiency equality using high precision
Fermi currents. It uses $d=1+\delta^{1/4}$ to let the gaps shrink
slowly, and checks disjointness and balance using a second quadrature
order. For $T_H/T_C=1.25,2,4$ at $\delta=10^{-16}$, all three
normalized losses $(3-P/(K_*\delta^2))/\sqrt\delta$ lie between
8.91730 and 8.91732 in this numerical diagnostic. This is a check
of the signs and normalization, independent of the proof.

# Scope

This result treats two one-mode floating probes. The price estimate,
binding return currents and one-mode overlap restriction all enter
the coefficient. A different lead or probe capacity requires a new
argument. The expansion describes the supremum as $\delta\to0$.
It does not estimate device performance at a specified laboratory
deficit without a bound on the remainder.
