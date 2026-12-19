---
title: "What a thermally broadened scan can certify about power"
date: "19 December 2026"
geometry: margin=1in
fontsize: 11pt
---

**Status.** Proposed restricted theorems and two exact counterexamples.
The comparison concerns an ideal four-terminal switch with two floating
Fermi probes and no heat leaks. Temperatures used for calibration are
separate from the engine temperatures. The evidence is mathematical.

## Three conclusions

* With a **known** calibration temperature, $4m+1$ exact scalar readings
  are sufficient and sometimes necessary to decide if a passive switch
  of amplitude degree at most $m\ge2$ can beat the ideal direct channel
  near Carnot when its center and width are retuned. The count holds
  even for adaptive deterministic sampling. In the two-pole case this
  gives nine points. With a guaranteed zero floor the count is $4m-1$.
* With an **unknown** calibration temperature the entire noiseless
  broadened trace still decides this comparison for two poles. For three
  poles even the entire trace can agree for switches with opposite power
  conclusions. One center reading after a roughly
  twofold temperature increase separates this pair with explicit error
  margins. One additional Fourier amplitude at exactly twice the
  temperature gives a general way to recover temperature when the
  shape is unchanged.
* Arbitrarily small nonzero uniform absolute error invalidates the first
  assertion as a uniform decision guarantee. The separate numerical
  study therefore screens specified nonzero tail tolerances.

## Model and comparison

A scalar measurement is the through power $W(x)$ or its convolution
$G_T=W*K_T$ at a chosen real $x$, where

$$
 K_T(x)=\frac{1}{4T}\operatorname{sech}^2(x/(2T)),\qquad T>0.
$$

Use $G_0=W$. Energies and temperatures are in common units, $k_B=h=1$.
The calibration law assumes linear response, a calibrated horizontal axis
and common absolute normalization. $W=N/D$, where $D>0$ and $0\le N\le D$
on the real line, and both are real polynomials of degrees at most $2m$.
A guaranteed zero floor means $W(\pm\infty)=0$ and permits the bound
$\deg N\le 2m-2$. The degree counts scalar amplitude poles with
multiplicity, without imposing a common phase on the four ports.

Every such $W$ is realizable by a passive reciprocal lossless switch.
For polynomial $p$ write $p^\#(z)=\overline{p(\bar z)}$. Factor
$N=aa^\#$, $D-N=bb^\#$, $D=dd^\#$ by pairing complex conjugates
and halving multiplicities of real zeros, choosing the zeros of $d$
below the real axis. Zero factors are allowed for the numerators. In
port order $(H,B,C,A)$ take

$$
 U=\frac1d\begin{pmatrix}a&b\\-b^\#&a^\#\end{pmatrix},\qquad
 S=\begin{pmatrix}0&U\\U^{\mathsf T}&0\end{pmatrix}.
$$

The scalar amplitudes have degree at most $m$. The matrix is symmetric,
unitary on the real axis and contractive above it by the maximum modulus
principle applied to scalar matrix elements between unit vectors, including
the finite limit at infinity. Its probabilities are $W$ on $HC,AB$ and
$1-W$ on $HA,CB$. This is an ideal scattering realization. A bound on
the number of physical components does not follow.

Take $T_H>T_C>0$, $\mu_H=0$, $\mu_C=V>0$, one mode per lead and the
usual Fermi occupation $f_i(E)=1/(1+\exp((E-\mu_i)/T_i))$. Each probe
has zero integrated particle and energy currents. For a fixed shape use
$W((E-c)/w)$ with arbitrary $c\in\mathbb R,w>0$, varying with the
relative efficiency deficit $\delta$. Optimize power $VI$ at hot heat
$Q>0$ and $VI\ge(1-\delta)(1-T_C/T_H)Q$. The comparator is the ideal
direct elastic one-mode filter at the same constraint. It uses fewer
reservoirs. Neither design is charged for control power or parasitics.

The fixed-shape comparison is

$$
 \mathcal R(W)=\frac{M}{\sqrt3\,\sigma},\qquad
 M=\int W(x)\,dx,\qquad
 \sigma^2=\frac{\int(x-\bar x)^2W(x)\,dx}{M},
 \qquad \bar x=\frac{\int xW(x)\,dx}{M}.
$$

For a nonzero shape with finite second moment this is the ratio of the
leading power coefficients at order $\delta^2$. A zero shape or divergent
second moment gives no positive coefficient. We call the comparison
positive precisely when $\mathcal R>1$. The threshold is about the
leading term. Both actual powers tend to zero. The following derivation
also explains why a fixed tail defect can change the decision.

### Derivation for any fixed rational shape

Put $\Delta=T_H-T_C$, $v=V/\Delta$, $E_0=T_Hv$,
$\lambda=\delta E_0/(1-\delta)$, $\alpha=1/T_C-1/T_H$,
$L=Q-E_0 I$, $g=f_H-f_C$, and $k=g'(E_0)>0$. Write $W_E=W((E-c)/w)$.
Probe balances summed across $\{H,A\}$ give

$$
 (I,L)=\int(1,E-E_0)W_E(g+f_A-f_B)\,dE.
$$

Sum the nonnegative pair entropies
$t_{ij}(f_i-f_j)(z_j-z_i)$ with $z_i=(E-\mu_i)/T_i$ over unordered
pairs and integrate. The probe terms cancel, giving $\alpha L$.
Thus $0\le L\le\lambda I$ and $L\le\delta Q=O(\delta)$ uniformly,
since $Q\le2\int_0^\infty E f_H(E)\,dE$.

For completeness, on any sequence $\delta\to0$ take a subsequence
with a limiting bias, allowing zero and infinity. The $HC$ entropy
bounds $\int W_E(E-E_0)g\,dE\le L$. On each interval
$|E-\mu_i|\le1$ for $i=H,C$, this forces $\int W_E\,dE=o(1)$.
For bounded bias discard an arbitrarily small interval about the limiting
crossing and use positivity elsewhere. For diverging bias the weight
diverges uniformly on each interval in lead coordinates. The $HA,CB$
entropies then force each probe logit to approach its adjacent lead
logit in affine coefficients in lead coordinates. Indeed, the entropy
without the transmission factor dominates $4(f_i-f_j)^2$. The occupations
converge to the corresponding lead values in mean square on those
intervals since $W_E$ has vanishing integral. Select a point in each
outer third with small error and invert the Fermi function there.
The Fermi derivative is now bounded away from zero throughout the
interval, and the weighted Gram matrix of $1,E-\mu_i$ with weight
$1-W_E$ approaches a positive definite one. Thus the coefficient
errors are $O(\sqrt L)$.

Both cut pairs $HC,AB$ consequently have inverse temperature gaps
approaching $\alpha$. Their individual crossings are
$E_0+O((1+V)\sqrt L)$. Outside $R\lambda$ of each respective crossing,
entropy bounds the summed absolute current contributions by
$2L/(R\lambda)\le2I/R$. Inside, each occupation difference is bounded by
a constant times distance to its crossing. For $v\to\infty$ this bound
gains $e^{-v/2}$ since both logits exceed $v/2$ there eventually.
Taking $R=4$ gives $I=O(\lambda^2)$ with this extra factor for
escaping bias. Hence $VI/\delta^2\to0$ at either bias extreme.

For a finite positive limiting bias $L=O(\lambda^3)$, so both crossings
are $E_0+o(\lambda)$. In $y=(E-E_0)/\lambda$ take an almost everywhere
limit $F$ of the profiles along a further subsequence. This exists
directly by taking extended limits in $W(a+by)$ for $b>0$. If $b$
tends to infinity take a limit of $a/b$ as well. Outside at most one
point the limit is constant unless $a$ is bounded and $b$ stays
bounded away from both zero and infinity. The two occupation
differences divided by $\lambda$ equal $ky+o(1)$ locally uniformly.
The preceding tail estimate for current, and nonnegative entropy on
successively larger compact intervals, imply

$$
 \frac I{2k\lambda^2}\longrightarrow\int yF(y)\,dy,\qquad
 \int y^2F(y)\,dy\le\liminf\frac L{2k\lambda^3}\le\int yF(y)\,dy.
$$

A positive coefficient thus requires an affine copy of $W$ with finite
second moment. For a normalized copy of mean $t$ and standard deviation
$s$, its mass equals $Ms/\sigma$. The constraint is
$s^2\le t-t^2$, and the maximum of $ts$ is $3\sqrt3/16$ at
$(t,s)=(3/4,\sqrt3/4)$.

For attainment, choose a fixed copy with $s^2<t-t^2$ and $0<t<1$.
Write $B(i,j)=\int(1,E)W_E(f_i-f_j)\,dE$ and
$M_i=(\mu_i,\mu_i^2/2+\pi^2T_i^2/6)$, the moments relative to the
zero-temperature sea at chemical potential zero. The exact probe equations
are $M_A=M_H-B(H,B)$ and $M_B=M_C+B(A,C)$. In fixed small balls about
the two lead moments, the inverse moment map is smooth, the right side
has derivative $O(\lambda)$ since $\int W_E=O(\lambda)$, and its
displacement at the leads is $O(\lambda^2)$ by $|g|\le C|E-E_0|$.
Contraction gives positive-temperature balanced solutions with moment
errors $O(\lambda^2)$. Dominated convergence with the finite second moment
then gives the displayed current limit and equality in the first
second-moment bound. In particular the efficiency constraint holds for
small $\delta$. Approach the maximizing copy through strict choices.

The direct filter has leading current $9k\lambda^2/8$ at fixed positive
bias. Indeed $I\le\int (3-2y)W_E g\,dE$, whose positive part after
division by $k\lambda^2$ tends at most to
$\int_0^{3/2}(3-2y)y\,dy=9/8$. Slightly shortened direct windows
attain the limit. The same one-pair tail estimate disposes of extreme
biases. Maximizing the common factor $Vk E_0^2$ over bias proves the
ratio formula.

## A sharp count with known temperature

Set $d=2m$ and let $n=d$ in the unrestricted case or $n=d-2$ in the
zero-floor case. Any $d+n+1$ distinct points suffice. In fact the
difference of two profiles has numerator of degree at most $d+n$.
This is immediate for direct readings. Thermal convolution preserves the
uniqueness statement for the following reason.

For positive $T$ the kernel $K_T(x-u)$ is strictly totally positive.
Setting $X=e^{x/T}$ and $Y=e^{u/T}$ gives $XY/[T(X+Y)^2]$. The row and
column factors are positive and
$(X+Y)^{-2}=\int_0^\infty z e^{-zX}e^{-zY}\,dz$.
For increasing positive $X_i$ and $z_j$ the determinant of
$e^{-X_i z_j}$ never vanishes. Divide any nontrivial linear combination
of the exponentials by its first exponential, differentiate and apply
Rolle's theorem inductively to obtain the zero count. The determinant
therefore has constant sign on ordered lists. Expanding the determinant
of the integral kernel and symmetrizing gives the integral over ordered
$z_j$ of a product of two such determinants and positive weights, hence
strict positivity.

For any positive weight $w(u)$ of at most polynomial growth, the matrix

$$
 \left[\int K_T(x_i-u)u^j w(u)\,du\right]_{i=1,\ldots,\ell,\
 j=0,\ldots,\ell-1}
$$

is nonsingular at distinct ordered $x_i$. Expand as before, now obtaining
an integral of the positive kernel determinant times a Vandermonde and
positive weights on increasing $u_j$. Take $w=1/(D_1D_2)$ and
$\ell=d+n+1$ to prove the claim.

For necessity choose a strictly passive through power $W_0=1/P$
with $\deg P=d$, $P>1$ and $\mathcal R>1$. For $d=4$ take

$$
 P(x)=(45x^4-30x^2+45)/32.
$$

Its minimum is $5/4$, normalized variance is one and mass is
$16\pi/(15\sqrt3)$ by residues, giving $\mathcal R=16\pi/45$.
For $d>4$ multiply $P$ by $1+(x/L_0)^{d-4}$ for sufficiently large
$L_0$. Dominated convergence preserves the strict advantage.

Run any proposed deterministic test on this good profile. If it uses
at most $d+n$ points, pad the distinct query list to that size. Consider

$$
 W_\epsilon(x)=
 \frac{1+\epsilon x^n+\sum_{j=0}^{n-1}b_j x^j}
      {P(x)+\sum_{j=0}^{d-1}a_j x^j}.
$$

At zero parameters the derivatives in $a,b$ span $P^{-2}$ times all
polynomials of degree at most $d+n-1$, by division by $P$. The Jacobian
of the $d+n$ readings is invertible by the determinant argument or by
ordinary interpolation at $T=0$. Differentiation under the integral
is valid locally since the denominator dominates a fixed positive
multiple of $1+|x|^d$. The implicit function theorem gives corrections
$a,b=O(\epsilon)$ preserving every reading exactly.

For small positive $\epsilon$ the numerator stays positive, since
$x^n$ dominates the bounded lower coefficients after factoring out
$\epsilon$ from the perturbation, and $n$ is even. Also $P-1$ dominates
a positive multiple of $1+|x|^d$, so the power remains below one.
The new tail is a positive floor or a positive multiple of $1/x^2$,
respectively. Both lose the leading coefficient. The two data records
coincide and every adaptive decision follows the same path. This proves
worst-case necessity. The upper bound concerns exact identifiability,
without a claim of stable inversion or an efficient exact-real algorithm
for the broadened case.

### Two explicit two-pole switches and a ninth reading

For the quartic $P$ above put

$$
 F(x)=\prod_{j=1}^4(x^2-j^2)=QP+R,\qquad
 Q=\frac{32} {45}x^4-\frac{2816}{135}x^2+\frac{72704}{405},\qquad
 R=\frac{2912}9-\frac{16804}{27}x^2.
$$

Then $1/P$ and $(1+Q/2000)/(P-R/2000)$ agree at all eight offsets
$\pm1,\pm2,\pm3,\pm4$ without broadening. The latter numerator and
the excess of its denominator over that numerator are positive quadratics
in $x^2$ by negative discriminants. Its floor is $64/253125$.
At $x=0$ the powers differ by $36864/224005>0.16$ so one center
measurement with absolute error below $0.08$ distinguishes this pair.
The finite sample result cannot be uniform in absolute precision. The
passive family $(1-\epsilon)W_0+\epsilon$ has a positive floor but
deviates by at most $\epsilon$ even after convolution and at all offsets.
With zero floor imposed, replace the constant one in the mixture by
$(1+x^{d-2})/(C P(x))$ for sufficiently large $C>0$, keeping the
denominator degree fixed. This hides a quadratic-decay tail instead.

## Unknown calibration temperature

Use the Fourier transform $\widehat W(\omega)=\int W(x)e^{-i\omega x}\,dx$.
The logistic kernel has transform
$k_T(\omega)=\pi T\omega/\sinh(\pi T\omega)$, with value one at zero.
For instance $u=e^{x/T}$ reduces the integral to
$\int_0^\infty u^{-iT\omega}(1+u)^{-2}\,du$, yielding the formula
by the beta integral and the gamma reflection identity. Take $k_0=1$.

### Two poles cannot hide opposite decisions on a full trace

Assume two traces coincide and one profile has positive comparison.
Both profiles then have finite mass and finite second moment. This
follows by integrating the common nonnegative trace against $1,x^2$,
using $\int x^2 K_T(x-u)\,dx=u^2+\pi^2T^2/3$. For $m=2$ both profiles
therefore have a positive constant numerator and quartic denominator.

If both lower-half-plane poles have the same real part, translate it
to zero. For positive $a,b$ the profile is
$C/[(x^2+a^2)(x^2+b^2)]$ with $C\le a^2b^2$. Partial fractions and
continuity at $a=b$ give $\sigma^2=ab$ and $M=\pi C/[ab(a+b)]$.
Consequently $\mathcal R\le\pi/(2\sqrt3)<1$.
The positive-comparison profile thus has two distinct real pole parts.

For $\omega>0$ a residue expansion represents its Fourier transform
as a sum of two exponentials
$A_j\exp[-(r_j+i u_j)\omega]$, both coefficients nonzero, with $r_j>0$
and distinct $u_j$. Here $u_j-i r_j$ are the poles. More generally
a repeated pole of order $b$ gives a polynomial of degree at most
$b-1$ multiplying the exponential. Put
$h_T(\omega)=\sinh(\pi T\omega)/(\pi T)$ for $T>0$ and
$h_0(\omega)=\omega$. Equality of scans gives

$$
 \widehat W_1 h_{T_2}=\widehat W_2 h_{T_1}.
$$

Exponential polynomials with distinct exponents are linearly independent
over polynomial coefficients. To isolate one exponent apply products
of the differential operators that annihilate the other terms. Since
multiplication by $h_T$ preserves the imaginary part of each exponent,
the second profile must use the same two distinct real pole parts, one
pole for each. On each such line the two shifted exponents have spacing
$2\pi T$ if $T>0$, or a single exponent with polynomial prefactor if
$T=0$. Equality forces $T_1=T_2$. The nonzero Fourier multiplier then
forces identical profiles. This suffices to decide the comparison,
even though two profiles both below threshold may remain ambiguous.

### A finite Fourier version

Suppose $T>0$, both candidate profiles have zero floor and all pole
real parts are known to lie in the same interval of length less than
$2\pi/\Omega$. Equality of the seven **complex** Fourier values of
the broadened traces at $\omega=\Omega,2\Omega,\ldots,7\Omega$
already implies equality of the whole traces when $m=2$.
Indeed, the difference in the last display evaluated on $k\Omega$ for
$k\ge0$ is an exponential polynomial sequence of order at most eight.
Each side uses at most two pole multiplicities, doubled by the two
terms of the hyperbolic sine. The difference is zero at $k=0$ as well.
Each sequence $k^b z^k$ is annihilated by the $(b+1)$-st power of
the forward shift minus $z$. Thus eight consecutive zeros propagate.
The interval bound prevents distinct continuous exponents from aliasing,
so independence of the discrete exponentials with polynomial prefactors
forces the continuous difference to vanish too. This independence follows
by the same annihilator argument. The resulting Fourier identity gives
the full trace. These are whole-line integrals. Seven readings at seven
gate settings would not supply these data.

### Three poles suffice to reverse the decision

In common energy units set

$$
 W_1(x)=\frac{9216}{(x^2+9)(x^2+25)(x^2+49)},\qquad T_1=1/\pi,
$$

$$
 W_2(x)=\frac{9216}{(x^2+4)(x^2+36)(x^2+64)},\qquad T_2=2/\pi.
$$

Both are passive and their maximum powers at zero are $1024/1225$ and
one. Their transforms divided by $\pi$ are sums
$\sum_r c_r e^{-r|\omega|}$ with the following coefficients from
partial fractions.

| Profile | $r$ | $c_r$ in that order |
|---|---|---|
| $W_1$ | $3,5,7$ | $24/5,-24/5,48/35$ |
| $W_2$ | $2,6,8$ | $12/5,-12/7,24/35$ |

Consequently $\widehat W_2=\cosh(\omega)\widehat W_1$ and
$k_{T_2}=k_{T_1}/\cosh(\omega)$. The complete broadened traces agree
exactly at every offset. Both masses are $48\pi/35$, but their variances
are seven and six from the second derivatives at zero. Hence

$$
 \mathcal R(W_1)=\frac{48\pi}{35\sqrt{21}}=0.940185\ldots,\qquad
 \mathcal R(W_2)=\frac{48\pi}{35\sqrt{18}}=1.015516\ldots.
$$

One direct unbroadened center power with error below $201/2450$
separates this pair. Independently determining the scan temperature
to absolute error below $1/(2\pi)$ also separates it.

### A single extra thermal reading with explicit tolerances

For these two candidates, repeat the center measurement after raising
the actual electron temperature by a factor in $[1.8,2.2]$.
Allow a center setting error of $0.05$ in the displayed energy units
and total absolute conductance-readout error $0.03$. A reading above
$0.657$ identifies the first shape, below $0.657$ the second. This is
a binary test conditional on those two candidates. It assumes the spectral
shape does not change with heating.

Here are rational bounds behind the test. Each profile is even and
decreasing in absolute offset, so center conductance decreases with
temperature by scaling the logistic kernel. For $a=\pi T$ Fourier
inversion and the geometric series of $1/\sinh$ give

$$
 G_T(0)=2a\sum_r c_r\sum_{j=0}^\infty
                 \frac{1}{(r+(2j+1)a)^2}.
$$

After $n$ terms the omitted inner sum multiplied by $2a$ lies between
$1/(r+(2n+1)a)$ and $1/(r+(2n-1)a)$ by integral comparison. Using
$n=128$ with the signs of $c_r$, the first center exceeds $0.693$
even at $a=11/5$, and the second is below $0.621$ even at $a=18/5$.
The center slope vanishes. Differentiating the kernel twice gives
$|K_T''|\le K_T/T^2$, so the setting error changes the reading by
at most $0.05^2/(2T^2)<0.004$ since $T\ge1.8/\pi$.
The same endpoint calculation gives an upper bound of $0.729$ for
the first exact center and a lower bound of $0.554$ for the second.
Together the bounds put the possible readings inside $[0.659,0.763]$
and $[0.520,0.655]$ respectively. An outcome outside both enclosures
falsifies the two-candidate model or at least one tolerance.

### A general test using a second scan

An alternative is to double the **actual electron** temperature
exactly and measure the modulus of a
single nonzero Fourier component of the resulting trace. At any fixed
$\omega>0$ with nonzero original component the ratio is

$$
 \frac{|\widehat G_{2T}(\omega)|}{|\widehat G_T(\omega)|}
 =\frac1{\cosh(\pi T\omega)}.
$$

This identifies $T$ from a full initial trace and one extra integrated
quantity for any unchanged integrable nonzero shape, using a sufficiently
small positive frequency if necessary. It needs unchanged gain, common
frequency calibration and a known temperature ratio. A change of bath
setpoint alone does not establish those conditions. The result has no
noise or finite-aperture guarantee.

## Scope and sources

This work uses the four-terminal reciprocal switch and the two-pole
shape optimization in this project. It derives the fixed-shape comparison
above for clarity and to cover the three-pole example. The ideal
direct comparison is consistent with R. S. Whitney, [Phys. Rev. B 91,
115425 (2015)](https://doi.org/10.1103/PhysRevB.91.115425),
[author manuscript](https://arxiv.org/abs/1408.3348), equations (31)
and (47)–(50) for a coherent direct filter.
The determinant proofs use classical total positivity, the continuous
Cauchy–Binet identity and ordinary rational interpolation. The
Fourier recurrence uses the classical annihilating-polynomial method.
No priority or independent peer review is claimed.

[Isotherm's equal-scan diagnostic](https://github.com/blakestone-x/isotherm/blob/main/docs/RESEARCH.md)
already illustrates temperature ambiguity for a different fixed thermal
model. The present pair isolates a sharp degree threshold under the
specific passive rational, reciprocal, leak-free switch assumptions.
The conclusions concern optimized leading coefficients near Carnot.
They do not apply to arbitrary scan shapes, a fixed finite bias with
island heat loss, or loaded commercial devices. The key experimental
objection is that unmodeled poles or an uncalibrated floor can defeat
a finite spectral screen. A useful next calculation is a worst-case
error bound for the temperature-ratio test with a finite scan aperture,
unknown gain drift and a measured upper bound on omitted tails.
