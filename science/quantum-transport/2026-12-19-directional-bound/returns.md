---
title: "Returning energy through a second directed band"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
---

Two independent modifications improve the lower bounds for directional
scattering with independent floating probes. A four-cycle run in
opposite directions on different bands gives a uniform improvement. A
return band centered a fixed physical distance from the lead crossing
can do even better. The second effect depends on the actual Fermi
occupations away from the crossing.

The table entries are **strict lower bounds** on
$\liminf_{\delta\downarrow0} P_{\max}(\delta)/(K_*\delta^2)$ with
one mode in every terminal and no links between distinct probes. All
probes balance individually in particles and energy. Both lead
temperatures are fixed and positive, with $T_H>T_C$. The specified
probe counts suffice. No external magnetic field strength, finite
circuit realization or fabrication tolerance is inferred.

| Floating probes | Every temperature ratio | At $T_H/T_C=2$ | At $T_H/T_C=199$ |
|---:|---:|---:|---:|
| 4 | 2.09025885 | 2.10054281 | 2.19632462 |
| 6 | 2.11175353 | | |
| 12 | 2.12596507 | | |
| 22 | 2.12948519 | | |
| 66 | 2.13082159 | 2.15050919 | 2.43059064 |
| Supremum over finite counts | 2.13098631369783 | | |

Additional fixed-ratio witnesses use the same method.

| $T_H/T_C$ | Floating probes | Lower bound |
|---:|---:|---:|
| 4 | 12 | 2.19571510 |
| 10 | 12 | 2.26934887 |
| 20 | 66 | 2.34963493 |
| 50 | 66 | 2.39701985 |
| 19999 | 66 | 2.44448907 |

The last row describes an extreme temperature ratio in the ideal
model. An exact optimum is derived below for a restricted leading-order
problem with mirrored gates. The unrestricted optimum remains open.

# Normalization

Set $h_{\rm Planck}=k_B=1$, $\beta_i=1/T_i$,
$\mu_H=0$, $\mu_C=V=(T_H-T_C)v$, $v>0$, $U=T_Hv$,
$c=\beta_C-\beta_H$. Write $F(x)=1/(1+e^x)$,
$g=-F'$, $x_i=\beta_i(E-\mu_i)$ and $f_i=F(x_i)$. The lead
occupations agree at $U$. Define

$$
 K(v)=\frac98 VcU^2g(v),\qquad K_*=\max_{v>0}K(v).
$$

The maximizing argument $v_*$ solves $v_*\tanh(v_*/2)=3$.
Each arrow $j\to i$ of a permutation contributes outgoing current
$f_i-f_j$ at $i$. A partial swap of probability $\tau$ uses a
two-mode unitary with diagonal $\sqrt{1-\tau}$ and off-diagonal
$i\sqrt\tau$. Unused modes reflect. Denote the total hot current
density by $j_H$, its integral by $I$, the shifted energy current by
$D=\int(E-U)j_H\,dE$ and the hot heat by $Q_H=UI+D$. Power is
$P=VI$ and relative Carnot deficit is $\delta=D/Q_H$. The power
supremum uses positive heat at deficit at most the prescribed value.

Put $t=(E-U)/L$ for $L>0$ small. On fixed bounded intervals in $t$
choose probe logits $x_i=x_H+cLz_i(t)$, where $z_i$ is affine.
The auxiliary slopes lie strictly between zero and one. The central
probes start at the lead slopes. Their exact inverse temperatures
differ from their reference values by $O(L^2)$ and stay positive.
The lead coordinates are $z_H=0,z_C=t$. Since
$(f_i-f_j)/(cLg(v))=z_j-z_i+O(L)$, the leading particle and
shifted-energy moments are obtained by integrating
$(1,t)(z_j-z_i)$ in $t$. The normalizations are $cg(v)L^2$ and
$cg(v)L^3$. If the leading hot moments $I_0,D_0$ are positive then

$$
 \lim_{L\downarrow0}\frac{P}{K_*\delta^2}
 =\frac{K(v)}{K_*}\frac89\frac{I_0^3}{D_0^2}
 \ \ge\ \frac{K(v)}{K_*}6(I_0-D_0). \tag{1}
$$

The inequality follows from $(2I_0-3D_0)^2(I_0+3D_0)\ge0$.
Throughout, place return intervals sharing a position consecutively
in increasing index order starting at that position. All endpoints
then vary continuously with $L$ at fixed design parameters. The
divided moments are continuous for small $L$ and extend to zero.
Thus $\delta\sim L D_0/(UI_0)$ and every small positive deficit is
attained by continuity.

## The two central probes

On a central interval in $t$ swap $H$ with a probe referenced to $C$.
On a second central interval swap $C$ with another probe referenced to
$H$. These two intervals may differ. Return each probe to its reference
lead by swapping on $1\le E-U\le3$. As in the directed four-cycle
construction, add an unknown affine perturbation
$a+b(E-U)$ to each reference logit. At zero perturbation the small
band gives $O(L^2)$ forcing in both moments. At $L=0$ the moment
derivative in $(a,b)$ is
$-\int_1^3g(x_{\rm ref})uu^\top\,d(E-U)$,
$u=(1,E-U)^\top$, negative definite. The implicit function theorem
therefore gives exact balances with perturbations $O(L^2)$.
For the contact referenced to $H$, exact balance replaces the broad
hot-band moments by the outgoing probe moments on its narrow band.
Hence each central interval contributes $\int(1,t)t\,dt$ at leading
order. The broad band stays clear of all other operations for small
$L$.

# Physical returns and independent gate positions

Use $M$ pairs of auxiliary probes $A_i,B_i$ in addition to the
central probes. Omit the index temporarily. For $k=A,B$ choose

$$
 u_k(t)=s_k t+a_k,\quad d_k(t)=t-u_k(t),\quad
 z_A=u_A,\quad z_B=d_B,\qquad 0<s_k<1 .
$$

Each probe has a low and a high interval, denoted $X_k,Y_k$.
Use $HA$ on $X_A$, $CA$ on $Y_A$, $CB$ on $X_B$ and $HB$ on
$Y_B$. Thus $A$ has leading current $-u_A,d_A$ on its two intervals.
Probe $B$ has $u_B,-d_B$. The two hot swap currents are $u_A$ on
$X_A$ and $d_B$ on $Y_B$. The different pairs may choose different
positions. Operations sharing a terminal must be disjoint.

For each probe separately let the widths be $l,h$ and midpoints $x,y$,
in low and high order. Choose the intercept by
$u_k(x)=h[s_k x+(1-s_k)y]/(l+h)$. The two integrals of $u_k$ on
the low interval and $d_k$ on the high interval are equal. Their
common value and their respective shifted-energy moments are

$$
 J_k=\frac{lh}{l+h}[s_k x+(1-s_k)y],\qquad
 L_k=xJ_k+s_k l^3/12,\qquad H_k=yJ_k+(1-s_k)h^3/12.
$$

Require $J_k>0$ and $W_k=H_k-L_k>0$. The local moments at unit
transmission are then $(0,W_A)$ and $(0,-W_B)$ at the probes.

Choose $\ell>0$ and a return centered near $E_0=U-\ell/c$.
Write $\chi=T_H/T_C$, $X=v-\ell/(\chi-1)$ and
$G=F(X-\ell)-F(X)>0$. Define

$$
 p=\frac{F(X-s_A\ell)-F(X)}{G},\qquad
 q=\frac{F(X-\ell)-F(X-(1-s_B)\ell)}{G}.
$$

These are strictly between zero and one. At $L=0$ the directed
permutation $H\to A\to C\to B\to H$ at $E_0$ gives currents
$pG,-qG,-(1-q)G$ at $A,B,H$. In particular the hot energy cost
depends on the occupation coming back through $B$.

Set
$$
 R=\min(W_A/p,W_B/q),\qquad
 \tau_A=Rp/W_A,\quad \tau_B=Rq/W_B. \tag{2}
$$
For fixed $0<\eta<1$, run this permutation on an interval of width
$\eta Rcg(v)L^3/[(\ell/c)G]$ within $O(L^3)$ of $E_0$.
Coincident centers can use adjacent disjoint intervals. The leading
particle moments all vanish there. The shifted-energy moments at
$A,B,H$ tend to $-\eta Rp,+\eta Rq,+\eta R(1-q)$ respectively.

Solve the two exact balance equations separately for each probe's
two local transmissions. At $L=0$ the divided local columns have
determinant of absolute value $J_k W_k>0$. The transmissions on
both intervals tend to $\eta\tau_k\in(0,1)$. Indeed all divided
moments extend continuously by Taylor expansion on the bounded
local intervals and by the physical return width. The exact
solutions are therefore physical at every sufficiently small $L$.
The two lead swaps, when simultaneous, use disjoint two-mode blocks.

Letting $\eta\uparrow1$ after the small-$L$ limit, the hot moments
added by this pair are

$$
 I_{\rm add}=\tau_A J_A+\tau_B J_B,\qquad
 D_{\rm add}=\tau_A L_A+\tau_B H_B+R(1-q). \tag{3}
$$

No exact equality between $W_A/p$ and $W_B/q$ is needed.

## A useful symmetric choice

If both local geometries and slopes agree, take
$E_0=U-2v/(\beta_H+\beta_C)$. Then the lead logits are
$w,-w$ for $w=v(\chi-1)/(\chi+1)$. We have $p=q$ and the
return cost relative to $W_A=W_B$ is

$$
 \frac{1-q}{p}
 =\frac{F((2s-1)w)-F(w)}{F((1-2s)w)-F(w)}
 =\frac{\sinh((1-s)w)}{\sinh(sw)} . \tag{4}
$$

For $s>1/2$ this is strictly smaller than $(1-s)/s$ by
monotonicity of $\sinh(x)/x$ on the positive axis. The improvement
persists at every fixed nonzero temperature difference. Formula
(3) also allows the two contacts to use different positions and
slopes, as in the table.

## Reproducing the fixed-ratio witnesses

The file `gates.json` specifies integers. Divide the bias `v`,
the four knot lists `xa, ya, xb, yb`, the two slopes `sa, sb`
and the return positions `ell` by the indicated scale. Each interval
uses consecutive knots. Low knots decrease and high knots increase.
Pair $i$ takes interval $i$ of all four lists. Fill the hot central
interval from the first `xa` to the first `yb`, and the cold
central interval from the first `xb` to the first `ya`. These
rules ensure that neither lead nor any probe has overlapping gates.
Endpoints can always use half-open intervals.

Run `python3 verify_gates.py` to check the strict bounds in both
tables at fixed ratios. The standard-library verifier uses exact
rationals and outward rounding. For $|x|\le96$ it encloses
$e^{|x|/32}$ through the term of degree 40 with twice the next
term covering the tail, then squares five times. It brackets $v_*$
by testing $v\tanh(v/2)-3$ at two rational endpoints. It checks
positivity, order and determinants, includes the central integrals
and applies the equality in (1) with (2) and (3). All displayed
thresholds are compared as rational numbers.

# Reversing the cycle locally

We next prove the uniform column of the table. Use $v=v_*$.
The two members of each auxiliary pair now use the same slope $s$
and offset, written

$$
 u(t)=s t+\frac{1-s}{2}+a,\qquad d(t)=t-u(t),
 \qquad z_A=u,\quad z_B=d .
$$

The hot and probe currents on the local bands are as follows.
An entry is the leading density for unit operation.

| Local operation | $H$ | $A$ | $B$ |
|---|---:|---:|---:|
| Swaps $HA,CB$ | $u$ | $-u$ | $u$ |
| Swaps $CA,HB$ | $d$ | $d$ | $-d$ |
| $H\to B\to C\to A\to H$ | $u$ | $d$ | $-d$ |

The last line reverses the physical return permutation. The same
incoming occupation reaches the hot lead as in the first line,
while the incoming occupation at $A$ changes. This enables the
improvement near the two ends of the central interval.

## A sharp restricted problem

For clarity we first optimize the leading reward $6(I_0-D_0)$ in
the following class. A mirror pair of energies is
$t=-x,1+x$ with $x\ge-1/2$. At each $x$ allow any mixture of
the following choices, with total weight at most one.

* Use the two central contacts at both energies.
* Use the first swap line at $-x$ and the second at $1+x$ for one
  probe pair. Require $B_s(x)=1-s-(2s-1)x\ge0$, the sum of the
  two hot densities.
* Run the third line at both energies for one probe pair.

Use bounded supports and finitely many probe pairs, each with
$0<s<1$. Require leading particle balance for each pair. If the
leading shifted-energy moment at $A$ from the local bands is $W$,
the forward return cancels $W$ at hot cost
$\rho_s W$, where $\rho_s=(1-s)/s$. The return carries zero
leading particle current. This rule describes a return with a
physical displacement going to zero much more slowly than $L$.
An exact implementation for the lower bound is given below.

Write $d\mu,d\nu$ for the weights times $dx$ of the swap and
reverse-cycle choices for a fixed pair. At the two mirror energies
the total outgoing particle density at $A$ is $x-2a$ in a swap
and $-2a$ in a reverse cycle. Thus

$$
 2a\int(d\mu+d\nu)=\int x\,d\mu . \tag{5}
$$

We ignore unused pairs. By subtracting one half the zero particle
moment from the energy moment, we get

$$
 W=\int(1/2+x)B_s(x)\,d\mu
    +\frac{1-s}{2}\int(1+2x)^2\,d\nu\ \ge0 .
$$

The pair's contribution to $I_0-D_0$, including the return, is
exactly

$$
 \int S_s(x)\,d\mu+\int T_s(-x)\,d\nu
 -\left[\int x^2\,d\mu-
 \frac{(\int x\,d\mu)^2}{\int(d\mu+d\nu)}\right], \tag{6}
$$

where

$$
 \begin{aligned}
 S_s(x)&=\tfrac12 B_s(x)[1-\rho_s(1+2x)],\\
 T_s(t)&=2t(1-t)+\tfrac12(1-\rho_s)(1-s)(1-2t)^2 .
 \end{aligned}
$$

Indeed, before using (5), assign the return charge to each local
energy moment of $A$. The swap contribution is
$S_s(x)+(1+\rho_s+2x)(a-x/2)$ and the reverse contribution is
$T_s(-x)+(1+\rho_s)a$. The common terms cancel by (5). The
remaining loss in brackets is nonnegative by Cauchy–Schwarz.

Set
$$
 s_0=1/\sqrt2,\qquad p_0=\sqrt2-1,
 \qquad r_0=\frac{1-1/\sqrt{1+p_0^2}}{2}.
$$

The pointwise bounds are
$$
 S_s(x)\le p_0^2[s_0-x]_+^2,\qquad
 T_s(t)\le 2t(1-t)+\tfrac12 p_0^2(1-2t)^2 . \tag{7}
$$
For the first, put $y=1+x$, $z=1+2x$. Expanding gives
$S_s=y^2+z^2/2-yz(s+1/(2s))$. The largest possible value occurs
at $s_0$. For $x>s_0$, $B_s=y-sz\ge0$ implies
$s\le y/z<z/(2y)$, hence $1-\rho_s z=2y-z/s<0$.
For the second bound maximize $3-2s-1/s$ at $s_0$.
Both positive branches are attained there.

The central choice has reward $4t(1-t)$ for the two energies before
the factor six. For $t=-x\in[0,1/2]$ the reverse bound dominates
the swap bound. Their difference is
$t[\sqrt2-(2-p_0^2)t]$. The reverse bound exceeds the central
one up to $r_0$. For $-s_0\le t<0$ the swap bound dominates and
both the reverse bound and the central reward are nonpositive
below $-s_0$. Integrating the maximum gives the sharp reward

$$
 \begin{aligned}
 C_{\rm mir}&=2+2p_0^2 s_0^3+G(r_0)
 =2-2r_0+p_0/2,\\
 G(r)&=-6r^2+4r^3+p_0^2(3r-6r^2+4r^3).
 \end{aligned} \tag{8}
$$

This equals $2.130986313697834\ldots$. It is a supremum for
the specified reward problem. At the canonical scale $D_0=2I_0/3$
it also bounds the coefficient in (1) whenever the gates have the
specified symmetry at that scale. Symmetry at an arbitrary scale
does not imply this coefficient bound.

## Finite pairs and the variance loss

Take $M\ge1$ and use $s=s_0$ throughout. Let the central
interval be $[r,1-r]$, $0<r<0.05$. Use the first pair's reverse
cycle for $t\in[0,r]$ and $t\in[1-r,1]$. Partition $[0,b]$
with $0<b\le s_0$ into a first interval of width $f\le0.32$
and $M-1$ further intervals of width $h>0$, so
$b=f+(M-1)h$. Each pair uses its interval for the swap choice
in the mirror variable $x$. For width $l_i$, midpoint $x_i$
and $r_i=r$ for the first pair and zero otherwise, take
$a_i=l_i x_i/[2(l_i+r_i)]$ as in (5).

The loss in (6) is $l_i^3/12+l_i r_i x_i^2/(l_i+r_i)$.
Consequently the reward is

$$
 2+G(r)+2p_0^2[s_0^3-(s_0-b)^3]
 -\frac{f^3+(M-1)h^3}{2}
 -\frac{3 f^3 r}{2(f+r)} . \tag{9}
$$

Taking $r=r_0$, $b=s_0$ and equal widths tending to zero proves
sharpness in (8). The total leading particle moment is
$1-r+2a_1r+\int_0^b B_{s_0}(x)\,dx$, which is positive.
The energy moment is also positive since (8) bounds the reward
and $I_0\ge1-r$. In the limiting construction
$I_0\to1-r_0+p_0/4=C_{\rm mir}/2$, hence
$D_0/I_0\to2/3$. If exact canonical scaling is desired in the
leading problem, vary $r$ slightly. The continuous functions
$2I_0-6(I_0-D_0)$ converge uniformly near $r_0$ to
$2(1-r+p_0/4)-[2+2p_0^2s_0^3+G(r)]$. This limit vanishes at
$r_0$ with derivative $-2$ since $G'(r_0)=0$. Thus zeros
converging to $r_0$ exist for the finite partitions.

## Exact implementation of (9)

For a fixed finite partition use a common nominal transmission
$0<\eta<1$ on the swaps, leaving the reverse cycle at unit weight.
Replace $a_i$ by $\eta l_i x_i/[2(\eta l_i+r_i)]$ so that
(5) still holds, with swap weight $\eta$. Use the resulting
positive $W_i$ in the following construction. For each pair choose
a disjoint physical interval of width $L^2 W_i/s_0$ within
$O(L^2)$ of $U-\sqrt L$, in fixed energy units. Run the full
forward cycle $H\to A\to C\to B\to H$ on it. The current
densities at $A,B,H$, divided by $cg(v)\sqrt L$, tend to
$s_0,-s_0,-(1-s_0)$. Thus the leading shifted-energy moments are
$-W_i,W_i,p_0 W_i$ respectively. All leading particle moments on
these bands vanish.

To impose the exact two balances per probe, solve for its two swap
transmissions at the actual $L$. They tend to $\eta$ once the two
swap moment columns are independent. To see independence, denote
the integrals of $u$ on the low and $d$ on the high swap by
$J_X,J_Y$, retaining the sign of each integrand. Per unit width $l_i$ these are respectively
$B_{s_0}(x_i)/2+a_i-x_i/2$ and
$B_{s_0}(x_i)/2-a_i+x_i/2$.
For $i>1$ both equal $B_{s_0}(x_i)/2\ge p_0 l_i/4$ per unit
width. The difference of their energy-to-particle ratios is

$$
 1+2x_i+\frac{(1-s_0)l_i^3}{12J_Y}
        -\frac{s_0 l_i^3}{12J_X}.
$$

For $i>1$ this is at least $1+2x_i-l_i/3>0$. For the first pair
$x_1\le0.16$, $0<a_1\le x_1/2$ and
$B_{s_0}(x_1)-x_1>0.066$, so $J_X>0.033 f$ and $J_Y>0$.
The subtracted term is less than $0.19$. This proves independence
in every pair. All divided moments are continuous in $\sqrt L$
down to zero. The resulting exact solutions remain interior for
small $L$. The reverse and forward cycles use bands disjoint from
the swaps and from each other.

Take $L\downarrow0$ first, then $\eta\uparrow1$ for each
finite design. Equation (1) and (9) give the claimed uniform bounds.
Run `python3 verify_mirror.py` for the rational choices of $f,h,r$
and exact checks. These also bound the value of (8) between
$2.13098631369783$ and $2.13098631369784$.

The intermediate displacement $\sqrt L$ was used to make the
restricted return rule exact in the limit. In the same finite designs
one may instead use the symmetric physical band (4) with its width
chosen for the actual $W_i$, reducing the hot cost strictly. The
larger fixed-ratio examples in the table were obtained independently
from (2)–(3) with separate gate positions and no local reverse cycle.
All constructions use vanishingly narrow gates and vanishing power
as $\delta\downarrow0$.


# Central temperatures and finite-scale checks

The broad band $1\le E-U\le3$ requires no restriction on the
central temperatures beyond positivity. In the listed designs the
central probes move slightly outside the lead temperature range.
The same coefficients can also be obtained with both strictly
inside that range. Use a broad interval
$-2d_0\le E-U\le-d_0$, taking $d_0=1$ for the intermediate
returns and $d_0=\min(1,\min_i\ell_i/(4c))$ for the physical
returns. This choice avoids every other gate for small $L$.

Indeed, put $e=E-U$ and write $m_j=\int e^j g(x_{\rm ref})\,de$
on the broad contact. If the forcing of the central probe's
particle balance at its reference state is $A L^2+O(L^3)$, its
shifted-energy forcing is $O(L^3)$. The slope correction is
$$
 b=-\frac{m_1 A L^2}{m_0m_2-m_1^2}+O(L^3).
$$
The central slots lie at positive $t$ in the examples, so $A>0$
for the probe referenced to $H$ and $A<0$ for the probe referenced
to $C$. On the alternative band $m_1<0$, giving the asserted
temperature change while preserving exact balance.

The optional diagnostic in `finite.py` uses 135-digit arithmetic at
$T_C=1$, $L=10^{-32}$, $\eta=1-10^{-12}$. It integrates the actual
Fermi differences on narrow bands by Gaussian quadrature, uses
antiderivatives for broad contacts and solves the two exact
balance equations numerically at each probe. Run it with Python
3.10 or later and mpmath. The default and `--inside` variants
each check all fourteen finite examples, using $T_H/T_C=2$ for
the uniform rows. Both runs give positive power and heat, interior
swap probabilities and normalized probe residuals below
$1.2\times10^{-31}$ after division by $L^2$ or $L^3$. These are
numerical checks of a limiting regime. The proofs rely on the
analytic balance argument and exact rational certificates.
