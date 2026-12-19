---
title: "A sharp two-pole window for a four-terminal thermoelectric switch"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
---

**Status.** Proposed restricted theorem with explicit lossless scattering model.
No hardware or priority claim. We take the four-terminal one-window routing
idea as given. We ask how well a realizable rational spectrum can perform
in that routing class.

# Result and resource accounting

A switch with a through amplitude of degree at most two can asymptotically
deliver $4\pi/9=1.39626\ldots$ times the power of the best ideal direct
single-mode filter at the same efficiency near Carnot. This number is
sharp within the specified class, even when poles, zeros and bias vary
with efficiency. A through amplitude of degree one yields zero on this
power scale. The optimal normalized two-pole power transmission is

$$
 W_*(x)=\frac{8}{9x^4-6x^2+9}.
$$

This gain is specific to a bottleneck of **one mode per external lead**.
The switch adds two floating reservoirs with one mode each. Its two
distinct pole locations each occur in two independent scattering
eigenchannels. With the same four total lead modes and four resonant
states one can instead put two two-pole direct filters in parallel, which
tie the leading coefficient. Allow two ideal direct windows and their
coefficient is larger. No geometry, cooling overhead or fabrication cost
equivalence is assumed.

## Setup

Use $k_B=h=1$. Take $T_H>T_C>0$, $\mu_H=0$, $\mu_C=V>0$,
$\Delta=T_H-T_C$ and $\eta_C=\Delta/T_H$. The two additional terminals
$A,B$ have arbitrary positive temperatures and real chemical potentials.
Write $z_i=(E-\mu_i)/T_i$ and $f_i=1/(1+\exp z_i)$. Each lead has one
mode. At each real energy use transmission probabilities

$$
 t_{HC}=t_{AB}=W,\qquad t_{HA}=t_{CB}=1-W
$$

and their symmetric counterparts. All others vanish. In this paper the
admissible $W$ is a real quotient $N/D$ of polynomials of degrees at most
four with $0\le N\le D$ on the real line, $D$ nonzero as a polynomial.
Cancel removable zeros. This includes every bounded power transmission
$|a(E)/b(E)|^2$ with complex polynomials of degree at most two. The upper
bound allows this entire probability class. The optimizer has a passive
reciprocal unitary realization.

Let $j_i=\sum_j t_{ij}(f_i-f_j)$ and require $\int (1,E)j_i\,dE=(0,0)$
at both probes. All energy integrals run over the full line unless
specified. Set

$$
 I=\int j_H\,dE,\quad Q=\int E j_H\,dE,\quad P=VI,\quad
 v=\frac V\Delta,\quad E_0=T_Hv,\quad
 \lambda=\frac{\delta E_0}{1-\delta}.
$$

Impose $Q>0$, $P\ge(1-\delta)\eta_C Q$ for $0<\delta<1$.
With $g=f_H-f_C$, define

$$
 \alpha=\frac1{T_C}-\frac1{T_H},\quad
 k=g'(E_0)=\alpha\frac{e^{-v}}{(1+e^{-v})^2},\quad
 K(v)=\frac98 Vk E_0^2,\quad K_*=\max_{v>0}K(v).
$$

**Theorem.** If $P_{\le2}(\delta)$ denotes the supremum over the stated
switches, biases and probe states, then

$$
 \lim_{\delta\downarrow0}\frac{P_{\le2}(\delta)}{\delta^2}
 =\frac{4\pi}9 K_*.
$$

The corresponding ideal direct single-mode supremum with arbitrary
measurable $0\le W\le1$ has limit $K_*$. Neither comparison constrains
the total number of resonant states of the ideal direct filter.

# Proof of the upper bound

## Entropy forces the probes to track their own leads

Define $L=Q-E_0 I$. Using currents summed over the cut $\{H,A\}$
and both probe balances gives the exact identities

$$
 (I,L)=\int(1,E-E_0)W\big[g+f_A-f_B\big]\,dE,\qquad
 0\le \sum_{i<j}\int t_{ij}(f_i-f_j)(z_j-z_i)\,dE
 =\alpha L\le \alpha\lambda I.
$$

Each entropy integrand is nonnegative. In particular
$\int W(E-E_0)g\,dE\le L$. Also
$Q\le2\int_0^\infty E f_H\,dE=\pi^2 T_H^2/6$ because for $E>0$
one has $j_H\le f_H$ and for $E<0$ one has $-j_H\le1-f_H$.
Thus $L\le\delta Q=O(\delta)$ uniformly in $V$.

Consider an arbitrary sequence with $\delta\to0$. Extract a subsequence
on which $v$ has a limit in $[0,\infty]$. On each interval
$|E-\mu_i|\le1$ for $i=H,C$, $\int W\,dE\to0$. For bounded bias the
weight $(E-E_0)g$ tends locally uniformly to a positive function except
at the limiting crossing, where one may discard an arbitrarily short
interval. For escaping bias this weight diverges uniformly on each of
the two intervals in its own translated coordinate.

The entropy inequality
$(f_i-f_j)(z_j-z_i)\ge4(f_i-f_j)^2$ follows from the Fermi derivative
bound. Apply it to $HA$ on the hot interval and $CB$ on the cold one.
Since the weight $1-W$ converges to one in local mean there, the probe
occupations converge in mean square on their corresponding intervals
to the lead occupations. The probe affine logits therefore approach
the lead logits in coefficients in lead-centered coordinates. For
example, choose one point from each outer third where the occupation
difference tends to zero. Both lead occupations stay away from zero and
one, so the two separated points determine the affine coefficients.
Once those coefficients are close, the Fermi derivative is bounded
away from zero on the intervals. The quadratic forms integrating the
squares of affine functions against $1-W$ tend to positive definite
ones. The entropy bound now gives the rate

$$
 |\mu_A|+|T_A-T_H|+|\mu_B-V|+|T_B-T_C|=O(\sqrt L).
$$

## Localization uniform in bias

Eventually the two cut links $HC,AB$ both have positive inverse-temperature
differences $\alpha_j$ tending to $\alpha$. Write $E_j$ for their
individual crossings and $g_j$ for their occupation differences oriented
from hot to cold. Then $z_{\rm cold}-z_{\rm hot}=\alpha_j(E-E_j)$,
and $E_{AB}=E_0+O((1+V)\sqrt L)$. For any fixed $R>0$, entropy bounds
the sum of the integrals of $W|g_j|$ on $|E-E_j|>R\lambda$ by
$2L/(R\lambda)\le 2I/R$. On the inner intervals
$|g_j|\le C|E-E_j|$ uniformly. In the escaping-bias case the Fermi
arguments there are at least $v/2$ eventually, improving the bound by
a factor $e^{-v/2}$. Taking $R=4$ and absorbing the outer term gives

$$
 I=O(\lambda^2)\quad\hbox{and, if }v\to\infty,\quad
 I=O(\lambda^2e^{-v/2}).
$$

In particular $VI/\delta^2\to0$ when $v\to0$ or $v\to\infty$.
It suffices to treat a finite positive limiting bias. Now $L=O(\lambda^3)$
and the two crossings differ by $O(\lambda^{3/2})=o(\lambda)$.

## Rational compactness and the limiting optimization

Write $y=(E-E_0)/\lambda$. Normalize the denominator coefficient vector
of $W(E_0+\lambda y)$ to length one by a common positive rescaling.
The numerator coefficients stay bounded by interpolation at five fixed
points, using $0\le N\le D$. Extract a convergent subsequence of both
vectors. Away from the finitely many real roots of the limiting
denominator the spectra converge to a quotient $F(y)\in[0,1]$ of degrees
at most four.

On compact $y$ intervals both $g_j/\lambda$ equal $ky+o(1)$ uniformly.
The outer current estimate above makes the absolute tail contribution
to $I/\lambda^2$ arbitrarily small as $R\to\infty$. Nonnegative link
entropy on compact intervals and then monotone convergence give

$$
 \frac I{2k\lambda^2}\longrightarrow m_1=\int yF(y)\,dy,\qquad
 m_2=\int y^2F(y)\,dy\le
 \liminf\frac{L}{2k\lambda^3}\le m_1 .
$$

In the last inequality use $L\le\lambda I$. Here the limiting integral
for current is absolutely convergent, also a consequence of the finite
second moment and $0\le F\le1$. If $m_1=0$ the upper bound follows.
Otherwise integrability of $y^2F$ forces a constant positive numerator
and a denominator of degree four, with no real zeros. In particular an
amplitude with just one pole cannot contribute a positive coefficient.
For any **fixed** rational shape of the stated degrees merely shifted and
dilated, a nonzero constant floor or $1/y^2$ tail also precludes a positive
coefficient. Indeed, the limiting denominator retains degree four and has
no real roots, so its four roots stay bounded with imaginary parts bounded
away from zero. A fixed shape's width in $y$ then stays bounded above and
below, and its center stays bounded. Such a tail cannot disappear in
that limit.

## A sharp area bound

Let $m_0=\int F$, $t=m_1/m_0$ and $s^2=m_2/m_0-t^2>0$.
We prove $m_0/s\le 4\pi/(3\sqrt3)$. Shift and scale to $x=(y-t)/s$.
Factor the positive quartic by taking its two lower half-plane roots.
The scaled profile has the form

$$
 F(t+sx)=\frac{C}{|D_2(x)|^2},\qquad
 D_2(x)=x^2-ux+d+i(bx+e),\qquad b>0,
$$

where all displayed coefficients are real. The integral of $1/D_2$
over the real line is zero by closing in the upper half-plane. Its real
and imaginary parts, using mean zero and variance one, give $d=-1$
and $e=0$. Closing $x/D_2$ the same way, the semicircle contributes
$i\pi$ in the limit. Its real-line imaginary part therefore integrates
to $-\pi$, giving $\int x^2/|D_2|^2=\pi/b$ and $m_0/s=\pi C/b$.

Since $F\le1$, $C\le\min_x |D_2(x)|^2$. For $b^2\ge2$ take $x=0$
to get $C\le1$. Otherwise choose $x$ of sign opposite to $u$ (either
sign if zero) with $x^2-ux=1-b^2/2$. Then $x^2\le1-b^2/2$ and

$$
 C\le b^2(1-b^2/4).
$$

Maximizing $\pi C/b$ gives $b^2=4/3$, $u=0$, $C=8/9$. This is attained
by $W_*$ above, whose denominator is $(x^2-1/3)^2+8/9$ when monic.
Since $m_2\le m_1$, we have $s^2\le t-t^2$, hence

$$
 m_1\le \frac{4\pi}{3\sqrt3}t\sqrt{t-t^2}\le\frac{\pi}{4},
 \qquad (t,s)_{\rm opt}=(3/4,\sqrt3/4).
$$

Multiplying by $2VkE_0^2$ proves the upper bound. For the direct ideal
single mode repeat the cut argument with just $HC$ and no factor of two.
One may bypass compactness by bounding $I$ by
$\int W(3-2y)g\,dE$, since $L\le\lambda I$. The integrand is positive
only for $0<y<3/2$. Dividing by $k\lambda^2$ gives at most
$\int_0^{3/2}(3-2y)y\,dy+o(1)=9/8+o(1)$ for compact positive limiting
bias. The same outer estimate handles escaping biases. A slightly
shortened direct window attains this coefficient in the limit.

# Construction and exact probe balance

Set $V=\Delta v_*$ where $v_*\tanh(v_*/2)=3$, the unique maximizer
condition for $K(v)$. Fix $0<t<1$ and $0<s<\sqrt{t-t^2}$ and choose

$$
 c=E_0+t\lambda,\quad w=s\lambda,\quad x=(E-c)/w,\quad W=W_*(x).
$$

For the commuting permutation matrices $U=(HA)(CB)$ and $J=(HC)(AB)$
a reciprocal scattering matrix is

$$
 S(x)=\frac{(x^2-1/3)U+i(2\sqrt2/3)J}
              {x^2-1+i(2/\sqrt3)x}.
$$

The numerator times its adjoint is the squared modulus of the denominator
times the identity on the real axis. The matrix is symmetric. More
explicitly, let $a=\sqrt{2/3}$, $\gamma=1/\sqrt3$ and
$R_\pm=(\mathbb I\pm UJ)/2$ with identity $\mathbb I$. Then

$$
 S=U(R_+A_-+R_-A_+),\qquad
 A_\pm=\frac{x\mp a-i\gamma}{x\mp a+i\gamma}.
$$

These are two lossless all-pass responses, contractive in the upper
half-plane and with poles below the real axis. Each projector has rank
two. A static real orthogonal hybrid diagonalizing the two swaps, followed
by four reflecting eigenchannels and the transpose hybrid, implements
this ideal transfer matrix. Each eigenchannel has a constant sign from
$U$ and a single resonant level at $c\pm aw$ with decay half-width
$\gamma w$. Equivalently the hybrid is an eight-port with off-diagonal
blocks the orthogonal transform and its transpose and zero reflection
blocks. This describes an ideal wide-band scattering model. A real RF
implementation would need a carrier, finite-band hybrids and calibrated
terminations.

For a Fermi state $i$ define
$M_i=(\mu_i,\mu_i^2/2+\pi^2 T_i^2/6)$. These are the integrals of
$(1,E)$ against $f_i-\mathbf 1_{E<0}$, by translation and
$\int_0^\infty u/(1+e^u)\,du=\pi^2/12$. The map is smoothly invertible
near each lead state. With $B_W(i,j)=\int (1,E)W(f_i-f_j)\,dE$ the
exact probe equations are

$$
 M_A=M_H-B_W(H,B),\qquad M_B=M_C+B_W(A,C).
$$

In fixed small moment balls about the leads the right side has derivative
$O(\lambda)$ because $\int W=O(\lambda)$ and moment derivatives of
$(1,E)f_i$ are uniformly bounded. At the lead pair its displacement is
$O(\lambda^2)$ by $|g|\le C|E-E_0|$ and the finite second moment.
The map is therefore a contraction into the balls for small $\delta$.
It has a balanced solution at distance $O(\lambda^2)$, with positive
temperatures. The argument establishes local uniqueness.

Put $M=4\pi/(3\sqrt3)$ and $F(y)=W_*((y-t)/s)$. Dominated convergence
using $|g(E_0+\lambda y)|/\lambda\le C|y|$ gives

$$
 I=2k\lambda^2 Mst+o(\lambda^2),\qquad
 L=2k\lambda^3 Ms(t^2+s^2)+o(\lambda^3).
$$

Indeed, replacing the probe occupations by the nearby lead occupations
costs $O(\lambda^3)$ in current and $O(\lambda^4)$ in $L$.
Consequently $I,Q>0$ and $L<\lambda I$ eventually. Let $t=3/4$ and
send $s\uparrow\sqrt3/4$ after taking the small-deficit limit. This
proves the matching lower bound. Replacing $U$ by the identity and $J$
by a single two-port swap realizes one direct copy of the same power
spectrum. Two such copies give the equal-total-mode comparison.

# Scope and prior work

The direct comparator is consistent with R. S. Whitney, [Phys. Rev. B
91, 115425 (2015)](https://doi.org/10.1103/PhysRevB.91.115425),
[author manuscript](https://arxiv.org/abs/1408.3348), equations (31)
and (47)–(50). Section XII, equations (66)–(68), studies chains of
levels for band shaping. The relaxation calculation around equations
(76)–(84) uses a different branch decomposition. Here the direct path
and two-probe path share external modes through energy-dependent
routing. Applying a fixed division of external modes to these paths
would change the constraint.

The result concerns the displayed switch topology, with perfectly
thermalizing floating probes and an elastic four-port between them.
It does not bound unrestricted four-port rational scatterers. The
quartic line shape itself is a familiar two-resonance filter. The
proposed result is the sharp area-to-width optimization and its transfer
to balanced near-Carnot power in this class. The extra finite-power
calculations are numerical tests. This analysis establishes no prototype
efficiency, room-temperature conversion or commercial advantage.
