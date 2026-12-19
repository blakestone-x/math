---
title: "Three resonances and a one-percent linewidth budget"
subtitle: "Fixed reciprocal heat engines with explicit pole and phase tolerances"
date: "19 December 2026"
geometry: margin=0.86in
fontsize: 11pt
---

**Proposed computer-assisted bounds.** A reciprocal routing element
with just three distinct poles and two floating Fermi reservoirs gives
over **5% more net power** under the heat cap of the best direct
elastic engine with one mode per external lead. Eight distinct poles
give over **10% more**. Each resonance center and each half-width
can independently deviate by 1% of that pole's nominal half-width.
Both bounds include constant phase errors, centered phase noise,
residual routing errors, three thermal leaks and external costs.
With a 0.5% pole budget an eight-pole design exceeds **12.2%**.
No device has been measured.

The main technical change is to use the fact that a fabrication
offset has one value across the spectrum. Its first-order effects at
different energies and terminal pairs can partly cancel. We prove an
error bound that preserves these cancellations, controls nonlinear
terms locally and allows the internal states to re-equilibrate.

## 1. What is compared

Fix $k_B=h=1$, $T_H=2$, $T_C=1$, $\mu_H=0$ and $\mu_C=v>0$, with
one mode in each of four terminals $H,A,B,C$. The reference has only
the two external terminals. It transmits fully for $E>2v$, maximizing
power at each positive bias. Maximizing $v\log(1+e^{-v})$ over bias
gives the direct elastic maximum $P_*=0.316346711370\ldots$ with hot
heat input $Q_*=1.520925068455\ldots$. The [matched-heat
analysis](../2026-12-19-matched-heat/matched.md) proves the formulas
and checks the reference. See also R. S. Whitney,
[Phys. Rev. B 91, 115425 (2015)](https://doi.org/10.1103/PhysRevB.91.115425),
equations (43)–(44). We hold external mode counts fixed and permit
extra internal resources. The heat budget is an upper bound, so a
smaller heat input is allowed.

The two probes exchange no net particles or energy with the outside.
Let $x=E-2v$ and $f_i=(1+\exp(a_i+b_i x))^{-1}$,
$T_i=1/b_i$, $\mu_i=2v-a_i/b_i$. The external states are
$(a_H,b_H)=(v,1/2)$ and $(a_C,b_C)=(v,1)$. For reciprocal transmission
probabilities $t_{ij}$ use the two outgoing moments

$$
 F_i=\sum_j\int_{\mathbb R}(1,x)^\top t_{ij}(f_i-f_j)\,dx
  +\left(0,\sum_j K_{ij}(T_i-T_j)\right)^\top .
$$

Use $F=(F_A,F_B)$, require $F=0$, and set $P=vF_{H,0}$,
$Q=2P+F_{H,1}$ with moments indexed from zero. This enforces both
probe balances and includes passive heat currents. On each of
$HB,AB,AC$ the symmetric conductance $K_{ij}$ is independently in
$[0,0.05]$ and all others vanish. Allow external losses at the same
operating point,

$$
 P_{\rm net}=(1-\ell)P-C,\quad Q_{\rm total}=Q+L,\qquad
 0\le\ell\le0.001,\quad 0\le C\le10^{-4},\quad 0\le L\le0.0004.
$$

These terms do not change the equilibrium. Dimensional powers and heat
currents scale by $k_B^2 T_C^2/h$, energies by $k_B T_C$ and
conductances by $k_B^2 T_C/h$.

### Certified operating points

The [input file](inputs.json) gives six exact designs in row order.
Write $N$ for the number of distinct poles and $D$ for the determinant
pole count with multiplicities. Here $\rho$ is the allowed offset of
each center and each half-width as a fraction of its nominal half-width.
The static phase offset limit in radians is numerically equal to $\rho$.
The centered random phase limit $\sigma$ is given in radians root mean
square. Both apply per scalar branch as specified in Section 2.

| Row | $N$ | $D$ | $v$ | $\rho$ | $\sigma$ | $b_{\min}>$ |
|---:|---:|---:|---:|---:|---:|---:|
| 0 | 3 | 6 | 1.561 | 0.010 | 0.010 | 0.4022 |
| 1 | 3 | 6 | 1.557 | 0.005 | 0.010 | 0.4028 |
| 2 | 4 | 7 | 1.489 | 0.010 | 0.010 | 0.4131 |
| 3 | 5 | 8 | 1.504 | 0.010 | 0.010 | 0.3773 |
| 4 | 8 | 12 | 1.536 | 0.010 | 0.010 | 0.1568 |
| 5 | 8 | 12 | 1.525 | 0.005 | 0.005 | 0.1572 |

| Row | Net power above | Total heat below | Net efficiency above | Gain above |
|---:|---:|---:|---:|---:|
| 0 | 0.33244 | 1.51719 | 21.9% | 5.0% |
| 1 | 0.33545 | 1.51574 | 22.1% | 6.0% |
| 2 | 0.33621 | 1.51789 | 22.1% | 6.2% |
| 3 | 0.34049 | 1.51740 | 22.4% | 7.6% |
| 4 | 0.34816 | 1.51790 | 22.9% | 10.0% |
| 5 | 0.35504 | 1.51841 | 23.3% | 12.2% |

For every admissible error choice, each row has a balanced state
unique in its specified box with the displayed guarantees. All probe
temperatures are between one and two. Probe potentials are unrestricted
relative to the leads. The bias, scattering laws and conductances are
held fixed while the probes float. Within these limits no post-fabrication compensation
is required.

## 2. Passive scattering and allowable deviations

The topology uses Blake Stone's contact pairings and the two-gate
congruence of the [earlier rational
construction](../2026-12-19-few-poles/paper.md). Each nonconstant
gate in *inputs.json* is $[p,z,g]$ with lists of real roots $p,z$ of
equal length and a positive gain $g$. Define

$$
 A=g\prod_j(x-z_j),\qquad B=\prod_j(x-p_j),\qquad
 t=\frac{A^2}{A^2+B^2}.
$$

Write $s,w$ for the two powers. For rows 0 and 1 the empty lists for
$w$ denote exactly $w=1$. Factor $A^2+B^2=D_g D_g^\#$ with
$D_g$ having positive leading coefficient and all roots in the lower
half-plane, and $D_g^\#(x)=\overline{D_g(\bar x)}$. Write $D_s,D_w$
for the respective spectral factors. On ordered ports $H,A,B,C$ use

$$
 R_s=\frac{1}{D_s}
 \begin{pmatrix} B_s&A_s\\ -A_s&B_s\end{pmatrix},\qquad
 J_w=\frac{1}{D_w}
 \begin{pmatrix} B_w&A_w\\ A_w&-B_w\end{pmatrix}.
$$

The four-port $R$ acts as $R_s$ on $B,C$ and as identity elsewhere.
The four-port $J$ swaps $H,C$ and acts as $J_w$ on $A,B$. When
$w=1$ use an exact swap on $A,B$. The device $S=RJR^{\mathsf T}$
is symmetric, unitary on the real axis, analytic and contractive in
the upper half-plane. Contractivity follows from the maximum principle
for scalar matrix elements between unit vectors, using finite limits
at infinity. A matched reciprocal stage with forward transfer
$R^{\mathsf T}$ and return transfer $R$ terminated by $J$ implements
this network.

Both building blocks use constant mixers and scalar all-pass branches
$(B\pm iA)/D_g$. Diagonalize the skew generator of $R_s$.
For $J_w$ use a unitary congruence with columns
$(1,-i)^\top/\sqrt2$, $(1,i)^\top/\sqrt2$ acting on the diagonal
matrix of the two branches. Each branch is a constant phase times
a product of $(x-a-ib)/(x-a+ib)$ with $b>0$. Each power is the
squared sine of half the difference of the two branch phases. Call
the two half-differences $\alpha,\beta$. Direct multiplication yields

$$
 (t_{HB},t_{HC},t_{AB},t_{AC},t_{BC},t_{HA})
 =(s,1-s,(1-s)w,sw,s(1-s)(1-w),0).
$$

In particular the three-pole network needs just one matched routing
block. Its forward transfer from $(H,A)$ to $(B,C)$ is
$\left(\begin{smallmatrix}A_s&B_s\\ B_s&-A_s\end{smallmatrix}\right)/D_s$.
The remaining diagonal two-by-two blocks vanish.

### Counting poles

The checker isolates all roots of $B+iA$ in disjoint disks of radius
$r_0=10^{-9}$ at the given decimal centers. For shifted coefficients
$c_j$ about a center it verifies

$$
 r_0\max(|\Re c_1|,|\Im c_1|)
 > \sum_{j\ne1}r_0^j (|\Re c_j|+|\Im c_j|).
$$

Rouché's theorem gives one root in each disk. The disks stay disjoint
after folding upper centers into the lower half-plane, and avoid the
real line. This proves the listed nominal widths and gives
$N=n_s+n_w$ distinct poles for degrees $n_s,n_w$. The determinant
is $(D_s^\#/D_s)^2(D_w^\#/D_w)$ with the last factor omitted for a
swap. It has $2n_s+n_w$ poles. Each spectral-factor pole cancels in
exactly one of the two branches of its block. Counts concern the
nominal rational response.

### Error model

1. Every factor may incur fixed independent errors in $a,b$ of magnitude
   at most $\rho b$ each. Each scalar branch allows a constant phase
   offset bounded by $\rho$ radians. The same perturbed stage is used
   on return. Static mixers and any exact swaps are ideal at this step.
2. At each energy allow a centered phase perturbation in radians on
   each branch with root mean square at most $\sigma$. Correlations
   are arbitrary subject to reciprocity within each scattering event.
   The effective currents use the stationary average probabilities.
3. Allow an additional absolute error $\epsilon=10^{-5}$ on each
   unordered pair probability. Require effective scattering to be
   reciprocal and elastic, from a unitary or a stationary mixture of
   unitaries. All effects may occur simultaneously.

This model covers calibrated, fixed resonator offsets and a restricted
form of phase noise. It excludes time-dependent energy transfer, changes
of spectra with probe state, and any unspecified attenuation. It
does not combine with the separate 2% attenuation guarantee in the
earlier paper.

## 3. Preserving cancellation across energy

Consider one angle, $\alpha$ or $\beta$. Parameterize the center and
width errors of a pole by $b\xi,b\zeta$ with $|\xi|,|\zeta|\le\rho$.
Its half-phase contribution is, up to a fixed sign, the argument of
$x-a+ib$. The linearized angle change is, up to that same sign,

$$
 C(x)\xi+D(x)\zeta,\qquad
 C=\frac{b^2}{(x-a)^2+b^2},\qquad
 D=\frac{(x-a)b}{(x-a)^2+b^2}.
$$

At $t=|x-a|/b$ the linear part has magnitude at most
$\rho(1+t)/(1+t^2)$. For the complete increment use
$\arg(1+z)$ with $z=b(-\xi+i\zeta)/(x-a+ib)$, of modulus at most
$\sqrt2\rho/\sqrt{1+t^2}$. The logarithm series bounds the nonlinear
remainder by

$$
 \frac{|z|^2}{2(1-|z|)}
 \le\frac{\rho^2}{(1+t^2)(1-1.415\rho)}.
$$

Use the approximate pole centers in $C,D$ only. The Euclidean norm
of each gradient in $a,b$ is at most $1/b$, as follows by writing
$C,D$ as trigonometric functions of the argument. For a disk centered
at $a_0-ib_0$, add $2\rho r_0/(b_0-r_0)$ per pole to the remainder.

On a real interval $[l,h]$ bound $t$ from below by the distance of
$a_0$ to the interval, reduced by $r_0$ and clipped at zero, divided
by $b_0+r_0$. Use the larger endpoint distance plus $r_0$, divided by
$b_0-r_0$, for the upper bound. The linear envelope peaks at
$\sqrt2-1$. Use the near endpoint for $t\ge0.415$, the far endpoint
for $t\le0.414$, and otherwise $1.208\rho$.

Sum the remainders to get $d_\alpha$ and add the linear bounds plus
$\rho$ for the static half-difference to get $L_\alpha$. The full
deterministic change has magnitude at most $L_\alpha$ and equals the
linear combination at the approximate centers plus an error of at
most $d_\alpha$. The same procedure gives $d_\beta,L_\beta$ when the
second gate is present.

### Integrating the linear response first

A signed output or probe row has an electronic integrand
$\sum_e p_e(x) t_e(x)(f_i-f_j)$, with edge $e=(i,j)$ and linear
polynomials $p_e$. For each parameter of the first gate let
$W=C,D$ or one, using one for the constant angle offset. The
contribution to the center error on $[-64,64]$ is bounded by

$$
 \rho\left|\sum_e\int_{-64}^{64}
 p_e(x)(f_i-f_j)\,\partial_\alpha t_e(x)\,W(x)\,dx\right|.
$$

Here the edge sum and integration happen **before** taking the absolute
value. The unknown sign of each branch is common to its entire
integral. The checker uses the corresponding expression for the
second gate and adds all parameter bounds. All derivatives are
rational because $ds/d\alpha=2A_sB_s/(A_s^2+B_s^2)$ and likewise for
the second gate. Uniformly bounded offsets varying arbitrarily with
energy would invalidate this step.

### Local nonlinear error

For one edge write $t=uv$ with $u$ one of $s,1-s,s(1-s)$ and $v$
one of $1,w,1-w$. The two factors use separate angles. Each factor
obeys $|u'|\le 1$, $(u')^2\le4u(1-u)$ and $|u''|\le2$.
The case $s(1-s)=\tfrac14\sin^2(2\alpha)$ follows by differentiation.
Let $d\nu$ be a nonnegative weight on one cell, and abbreviate

$$
 J=\int d\nu,\quad T=\int t\,d\nu,\quad
 U=\int u\,d\nu,\quad V=\int v\,d\nu .
$$

Cauchy–Schwarz gives $\int |u'|v\,d\nu\le 2\sqrt{T(V-T)}=S_u$.
Use $S_v=2\sqrt{T(U-T)}$ for the other factor. Write
$A=L_\alpha,B=L_\beta$. Expanding $(u+\Delta u)(v+\Delta v)$
and bounding the factor remainders gives an integrated error after
the signed linear response of at most

$$
 S_u d_\alpha+S_v d_\beta+A^2 V+B^2 U+
 AB\min\{J,\ 2\sqrt{U(J-U)}+AJ,\ 2\sqrt{V(J-V)}+BJ\}.
$$

Indeed $|\Delta u|\le A\min(1,|u'|+A)$ and similarly for $\Delta v$.
For a derivative enclosure requiring the **full** spectral shift,
replace $d_\alpha,d_\beta$ by $A,B$. For single-factor edges use
$2\sqrt{T(J-T)}d_\alpha+A^2J$ with the same replacement for full
shifts. An uncoupled edge incurs no angle error.

After the static offsets, each random half-difference has zero mean
and root mean square at most $\sigma$ by the triangle inequality.
The expected change of each factor is at most $\sigma^2$ in magnitude
by Taylor's theorem. Cauchy–Schwarz bounds the expected product of
the two factor changes in magnitude by $\sigma^2$ using their unit
Lipschitz constants. Add $3\sigma^2 J$ for a product,
$\sigma^2J$ for a single factor and zero for an uncoupled edge.
Finally add $\epsilon J$ on every edge.

## 4. Balancing the probes

Use $y=(-a_A,-b_A,-a_B,-b_B)$ and the center $y_0$ and radii $h$ in
the input file. The first four rows of its six-by-four matrix $Y$
form $C_0$, the last two form $D_0$. The six adjusted quantities are

$$
 R^{(F)}=C_0 F,\qquad R^{(O)}=(P,Q)^\top+D_0F.
$$

The same contraction principle as in the [fixed-band paper](../2026-12-19-fixed-heat/fixed.md) applies.
Write $R=(R^{(F)},R^{(O)})$ here, $J$ for its derivative and $J_*$ for the
identity over four columns with two zero rows appended. The checker
bounds each center component and the weighted absolute row sums of
$J-J_*$. Let $L_k$ bound
$\sum_j h_j |(J-J_*)_{kj}|$ throughout the closed box, and $U_k$
bound the analogous absolute row sum for the Jacobian averaged on any
straight segment from $y_0$ to a point of the box. The first four
rows pass

$$
 L_k<0.24h_k,\qquad |R_k(y_0)|+U_k<0.92h_k .
$$

Thus $y\mapsto y-C_0F(y)$ contracts the box into itself in the weighted
maximum norm. The derivative bound implies invertibility of $C_0F'$
and hence of $C_0$. The fixed point is an exact root. At that point
$R^{(O)}$ equals the two physical outputs. The last two center enclosures
expanded by $U_k$ give the power and heat bounds.

### Enclosing the errors and derivatives

For each adjusted row the code expresses each edge contribution as a
linear polynomial $p=a+bx$ times $t_{ij}(f_i-f_j)$, plus
$bK_{ij}(T_i-T_j)$. At a probe use the two corresponding entries of
$Y$. At $H$ use $(v,0)$ for power, $(2v,1)$ for heat and zeros otherwise.
At $C$ use zeros. Subtract the two endpoint coefficient vectors.


Split $[-64,64]$ at half-integers, the further multiples of $1/8$
in $[-8,8]$, and the zeros of all row polynomials and center logit
differences. Set $d\nu=|p_e(f_i-f_j)|\,dx$ for the center and
$d\nu=|p_e x^m|f_i(1-f_i)\,dx$ for the derivative with respect to
the intercept or slope ($m=0,1$) of an incident probe. Each absolute
integral is the magnitude of the signed integral on that cell since
these factors have constant sign. Use the same rule for differences
like $V-T$ and propagate both moment errors.

On each cell let $d$ be the probe logit variation bound, namely
the intercept radius plus the slope radius times the largest absolute
endpoint. Each $d<1$. The logarithmic derivative of $f_i(1-f_i)$ in
the logit has magnitude at most one. Thus the density changes in
relative value by at most $e^d-1\le d/(1-d/2)$ or, after averaging
along a segment, by at most $(d/2)/(1-d/3)$, using Taylor term ratios.
If $B$ is either bound, $g$ the computed nominal signed derivative
integral and $e$ its total error including full spectral shift, use
$e+B(|g|+e)$. Derivatives at opposite endpoints have opposite signs.

For thermal edges the conductance center
and radius are both $k=0.025$. Center derivative $k T_0^2$ in the
second coordinate has error bounded by $k(2T_{\max}^2-T_0^2)$.
For the averaged derivative use $k(2T_{\max}T_0-T_0^2)$, since
the segment integral of the squared reciprocal of a positive affine
function equals the product of the endpoint reciprocals.

### Conditional local stability

Four additional unadjusted rows enclose the raw Jacobian $F'$ by the
same procedure. Let its entrywise midpoint and error bound be $M,E$.
For each sign vector $s\in\{-1,1\}^4$ put $W_{ij}=M_{ij}-s_i s_j E_{ij}$.
Then $z^\top F'z\ge z^\top Wz$ for every vector with these signs.
Checking four strictly positive elimination pivots of
$(W+W^\top)/2-0.10I$ in the eight cases up to sign reversal proves
the lower bound $0.10I$ for the symmetric part throughout the box.

Assume the probe inventory obeys
$\frac{d}{dt}\nabla\Phi(y)=-F(y)$ with smooth convex storage and
$mI\preceq\nabla^2\Phi\preceq MI$ near the box for positive $m,M$.
The equilibrium $y_*$ lies at least $r=0.08\min h_j$ from the boundary.
The divergence $\Phi(y_*)-\Phi(y)-\nabla\Phi(y)\cdot(y_*-y)$
lies between $m\|y-y_*\|^2/2$ and $M\|y-y_*\|^2/2$ while its derivative
is at most $-0.10\|y-y_*\|^2$ by the symmetric Jacobian bound.
An initial distance below $r\sqrt{m/M}$ precludes exit and implies
exponential decay of distance with rate at least $0.10/M$ and prefactor
$\sqrt{M/m}$. This statement assumes instantaneous current response,
without delays or state-dependent scattering. It provides no physical
equilibration time without the storage data.


## 5. Validated integration

Only smooth reference integrands require quadrature. Every base moment
uses $x^m$ times a nominal probability, a factor, or one, multiplied by either
$f_i-f_j$ for $m=0,1$ or $f_i(1-f_i)$ for $m=0,1,2$. All Fermi
functions in these base moments use the center state. The fixed offsets are shared across energy. The additional residual and noise envelopes require only measurable probabilities.

The additional signed sensitivity moments use $x^m$ times a Fermi
difference, an angular derivative of an edge probability, and a
rational weight $C,D$ at a disk center or one, for $m=0,1$.

### Tails

For $|x|\ge64$ and every state in the box, all Fermi differences and
logistic densities have magnitude at most $e^{2-|x|/2}$ by
$|a_i|<2$ and $b_i\ge1/2$. All actual probabilities are between zero
and one. Each omitted base moment or actual derivative moment is
bounded in absolute value by

$$
 2(2\cdot 64^2+8\cdot64+16)e^{-30}<2\cdot10^{-9}.
$$

The checker bounds $e^{30}$ from below by summing through degree 60.
For $p=a+bx$ the resulting error is multiplied by $|a|+|b|$.
The omitted tails are enclosed directly for the actual probabilities,
without a sensitivity expansion. The exponential bounds also justify
differentiation under the integral.

### Certified analytic panels

Bisect each integration cell in $[-64,64]$ recursively. On a panel
with midpoint $c$ and half-length $h'$ require the disk radius
$r=4h'\le1$. For each gate put

$$
 A_+=g\prod_j(|c-z_j|+r),\qquad
 B_+=\prod_j(|c-p_j|+r),\qquad
 D_0=A(c)^2+B(c)^2.
$$

Accept the panel only when $4(A_+^2+B_+^2)\le7D_0$ for both gates.
Expanding the denominator about $c$ bounds its variation on the disk
by $A_+^2+B_+^2-D_0\le 3D_0/4$. Thus each gate and complement is
analytic there and bounded in magnitude by seven. Each nominal
probability has at most three factors and is bounded by 343.
The imaginary part of every logit has magnitude at most one, so its
exponential has nonnegative real part. Both $|f_i|$ and $|1-f_i|$
are at most one. Each base integrand therefore has modulus bounded by
$M=343\cdot2\cdot65^2$ on the disk.

For the sensitivity channels also require
$4(2|c-a_0|r+r^2)\le3((c-a_0)^2+b_0^2)$ for every disk center.
Thus $C,D$ at these centers are analytic and bounded by six on the
panel disk. Indeed the denominator stays above one quarter of its
center modulus and $(|c-a_0|+r)^2+b_0^2$ is at most $7/4$ times that
center modulus. The angular derivative of $s$ has the same bound seven
as the gate, using $2A_+B_+\le A_+^2+B_+^2$. The derivative of an
edge probability has modulus at most $7\cdot14\cdot7=686$ from the
factor $(1-2s)=(1-s)-s$ in $t_{BC}$. Consequently the new integrands
are bounded by $65\cdot2\cdot686\cdot6<M$. The constant swap is
exact.

The checker computes the rational weights of a 28-node rule on
$[-1,1]$ by integrating cardinal polynomials. It checks positivity
and all moments through degree 27 exactly. By Cauchy's coefficient
bound, the Taylor remainder of order 27 is bounded on the panel by
$(4/3)M4^{-28}$. Exact integration and positive-weight quadrature
each cost at most this remainder times panel length, for a total
error below $5\cdot10^{-10}$ per unit length.

### Rounding

The grid denominator is $S=10^{36}$. At rational panel nodes each
gate is evaluated by integer operations and floored to this grid.
Products of up to three factors and their intermediate floors cost at most
$5/S$ in absolute error. For a logit $d$ the code first evaluates
$e^{|d|/128}$ through degree 35. The argument is at most one, so the
Taylor tail is at most $2/36!<1/S$. Successive terms are computed by
multiplying by the argument, dividing by the term index and flooring.
The loss per term is at most $2/S$ by induction, including when a
term floors to zero. The exponential's initial relative error is
below $72/S$. Each of seven squarings followed by a floor increases
the relative error to at most twice its previous value plus $1/S$,
since the true exponential is at least one. The final relative error
is below $10^4/S$. The logistic reciprocal and its complement have
absolute error below $2\cdot10^4/S$, including the last floor.

It follows by product and triangle inequalities that a transmission
times a Fermi difference or logistic density has error below $10^5/S$.
The additional angular channels
satisfy the same $10^5/S$ allowance. The rational derivative $2AB/(A^2+B^2)$
and pole responses are each floored once. Every real factor has
modulus at most one. The factor $1-2s$ costs at most $2/S$, so
products and floors in the angular weights cost at most $12/S$
before multiplying by the Fermi difference. The 28 weights are each floored with error below $1/S$, the absolute
weight sum before rounding is two and $|x|^m\le64^2$. These errors
total less than $10^{-22}$ per unit length. The final signed panel
integral is floored once per channel with additional error below $1/S$.
There are fewer than $10^5$ panels in each design. Thus for cell
length $l$, an error allowance of $10^{-9}l+10^{-21}$ for every
base moment covers both quadrature and rounding. Subsequent enclosures
and comparisons use rational arithmetic with outward rounding of
certain nonnegative upper bounds to multiples of $10^{-13}$.
The square-root bounds use integer square root rounded upward on this
grid. The signed derivative moments span length 128 with fewer than
$10^5$ cells, so the code adds $128\cdot10^{-9}+10^{-16}$ per
monomial before coefficient scaling. Decimal outputs serve
only for display.

## 6. Search, replay and practical limits

The initial search used real polynomial roots, a log gain and a bias
per design. Sequential least squares optimization with implicit
probe sensitivities maximized nominal gross power with all
$K_{ij}=0.025$ on the three active thermal edges. The six nominal
heat targets, in order, were 1.498, 1.502, 1.495, 1.495, 1.495 and
1.504. For three poles the second gate approached a constant unit
transmission and was replaced by an exact swap. Bias, real roots and
gain were rounded to three decimals. The floating-point search
provides candidates only. It proves no optimality or minimum order.

Two early checks illustrate the difference between search and proof.
At nominal target heat 1.48 the wide-tolerance eight-pole design
certified 9.50% gain. Raising the target and reducing conservative
box radii brought the bound above 9.97%. Local refinement of the
sensitivity cells then brought the guarantee over 10%. All inputs
for the final rows are archived. The six final certificates use
398, 398, 395, 401, 496 and 496 analytic panels, respectively, and
192 stability pivots in total.

The independent numerical replay constructs the complex branches,
assembles the full matrix and uses unshifted energy balances. It
tests all 128 sign corners of the six fabrication coordinates and
the relative branch phase for each three-pole design. For each larger
design it samples 24 sign corners. Every perturbed case includes
centered two-point phase noise at the listed limit and a $10^{-5}$
mixture of the swaps $HA,BC$. The nominal cases are also tested.
All eight leak corners give 2,864 cases across the six designs on
each of two grids. Every case passed the gain and heat targets.
The largest observed grid change was below $10^{-10}$.
Corner tests alone could miss interior extrema. The proof uses
the full enclosures above.

### A three-resonance routing test

For row 0 set an illustrative frequency map
$f=5\,\mathrm{GHz}+100\,\mathrm{MHz}\,x$. The narrowest half-width
is approximately 40.22 MHz with allowed center and half-width offsets
of about 402 kHz each. Before the final absolute errors the three-pole
design predicts $t_{HB}=t_{AC}=1-t_{HC}=1-t_{AB}$,
$t_{HA}=t_{BC}=0$ even after averaging allowed noise. Measure those
six powers in both directions on a held-out sweep after thermal cycling.
For instance, a simultaneous lower bound on $|t_{HB}-t_{AC}|$
above $2\cdot10^{-5}$ rules out this error model, independently of
how the poles are fit.

The frequency map tests routing only. A measured microwave network
would also need a loss budget and an appropriate real broadband
extension. To test heat conversion one must measure the two probe
balances, input heat, delivered power and parasitics in an electronic
device. The absolute residual error, ideal mixer law and stationary
elasticity assumptions remain strong. No manufacturing yield,
temperature tolerance or commercial performance follows from the
pole counts alone.
