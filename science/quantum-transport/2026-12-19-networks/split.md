---
title: "Four energy bands and two probe states near the unrestricted power limit"
date: "19 December 2026"
geometry: margin=0.94in
fontsize: 11pt
---

At the maximum-power heat input of the best direct one-mode engine,
a four-band family with only two probe states has a limiting power
gain between $36.2073085\%$ and $36.2073087\%$. Its distance from
the [unrestricted reciprocal supremum](../2026-12-19-contacts/README.md)
is less than $0.2342$ percentage points of gain. Each lead and
each probe has one mode. The family uses $2m$ individually balanced
probes. The number of probes grows without bound in the limit.

There are two implementations. Fixed real mixers keep the number
of energy bands at four. An alternative using only disjoint swaps
needs at most $4m$ bands but just $m$ internal links. This second
option has no links between different branches.

# 1. Finite results and limit law

Use the [matched-heat conventions](windows.md) of the companion paper.
Set $k_B=h_{\rm Planck}=1$, $T_H=2$, $T_C=1$, $\mu_H=0$, $\mu_C=v$,
$x=E-2v$ and $F(t)=1/(1+e^t)$. Write
$$
 f_H=F(v+x/2),\quad f_C=F(v+x),\quad
 f_A=F(a+bx),\quad f_B=F(d+ex).
$$
There are $m$ separate probes in state $A$ and $m$ in state $B$.
Both temperatures are strictly between those of the leads,
$1/2<e<b<1$. For a reciprocal exchange $i,j$ the outgoing current
from $i$ is $T_{ij}(f_i-f_j)$. Every probe has zero integrated
particle and energy currents. If $N,W$ denote the zeroth and first
$x$ moments of the total hot current, then $P=vN$ and $Q=2vN+W$.
We require $Q=Q_*$, where the direct reference is
$P_*\simeq0.316346711370$, $Q_*\simeq1.520925068455$.
All comparisons use the exact reference, with no additional costs
or losses.

**Finite certificates.** Both implementations give the following
strict bounds at the listed sizes. Each row has its own fixed cuts
and states. We give no minimality result for these sizes.

| Branches $m$ | One-mode probes | Gain above |
|---:|---:|---:|
| 31 | 62 | 30.0763312% |
| 100 | 200 | 32.4285275% |
| 256 | 512 | 33.7076622% |
| 1,024 | 2,048 | 34.8881801% |
| 2,048 | 4,096 | 35.2582236% |
| 65,536 | 131,072 | 36.0331756% |
| 1,048,576 | 2,097,152 | 36.1634963% |

**Limit law for a specific family.** A common prescription below
defines examples for all sufficiently large integers $m$ with
percentage gain
$$
 \begin{aligned}
 \Gamma_m=100(P_m/P_*-1)&=\Gamma_\infty-C/\sqrt m+O(1/m),\\
 36.2073085&<\Gamma_\infty<36.2073087,\\
 44.9608169&<C<44.9608171.
 \end{aligned}
$$
This expansion is for the constructed family. The finite certificates
above are independent of any estimate of the remainder. The optimal
gain with two probe states or with four bands is open.

# 2. Branches and the four bands

Let $0<z<l<r<21$. For functions $u$ define
$\mathcal M_{I} u=\int_I (1,x)u(x)\,dx$.
Use the aggregate moment vectors
$$
 \begin{aligned}
 H&=\mathcal M_{[-30,z]}(f_H-f_B),&
 L&=\mathcal M_{[-30,z]}(f_C-f_A),\\
 D&=\mathcal M_{[z,21]}(f_H-f_C),&
 J&=m\mathcal M_{[l,r]}(f_B-f_A).
 \end{aligned}
$$
The complete system at size $m$ has just five scalar equations,
$$
 (N,W)=H+D,\qquad
 G=(2vN+W-Q_*,\ -L-J,\ -H+J)=0. \tag{1}
$$

For the four-band implementation, take the uniform unit vector in
each probe group. On $[-30,z]$ swap these two coordinates with
$C,H$, respectively, and reflect the orthogonal coordinates.
Conjugate back by the real orthogonal basis change. Physical ports
in group $A$ each interact with $C$ with probability $1/m$.
The other amplitudes in their rows stay within $A$ and generate
zero currents because all $A$ occupations agree. The same applies
to $B,H$. On $[z,21]$ swap the leads, and during the subinterval
$[l,r]$ also swap $B_i,A_i$ for every $i$. Reflect unused modes
everywhere, including the two tails. This gives four consecutive
nontrivial bands and a symmetric real orthogonal matrix at each
energy. Each individual probe receives exactly $1/m$ of its group's
aggregate moments. Equation (1) therefore balances every one.

For the disjoint-swap implementation take the same $[z,21]$.
On $[-30,z]$ split each lead contact separately by the
[successive nested intervals](windows.md) of Section 3 in the
companion paper. The required hypotheses are verified below. The
two occupations in each difference cross once. The common signed
mean $H_1/H_0=L_1/L_0$ is greater than $z$, by (1) and the
certificate. Hence each contact can be divided into $m$ sets carrying
exactly equal shares of its two moments. Assign one probe to each
set. Each lead needs at most $2m-2$ internal cuts, so refining
the two schedules together takes at most $4m-3$ bands. Including
the last three bands gives the claimed $4m$ count. Each branch
has just the three possible links $H B_i$, $B_i A_i$, $A_i C$,
in addition to the shared direct link.

# 3. Why the internal bandwidth shrinks

For the limit law put
$$
 z=0.704614,\qquad g=7.180993,\qquad
 k=b-e,\qquad c=(d-a)/k,\qquad \zeta=a+bc .
$$
At $c$ the two probe occupations agree. Write $\rho=m^{-1/2}$.
Use $l=c$ and $r=c+\rho g$, solving (1) for
$y=(v,a,b,d,e)$. Thus the cut locations are determined together
with the states and all are fixed in the final device.
For $\Delta=f_B-f_A$ the internal vector becomes
$$
 J(\rho)=\int_0^g (1,c+\rho t)
                    \frac{\Delta(c+\rho t)}{\rho}\,dt.
$$
Here $\Delta(c)=0$ identically in the state. Replacing the
quotient by $t\int_0^1\Delta'(c+s\rho t)\,ds$ gives a smooth
extension through $\rho=0$, jointly with the states. Defining
$\phi=F(\zeta)(1-F(\zeta))$, we obtain
$$
 \begin{aligned}
 J(0)&=(1,c)\,k\phi g^2/2,\\
 \partial_\rho J(0)&=(n,c n + k\phi g^3/3),\\
 n&=(e^2-b^2)\phi(1-2F(\zeta))g^3/6.
 \end{aligned} \tag{2}
$$
Thus $m$ copies with widths proportional to $1/\sqrt m$ carry a
finite nonzero current even though each contact is operated right
next to its occupation crossing.

Section 4 certifies a root $y_*$ of (1) at zero with nonsingular
state Jacobian $G_y$. Its approximate state is
$$
 (2.130024,1.590004,0.813529,2.431649,0.550858).
$$
All required inequalities are strict, including $z<c<21$ and the
two crossing and mean tests on the external contacts. The implicit
function theorem gives a smooth solution for all sufficiently small
positive $\rho$ with these inequalities intact. With $P$ depending
on $y$ only, the coefficient in Section 1 is
$$
 C=-100\,P_y y'(0)/P_*,\qquad
 y'(0)=G_y^{-1}(0,\partial_\rho J(0),-\partial_\rho J(0)).
$$
Taylor's theorem proves the stated expansion.

# 4. Interval proof

The program [split.py](split.py) treats the decimals in
[split.json](split.json) as exact. For finite $m$ the list `ends`
gives $l,r$. In the limiting row it gives $g$.
Take the supplied state as center of a closed sup-norm box of radius
$\eta=10^{-16}$ for finite $m$ and $10^{-22}$ for the limiting row.
The exact state is the unique zero of (1) in the respective box.
The program uses the rational moment and derivative enclosures
from [Section 4 of the band proof](windows.md), adding the internal
term and its derivatives separately. Equation (2) replaces that
term at the limiting root.

For finite $m$, the per-row absolute Hessian sum bound
$4\cdot10^6 m$ follows from the band proof since each aggregate
row uses at most $m$ modes. For the limiting row we use $10^9$.
Indeed on that box $k>1/4$, $0<d-a<1$ and $0<c<4$.
The gradient one-norm and absolute Hessian sum of $c$ are at most
40 and 640 by differentiating $kc=d-a$. The corresponding bounds
on $\zeta$ are 45 and 720. The scalar function $F(1-F)$ and its
first two derivatives with respect to logit have magnitude at most
one. By the chain rule $k\phi g^2/2$ has magnitude at most 32,
gradient bound 1504 and Hessian bound 93600. Multiplying by $c$
gives Hessian bound below $10^6$. The remaining terms are covered
by the original single-mode bound. The power gradient bound is
6000 in all cases.

As before, let $Y$ be a proposed rational inverse, $G_0,D_0$ the
center residual and Jacobian, and $K$ the Hessian bound. The checker
proves
$$
 \alpha=\|I-Y D_0\|_\infty+K\eta\|Y\|_\infty<1/10,\qquad
 \|Y\|_\infty\|G_0\|_\infty<\eta/2.
$$
This gives existence and uniqueness in the box by contraction,
as well as nonsingularity of the true Jacobian. The power enclosure
is expanded by $6000\eta$ at each end. For the two splitting tests,
the affine logit differences have opposite strict signs at $-30$
and zero, with margins allowing changes of $32\eta$ and $2\eta$,
respectively. The center values of $H_0$ and $H_1-H_0$ both exceed
$10^5\eta$. Their gradient norms are smaller than $10^5$ by direct
integration of the bound $41/2$ for the contact derivative over
length below 31 with weights at most 31. Therefore $H_1/H_0>1>z$
at the root.

Finally evaluate the right-hand side for $y'(0)$ using (2) on the
whole limiting state box and multiply by $Y$ to get an interval
vector $p$. Since $\|I-Y G_y\|_\infty\le\alpha$, expanding each
component by $\alpha\|p\|_\infty/(1-\alpha)$ encloses the true
velocity by the geometric series. Use the center power gradient
and enlarge its product with the velocity by
$4\cdot10^6\eta\|y'(0)\|_\infty$, using the velocity enclosure.
The power Hessian satisfies this bound by the single-mode estimate.
This gives the [coefficient interval](split.log).
A separate [45-digit numerical integration](direct.py) reproduces
the moments at the centers in [direct.log](direct.log). The same
script solves the extended equations at $\rho=\pm 10^{-9}$ using
65-digit arithmetic. The centered difference gives $44.9608170277$
rounded, independently of the derivative formula.

# 5. Scope of the construction

The number of one-mode probes is a real cost even when many probes
share a state. The four-band version also needs coherent mixing, which
can create links within groups. The sparse alternative requires
increasingly many spectral cuts. All stated counts are for ideal
band filters.

At each fixed finite size the strict gains of the four-band design
also persist for sufficiently high passive rational order. Indeed
the four orthogonal matrices are symmetric involutions and commute
with simultaneous permutations of the two groups. In Section 5 of
[the companion proof](windows.md) use the projector $(I-S_j)/2$ for
each ideal band matrix $S_j$. All approximating factors still commute
with the simultaneous permutations, so aggregate balance still suffices.
Uniform convergence of the residual and its state derivative restores
the exact heat and balances by the same contraction argument. This
statement gives no useful order estimate. Explicit small rational
orders with more modest gains are treated in
[the three-filter paper](banks.md).
