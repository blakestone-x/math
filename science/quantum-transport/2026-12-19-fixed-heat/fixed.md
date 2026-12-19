---
title: "A fixed transmission design under an elastic engine's heat budget"
date: "19 December 2026"
geometry: margin=1in
fontsize: 11pt
---

**Proposed computer-assisted theorem.** A single four-terminal design
with fixed bias and fixed passbands can exceed the best direct one-mode
power by **more than 12%** under that engine's hot-heat budget. The
design allows unknown pointwise attenuation of up to 2% on all four
bands, three independent passive heat leaks and a specified residual
transmission error. The probe states float. No transmission is retuned.
The result includes a finite-degree passive reciprocal scattering
construction, although its pole budget and precision are demanding.

## Comparison and claim

Use $k_B=h=1$, $T_H=2$, $T_C=1$, $\mu_H=0$, $\mu_C=v$. For an
elastic direct single-mode device the maximum over all transmissions
and biases is $P_*=0.316346711370\ldots$ at heat input
$Q_*=1.520925068455\ldots$, as derived in [the matched-heat paper](../2026-12-19-matched-heat/matched.md). In brief, the
optimal transmission at fixed positive bias is the indicator of $E>2v$,
giving $P(v)=v\log(1+e^{-v})$. Its unique maximum gives the benchmark.
The comparison fixes the two external mode counts. The switch also uses
two single-mode Fermi reservoirs and a more complex scatterer. With
$Q$ the total heat leaving the hot lead and $I$ its electronic particle
current, define $P=vI$.

Fix $v=1.552$ and put $x=E-2v$. Use the following nominal passbands.
All endpoints in this paper are exact decimals. Take intervals half-open
to avoid double assignment.

| Pair | Passband in $x$ |
|---|---|
| $HB$ and $AC$ independently | $[-32,0.179)$ |
| $BA$ | $[1.434,5.28)$ |
| $HC$ | $[0.179,18)$ |

The nominal transmission on each band may be any measurable function
in $[0.98,1]$, independently, and is zero off that band. All other
nominal transmissions vanish. Such spectra are realized by disjoint
reciprocal unitary two-port blocks as in [the matched-heat paper](../2026-12-19-matched-heat/matched.md). Allow thermal
currents $K_{ij}(T_i-T_j)$ on $HB,BA,AC$ with the three $K_{ij}$
independently in $[0,0.05]$. No other probe heat leaks are assumed.

The actual electronic scatterer may be **any reciprocal unitary**
with transmission probabilities satisfying the following extra error
condition. On each of the six unordered pairs the absolute difference
from nominal must be bounded by either

* $3\times10^{-6}$ uniformly, or
* $10^{-6}+g_{ij}(x)$ with $g_{ij}\ge0$ and
  $\int_{\mathbb R}g_{ij}\,dx\le 2\times10^{-5}$.

The spectra and leak conductances are held fixed while solving for
equilibrium. This permits unresolved narrow transition regions. The
condition bounds probabilities, not complex amplitudes. It gives no
permission to violate unitarity or introduce energy exchange.

Every such design has a balanced state in the box below, unique there,
with

$$
 0.354818<P<0.37071,\qquad 1.46399<Q<1.52040 .
$$

In particular $P>1.1216P_*$ and $Q<Q_*$. Even with additional output
loading up to 0.1%, control draw up to 0.0001 and a separate direct hot
leak up to 0.0004, one has

$$
 P_{\rm net}\ge0.999P-0.0001>1.12P_*,\qquad
 Q_{\rm total}\le Q+0.0004<Q_*,\qquad
 P_{\rm net}/Q_{\rm total}>0.233 .
$$

These last losses are external accounting terms at the same operating
point. They are not a self-consistent load or feedback model. This is
a heat **cap**, without claims of exact equality, global uniqueness,
dynamical stability or measured performance. A [separate stability proof](stability.md) adds explicit assumptions on storage and time evolution.

## Contraction certificate

Write $f_i=(1+\exp(a_i+b_i x))^{-1}$, $T_i=1/b_i$,
$\mu_i=2v-a_i/b_i$ with $(a_H,b_H)=(v,1/2)$,
$(a_C,b_C)=(v,1)$. For each terminal form its outgoing pair of moments

$$
 F_i=\sum_j\int_{\mathbb R} (1,x)^\top t_{ij}(x)(f_i-f_j)\,dx
       +\left(0,\sum_j K_{ij}(T_i-T_j)\right)^\top .
$$

Put $F=(F_A,F_B)$ in that order, $P=v F_{H,0}$ and
$Q=2P+F_{H,1}$. Then $F=0$ enforces both physical balances.
Use $y=(-a_A,-b_A,-a_B,-b_B)$ in the closed box of center and radii

$$
 y_0=(-1.2262418,-0.8684756,-1.6957268,-0.528113),\qquad
 h=(0.0183,0.0096,0.0069,0.00183).
$$

All probe temperatures lie between 1 and 2. Both probe potentials are outside the lead range throughout the box. In fact $1.6549<\mu_A<1.7284$ and $-0.1312<\mu_B<-0.0828$. The rational matrix in *fixed_heat.py* has block form

$$
 Z=\begin{pmatrix} C&0\\ D&I_2\end{pmatrix},\qquad
 R=Z(F,P,Q)^\top .
$$

Here $C$ approximates the inverse Jacobian of $F$ at the center under
nominal midrange transmissions and leaks. $D$ cancels most of the
first-order motion of the outputs. The matrix is specified explicitly.
No accuracy assumption on its derivation is needed. Write $J$ for the
derivative of $R$ with respect to $y$ and $B=(I_4,0)^\top$ for the
six by four target matrix. The checker encloses $R_k(y_0)$ for every
admissible spectrum and leak choice, then bounds

$$
 L_k=\sum_{j=1}^4 h_j\sup_{\rm box}|J_{kj}-B_{kj}|.
$$

For the first four rows it proves
$|R_k(y_0)|+L_k<0.96h_k$ and $L_k<0.23h_k$. Thus
$y\mapsto y-CF(y)$ is a contraction in the maximum norm weighted by
$h$, mapping the box into itself. The derivative bound makes
$C F'(y)$ invertible, so $C$ is invertible. Its fixed point therefore
solves $F=0$ exactly. At this root the last two entries of $R$ are
$P,Q$. Their center enclosures enlarged by $L_5,L_6$ give the stated
bounds. The contraction concerns a mathematical iteration only.

### How arbitrary spectral functions are bounded

For one row of $Z$ let the two coefficients at each probe be its
corresponding two entries. At $H$ use $(v(Z_5+2Z_6),Z_6)$, where
$Z_5,Z_6$ denote the last two entries of the row. At $C$ use zeros.
For each unordered pair subtract the two coefficient vectors to obtain
$(a,b)$ and put $p(x)=a+bx$. The electronic contribution to that row
is $\int p(x)t_{ij}(f_i-f_j)\,dx$. The thermal term is
$b K_{ij}(T_i-T_j)$.

At the center use transmission $0.99$ plus an error bounded by
$0.01$ on each band. Bound the resulting error by
$0.01\int |p(x)(f_i-f_j)|\,dx$. Split at zeros of $p$ and the affine
logit difference. On each subinterval the absolute integral is the
absolute value of the signed integral. Use $0.025$ as both center and
radius for a permitted thermal conductance. The moment enclosures use
the exact rational Fermi antiderivative bounds of *heat_intervals.py*.

For probe $i$ write $w_i=f_i(1-f_i)$ and $w_i^0$ for its value at
$y_0$. Electronic derivatives in the probe coordinates have integrands
$\pm p(x)x^m t_{ij}w_i$ for $m=0,1$. If $s$ bounds the logit change
on a subinterval, $|(\log w_i)'|\le1$ in logit units gives

$$
 |t_{ij}w_i-0.99w_i^0|
 \le [0.01+s/(1-s)]w_i^0,\qquad s<1
$$

on the nominal band before adding the extra error. Indeed
$e^s-1\le s/(1-s)$. Split additionally at zero and half-integers. Take
$s$ as the respective intercept radius plus the slope radius times the
maximum absolute endpoint. Each integral of $|p(x)x^m|w_i^0$ is then
computed by parts from $w_i^0=-f_i'/b_i$, using the center logits.
The thermal derivative uses $T_i^2$ for the second coordinate. Its
error about $0.025T_{i,0}^2$ is bounded by
$0.025(2T_{i,\max}^2-T_{i,0}^2)$ before multiplication by $|b|$.
The proof allows dependence of errors within each interval.

It remains to bound the additional spectral errors, including off-band
transmission. For all states in the box each $|a_i|\le2$ and
$b_i\ge1/2$. Thus $|f_i-f_j|$ and $w_i$ are bounded by
$\psi(x)=\min(1,\exp(2-|x|/2))$. For $m=0,1,2$ the integrals of
$|x|^m\psi$ are $12,40,608/3$, with respective suprema $1,4,16$.
Under either error option the extra contributions with these weights
are at most $3\times10^{-6}$ times the three integrals. The resulting
bounds apply to the center and derivatives, since the actual
transmissions are fixed functions of energy. The code adds all six
possible edges. Positive upper bounds rounded up to $10^{-25}$ in
intermediate sums preserve containment.

## A finite rational realization

This section constructs one passive, reciprocal, rational scatterer
meeting the second error condition, taking all nominal bands at unit
transmission. It does not claim every admissible perturbation has such
a realization. The construction adapts the transposed return paths of
the six-filter cascade in this project. A common spectator phase is
important where two different bands overlap.

For each of the three distinct bands $[L,U)$ set
$\xi=(2x-L-U)/(U-L)$, $u=(\xi^2-1)/(\xi^2+1)$ and
$r_j=2^{-j}$ for $j=0,\ldots,23$. Define even real polynomials

$$
 A=\prod_{j=0}^{23}[(\xi^2-1)+r_j(\xi^2+1)]^2,\qquad
 B=\prod_{j=0}^{23}[(\xi^2-1)-r_j(\xi^2+1)]^2 .
$$

They share no real zero. Choose $D$ with zeros in the lower half-plane,
positive leading coefficient and $|D|^2=A^2+B^2$ on the real line
by splitting conjugate pairs. Its degree is 96. A matched stage on
the selected pair uses

$$
 U_{\rm pair}=(A I_2+B G)/D,\qquad
 G=2^{-1/2}\begin{pmatrix} i&1\\-1&-i\end{pmatrix}.
$$

On the low band put this same block on both $HB$ and $AC$. On the
other two bands put the block on the designated pair and the common
scalar $(A+iB)/D$ on both other coordinates. Form $P_0$ by multiplying
the three four-coordinate stages in this order, low band, $BA$, $HC$,
and set $S=P_0 P_0^{\mathsf T}$. Each stage is unitary on the real
axis because $G^\dagger=-G$, $G^2=-I$. It is analytic and contractive
above it by the maximum principle. A reciprocal matched cascade with
unit reflectors, transpose reverse paths and zero same-side reflections
realizes $S$ as a symmetric unitary. The scalar eigenchannels of each
fixed mixer are all-pass functions $(A\pm iB)/D$.

There are at most 288 distinct poles. Each $A\pm iB$ has degree 96
and no real roots. Evenness pairs its upper and lower roots, so 48 of
its roots cancel with $D$ and each eigenchannel has at most 48 poles
counted with multiplicity. Three stages, four channels and the return
path give at most 1,152 poles in the determinant. This count illustrates
the hardware cost of the proof. It is an upper bound on one realization.

### Uniform approximation away from the edges

For $2^{-23}\le |u|\le1$,

$$
 \prod_{j=0}^{23}
 \left|\frac{|u|-r_j}{|u|+r_j}\right|^2 < 8\times10^{-5}
 =\epsilon .
$$

The checker divides each dyadic interval into 16 equal subintervals
and multiplies the separate endpoint maxima of the factors. The displayed
product equals $B/A$ outside a band, $A/B$ inside. Up to a common phase
each stage therefore lies within $2\epsilon$ in operator norm of the
identity outside the band or its corresponding pure $G$ block inside,
with scalar $i$ on the spectators in the latter case. This follows by
normalizing the two coefficients by $\sqrt{A^2+B^2}$.

Away from all edge strips, active stages either act on disjoint
pairs with scalar spectator phases or use the single low-band stage.
They commute in this pure limit. As $GG^{\mathsf T}$ is a swap up
to phase, the ideal return product implements exactly the intended
probabilities. Telescoping the six factors gives operator norm error
at most $12\epsilon$. Each undesired probability is at most
$(12\epsilon)^2$, and each desired probability has deficit bounded
by the same quantity by projecting the column onto the orthogonal
complement of its target coordinate. This is less than $10^{-6}$.

On a band of width $U-L$ the two strips $|u|<\eta=2^{-23}$ have
total length $2\eta(U-L)/\sqrt{1-\eta^2}$. Summed over the three
bands this is at most $3\eta(32+0.179+5.28-1.434+18-0.179)$,
less than $2\times10^{-5}$. Within the strips use the trivial absolute
probability error bound one. This proves the second spectral condition
with $g_{ij}$ the indicator of their union. It also explains why the
proof permits arbitrarily shaped errors inside a small exceptional set.

## Checks and limitations

Keep the sibling matched-heat directory in place for *heat_intervals.py*. Run with
Python 3.11 or later and assertions enabled.

~~~sh
python3 fixed_heat.py
OPENBLAS_NUM_THREADS=1 python3 replay_fixed.py
pandoc fixed.md -o fixed.pdf
~~~

The optional second program uses NumPy and SciPy. It evaluates the
full rational cascade on the real axis after removal of irrelevant
common phase factors. It solves the four nonlinear probe equations on
all eight leak corners using 16- and 32-point Gauss panels and resolves
each band edge geometrically. In this separate numerical check the
gross powers run from 0.363157 to 0.369764, and hot heat from 1.497270
to 1.517030. Agreement of the two grids was within $10^{-10}$ in both
outputs. The uniform guarantee above uses the first program alone.

The inputs are explicit rational constants in the script. The
preconditioner was rounded from a numerical Jacobian at constant
transmission 0.99 and equal leak conductances 0.025. Only the explicit
inequalities enter the proof. Small changes to the passband endpoints
can require rechecking them. This certificate uses blockwise integral
bounds and the contraction principle. It provides no evidence for an
equilibration timescale or manufacturing yield.

The elastic reference is R. S. Whitney, [Phys. Rev. B 91, 115425
(2015)](https://doi.org/10.1103/PhysRevB.91.115425), equations (43)–(44).
The contact topology and equal-heat motivation come from Blake Stone's
17 December matched-heat draft and the companion matched-heat paper.
The new step is to bound equilibrium motion for one fixed device under
uncertainty. A direct falsification test is to measure unintended routes
on all six pairs and bound their integrated spectral errors. A violation
of the assumed error budgets removes the guarantee. A power observation
requires independent calorimetry, electrical measurement and a check of
both probe balances.
