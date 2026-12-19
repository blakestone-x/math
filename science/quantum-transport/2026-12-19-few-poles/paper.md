---
title: "A seventeen-pole heat engine with fixed bias and floating probes"
date: "19 December 2026"
geometry: margin=0.92in
fontsize: 11pt
---

**Proposed computer-assisted theorem.** A passive reciprocal four-port
with 17 distinct poles and determinant pole count 24 has a certified
net-power advantage of more than 12% under the heat budget of the
best direct elastic one-mode engine. This includes adverse transmission
errors and passive thermal leaks. A ten-pole version retains more than
11%. Under an alternative model of pole errors and phase noise,
the respective guarantees exceed 14% and 13%. No response model has been tested in hardware.

A previous fixed-band construction in this project used up to 288
distinct poles and 1,152 determinant poles to prove a 12% advantage.
Here the two scalar filters are optimized directly on the heat budget.
Their transmission curves are smooth, so the proof does not require
small uniform errors relative to sharp band edges. The error model
below is centered on the new rational spectra.

## 1. Comparison and guarantees

Use $k_B=h=1$, $T_H=2,T_C=1$, $\mu_H=0,\mu_C=v>0$, one mode in
each of $H,A,B,C$, and the full real energy line. Reservoirs $A,B$
remain in Fermi equilibrium at unknown temperatures and potentials
and exchange no net particles or energy with the outside. The maximum
power of a direct one-mode elastic engine is
$P_*=0.31634671137\ldots$, uniquely requiring hot heat
$Q_*=1.52092506845\ldots$ up to particle-hole reflection.
The matched-heat paper in this project checks the reference by
maximizing $v\log(1+e^{-v})$ over bias, using full transmission at
$E>2v$. This is the same elastic power bound as R. S. Whitney,
[Phys. Rev. B 91, 115425 (2015)](https://doi.org/10.1103/PhysRevB.91.115425),
equations (43)–(44). The comparator holds external mode counts fixed.
The probes and additional resonators are extra resources.

### Model I. Arbitrary attenuation

Let $t_{ij}^0$ be the nominal rational transmission in Section 2.
For each of the six unordered pairs allow a fixed measurable
transmission

$$
 t_{ij}(x)=(0.99+u_{ij}(x))t_{ij}^0(x)+e_{ij}(x),\qquad
 |u_{ij}|\le0.01,\quad |e_{ij}|\le\epsilon,\quad x=E-2v .
$$

The actual scattering matrix must remain reciprocal and unitary. The
enclosure allows separate worst cases for the errors even when those
choices could be incompatible with one unitary. Nominal spectra are
realizable by construction. Each of $HB,AB,AC$ also has independent
passive heat flow $K_{ij}(T_i-T_j)$ with $0\le K_{ij}\le0.05$.
Hold the spectra, thermal conductances and bias fixed as the probes float.
No transmission is retuned. With gross power $P$ and total hot heat $Q$
including the specified probe leaks, include optional external losses

$$
 P_{\rm net}=(1-\ell)P-C,\qquad Q_{\rm total}=Q+L,
 \qquad
 0\le\ell\le0.001,\quad 0\le C\le0.0001,\quad 0\le L\le0.0004 .
$$

These final three terms do not feed back on the operating point.
Write $N$ for the number of distinct poles and $D$ for the pole
count of the determinant, including multiplicity.

| $N$ | $D$ | $v$ | $\epsilon$ | $P_{\rm net}>$ | $Q_{\rm total}<$ | Gain over $P_*$ |
|---:|---:|---:|---:|---:|---:|---:|
| 10 | 14 | 1.524 | $10^{-5}$ | 0.35118 | 1.52043 | $>11\%$ |
| 17 | 24 | 1.544 | $10^{-5}$ | 0.35436 | 1.52012 | $>12\%$ |
| 20 | 28 | 1.546 | $3\cdot10^{-5}$ | 0.35433 | 1.52016 | $>12\%$ |

### Model II. Pole and phase errors

In this alternative, replace the attenuation model by bounded pole
errors and noisy all-pass phases. The same designs, thermal leaks and
external costs apply. Section 2 specifies the tolerances. Each real
resonance location and each half-width can drift by one ten-thousandth
of that resonance's nominal half-width. Each branch has a static
phase error of at most $10^{-4}$ radians plus zero-mean random phase
error with root mean square at most $\sigma$ radians. Allow a further
absolute transmission error of $10^{-5}$ on every pair. These errors
can act simultaneously. The equilibrium in the random case is for
stationary ensemble-averaged currents with no inelastic exchange.

| $N$ | $D$ | $\sigma$ | $P_{\rm net}>$ | $Q_{\rm total}<$ | Gain over $P_*$ |
|---:|---:|---:|---:|---:|---:|
| 10 | 14 | 0.0010 | 0.35822 | 1.520914 | $>13\%$ |
| 17 | 24 | 0.0025 | 0.36127 | 1.520678 | $>14\%$ |
| 20 | 28 | 0.0025 | 0.36149 | 1.520388 | $>14\%$ |

For every error choice in the respective model, each design has an
equilibrium in its specified box, unique in that box, with the displayed
bounds and $P_{\rm net}/Q_{\rm total}>0.23$. Both probe temperatures
lie between one and two. Probe potentials may go outside the lead range.
The claims are lower bounds under a heat cap. No global equilibrium
uniqueness or optimality of the pole counts is asserted.

## 2. Two scalar filters and a reciprocal network

The arrays in *inputs.json* are exact terminating decimals. Each of
the two filters $s,w$ is given as $[p,z,g]$ with equally long lists
$p,z$ and positive $g$. For each filter separately set

$$
 A(x)=g\prod_j(x-z_j),\qquad B(x)=\prod_j(x-p_j),
 \qquad T(x)=\frac{A(x)^2}{A(x)^2+B(x)^2}.
$$

Use $s=T_s,w=T_w$. The lists specify real polynomial roots.
Spectral factorization yields the complex resonance locations. There is no common real zero.
Let $D$ be the spectral factor of $A^2+B^2$ with positive leading
coefficient and all zeros in the lower half-plane, so $|D|^2=A^2+B^2$
on the real axis. Define two blocks

$$
 R_s=\frac{1}{D_s}
 \begin{pmatrix}B_s&A_s\\-A_s&B_s\end{pmatrix},
 \qquad
 J_w=\frac{1}{D_w}
 \begin{pmatrix}B_w&A_w\\A_w&-B_w\end{pmatrix}.
$$

Let $R$ act as $R_s$ on $(B,C)$ and the identity elsewhere. Let $J$
swap $H,C$ and act as $J_w$ on $(A,B)$. The four-port is
$S=RJR^{\mathsf T}$. These factors are unitary on the real line,
analytic above it with finite limits at infinity and hence contractive
there by the maximum principle. The transpose gives reciprocity.
A matched stage with forward transfer $R^{\mathsf T}$ and reverse
transfer $R$ terminated by the four-port $J$ implements the product
without any nonreciprocal element. This gives the probabilities

$$
 t^0_{HB}=s,\quad t^0_{HC}=1-s,\quad
 t^0_{AB}=(1-s)w,\quad t^0_{AC}=sw,\quad
 t^0_{BC}=s(1-s)(1-w),\quad t^0_{HA}=0 .
$$

The $BC$ term matters in the transition region. Smooth simultaneous
partial routing is part of the design.

Both blocks use static mixers and scalar all-pass factors.
For $R_s$ diagonalize the constant real skew-symmetric generator.
For $J_w$ put $U=2^{-1/2}\left(\begin{smallmatrix}1&1\\-i&i
\end{smallmatrix}\right)$ and use
$J_w=U\operatorname{diag}(B_w+iA_w,B_w-iA_w)U^{\mathsf T}/D_w$.
The scalar responses $(B\pm iA)/D$ factor into single-pole all-pass
sections and constant phases. If $n_s,n_w$ are the respective degrees,
the determinant of $S$ is
$(D_s^\#/D_s)^2(D_w^\#/D_w)$, where
$D^\#(x)=\overline{D(\bar x)}$. Its pole count is $2n_s+n_w$.
The stages use $(n_s,n_w)=(4,6),(7,10),(8,12)$.

### Feasibility of nonzero attenuation

The nominal passive rational design gives $u_{ij}=0.01,e_{ij}=0$ in
Model I. Another nonempty subfamily in the broader measurable class
has a common attenuation $r(x)\in[0.98,1]$ on all pairs. Use the
real rotation on $B,C$ with cosine $\sqrt{1-s}$ and sine $\sqrt s$.
In the same congruence replace $J$ by two symmetric unitary blocks
on $H,C$ and $A,B$, respectively, of the form

$$
 \begin{pmatrix}-\bar y&\sqrt{ru}\\ \sqrt{ru}&y\end{pmatrix},
 \qquad y=\sqrt{1-r}+i\sqrt{r(1-u)},\qquad
 u=1\ \text{or}\ w.
$$

Each block is unitary as $|y|^2=1-ru$. The difference between
the two values of $y$ has squared modulus $r(1-w)$. Consequently
the $BC$ probability and the other four nonzero probabilities are
all multiplied by $r$. This measurable realization of an error case
need not be rational or causal. The listed pole counts apply to the
nominal networks.

### Resonance locations

The disk checker certifies all roots of each $B+iA$ in disjoint
disks of radius $10^{-6}$ around the listed complex centers. With
$B+iA=\sum_j c_j(x-c)^j$ about a center $c$, it checks

$$
 r\max(|\Re c_1|,|\Im c_1|)>
 \sum_{j\ne1}r^j(|\Re c_j|+|\Im c_j|).
$$

Rouché's theorem gives one root per disk. Reflecting the upper disks
to the lower half-plane preserves disjointness across both filters.
Thus the distinct pole count is $N=n_s+n_w$. Every decay half-width
$-\Im x_{\rm pole}$ exceeds $0.08847$, $0.01260$ and $0.00609$ in
the ten-, seventeen- and twenty-pole designs, respectively.

### How pole errors and phase noise enter Model II

Use the stated ideal static mixers. Each scalar eigenchannel of each
block is a branch. Its response is a constant phase times a product
of factors $(x-a-ib)/(x-a+ib)$ for poles $a-ib$ with $b>0$. Every
lower-half-plane zero of $D$ cancels in precisely one branch. There
are $n_s$ factors across the two branches of $R_s$ and $n_w$ factors
across the two of $J_w$. The two gate powers are $s=\sin^2\alpha$
and $w=\sin^2\beta$, where $\alpha,\beta$ are half the respective
differences of branch phases.

In each factor allow independent errors in $a,b$ of at most $\rho b$
with $\rho=10^{-4}$. Hold the bias fixed. The magnitudes of the
phase derivatives in $a,b$ are bounded by $2/b,1/b$, respectively.
Integration on a straight segment bounds the phase change per factor
by $3\rho/(1-\rho)$. Add at most $\rho$ radians per branch as a
static error. Then the deterministic changes of $\alpha,\beta$ obey

$$
 |\Delta\alpha|+|\Delta\beta|\le
 2\rho+\frac{3N\rho}{2(1-\rho)}<\delta,
 \qquad \delta=0.0018,\ 0.0030,\ 0.0033
$$

in order of increasing degree. The reciprocal return uses the same
perturbed block.

Each probability $t=t^0_{ij}$ in the displayed formulas has both
first derivatives bounded by $2\sqrt{t(1-t)}$ in magnitude and each
second partial derivative bounded by two. For a product of two
squared sines or cosines this follows by differentiation, using
$1-uv\ge1-u$ for $u,v\in[0,1]$. The remaining nonconstant case
$t_{BC}=\tfrac14\sin^2(2\alpha)\cos^2\beta$ also satisfies the bounds,
since $1-t_{BC}\ge\cos^2(2\alpha)$ and
$1-t_{BC}\ge\sin^2\beta$. Taylor's theorem gives the pointwise
absolute deterministic error bound

$$
 2\delta\sqrt{t(1-t)}+\delta^2 .
$$

On $HA$ use the exact deterministic error zero since it remains uncoupled.

At each energy add centered phase noise of root mean square at most
$\sigma$ per branch after the fixed offsets. Arbitrary correlations
are allowed subject to reciprocity in each scattering event. By the
triangle inequality in mean square, the sum of absolute angle changes
has root mean square at most $2\sigma$. The first-order term averages
to zero. The same Taylor bound on second derivatives therefore gives
an additional error at most $4\sigma^2$ in each average probability.
Allow $10^{-5}$ more per pair as residual error. Require that the
actual effective probabilities come from a fixed reciprocal unitary
or a stationary mixture of such elastic scattering laws. This model
does not address time-dependent sidebands or averaging over different
equilibria.

## 3. Floating equilibrium

Write $f_i=(1+\exp(a_i+b_i x))^{-1}$ with
$(a_H,b_H)=(v,1/2)$, $(a_C,b_C)=(v,1)$ and
$T_i=1/b_i,\mu_i=2v-a_i/b_i$. For each terminal form the outgoing
moments

$$
 F_i=\sum_j\int (1,x)^\top t_{ij}(f_i-f_j)\,dx+
       \left(0,\sum_j K_{ij}(T_i-T_j)\right)^\top .
$$

Set $F=(F_A,F_B)$, $P=v F_{H,0}$ and $Q=2P+F_{H,1}$, indexing
moments from zero. Then $F=0$ is exactly particle and energy balance.
Use $y=(-a_A,-b_A,-a_B,-b_B)$ and the center $y_0$ and radii $h$ in
the input file. The first four rows of its six-by-four matrix $Y$
form $C_0$, the last two form $D_0$. The six adjusted quantities are

$$
 R^{(F)}=C_0 F,\qquad R^{(O)}=(P,Q)^\top+D_0F.
$$

The same contraction principle as in the fixed-band paper applies.
Write $R=(R^{(F)},R^{(O)})$ here, $J$ for its derivative and $J_*$ for the
identity over four columns with two zero rows appended. The checker
bounds each center component and the weighted absolute row sums of
$J-J_*$. Let $L_k$ bound
$\sum_j h_j |(J-J_*)_{kj}|$ throughout the closed box, and $U_k$
bound the analogous absolute row sum for the Jacobian averaged on any
straight segment from $y_0$ to a point of the box. The first four
rows pass

$$
 L_k<0.23h_k,\qquad |R_k(y_0)|+U_k<0.94h_k .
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

In Model I the electronic center is integrated with $0.99t^0_{ij}$ nominally.
The absolute correction uses $0.01t^0_{ij}+\epsilon$. To integrate
absolute values, split at zero and the real roots of the linear
polynomial and the logit difference. On each cell every relevant
factor has constant sign. Half-integers give additional cuts.

For each probe the derivative integrands are
$\pm p x^m t_{ij} f_i(1-f_i)$ for $m=0,1$. On a cell let $d$ bound
the variation of its logit from the center, using the two radii and
the largest absolute endpoint. All $d<1$. The logarithmic derivative
of $f_i(1-f_i)$ in the logit has magnitude at most one. Its relative
variation is bounded by $e^d-1\le d/(1-d/2)$ throughout the box,
or by $\int_0^1(e^{ud}-1)\,du\le(d/2)/(1-d/3)$ after averaging along
the segment. Both inequalities follow by bounding successive Taylor
term ratios. For either variation bound $B$, the absolute error in
$t_{ij} f_i(1-f_i)$ relative to the nominal derivative weight, in
units of the center logistic density, is at most

$$
 (0.01+B)t_{ij}^0+\epsilon(1+B).
$$

This uses that the factor multiplying $t^0$ lies between 0.98 and
one. All integrals against the nominal transmission and against
one are enclosed separately.

For thermal edges the conductance center
and radius are both $k=0.025$. Center derivative $k T_0^2$ in the
second coordinate has error bounded by $k(2T_{\max}^2-T_0^2)$.
For the averaged derivative use $k(2T_{\max}T_0-T_0^2)$, since
the segment integral of the squared reciprocal of a positive affine
function equals the product of the endpoint reciprocals.

### Localizing the angular errors

In Model II replace $0.99$ by one and $0.01$ by zero in these
center and derivative enclosures. In place of $\epsilon$ use
$10^{-5}+4\sigma^2$ plus the deterministic angular bound from
Section 2 on the five active pairs. To integrate the square root
on a cell let $d\nu$ be the absolute value of the center integrand
without transmission, or its derivative counterpart at center.
Set $I=\int t^0\,d\nu$ and $J=\int d\nu$. Both equal absolute
signed moments because the cell has constant sign. Cauchy–Schwarz
bounds the deterministic angular contribution by

$$
 2\delta\int\sqrt{t^0(1-t^0)}\,d\nu+\delta^2J
 \le 2\delta\sqrt{I(J-I)}+\delta^2J .
$$

The derivative perturbation from this contribution also gets the
factor $1+B$. The code takes absolute values of the signed nominal
moment and the signed difference for its complement, then adds
their integration errors. The square root of the product is rounded
up using integer square root on a grid of step $10^{-18}$. Thus the
first-order cost is small on cells with near-zero or near-unit routing,
including the high-energy tails inside the computational domain.

### Conditional local stability

Four additional unadjusted rows enclose the raw Jacobian $F'$ by the
same procedure. Let its entrywise midpoint and error bound be $M,E$.
For each sign vector $s\in\{-1,1\}^4$ put $W_{ij}=M_{ij}-s_i s_j E_{ij}$.
Then $z^\top F'z\ge z^\top Wz$ for every vector with these signs.
Checking four strictly positive elimination pivots of
$(W+W^\top)/2-0.14I$ in the eight cases up to sign reversal proves
the lower bound $0.14I$ for the symmetric part throughout the box.

Assume the probe inventory obeys
$\frac{d}{dt}\nabla\Phi(y)=-F(y)$ with smooth convex storage and
$mI\preceq\nabla^2\Phi\preceq MI$ near the box for positive $m,M$.
The equilibrium $y_*$ lies at least $r=0.06\min h_j$ from the boundary.
The divergence $\Phi(y_*)-\Phi(y)-\nabla\Phi(y)\cdot(y_*-y)$
lies between $m\|y-y_*\|^2/2$ and $M\|y-y_*\|^2/2$ while its derivative
is at most $-0.14\|y-y_*\|^2$ by the symmetric Jacobian bound.
An initial distance below $r\sqrt{m/M}$ precludes exit and implies
exponential decay of distance with rate at least $0.14/M$ and prefactor
$\sqrt{M/m}$. This statement assumes instantaneous current response,
without delays or state-dependent scattering. It provides no physical
equilibration time without the storage data.

## 4. Validated quadrature

Only smooth reference integrands require quadrature. Every base moment
uses $x^m$ times a nominal probability or one, multiplied by either
$f_i-f_j$ for $m=0,1$ or $f_i(1-f_i)$ for $m=0,1,2$. All Fermi
functions in these base moments use the center state. The uncertain
spectra need only be measurable, since Section 3 encloses their
contributions by sign and magnitude.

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
These bounds permit differentiation under the integral by domination.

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
Products of up to three factors and their final floor cost at most
$4/S$ in absolute error. For a logit $d$ the code first evaluates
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
The 28 weights are each floored with error below $1/S$, the absolute
weight sum before rounding is two and $|x|^m\le64^2$. These errors
total less than $10^{-22}$ per unit length. The final signed panel
integral is floored once per channel with additional error below $1/S$.
There are fewer than $10^5$ panels in each design. Thus for cell
length $l$, an error allowance of $10^{-9}l+10^{-21}$ for every
base moment covers both quadrature and rounding. Subsequent enclosures
and comparisons use exact rational arithmetic. Decimal outputs serve
only for display.

## 5. Discovery, checks and limitations

The choice of pairings follows Blake Stone's matched-heat work and
the subsequent [matched-heat](../2026-12-19-matched-heat/matched.md)
and [fixed-band](../2026-12-19-fixed-heat/fixed.md) constructions.
A useful simplification was to let $HB$ and $HC$ share one complementary
switch. A second switch then controls both $AB$ and $AC$. The
resulting small $BC$ current is included explicitly at every step.

A numerical search varied bias, real roots and log gains to increase
power while targeting heat below 1.4895 at the midpoint conductances
and 0.99 transmission scaling. Probe sensitivities were obtained by
implicit differentiation. Several searches reached the iteration
limit. The selected candidates were rounded and the biases adjusted
to leave room for the full uncertainty model. Approximate inverse
Jacobian and output sensitivity matrices gave the rows of $Y$.
Only the saved decimal inputs and verification determine the claims.
The search provides no upper bound on achievable performance.

The file *check.py* verifies three designs using 606, 949 and 1,159
panels, respectively. It tests 96 stability pivots per model. The independent
floating-point check in *replay.py* recomputes the spectral factors,
assembles the complex four-port, and solves for the floating probes
using unshifted energy currents at all eight leak corners. With nominal
spectra and zero leaks, the seventeen-pole design gives approximately
$P=0.368484$ and $Q=1.498485$ before external costs. The replay also
tests $r(x)=0.99+0.01\sin(8x)$ in Model I. In Model II it uses
deterministic signed pole, half-width and static phase perturbations
at the stated limits, two equiprobable opposite phase offsets at
the specified root mean square, and a $10^{-5}$ fraction of fully
reflecting events. All 72 operating points pass the respective gain
and heat targets. This replay is a cross-check. The proof of simultaneous tolerance to arbitrary spectra
uses the enclosures in Sections 3 and 4.

In dimensional units multiply the displayed energies by $k_BT_C$,
the powers and heat currents by $k_B^2T_C^2/h$ and the thermal
conductances by $k_B^2T_C/h$. Pole counts measure the complexity of
these rational scattering laws. They give no direct fabrication cost
or proof that the specified spectra, tolerances, instantaneous storage
dynamics or energy-independent lead mode counts hold in a physical
device.

### A first falsification test

A room-temperature interferometer analog can test these switching
laws without attempting thermoelectric conversion. Start with ten
distinct poles for the widest resonance margins. Normalize the
frequency offset to an agreed scale before fitting. Measure all six
pair powers, total reflected powers, both directions and the branch
phases. Preserve the same scale and gain calibration across sweeps.
For Model I a point whose uncertainty interval misses
$[0.98t^0-10^{-5},t^0+10^{-5}]$ falsifies that envelope for the
ten-pole design. In particular, a resolved $HA$ probability above
$10^{-5}$ rules out both models for this design. In Model II the
narrowest ten-pole half-width is about 0.08848, so the corresponding
pole center and width tolerances are each about $8.85\cdot10^{-6}$
in the scaled energy coordinate. Fit on one sweep and challenge on
a separate sweep after thermal cycling. If calibration uncertainty
obscures these limits, record the result as inconclusive. Finite
samples alone cannot prove a continuum bound.

Only a subsequent electronic experiment can test current balance,
probe equilibration, leak coefficients and delivered electrical
power. A controlled failure of a bound within its verified assumptions
would require revisiting this certificate. A device outside the
assumed error envelopes simply lacks its guarantee.
