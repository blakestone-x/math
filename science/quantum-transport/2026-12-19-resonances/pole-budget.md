---
title: "Causal resonance budgets for a four-terminal heat engine"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
---

**Proposed constructions.** This extends the project's fixed-state
six-crossing construction and its symmetric rational cascade. We keep one
mode in each of two external leads and each of two floating probes. We
impose exact probe balances, reciprocal elastic scattering and no heat
leak. All scattering matrices below are rational, analytic and contractive
in the upper half-plane, symmetric and unitary on the real line.
We count the poles of the scattering determinant with multiplicity.
We also distinguish the number of different pole locations.

# Results

Write $K_*$ for the limiting direct one-mode power coefficient in the
project's conventions. All entries in the last column below are strict
lower bounds on $\liminf_{\delta\downarrow0}P(\delta)/(K_*\delta^2)$
for the corresponding design class, with efficiency at least
$1-\delta$ times Carnot. The previous split-stage bound was
$2.60237447\ldots$ for 12 distinct poles and 24 determinant poles.

| Construction | Distinct poles at most | Determinant poles at most | Lower bound |
|---|---:|---:|---:|
| Aligned cascade | 12 | 24 | 2.85261 |
| Additive reactance, degree 3 main filters | 15 | 15 | 2.72069 |
| Additive reactance, degree 4 | 18 | 18 | 2.90212 |
| Additive reactance, degree 5 | 21 | 21 | 2.96192 |
| Additive reactance, degree 6 | 24 | 24 | 2.98394 |
| Additive reactance, degree 7 | 27 | 27 | 2.99279 |
| Additive reactance, degree 8 | 30 | 30 | 2.99659 |

The aligned cascade redistributes the same pole budget across six
stages and requires extra **static mixers**. The degree-six reactance
design allows twice as many distinct frequencies as the original split
cascade. Its lower bound is within 0.54% of three. A separate family of
rational polynomials attains any target fraction $1-\varepsilon$ of
three with $O(\log^2(1/\varepsilon))$ determinant poles. The target here
is a lower bound known for measurable windows, with a separate project proof
of the unrestricted optimum. These are sufficient budgets. In particular we
do not prove that a specified number of poles is necessary.

The construction uses a sequence of narrowing resonances. Absolute
power tends to zero. A finite bound on the number of poles gives no
positive lower bound on the resonance widths. The results are analytic
proposals with numerical diagnostics and no hardware validation.

# Common transfer from spectra to balanced current

Use $k_B=h_{\rm Planck}=1$,
$T_H>T_C>0$, $\mu_H=0$, $\mu_C=V=(T_H-T_C)v>0$.
Let $g=1/T_C-1/T_H$, $h=1/(gT_H)$, $E_0=T_Hv$,
$z=g(E-E_0)$ and $w(x)=e^x/(1+e^x)^2$. Then

$$
 K(v)=\frac98\frac{V}{g}(gE_0)^2 w(v),\qquad K_*=\max_{v>0}K(v).
$$

We recall the project's fixed-state construction. In order $H,A,B,C$,
fix $0<e<1/10$ and set
$s=(0,e,2e,1)$, $r=(0,e^2,-e^2,0)$,
$x_i=v+(h+s_i)z+r_i$, $f_i=(1+\exp x_i)^{-1}$.
Use $j_i=\sum_j |S_{ij}|^2(f_i-f_j)$ and
$\int(1,E)j_i\,dE=(0,0)$ at $i=A,B$, on the full real axis.
The hot current, power and hot heat are $I=\int j_H\,dE$,
$P=VI$ and $Q=\int E j_H\,dE>0$.
Let $D=2-3e$. For edge $l=ij$ write
$d_l=s_j-s_i>0$, $x_j-x_i=d_l(z-z_l)$ and $X_l=x_i(z_l)$.

| Pair | Crossing $z_l$ | Target $q_l$ | Role |
|---|---:|---:|---|
| $HC$ | 0 | $1/2$ | Main |
| $HA$ | $-e$ | $1/3$ | Return |
| $HB$ | $e/2$ | $2/3$ | Return |
| $AC$ | $e^2/(1-e)$ | $(1-e)/D$ | Main |
| $BC$ | $-e^2/(1-2e)$ | $(1-2e)/D$ | Main |
| $AB$ | $2e$ | $-1/(3D)$ | Return |

The signed outflows of $q_l$ and $z_l q_l$ vanish at both probes.
The hot outflow is $J_0=3/2$. The identification of main and return
edges concerns the order of their entropy costs as $e$ goes to zero.
The sign of the target current determines the direction on each pair.

## Different profiles on different pairs

Let each edge have an even isolated power profile $W_l(x)$ with
$0\le W_l\le1$, positive mass $M_{0,l}$ and finite second moment
$M_{2,l}$ on the full line. Put

$$
 \sigma_l^2=M_{2,l}/M_{0,l},\qquad b_l=\sqrt3\,\sigma_l,\qquad
 R_l=\frac{M_{0,l}}{2\sqrt3\,\sigma_l},\qquad
 h_l^0=\sqrt{\frac{|q_l|}{d_l w(X_l) M_{0,l} b_l}} .
$$

For small $t>0$ and width factors $h_l$ in a compact positive box
around $h_l^0$, set
$\xi_l=(z-z_l)/(t h_l)-\operatorname{sign}(q_l)b_l$.
Use disjoint fixed bounded neighborhoods of the six distinct $z_l$.
We will establish the following uniform estimates.

* In the neighborhood of $z_l$, the active pair amplitude is bounded
  by $C/(1+\xi_l^2)$ and its power tends to $W_l(\xi_l)$ at fixed
  scaled coordinate.
* Every inactive pair amplitude is $O(t^2)$ in that neighborhood.
  Outside all neighborhoods all off-diagonal amplitudes are $O(t^2)$.

The constants can depend on fixed $e$. With $F_l=|S_{ij}|^2(f_i-f_j)$,
the estimates imply

$$
 \begin{aligned}
 t^{-2}\int(1,z)F_l\,dz &\longrightarrow
 \operatorname{sign}(q_l)d_l w(X_l)h_l^2 M_{0,l}b_l(1,z_l),\\
 t^{-3}\int (x_j-x_i)F_l\,dz &\longrightarrow
 d_l^2 w(X_l) h_l^3 M_{0,l}(\sigma_l^2+b_l^2).
 \end{aligned}
$$

Indeed the inactive contributions are $O(t^4)$ by exponential decay of
the differences. On the active interval use
$|f_i-f_j|\le d_l|z-z_l|/4$, rescale and apply dominated convergence
with majorant $C/(1+\xi_l^2)$. Convergence on bounded scaled intervals
and the common tail bound give uniformity in the width factors.

## Exact balances and order of limits

The first pair of limits evaluated at $h_l^0$ is $(q_l,z_lq_l)$.
Hold the $HC,AB$ width factors fixed. The four probe residuals in the
first line form a continuous map $F_t$ of the remaining four factors.
The limiting derivative $J$ at the reference vector is invertible.
For each probe the two incident lead edges give columns proportional
to $(1,z_l)$ at two different crossings. All proportionality constants
are nonzero. In a sufficiently small closed ball about the reference
vector the derivative of $h\mapsto h-J^{-1}F_0(h)$ has norm below
$1/2$. Uniform convergence then makes $h\mapsto h-J^{-1}F_t(h)$
a self-map of the ball for small $t$. Brouwer gives exact zeros, and
their distances from the center tend to zero by the same norm estimate.
Continuity used here follows from bounded real-axis scattering and
dominated convergence. In the reactance construction below it suffices
to have pointwise continuity away from finitely many real pole locations
at each fixed parameter.

Write

$$
 B_R=\sum_l\sqrt{\frac{d_l}{w(X_l)R_l}}\,|q_l|^{3/2}.
$$

At those zeros, summing the limiting currents and the entropy costs gives

$$
 I=\frac{t^2}{g}(J_0+o(1)),\qquad
 g(Q-E_0I)=\frac{t^3}{g}\left(\frac{2\sqrt2}{3} B_R+o(1)\right).
$$

The second identity uses the affine logits, conservation and both
balances at both probes. In particular the relative Carnot deficit
is $t(2\sqrt2 B_R/(3gE_0 J_0)+o(1))$. Choosing $t$ to be any fixed
fraction below one times the corresponding first-order target width
ensures feasibility at all sufficiently small prescribed deficits.
Taking the limit inferior and then letting that fraction increase to one
gives the fixed-state lower bound

$$
 \liminf_{\delta\downarrow0}\frac{P(\delta)}{K_*\delta^2}
 \ \ge\ \frac{K(v)}{K_*}\frac{J_0^3}{w(v)B_R^2}.
$$

Now suppose the three main filters share $R_l=R$. The return filters
can use **any fixed positive** $R_l$. Their terms in $B_R$ vanish as
$O(\sqrt e)$, while the other three terms each tend to
$1/(2\sqrt{2w(v)R})$. Taking $e\downarrow0$ after the small-width limit
and choosing the maximizing $v$ gives the lower bound $3R$.

# Twelve distinct poles by static alignment

The main stages get three poles each and the returns one each. A
single-pole return stage has a slowly decaying off-diagonal amplitude.
An uncorrected cascade can therefore lose leading power to unintended
paths. The correction below removes the leading unwanted mixing.

## Local scattering

Use the constant matrix and two stage types

$$
 G=\frac1{\sqrt2}\begin{pmatrix}i&1\\-1&-i\end{pmatrix},
 \qquad U_{\rm ret}(x)=\frac{xI+G}{x+i},
$$

$$
 U_{\rm main}(x)=
 \frac{[x^3-(1-p)x]I+\sqrt p\,G}
 {(x+i\sqrt p)(x^2+i\sqrt p\,x-1)},\qquad p=16/25 .
$$

Each acts on its indicated two modes, with identity elsewhere.
Since $G^\dagger=-G$ and $G^2=-I$, both matrices are unitary for real
$x$. The squared modulus of the main denominator is
$[x^3-(1-p)x]^2+p$. All poles lie below the real axis and each
stage tends to the identity. Contractivity above the real axis follows
by applying the maximum principle to scalar matrix elements between
unit vectors. Each stage has constant eigenvectors and two scalar
all-pass responses. Its determinant is the reflected denominator
divided by the denominator. In isolation the round-trip response
$U_l U_l^{\mathsf T}$ has power

$$
 W_{\rm ret}(x)=(1+x^2)^{-2},\qquad
 W_{\rm main}(x)=\frac{p^2}{([x^3-(1-p)x]^2+p)^2}.
$$

## Correction for unwanted mixing

Take the order $HC,AC,BC,HA,HB,AB$. For a return stage $j$ let $J_j$
be the real skew matrix on its two modes with entries $+1,-1$ in
the upper and lower off-diagonal positions, zero elsewhere. Define

$$
 R_l^{\rm mix}=\sum_{\substack{j<l\\ j\ {\rm return}}}
 \frac{h_j J_j}{\sqrt2\,(z_l-z_j)},\qquad
 V_l=(I-tR_l^{\rm mix}/2)(I+tR_l^{\rm mix}/2)^{-1}.
$$

The real orthogonal matrix $V_l$ is independent of energy for any given
design. Only the last two stages need a nontrivial correction.
With the indicated left-to-right order form

$$
 P_{\rm f}=\prod_l V_l U_l(\xi_l)V_l^{\mathsf T},\qquad
 S=P_{\rm f}P_{\rm f}^{\mathsf T}.
$$

The transpose enforces reciprocity. As in the split cascade, one may
use matched stages with transposed reverse transfer and unit reflectors
at the end. The static mixers add no poles. The determinant has at most
$2(3\cdot3+3\cdot1)=24$ poles counting multiplicities, at no more than
12 locations.

Here are the details of the interference bound. On the patch about
$z_l$, write $P_{\rm f}=A V U V^{\mathsf T}B$ with $A,B$ the products
of earlier and later corrected factors and $U=U_l(\xi_l)$, $V=V_l$.
Each inactive factor is the identity plus an order-$t$ diagonal term
and, only for a return, the real skew term

$$
 \frac{t h_j J_j}{\sqrt2\,(z-z_j)}
$$

up to a uniform $O(t^2)$ remainder. This follows by expansion at
infinity. Conjugating an inactive stage by $V_j=I+O(t)$ does not
alter the first-order expansion. The diagonal term is imaginary.
In particular $AA^{\mathsf T}$ and $BB^{\mathsf T}$ are diagonal
up to $O(t^2)$ because the skew terms cancel. Furthermore

$$
 AV=\text{diagonal}+O(t^2+t|z-z_l|).
$$

Indeed the nonconstant part of each earlier skew coefficient differs
from its value at $z_l$ by $O(|z-z_l|)$, and $V$ cancels that value
to first order.

Put $T=V^{\mathsf T}BB^{\mathsf T}V=I+D+O(t^2)$, where $D$ is
diagonal of size $O(t)$. Then

$$
 S=ABB^{\mathsf T}A^{\mathsf T}+(AV)(UTU^{\mathsf T}-T)(AV)^{\mathsf T}.
$$

The first term has off-diagonal entries $O(t^2)$ by the same expansion applied to the combined inactive product $AB$.
Up to $O(t^2)$ the middle difference is supported on the active
two-by-two block, and its norm there is $O((1+|\xi_l|)^{-1})$
because $U-I$ obeys this bound. Its active off-diagonal entry is
$O((1+\xi_l^2)^{-1}+t/(1+|\xi_l|))$. The first summand follows
from the isolated round-trip power, the second from $D$. Replacing
$AV$ by its diagonal part costs at most

$$
 O\left(\frac{t^2+t|z-z_l|}{1+|\xi_l|}\right)=O(t^2)
$$

since $|z-z_l|\le Ct(1+|\xi_l|)$. On the fixed patch $t(1+|\xi_l|)$
is bounded. Thus every inactive amplitude is $O(t^2)$ and the active
off-diagonal amplitude is $O((1+\xi_l^2)^{-1})$. At fixed scaled
coordinate all inactive factors and mixers tend to the identity.
Outside all patches the same cancellation of first-order skew terms
in $P_{\rm f}P_{\rm f}^{\mathsf T}$ gives the required $O(t^2)$.

This argument is sensitive to the mixers. A fixed error of order $t$
in an off-diagonal mixer angle could leave amplitude of order $t$
on a patch of width $t$, hence an entropy penalty of order $t^3$ on
an unintended link. The proposed correction uses the actual width
factors in its definition.

## Main-stage coefficient

Direct partial fractions give

$$
 M_0=\frac{\pi\sqrt p\,(4p^2+10p+1)}{(2p+1)^3},
 \qquad M_2=\frac{\pi\sqrt p\,(8p+1)}{2(2p+1)^3}.
$$

For one derivation set $A=x^2+p$ and $B=(x^2-1)^2+p x^2$.
The denominator before squaring is $AB$. Separate
$p^2 x^j/(A^2 B^2)$ into constants over $A,A^2$ and polynomials
linear in $x^2$ over $B,B^2$. The integrals of $1/A,1/B,x^2/B$
are all $\pi/\sqrt p$, by inversion and $x-1/x$ on the positive
half-line. The integrals of $1/A^2,x^2/B^2$ are both
$\pi/(2p^{3/2})$ by differentiation, and that of $1/B^2$ is
$(1+p)\pi/(2p^{3/2})$ by inversion. Substitution yields the formulas
above. The return profile has $M_0=M_2=\pi/2$.

The main coefficient satisfies

$$
 (3R)^2=\pi^2\frac{3p(4p^2+10p+1)^3}{2(2p+1)^6(8p+1)}.
$$

At $p=16/25$, $2.85261<3R<2.85262$. The logarithmic derivative
of this expression for $(3R)^2$ has the sign of
$1+30p+132p^2-280p^3$, so the selected rational value is close to the
unique positive maximizer of this particular profile family.

# A matrix of additive reactances

This second architecture counts individual resonant states without
requiring repeated pole locations. Use real polynomials $A,B$ of degree
$n$ and at most $n-2$ respectively, with $A$ monic and $B$ nonzero.
Assume $A^2+B^2$ has no real roots and the profile below is even.
Choose the monic degree-$n$ spectral factor $D$ with all its zeros in
the lower half-plane and $|D|^2=A^2+B^2$ on the real line. For each
pair take the isolated reciprocal scattering matrix

$$
 S_l(x)=\frac{A(x)I+iB(x)X}{D(x)},\qquad
 X=\begin{pmatrix}0&1\\1&0\end{pmatrix},\qquad
 W_l(x)=\frac{B(x)^2}{A(x)^2+B(x)^2}.
$$

Its two scalar eigenvalues are $s_\pm=(A\pm iB)/D$.
Their product is the reflected $D$ divided by $D$. After cancellations
each is a product of scalar all-pass factors
$(x-a-i b)/(x-a+i b)$ with $b>0$. Constant responses equal one.
The Cayley transform

$$
 K_\pm=-i\frac{1-s_\pm}{1+s_\pm}
$$

is a sum of fractions $r/(x-\xi)$ with real $\xi$ and $r>0$.
To see this, write $s=\exp(i\theta)$ on the real line. Each nonconstant
factor contributes $2b/((x-a)^2+b^2)$ to $\theta'$, so the unwrapped
phase increases by $2\pi$ per factor. There is one simple real pole
per factor, occurring at an odd multiple of $\pi$, with residue
$2/\theta'$. The denominator degree leaves no further poles,
and $K_\pm$ vanishes at infinity.

Recombine these eigenvalues on the sum and difference modes of the
pair to make its real symmetric reactance matrix $K_l$. Extend by
zero on the other modes. In the global coordinate use

$$
 K=\sum_l K_l(\xi_l),\qquad S=2(I+iK)^{-1}-I.
$$

Each residue after positive width scaling is positive semidefinite of
rank one, counting coincident terms separately. Thus we have a
finite-level representation $K=C^{\mathsf T}(zI-H)^{-1}C$ with
real diagonal $H$ and real coupling rows in $C$. The number of rows
is at most $\sum_l n_l$, where $n_l$ denotes the polynomial degree.
This uses one oscillator per residue. It specifies a Hamiltonian and
couplings in ideal wide-band scattering units.

In the upper half-plane $\operatorname{Im}K\preceq0$, hence
$I+iK$ has positive definite Hermitian part and the Cayley transform
is contractive. The matrix $S$ is symmetric and unitary on the real
line away from the finitely many poles of $K$, where boundedness
makes every apparent singularity of $S$ removable. The determinant
identity

$$
 \det S=\frac{\det(zI-H-iCC^{\mathsf T})}
              {\det(zI-H+iCC^{\mathsf T})}
$$

bounds the total pole count by the number of rows. Equivalently all
nonconstant response poles come from the same finite matrix
$H-iCC^{\mathsf T}$. This direct count does not assume that the
assembled poles coincide with any previously prescribed frequencies.

## Interference bound

At large real $|x|$ the isolated $S_l$ equals $I+O(1/x)$ and has
off-diagonal entries $O(1/x^2)$ by the degree gap. The same orders
hold for the diagonal and off-diagonal entries of $K_l$, respectively,
with zero constant term. On the patch of $l$ the sum of all inactive
reactances is therefore diagonal of order $t$ plus an off-diagonal
remainder of order $t^2$.

For real symmetric $K_1,K_2$ the associated responses have operator
norm difference at most $2\|K_1-K_2\|$, by the inverse difference
identity and $\|(I+iK_j)^{-1}\|\le1$. Dropping all inactive
off-diagonals thus changes every amplitude by $O(t^2)$, leaving
only the active two-by-two block and diagonal phases. This proves
the inactive estimate. On bounded scaled intervals dropping the entire
inactive contribution changes $S$ by $O(t)$, even near real poles by
continuity. For large $|\xi_l|$ within the patch compare to the
diagonal of the full $K$. This gives active amplitude at most
$O(1/\xi_l^2+t^2)=O((1+\xi_l^2)^{-1})$ there. Outside all patches
all off-diagonal entries of $K$ are $O(t^2)$. This proves every
hypothesis of the common transfer argument.

## Small explicit budgets and exact checks

Use three identical degree-two return filters and three identical
degree-$n$ main filters. The determinant pole bound is $3n+6$.
The polynomial coefficient arrays in *filters.json* are in ascending
order of powers with a common scaling of $10^6$. For example the
degree-six main pair uses

$$
 \begin{aligned}
 10^6 A(x)&=10^6x^6-1596402x^4+620952x^2-34675,\\
 10^6 B(x)&=46139x^4-601439x^2+10^6.
 \end{aligned}
$$

This gives $2.98394<3R<2.98395$. The inequalities concern the
construction's limiting factor. They place no upper bound on other
filters of the same degree.

Here is the integral certificate used by *certify.py*. For $j=0,2$
use evenness, split the positive half-line at one and substitute
$x=1/u$ on the outer half. The resulting two numerators over
$A^2+B^2$ and its reversed polynomial are $x^j B(x)^2$ and
$u^{2n-j-2}B(1/u)^2$. They are polynomials by the degree gap.
For each integrand $P/Q$, expand numerator and denominator in a common
Bernstein basis and subdivide by midpoint de Casteljau steps. The
script checks all denominator coefficients on every final subinterval
are positive. This also rules out any real common root.

On a subinterval represented by $0\le u\le1$ let $L(u)$ interpolate
the endpoint values of $P/Q$. Subtract $L$ from the integrand and
bound $(P-LQ)/Q$ between the minimum and maximum ratios of corresponding
Bernstein coefficients after raising the common degree by one. Indeed
the residual is a convex average of those ratios with weights proportional
to the denominator coefficients times the basis functions. Add back
$\int_0^1L(u)\,du$ and weight each mean by the subinterval length.
Integer arithmetic with outward rounding yields enclosures for both
moments. Squaring the proposed positive endpoints and comparing with
$3M_0^3/(4M_2)$ proves the displayed factor bounds.

# A constructive order bound for small relative loss

Let $j,k$ be positive integers. With $u=(x^2-1)/(x^2+1)$, take
$a_i=2\cdot4^{-i}$ for $i=1,\ldots,j$ and define

$$
 \begin{aligned}
 A(x)&=x^2\prod_{i=1}^j\big((1+a_i)x^2-(1-a_i)\big)^k,\\
 B(x)&=\prod_{i=1}^j\big((1+a_i)-(1-a_i)x^2\big)^k .
 \end{aligned}
$$

Divide both by the leading coefficient of $A$. These polynomials
have disjoint real zeros. Their degrees are $n=2+2jk$ and $n-2$,
so $12+6jk$ determinant poles suffice. For $x\ge1$,

$$
 \left|\frac{B(x)}{A(x)}\right|=
 x^{-2}\prod_{i=1}^j\left|\frac{a_i-u}{a_i+u}\right|^k .
$$

Every factor inside the product is at most one before exponentiation.
If $4^{-j}\le u\le1$ some $a_i$ lies between $u/2$ and $2u$, so
one factor before exponentiation is at most $1/3$. Put
$r=4^{-j}$ and $X=\sqrt{(1+r)/(1-r)}$. Consequently
$W(x)\le x^{-4}$ on $x\ge1$, improved to $9^{-k}x^{-4}$ on $x\ge X$.

Crucially $W(x)+W(1/x)=1$ for $x>0$. Splitting the two moments at
one gives

$$
 \begin{aligned}
 M_0&=2+2\int_1^\infty (1-x^{-2})W(x)\,dx\ge 2,\\
 M_2&=\frac23+2\int_1^\infty(x^2-x^{-4})W(x)\,dx\\
 &\le \frac23+6(X-1)^2+\frac{12}{7}9^{-k}.
 \end{aligned}
$$

The last line uses $x^{-2}-x^{-8}\le6(x-1)$ and its integral over
$[1,\infty)$ equal to $6/7$. Since $X-1\le r/(1-r)\le4r/3$,

$$
 R=\sqrt{\frac{M_0^3}{12M_2}}
 \ge \big(1+9(X-1)^2+(18/7)9^{-k}\big)^{-1/2}
 \ge 1-8\,16^{-j}-(9/7)9^{-k}.
$$

Taking $16^j\ge16/\varepsilon$ and
$9^k\ge18/(7\varepsilon)$ proves the stated
$O(\log^2(1/\varepsilon))$ pole bound. This explicit construction
addresses the asymptotic order. The small budgets above use different
polynomials with tighter numerical constants.
