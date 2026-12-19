---
title: "Counting resonances at three almost optimal energy windows"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
---

**Proposed lower bound.** Consider unrestricted reciprocal rational
unitary four-ports with one mode per terminal, two independently balanced
Fermi probes and one hot and one cold lead. Count the poles of the
scattering determinant with multiplicity. Let $d(\varepsilon)$ be the
least budget achieving at least a fraction $1-\varepsilon$ of the ideal
$3K_*$ power coefficient as the relative Carnot deficit tends to zero.
Using the project's two-probe upper bound and tapered construction, we
obtain

$$
 \boxed{\displaystyle
 \frac{11}{8\pi^2}\ \le\
 \liminf_{\varepsilon\downarrow0}
 \frac{d(\varepsilon)}{\log^2(1/\varepsilon)}
 \ \le\ \limsup_{\varepsilon\downarrow0}
 \frac{d(\varepsilon)}{\log^2(1/\varepsilon)}
 \ \le\ \frac{3}{2\pi^2}.}
$$

The constants differ by a factor of $12/11$. For designs with three
productive windows separated on their natural width scale, the lower
bound improves to $3/(2\pi^2)$, matching the construction. The unresolved
case is a pair of consecutive windows whose endpoints come exponentially
close on that scale. The proof makes the possible loss from such a
junction explicit.

All analytical conclusions are proposals for review. The lower bound
uses specific prior results of this project, stated where they enter.
It requires only reciprocal **probabilities**, with no assumption of
real or symmetric scattering amplitudes. Pole count places no lower
bound on linewidth or on useful output power.

# Setup

Take $k_B=h_{\rm Planck}=1$, $T_H>T_C>0$, $\mu_H=0$, $\mu_C=V>0$,
$\Delta=T_H-T_C$, $\beta_i=1/T_i$, $c=\beta_C-\beta_H$,
$v=V/\Delta$ and $U=T_Hv$. Set

$$
 x_i=\beta_i(E-\mu_i),\qquad f_i=(1+\exp x_i)^{-1},\qquad
 g(x)=\frac1{4\cosh^2(x/2)},\quad M=\max_{x>0}x^3g(x),\quad
 K_*=\frac98\frac{T_H}{T_C}\Delta^2 M.
$$

Each scattering matrix $S$ is rational, analytic and contractive in the
upper half-plane, unitary on the real line. Write
$T_{ij}=|S_{ij}|^2=T_{ji}$ and
$j_{ij}=T_{ij}(f_i-f_j)$. At each probe $A,B$ the integrals of
$\sum_j j_{ij}$ and $E\sum_j j_{ij}$ vanish. The hot current $I$ and
heat $Q$ are those two integrals at $H$. Require $Q>0$ and
$P=VI\ge(1-\delta)(\Delta/T_H)Q$.

The pole budget is fixed before taking $\delta\downarrow0$. We prove
necessity even for limit superiors of suprema over all devices at that
budget. The construction gives sufficiency for limit inferiors. To
prove necessity take any sequence $\varepsilon\downarrow0$ approaching
the claimed performance and select feasible devices with

$$
 \delta=o(\varepsilon),\qquad
 \frac{P}{K_*\delta^2}\ge 3-O(\varepsilon).
$$

This is possible by taking sufficiently small deficits for each fixed
budget. Pass to subsequences as needed. Write $L=\log(1/\varepsilon)$.
The goal is to lower bound the total pole count of these devices.

# Rigidity of the states and the three windows

## Selection of one common lead

Write $s_i=(\beta_i-\beta_H)/c$ for the four normalized slopes, so
$s_H=0,s_C=1$. Relabel probes to have $a=s_A\le b=s_B$. In this
subsection slope conditions denote subsequential limits.

We use the two-probe papers *Uniform upper bounds outside a compact
crossing problem* and *An analytic bound for the four nearby crossings*.
Their bounds imply that a sequence approaching three must have
**both probe slopes converging to the same lead slope**. Here are
the details of the equality test.

* Divergent slopes give at most two by the outer price inequality (1).
  At finite slopes set $l=|a|,n=|1-b|,s=l+n$. For $1/4\le s<1$
  use the convex estimate of the outer reduction with unit capacity on
  $AB$. The excess over the direct edge is at most
  $1+t^3/s+2(1-t)^3/(1-s)$. Minimizing over $0\le t\le1$ gives
  $1+2/(\sqrt{2s}+\sqrt{1-s})^2<2$.
* For $s\ge1$ the common probe price $t$ in that proof bounds
  the excess by $2(t^2+(1-t)^2)$. Any feasible interior $t$ gives
  strict improvement. If only zero is feasible then a probe has
  slope zero and both probe-to-cold slope distances are at least one.
  If the other slope differs from zero, increase **its** price by a
  small positive number. Its cold-edge cost decreases linearly while
  its other costs increase cubically, using the unreduced expression
  in (1). This gives a strict bound below three. The case with only
  price one feasible follows by reversing the two price levels.
* For $s<1/4$ the outer escape cases give strict bounds below three
  at one mode. In the separated-offset entropy bound the dimensionless
  non-direct cost is strictly greater than $1/\sqrt2$ per
  $|j|^{3/2}$, uniformly. One can use the minimum of
  $\sqrt{12/17}\,16^{-1/17}$ and $\sqrt{(3/4)(27/32)}$ from that proof.
  The final convexity estimate is therefore strict in the coefficient.
  In the remaining nearby-crossing estimate the two-G branch gives
  at most two in total at unit capacity. Every other branch bounds the
  excess by a numerical constant strictly below two, including the
  large-displacement branch.

Consequently the possible regimes have one isolated lead $o$ and three
terminals in a group $G$ consisting of the other lead and the probes.
One has $s_i\to s_g$ for all $i\in G$, where $s_g=0$ or $1$, and
$s_o=1-s_g$.

## Quantitative prices

Put $\ell=(3/2)\delta U/(1-\delta)$ and $\lambda=c\ell/v=O(\delta)$.
The constants in what follows may depend on the fixed temperatures.
For prices $0\le\chi_i\le1$ with $\chi_H=0,\chi_C=1$, define the signed
edge contribution

$$
 A_{ij}=\big[\lambda(\chi_j x_j-\chi_i x_i)-(x_j-x_i)\big] j_{ij}.
$$

The affine probe balances give
$\sum_{i<j}\int A_{ij}\,dE\ge\lambda v I/3$ by the outer argument.
In units $Z=\lambda^3 M/(6c)$ the latter is
$(1-\delta)^2P/(K_*\delta^2)\ge3-O(\varepsilon)$.

Whenever $|\chi_j-\chi_i|\le C|s_j-s_i|$, one has uniformly

$$
 \frac1Z\int(A_{ij})_+\,dE\le
 (1+O(\lambda))\frac{|\chi_j-\chi_i|^3}{|s_j-s_i|},
 \tag{1}
$$

with value zero at equal prices. Indeed put $d=x_j-x_i$ and
$k=\chi_j-\chi_i$. At a crossing of common logit $X$ the bracket
equals $\lambda kX-hd$ with

$$
 h=1-\lambda\chi_j-\frac{\lambda k\beta_i}{c(s_j-s_i)}
 =1+O(\lambda).
$$

The slopes are bounded. On the positive part, $d$ is between zero
and $\lambda kX/h$ and both logits equal $X(1+O(\lambda))$.
Integrate the resulting quadratic using
$|X|^3\sup g\le(1+O(\lambda))M$ on this interval. The estimate
includes arbitrarily small nonzero slope gaps with the stated price
condition.

Choose group prices at distance $r_i=|s_i-s_g|$ from $s_g$ toward
$s_o$, and $\chi_o=s_o$. The three links to $o$ then cost at most
$(1+O(\lambda))\sum_i(1-r_i)^2$ in total. Group links cost
$O((\sum r_i)^2)$ since the price map is Lipschitz. Comparing with
the lower bound on the sum gives

$$
 \sum_{i\in G} r_i=O(\varepsilon).
$$

Now set all group prices to $s_g$. Internal links have nonpositive
contributions equal to $-(1-\lambda s_g)(x_j-x_i)j_{ij}$. By (1)
each external link costs at most $1+O(\varepsilon)$ in units $Z$.
Therefore each must attain $1-O(\varepsilon)$, and the sum of all
internal entropy costs is $O(\varepsilon Z)$.

The same quadratic integration first shows that $v$ and all external
crossing logits have absolute values tending to the unique positive
maximizer $v_*$ of $x^3g(x)$. Indeed each must make
$|X|^3\sup g$ tend to $M$. Thus $v\to v_*$, and chemical potentials
stay bounded. Every group chemical potential must converge to that
of its lead. Otherwise price at $s_g$ only the group members approaching
that lead and price all others at $s_o$, taking subsequences for limits.
Internal edges cut by these prices have coalescing slopes and nonzero
limiting chemical-potential separation, hence zero scaled contribution
by the small-slope estimate of the outer proof. At most two external
edges remain. This contradicts near equality. Thus every external
crossing logit tends to $v_*$ with positive sign.

## Window deficits

Orient each external pair from smaller to larger slope. Write $E_i$
for its crossing energy, $X_i$ for its crossing logit, and
$c_i=c|s_i-s_o|$. The price bracket is
$\lambda X_i-h_i c_i(E-E_i)$ with $h_i=1+O(\lambda)$.
Use the common real coordinate $y=(E-U)/\ell$. The three ideal
windows $J_i$ start at $y_i=(E_i-U)/\ell$ and have lengths

$$
 w_i=\frac{\lambda X_i}{h_i c_i\ell}=1+o(1).
$$

Write $T_i(y)=T_{oi}(U+\ell y)$. For every fixed bounded neighborhood
of each window in this coordinate, the actual signed cost of that
edge falls short of its unconstrained optimum by at most
$O(\varepsilon Z)$. The unconstrained optimum here uses unit
transmission on the positive bracket-current product and zero elsewhere.
The signed integral differs by exactly the integral of the absolute
unit-transmission integrand times $|T_i-\mathbf1_{J_i}|$.
Both logits tend uniformly to $v_*$ in the neighborhood, so the Fermi
derivative is bounded below by a positive constant. In particular

$$
 \int_{y_i-3}^{y_i+4}
 |(y-y_i)(y-y_i-w_i)|\,|T_i(y)-\mathbf1_{J_i}(y)|\,dy
 \le C\varepsilon .
 \tag{2}
$$

Simultaneous use gives $\sum_i T_i\le1$. Any two windows therefore
overlap by at most $O(\sqrt{\varepsilon})$. Indeed on the middle
half of an overlap of length $r$ both endpoint weights in (2) are
at least a constant times $r$ (using lengths tending to one) and
the two deficiencies sum to at least one.

There is a second, stronger estimate for internal links. Near an incident
window, the difference of the two group logits on such a link is at
least a constant times $\ell$ in magnitude. To see this, subtract
the formulas $\pm c_i\ell(y-y_i)$ for the external logit gaps, which
have the same sign convention for all $i$. On a neighborhood of an
endpoint of **either incident window** this uses separation of the
two starts by at least $1-o(1)$ and $c_i/c=1+O(\varepsilon)$.
Thus for each $i$ and every $j\in G$ distinct from $i$,

$$
 \int_{y_i-3}^{y_i+4} T_{ij}(U+\ell y)\,dy\le C\varepsilon .
 \tag{3}
$$

Indeed the entropy density bounds the probability times a constant
times $\ell^2$, since both logits stay in a fixed compact range there.
Integrate and use $\ell\asymp\lambda$ and the internal entropy budget.
Only (3) at incident windows will be needed.

# Analyticity and the pole count

Regard $S$ as a function of $y$ by the same positive affine change
of coordinate. This preserves all pole counts. For any entry $F$ of
$S$, bounded by one in the upper half-plane, at $z=x+i\rho$ we use

$$
 \log |F(z)|\le
 \int_{\mathbb R}\log |F(y)|\,d\omega_z(y),\qquad
 d\omega_z(y)=\frac{\rho\,dy}{\pi((y-x)^2+\rho^2)} .
 \tag{4}
$$

This is the Poisson inequality, or follows by factoring out the
upper-half-plane zeros of the rational function. If on a set of
harmonic measure $m$ the integral of $|F|^2$ against $\omega_z$
is at most $q$, then $\log|F(z)|\le(m/2)\log(q/m)$ by Jensen.
Identically zero entries cause no difficulty.

Write $A=\sqrt L$, $\rho=e^{-t}$. We use scales
$2A\le t\le L/2-2A$. The two real ranges

$$
 \rho e^{-A} \le \pm(y-x) \le \rho e^A
 \tag{5}
$$

have harmonic measure $1/2-o(1)$ each. We choose $x$ at an endpoint
or at the midpoint of two nearby endpoints whose separation is at most
$\rho e^{-2A}$. In either case a range lies wholly inside or wholly
outside each incident window. In either range the distance to the
relevant endpoint is at least $\rho e^{-A}/2$, and the distance to the
other endpoint of that same window is bounded below. Formula (2) and
the bound $d\omega_z/dy\le1/(\pi\rho)$ show that the weighted error
integral against $\omega_z$ on that range is $O(\varepsilon e^A/\rho^2)$.
It tends to zero uniformly in these scales. By (4), an entry whose
squared modulus is bounded by that error pointwise, meaning by the
corresponding $|T_i-\mathbf1_{J_i}|$, incurs log attenuation at least

$$
 a=\frac{L-2t}{4}
$$

up to $o(L)$ uniformly. Here and below log attenuation means
$-\log|F(z)|$. Bounds on opposite sides add by applying Jensen on each
separately. If instead the error integral against $\omega_z$ is at
most $O(\varepsilon/\rho)$ on a subset of one range of measure
$1/2-o(1)$, the corresponding attenuation is at least

$$
 b=\frac{L-t}{4}
$$

up to $o(L)$. This stronger estimate applies to each incident internal
entry on either side by (3).

## A single endpoint

At a single endpoint of $J_i$, each entry of row $o$ and row $i$
has attenuation at least $a-o(L)$. For their mutual transmission use
the outside range. For the other entries use unitarity inside, since
the squared modulus of every other entry in those rows is at most
$1-T_i$. Thus

$$
 -\log|\det S(x+i\rho)|\ge 2a-o(L).
 \tag{6}
$$

This follows by expansion over the 24 permutations, absorbing their
constant number in the error.

## Two touching or nearly touching endpoints

Let an end of $J_i$ and the next start of $J_j$ be separated in
absolute value by at most $\rho e^{-2A}$. Use their midpoint for $x$.
Let $k$ denote the third group terminal. The left range in (5) lies
inside $J_i$, the right one inside $J_j$. On the left discard the
set $T_i<1/2$, of harmonic measure $o(1)$. Column orthogonality gives

$$
 |S_{oi} S_{oj}|
 \le \sum_{h\in G}|S_{hi} S_{hj}|
 \le |S_{ij}|+\sum_{h\in G,\ h\ne i}|S_{hi}|.
$$

Squaring on the retained set and using (3) proves that $S_{oj}$
has the stronger cost $b-o(L)$ on this side. The same holds for
$S_{ok}$ by replacing $j$ with $k$. The right range interchanges
$i,j$. By reciprocity of the real-axis probabilities, all transposed
entries satisfy the same bounds.

Consequently in order $o,i,j,k$, the entrywise attenuation bounds
at $x+i\rho$, up to $o(L)$, are

$$
 \begin{pmatrix}
 2a&b&b&2b\\
 b&a&2b&2b\\
 b&2b&a&2b\\
 2b&2b&2b&0
 \end{pmatrix}.
$$

For the diagonal at $o$ use the deficiency of the dominant link on
both sides. For $i,j$ use it on their respective inside ranges.
Each internal pair is incident to at least one of $i,j$, so (3)
applies on both ranges. Every permutation moving $k$ costs at least
$4b$. Among those fixing $k$ the least cost is $\min(4a,2b+a)$.
The resulting bound is

$$
 -\log|\det S(x+i\rho)|\ge
 \min(L-2t,3L/4-t)-o(L).
 \tag{7}
$$

The loss relative to counting two isolated endpoints by (6) is
at most $(L/4-t)_+$, uniformly in the separation.

## Combining scales without double counting poles

Sort the three intervals by increasing start. After passing to
subsequences, the two signed gaps between consecutive windows have
limits in $[0,\infty]$ by the overlap estimate. A vanishing gap
forms a two-endpoint cluster. All other endpoints are single clusters.
There are at most two double clusters, and different clusters remain
at least a fixed positive distance apart.

For each single cluster integrate (6) over the stated range of $t$.
For a double cluster let $h$ denote the absolute separation, and
$\tau=-\log h$ with $\tau=\infty$ for coincident endpoints.
Use (7) about the midpoint for $t\le\tau-2A$. Use (6) separately
about both endpoints for $t\ge\tau+2A$. Skip any remaining gap in
scale, of length at most $4A$. All integrations are within
$[2A,L/2-2A]$. Thus each endpoint has a nominal contribution

$$
 \int_0^{L/2}(L-2t)/2\,dt=L^2/8 ,
$$

up to $o(L^2)$, with a loss for each double cluster bounded by

$$
 \int_0^{L/4}(L/4-t)\,dt=L^2/32 .
$$

If the sum of all the actual determinant integrals is $\mathcal I$,
we have established $\mathcal I\ge(11/16-o(1))L^2$.

For the reverse estimate, the scattering determinant is a scalar
rational all-pass function with precisely one upper zero $\zeta$
per lower pole counting multiplicities. Each term in its negative
log modulus is nonnegative in the upper half-plane and bounded by

$$
 \log\left|\frac{x+i\rho-\bar\zeta}{x+i\rho-\zeta}\right|
 \le \log\frac{\rho+r}{|\rho-r|},\qquad r=|x-\zeta|.
$$

The latter integral over all $t\in\mathbb R$ is $\pi^2/2$, as follows
by the substitution $\rho/r=\exp u$ and expansion of
$\log[(1+e^{-|u|})/(1-e^{-|u|})]$. A restriction to $\rho/r\le q$
or $r/\rho\le q$, $q\le1/2$, costs only $O(q)$ by integrating
the linear bound $3\min(\rho/r,r/\rho)$ there.

Each zero contributes at most $\pi^2/2+o(1)$ to the **entire**
sum, uniformly. It can be near at most one cluster since all radii
are at most $e^{-2A}$. For a double cluster with $h>0$ the following
two cases suffice.

* If the zero is within $2h$ of the midpoint, its midpoint contribution
  on radii at least $he^{2A}$ is $O(e^{-2A})$. Of the two endpoints
  at least one is at distance at least $h/2$ from the zero, with
  contribution $O(e^{-2A})$ on radii at most $he^{-2A}$.
  The other endpoint costs at most $\pi^2/2$.
* If it is farther than $2h$ from the midpoint both endpoint
  contributions are $O(e^{-2A})$, leaving only the midpoint integral.

For $h=0$ there is only the midpoint integral. Hence a budget of $d$
determinant poles gives $\mathcal I\le d(\pi^2/2+o(1))$.
Combining the bounds proves the stated lower constant. If both gaps
stay bounded away from zero, or even if every vanishing gap satisfies
$-\log h=o(L)$, there is no loss at order $L^2$, yielding
$d\ge(3/(2\pi^2)-o(1))L^2$.

More precisely, on any subsequence let $h_1,h_2$ be the two absolute
gaps in the $y$ coordinate and take limits, after further extraction,
$$
 \gamma_i=\lim\min\{1/4,\max(0,-\log(h_i)/L)\}.
$$
Use $\gamma_i=1/4$ for identically vanishing gaps. Integrating the
loss only up to the corresponding merge scale gives
$$
 \liminf\frac{\pi^2 d}{L^2}
 \ge \frac32-\sum_{i=1}^2(\gamma_i/2-\gamma_i^2).
$$
Thus a strict saving requires at least one pair of endpoints to
approach on a positive power scale in $\varepsilon$. The companion
script `check.py` verifies the affine permutation bounds and their
integrated constants using exact rational arithmetic.

The upper construction uses the project's tapered main profiles and
three degree-two return filters in an additive reactance matrix. In its
notation $n\sim L^2/(2\pi^2)$ and $d\le3n+6$. For each fixed
$\varepsilon$ the probe separation is chosen before $\delta$ tends
to zero. If needed construct a profile at loss $\varepsilon/2$ so
that the subsequent choice of small fixed state separation preserves
the strict target. These windows become far apart on their own width
scale.

## Remaining issue

The bound for a merged pair uses only the magnitudes of the determinant
monomials. It could be slack when $t<L/4$. In that range the two
permutations exchanging $o$ with one of $i,j$ are cheaper than the
diagonal permutation. A matching universal bound would follow by
ruling out the loss in (7) after integration. Conversely a network
sharing resonances across such a junction could lower the necessary
cost. A proof that merely counts six distinct thresholds at each
fixed parameter fails to address the possibility of a shrinking gap.
