---
title: "How many resonances does an efficient switch need?"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
---

**Proposed asymptotically sharp theorem.** For the reciprocal four-port
switch with one terminal mode at each of two leads and two floating
probes, the least determinant pole budget for losing at most a fraction
$\varepsilon$ of the ideal switch's near-Carnot power coefficient is

$$
 \boxed{\displaystyle
 d_{\rm sw}(\varepsilon)\sim
 \frac{\log^2(1/\varepsilon)}{\pi^2}
 \quad(\varepsilon\downarrow0).}
$$

The logarithm is natural. This counts poles with multiplicity and assumes
a rational, lossless, causal scattering matrix. Resonance widths are
unrestricted. The coefficient is taken at fixed pole budget **before**
sending the relative loss to zero. The constant comes from counting
how much a rational function can separate the inside and outside of
a window simultaneously at both edges.

The scalar proof also gives a constructive budget for the six-filter
design of the accompanying paper. Its pole requirement is at most
$(3/(2\pi^2)+o(1))\log^2(1/\varepsilon)$ to reach a fraction
$1-\varepsilon$ of the three-channel coefficient. The matching
constant is proved for the switch. A conditional corollary gives the same
order up to a factor of three for unrestricted routing.

# The scalar window problem

For $n\ge2$ consider real rational $0\le W\le1$ on the full line
with numerator and denominator degrees at most $2n$, positive finite
mass $M_0$ and finite second moment. Let $\sigma$ be the standard
deviation of $W/M_0$ and set

$$
 R(W)=\frac{M_0}{2\sqrt3\,\sigma}.
$$

Write $R_n$ for its supremum. We prove that the least $n$ with
$R_n\ge1-\varepsilon$ is asymptotic to
$\log^2(1/\varepsilon)/(2\pi^2)$. The necessity argument allows arbitrary
nonreal poles and arbitrary numerator zeros. No assumption of evenness
is needed for the lower bound on degree.

## Necessity from the two edges

Translation and horizontal dilation preserve $R$. Center the mean at
zero and normalize the mass to two. Subtraction of the indicator of
$[-1,1]$ gives an exact nonnegative defect

$$
 \mathcal D=\int_{\mathbb R}|x^2-1|
       \left|W(x)-\mathbf1_{[-1,1]}(x)\right|\,dx
       =2\sigma^2-\frac23=\frac23\big(R^{-2}-1\big).
$$

This proves $R\le1$. A rational function cannot equal the indicator
almost everywhere, so $\mathcal D>0$. For $c=\pm1$ and $0<s<1$
let $a_c=W(c(1-s))$, $b_c=W(c(1+s))$ and
$g_c(s)=1-a_c+b_c$. Then
$\int_0^1 s\,g_c(s)\,ds\le\mathcal D$ separately at each edge,
since $|x^2-1|\ge s$ at both evaluation points.

Consider the rational odds $O=W/(1-W)$.
For $T>A\ge\log2$ put

$$
 I_c=\int_A^T
 \left|\log\frac{O(c(1-e^{-t}))}{O(c(1+e^{-t}))}\right|\,dt .
$$

Isolated zeros and poles give only integrable logarithmic singularities.
The integrand is at least $-2\log g_c(e^{-t})$. Indeed if $a_c\le b_c$
the right side is nonpositive. Otherwise the odds ratio is

$$
 1+\frac{a_c-b_c}{(1-a_c)b_c}
 \ \ge\ 1+\frac{4(1-g_c)}{g_c^2}
 =\left(\frac{2-g_c}{g_c}\right)^2\ge g_c^{-2}.
$$

Jensen's inequality for $\log$ applied to $e^{-2t}g_c(e^{-t})$
now gives

$$
 I_c\ge 2(T-A)
 \left[\log\frac{T-A}{\mathcal D}-(T+A)\right].
 \tag{1}
$$

For an upper bound factor the numerator and denominator of $O$ over
the complex numbers. Together they have at most $4n$ roots counted
with multiplicity. Constants cancel from the ratio. A root $z$ at
distance $r=|c-z|>0$ from the given edge contributes at most

$$
 \log\frac{r+s}{|r-s|}=f\big(\log(s/r)\big),
 \qquad
 f(u)=\log\frac{1+e^{-|u|}}{1-e^{-|u|}}
$$

to the absolute log ratio by the triangle inequality. A root exactly
at the edge contributes zero there. The integral of $f$ on the whole
line is $4\sum_{j\ge0}(2j+1)^{-2}=\pi^2/2$, by expanding the logarithms.
Crucially each root is at distance at least one from one of the two
edges. At that farther edge the integrand is at most $3s$ because
$s/r\le1/2$. Its integral in $t$ is at most $3e^{-A}$.
Summing the two bounds per root gives

$$
 I_++I_-\le4n(\pi^2/2+3e^{-A}).
 \tag{2}
$$

For $R\ge1-2\varepsilon$, $\mathcal D=O(\varepsilon)$. Write
$L=\log(1/\varepsilon)$, choose $T=L/2$ and $A=\sqrt L$ for large
$L$. Equations (1) and (2) give

$$
 (1-o(1)) L^2\le (2\pi^2+o(1))n .
$$

Using $2\varepsilon$ here allows taking profiles arbitrarily close to
a supremum without assuming attainment.

## Sufficiency by a tapered set of real zeros

Take $L\ge2$ and $A=\log L$. Define the nonnegative density

$$
 \rho(s)=\frac{L-2s}{\pi^2}
 \quad\text{on }[-A,L/2],\qquad \rho=0\text{ elsewhere}.
$$

Take its unit-mass quantiles
$$
 m=\left\lfloor (L/2+A)^2/\pi^2\right\rfloor,\qquad
 s_j=L/2-\sqrt{(L/2+A)^2-\pi^2j},\qquad
 a_j=e^{-s_j}\quad(1\le j\le m).
$$

Form polynomials of degrees $n=2+2m$ and $n-2$ respectively,

$$
 \begin{aligned}
 P(x)&=x^2\prod_{j=1}^m((1+a_j)x^2-(1-a_j)),\\
 Q(x)&=\prod_{j=1}^m((1+a_j)-(1-a_j)x^2),\\
 W(x)&=Q(x)^2/(P(x)^2+Q(x)^2).
 \end{aligned}
$$

Here the second degree is an upper bound if some $a_j=1$.
The polynomials have no common real zero, since the real roots of
the first are inside $(-1,1)$ and those of the second outside.
The even profile satisfies $W(1/x)=1-W(x)$ on $x>0$.
On $x>1$ write $e^{-t}=(x^2-1)/(x^2+1)$. Then

$$
 W(x)\le x^{-4}\exp\left(-2\sum_{j=1}^m f(t-s_j)\right)
 \le x^{-4}.
$$

### Finite control of the discretization

For $0\le t\le L/2$ the integral of $\rho(s)f(t-s)$ is at least

$$
 \frac{L-2t}{\pi^2}\int_{-A}^A f(u)\,du .
$$

To see this, restrict to $t-A\le s\le t+A$ and continue the linear
density there past $L/2$ if needed. Continuing it gives nonpositive
values beyond that endpoint, and the odd part integrates to zero.
For $u\ge A\ge\log2$, $f(u)\le3e^{-u}$, so the omitted integral of
$f$ outside $[-A,A]$ is at most $6e^{-A}$.

Truncate $f$ at height $A$. The integral of $(f-A)_+$ is at most
$6e^{-A}$, since the superlevel set $\{u:f(u)>y\}$ has length
$2f(y)$ for $y>0$. This follows from $f(f(y))=y$.
Each interval contains at least its $\rho$-mass minus one quantile,
by the unit-mass spacing in cumulative coordinates. Integrating this
count over all superlevel sets of the truncated kernel costs at most
$A$. Combining the bounds and using
$\sup\rho=(L+2A)/\pi^2$ gives

$$
 \begin{aligned}
 2\sum_j f(t-s_j)
 &\ge L-2t-2A-\frac{12}{\pi^2}(2L+2A)e^{-A}\\
 &\ge L-2t-2\log L-4 .
 \end{aligned}
$$

The second inequality uses $(\log L)/L\le1/\exp(1)$.

### Moment bound

Inverting $x$ on $(0,1)$ gives

$$
 \begin{aligned}
 M_0&=2+2\int_1^\infty (1-x^{-2})W(x)\,dx\ge2,\\
 M_2&=\frac23+2\int_1^\infty (x^2-x^{-4})W(x)\,dx .
 \end{aligned}
$$

Put $k(x)=x^{-2}-x^{-8}$, whose integral over $[1,\infty)$ is $6/7$.
On $0\le t\le\log2$ the exponential factor in the bound for $W$
is at most $4 L^2 e^{4-L}$. For $t\ge\log2$ we have
$x-1\le2e^{-t}$ and $|dx/dt|\le(5/2)e^{-t}$.
Consequently $k(x)|dx/dt|\le30e^{-2t}$ by $k(x)\le6(x-1)$.
Between $\log2$ and $L/2$ use the exponential bound
$L^2 e^{4-L+2t}$. Above $L/2$ simply use one. Integrating yields

$$
 M_2-\frac23\le
 2\left[\left(\frac{24}{7}+15L\right)L^2e^{4-L}+15e^{-L}\right].
$$

The profile has zero mean. Thus $R=M_0^{3/2}/\sqrt{12M_2}$, and

$$
 1-R\le\frac34(M_2-2/3)\le1500 L^3 e^{-L}.
 \tag{3}
$$

Choose the least integer $L\ge4$ with the last bound at most
$\varepsilon$. It is $\log(1/\varepsilon)+O(\log\log(1/\varepsilon))$.
The polynomial degree $n=2+2m$ is then
$(1+o(1))\log^2(1/\varepsilon)/(2\pi^2)$, matching the necessity
bound. The explicit finite bound in (3) is deliberately conservative.

# Transfer to reciprocal rational switches

Use the temperature and bias conventions of *pole-budget.md*.
The topology is exactly the one of the project's two-pole paper.
The four-port has power transmissions $W$ on $HC,AB$ and $1-W$ on
$HA,CB$, equal in both directions, with all other entries zero.
A rational scattering matrix is analytic and contractive in the upper
half-plane and unitary on the real axis. For fixed integer $d$ write
$P_d(\delta)$ for the supremum over such reciprocal switches of
determinant pole count at most $d$, all biases and all balanced
probe states with positive temperatures and real chemical potentials. Require positive hot heat and efficiency at least
$1-\delta$ times Carnot. Define

$$
 d_{\rm sw}(\varepsilon)=
 \min\left\{d:\liminf_{\delta\downarrow0}
 \frac{P_d(\delta)}{2K_*\delta^2}\ge1-\varepsilon\right\}.
$$

The result is unchanged upon replacing the limit inferior by the limit
superior.

## Counting scalar poles correctly

Order the modes in two groups $\{H,B\}$ and $\{A,C\}$. The diagonal
blocks vanish, and each two-by-two off-diagonal block is rational
and unitary on the real axis. The determinant of the full device is
the product of the block determinants. Each is a scalar all-pass
function with poles below the real line, zeros above. Thus their pole
counts add. At least one block has determinant degree at most
$n=\lfloor d/2\rfloor$.

For such a block $T$, $T^{-1}(z)=T(\bar z)^\dagger$ as a rational
identity. In particular $T^{-1}$ is analytic below the axis. Each
entry of $T$ equals an entry of $\operatorname{adj}(T^{-1})$
times $\det T$. Thus the poles of any one entry, with multiplicity,
are bounded by the poles of $\det T$. Entries are bounded at infinity
and on the real axis. Taking modulus squared of a through entry shows
that $W$ is real rational of degrees at most $2n$. This argument works
even if reciprocity is imposed only on probabilities.

## Scaled upper bound

Here are details on why varying poles or bias with $\delta$ cannot
avoid the scalar estimate. Write $U=T_H v$, $\lambda=U\delta/(1-\delta)$,
$k=g w(v)$, and $D=Q_{\rm hot}-UI$, where $Q_{\rm hot}$ denotes the
hot heat. Entropy is $gD$ and every pair's contribution is nonnegative.
One has $0\le D\le\lambda I$ and $D\le\delta Q_{\rm hot}=O(\delta)$
by the hot-mode bound $Q_{\rm hot}\le\pi^2 T_H^2/6$.
By probe balances the hot current is the sum of the currents on $HC$
and $AB$ oriented in the listed order.

The following localization details restate the degree-independent
part of the two-pole argument. On fixed intervals centered at the
lead chemical potentials, $W$ tends to zero in mean. Indeed
$\int W(E-U)(f_H-f_C)\,dE\le D$. For bounded converging bias the
weight tends to a strictly positive function except at one point.
For diverging bias it grows uniformly there in lead-centered coordinates.
The complementary contacts $HA,CB$ therefore make probe occupations
converge in mean square to the corresponding leads, by
$(f_i-f_j)(x_j-x_i)\ge4(f_i-f_j)^2$. Two separated subintervals give
convergence of the affine logits in centered coordinates. The Fermi
derivative is then bounded away from zero on those intervals. Integrating
squared affine differences against $1-W$ gives positive definite
quadratic forms uniformly for small deficits. Thus probe temperatures
and lead-centered potentials have errors $O(\sqrt D)$.

Both cut inverse-temperature gaps now tend to $g$. The $AB$ crossing
differs from $U$ by $O((1+V)\sqrt D)$. Outside distances $C\lambda$
from their own crossings the two absolute cut currents sum to at most
$2D/(C\lambda)\le2I/C$ by entropy. Inside, each occupation difference
is bounded by a constant times the distance to its crossing. If
$v\to\infty$, the constant can be taken $O(e^{-v/2})$ since all
arguments there exceed $v/2$ eventually for fixed $C$. Taking $C=4$
gives $I=O(\lambda^2)$, with this additional exponential factor in
the large-bias case. Thus biases tending to zero or infinity give
zero scaled power.

On a subsequence with positive finite limiting bias, $D=O(\lambda^3)$
and the cut crossings differ by $o(\lambda)$. Set $y=(E-U)/\lambda$.
At fixed $n$ the scaled spectra have a subsequence converging almost
everywhere to a rational $F(y)\in[0,1]$ of degrees at most $2n$.
Normalize the positive denominator coefficient vector to length one.
Interpolation at $2n+1$ fixed points bounds the numerator coefficients,
and roots of the limiting denominator can be discarded.

Both cut occupation differences are $k\lambda y+o(\lambda)$ uniformly
on compact sets. The absolute current tail estimate above and the
nonnegativity of the two cut entropy densities give

$$
 \frac{I}{2k\lambda^2}\to m_1=\int yF(y)\,dy,\qquad
 m_2=\int y^2 F(y)\,dy\le\liminf\frac{D}{2k\lambda^3}\le m_1.
$$

For $m_1>0$, $F$ has positive finite mass $m_0$ and finite variance.
Set $b=m_1/m_0$ and $s^2=m_2/m_0-b^2$. Then
$s^2\le b-b^2$, so

$$
 m_1\le 2\sqrt3\,R_n b\sqrt{b-b^2}\le\frac98 R_n.
$$

The maximum is at $b=3/4$. Multiplying by $2VkU^2$ proves the
upper bound $2K_* R_n$ on the limiting power coefficient. The
case $n<2$ yields no positive coefficient since a nonzero bounded
rational profile of degrees at most two has no finite second moment.

## Attainment of the required asymptotic order

Use the even polynomial pair $P,Q$ from the tapered construction
after dividing both by the leading coefficient of $P$. Let $D_n$
be the monic lower-half-plane spectral factor of $P^2+Q^2$.
For the permutation matrices $U_1=(HA)(CB)$ and $U_2=(HC)(AB)$
take

$$
 S(x)=\frac{P(x)U_1+iQ(x)U_2}{D_n(x)} .
$$

The swaps commute and both are symmetric. Thus $S$ is reciprocal and
unitary on the real line, analytic and contractive above it. The
eigenvalues of $U_1U_2$ are $+1,-1$, each twice. Hence the determinant
is $(\overline{D_n}/D_n)^2$ on the axis, with pole budget $2n$.

For fixed profile $W$ with standard deviation $\sigma$, set
$x=((E-U)/\lambda-b)\sigma/s$, where
$b=3/4$ and $0<s<\sqrt3/4$. At the maximizing bias, exact floating
probes exist for sufficiently small $\lambda$. To see this, put
$M_i=(\mu_i,\mu_i^2/2+\pi^2 T_i^2/6)$ and
$B(i,j)=\int (1,E)W(x)(f_i-f_j)\,dE$. These moments subtract the
common filled sea below zero. The exact pair of equations is

$$
 M_A=M_H-B(H,B),\qquad M_B=M_C+B(A,C).
$$

On fixed small moment balls around the leads this map has derivative
$O(\lambda)$ by the bounded derivatives of $(1,E)f_i$ and the finite
spectral area. Its displacement at the lead pair is $O(\lambda^2)$
by the finite first absolute moment and the occupation crossing.
Contraction gives an exact solution within $O(\lambda^2)$ of the
leads. Dominated convergence with the finite second moment now gives
$I/(2k\lambda^2)\to m_0 b$ and
$D/(2k\lambda^3)\to m_0(b^2+s^2)$ with
$m_0=2\sqrt3\,sR(W)$. The strict inequality $b^2+s^2<b$ ensures
the efficiency requirement. Sending $s\uparrow\sqrt3/4$ after the
small-deficit limit proves a lower bound $2K_*R(W)$.
Together with the scalar bounds this proves the stated sharp order
and constant for the switch.

For the six-filter network, use the same polynomials as the main filters
of the additive reactance construction in *pole-budget.md* and retain
the three degree-two returns. Its total determinant pole count is at most
$3n+6$. The transferred coefficient is $3K_*R(W)$, as asserted.
This last implication uses fixed separated crossings before the
small-separation limit.

# Context and limitations

The use of logarithmic ratios and products with geometrically clustered
zeros is related to D. J. Newman's *Rational approximation to $|x|$*,
Michigan Mathematical Journal 11 (1964), 11–14. Tapering is related
to L. N. Trefethen, Y. Nakatsukasa and J. A. C. Weideman, *Exponential
node clustering at singularities for rational approximation, quadrature,
and PDEs*, Numerische Mathematik 147 (2021), 227–254,
[author manuscript](https://arxiv.org/abs/2007.11828), Sections 3 and 5,
especially the density model in equations (21)–(24). Here the error
criterion is a weighted mass defect set by thermodynamic moments. The
proof derives both constants directly and does not invoke a uniform
approximation theorem. No priority claim is made.

The benchmark is the project's ideal **switch**, whose limiting
coefficient is twice the direct one-mode value. More general reciprocal
topologies can already exceed that value with a fixed pole count.
The switch constant does not apply to that comparison. The
budget counts resonant poles with multiplicity, leaving frequency
resolution, linewidths, mixer losses and probe relaxation unbounded.
A passive electronic prototype would need separate tests of all four.


# Corollary for unrestricted four-terminal routing

There is a weaker but still order-sharp conclusion beyond the switch.
It uses the separate project proofs *Uniform upper bounds outside a
compact crossing problem* and *An analytic bound for the four nearby
crossings*. Denote by $P^{\rm all}_d$ the analogous maximum as a
supremum over **all** reciprocal rational unitary four-ports with one
mode at each terminal and determinant pole count at most $d$. For $d\ge2$,

$$
 \limsup_{\delta\downarrow0}\frac{P^{\rm all}_d(\delta)}
                                   {K_*\delta^2}\le 2+R_d .
 \tag{4}
$$

Consequently the least such budget for reaching a fraction
$1-\varepsilon$ of $3K_*$ lies between

$$
 \left(\frac1{2\pi^2}+o(1)\right)\log^2(1/\varepsilon)
 \quad\text{and}\quad
 \left(\frac3{2\pi^2}+o(1)\right)\log^2(1/\varepsilon).
$$

This leaves a factor of three in the constants. The order follows for
either limiting convention.

## Retaining the signed direct-edge cost

The entry argument for a full four-port now uses $d$ in place of
$\lfloor d/2\rfloor$. The direct probability $W=|S_{HC}|^2$ has
degrees at most $2d$ even when there is reflection. Write
$g=1/T_C-1/T_H$,
$I_0=\int W(f_H-f_C)\,dE$,
$D_0=\int(E-U)W(f_H-f_C)\,dE$.
If $v$ tends to a positive finite $v_0$, for every fixed real $r$,

$$
 \limsup_{\delta\downarrow0}
 \frac{\delta r I_0-D_0}{\delta^3}
 \le \frac{g w(v_0)|r|^3}{6}R_d .
 \tag{5}
$$

For $r=0$ this is immediate. Otherwise put
$y=(E-U)/(\delta r)$. The integrand in scaled coordinates is positive
only on $0<y<1$. Extract a subsequential limiting rational profile
$F$ as before on a subsequence realizing the limit superior. On any
fixed compact interval containing $[0,1]$ the limit of the integral
is $g w(v_0)|r|^3\int y(1-y) F(y)\,dy$ over that interval. Outside,
the contribution is nonpositive. Enlarge the interval to the real line.
An infinite second moment gives an upper bound of minus infinity.
Otherwise, for nonzero $F$ of mean $b$ and standard deviation $s$,

$$
 \int y(1-y)F(y)\,dy
 \le 2\sqrt3 R_d\,s(1/4-s^2)\le R_d/6
$$

when the integral is positive. The zero and nonpositive cases give
the same final upper bound. This proves (5), also for $r$ tending to
a nonzero finite constant. Keeping the negative integrand outside the
window until after taking this limit is essential.

## Substitution into the two-probe upper proof

We detail where the direct-edge budget enters. In the notation of the
outer proof write $c=g$, $\mathcal L=3\delta U/[2(1-\delta)]$ and
$\lambda_o=c\mathcal L/v$. That proof uses both the affine-price
inequality (1) and the entropy lower bound (2) of its own numbering.

* In the outer affine-price inequality the direct contribution is
  $\lambda_o v I_0-c(1-\lambda_o\beta_C/c)D_0$.
  Apply (5) with $\delta r=\mathcal L/(1-\lambda_o\beta_C/c)$.
  The direct cost in the normalized bound falls from at most one
  to at most $R_d$. For $v\to0$ or $v\to\infty$ the direct edge
  already has zero cost there by the outer proof. All estimates for
  the other edges are untouched. The slope and escaping-state branches
  of that inequality use at most two additional units for one-mode
  probes.
* In the analytic crossing proof the direct-edge price is
  $1-(E-U)/\mathcal L$. Outside the two-G case the other edges
  were bounded independently by at most two units. Retain the signed
  direct contribution and apply (5) with $\delta r=\mathcal L$ to
  obtain $R_d$ rather than one. In the two-G case the simultaneous
  bound is already at most two in total at one mode.
* In the separated-offset entropy proof let $i,j$ have the meaning
  there, so $i-j=\lim I_0/\delta^2$. Taking the supremum over $r$
  in (5) improves the direct lower bound on $D_0/\delta^3$ by the
  factor $R_d^{-1/2}$. The other edges in that proof contribute
  the unchanged cost $|j|^{3/2}/\sqrt2$ in its common normalization.
  Replace the last convexity inequality there by

$$
 \frac{|i-j|^{3/2}}{\sqrt{R_d}}+\frac{|j|^{3/2}}{\sqrt2}
 \ge\frac{|i|^{3/2}}{\sqrt{R_d+2}} .
$$

This follows by weighted convexity with weights $R_d,2$.
It covers $j=0$ as well. The outer branch for small bias with
separated offsets gives zero independently. This proves (4) conditional
on those two analytic arguments. Combining (4) with the scalar
necessity bound at relative loss $3\varepsilon$ and the six-filter
construction proves the asserted interval of leading constants.
