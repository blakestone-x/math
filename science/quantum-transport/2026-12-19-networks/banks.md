---
title: "A three-filter heat engine with balanced one-mode probes"
date: "19 December 2026"
geometry: margin=0.94in
fontsize: 11pt
---

A fixed real mixer can make the external leads couple to one
combination of each group of probes. All orthogonal combinations
then supply extra internal transport capacity. Keeping the filters
on those combinations identical ensures that each physical probe
balances individually. This gives explicit passive rational circuits
with a finite number of poles.

**Computer-assisted result.** Use one mode at each external lead
and at each probe. At exactly the hot heat input of the maximum-power
direct engine, four probes and ten distinct poles give a power gain
above $18\%$. Six probes and eleven distinct poles suffice for
$20\%$. The scatterers are symmetric, unitary on the real line and
analytic and contractive in the upper half-plane.

# 1. Comparison

Use the [model in the companion paper](windows.md), with
$T_H=2,T_C=1$, $\mu_H=0,\mu_C=v>0$,
$k_B=h_{\rm Planck}=1$, $x=E-2v$ and $F(z)=(1+e^z)^{-1}$.
The external occupations are $F(v+x/2)$ and $F(v+x)$.
Every port has a single mode and unused probability reflects.
With $T_{ij}=|S_{ij}|^2$ write
$$
 (N_i,W_i)=\int_{\mathbb R}(1,x)\sum_j T_{ij}(x)(f_i-f_j)\,dx .
$$
We require $N_i=W_i=0$ at each probe. Set $P=vN_H$ and
$Q=2vN_H+W_H$. Power and heat are ideal, with no external
costs or losses. The direct elastic comparator is
$$
 P_*=u_0\log(1+e^{-u_0}),\qquad
 Q_*=2P_*-3\operatorname{Li}_2(-e^{-u_0}),
$$
where $\log(1+e^{-u_0})=u_0F(u_0)$.
The table lists strict lower bounds on $100(P/P_*-1)$ at $Q=Q_*$,
with $P_*\simeq0.316346711370$, $Q_*\simeq1.520925068455$.

| Probes | Filter degrees | Distinct poles | Determinant poles | Gain above |
|---:|:---:|---:|---:|---:|
| 4 | 4, 3, 2 | 9 | 13 | 17.59190% |
| 4 | 4, 4, 2 | 10 | 14 | 18.01283% |
| 4 | 7, 10, 3 | 20 | 27 | 20.06977% |
| 6 | 3, 3, 2 | 8 | 13 | 17.62231% |
| 6 | 4, 4, 3 | 11 | 18 | 20.13353% |
| 6 | 8, 12, 4 | 24 | 36 | 22.02305% |
| 12 | 3, 2, 2 | 7 | 18 | 18.50618% |
| 12 | 3, 3, 2 | 8 | 19 | 20.25160% |
| 12 | 7, 10, 4 | 21 | 44 | 24.75163% |

We count determinant poles with multiplicity via the degree of $\det S$. A
repeated filter increases this degree even when no new pole location
is required. All counts in the table are exact for the specified
circuits. We claim no minimum cost. No fabrication errors, probe
stability or uniqueness under asymmetric perturbations are covered.

# 2. Circuit and individual balances

Use two groups of $m$ separate one-mode probes. Within group $A$
set $f_A=F(a+bx)$ and within group $B$ set $f_B=F(d+e x)$.
Thus two states suffice. The proof will give $1/2<e<b<1$.
The physical scattering matrix acts on $2m+2$ modes.

The inputs [banks.json](banks.json) specify three filters $s,w,u$.
Each triple of lists and gain $[p,z,g]$ means
$$
 A(x)=g\prod_i(x-z_i),\qquad B(x)=\prod_i(x-p_i),
 \qquad t=\frac{A^2}{A^2+B^2}.
$$
Here $A,B$ in the polynomials are local notation for each filter.
The real roots are design parameters. The complex poles are obtained
by spectral factorization. Take the polynomial $\Delta$ with positive
leading coefficient and all roots in the lower half-plane satisfying
$|\Delta|^2=A^2+B^2$ on the real line. The two blocks used below are
$$
 R_t=\frac1\Delta\begin{pmatrix}B&A\\-A&B\end{pmatrix},
 \qquad
 J_t=\frac1\Delta\begin{pmatrix}B&A\\A&-B\end{pmatrix}.
$$
They are real-axis unitary with finite limits at infinity, hence
contractive above the line by the maximum principle for scalar matrix
elements between unit vectors.

In each group choose the same real orthonormal basis beginning with
$h=(1,\ldots,1)^{\mathsf T}/\sqrt m$. Call the first coordinates
$A_0,B_0$. The other coordinates come in pairs $A_k,B_k$,
$1\le k<m$. In this basis form $R$ acting by $R_s$ on $(B_0,C)$
and the identity elsewhere. Let $J$ be the direct sum of

* the exact swap on $(H,C)$,
* $J_w$ on $(A_0,B_0)$,
* $J_u$ on each $(A_k,B_k)$, $1\le k<m$.

If $U$ takes these coordinates back to the physical ports, choose
$$
 S=U R J R^{\mathsf T} U^{\mathsf T}.
$$
It is symmetric, rational, contractive above the line and unitary on
it. Here the $R_s,J_w$ section uses the two-filter geometry of
[the earlier few-pole study](../2026-12-19-few-poles/README.md).
The $m-1$ extra internal blocks use one further filter specification.

To compute aggregate currents, sum probabilities between each pair
of groups or single external leads. The sums are squared Frobenius
norms, unchanged by $U$. Between distinct labels the only nonzero
ones are
$$
 \begin{aligned}
 T_{HB}&=s, & T_{HC}&=1-s,\\
 T_{AB}&=(1-s)w+(m-1)u, & T_{AC}&=s w,\\
 T_{BC}&=s(1-s)(1-w).
 \end{aligned}
$$
These follow by multiplying the four-mode block and adding the
$m-1$ orthogonal channels. In particular the aggregate internal
transmission can exceed one. Its row capacity is $m$. The external
leads still have capacity one.

For individual currents, each probe-to-probe submatrix in physical
coordinates has form $\alpha h h^{\mathsf T}+\beta(I-h h^{\mathsf T})$
with scalars that depend on the pair of groups. All external-to-probe
vectors are proportional to $h$. Therefore $S$ is invariant under
simultaneous identical permutations of both groups. Since the
occupations within each group are equal, each physical probe's
current is pointwise $1/m$ of its group's aggregate. Vanishing
aggregate moments enforce all $4m$ scalar probe constraints.

For example, row five uses six probes at a bias near $1.600765$.
The bright combinations $A_0,B_0$ share the four-pole $w$ block.
Two further pairs use separate copies of the three-pole $u$ block.
The four-pole $s$ block appears twice. Coherent mixing can create
physical links between many ports. The separate sparse contact counts
of [the band construction](windows.md) do not apply here.

# 3. Pole count

Let $d_s,d_w,d_u$ be the degrees in that order. For each block the
determinant equals, up to sign, $\Delta^*/\Delta$ where
$\Delta^*(z)=\overline{\Delta(\bar z)}$. Thus
$$
 D=2d_s+d_w+(m-1)d_u
$$
counts the determinant poles with multiplicity. There can be no
cancellation of lower half-plane poles against upper half-plane zeros.
Every pole of the determinant must be a pole of at least one entry
of $S$. Conversely the product representation confines all poles
of $S$ to the combined root lists of these three factors.

The program [banks.py](banks.py) checks that the three real polynomials
$A^2+B^2$ have squarefree product over the rationals. Each decimal
parameter is exact with denominator dividing $10^5$. Clear
denominators using this common scale, reduce the product modulo the
prime 1009 and keep its full degree. The Euclidean algorithm with
the formal derivative gives greatest common divisor one. This
suffices since a repeated factor over the rationals would force the
resultant to vanish modulo 1009. Each list has equally many $p,z$,
with disjoint real root sets and $g>0$. There are no real zeros.
Consequently $d_s+d_w+d_u$ distinct lower half-plane locations occur.

# 4. Certifying the exact states

Treat the five decimal values in `state` as the center $y_c$ of a
sup-norm box of radius $r=10^{-11}$ for $y=(v,a,b,d,e)$.
Use the aggregate currents and define
$$
 G(y)=(Q-Q_*,N_A,W_A,N_B,W_B).
$$
The state used is the unique zero in the box in these five
coordinates. Bias and probe states are solved together at the
specified heat. At the resulting bias, the energy origin of the
filters is fixed at $E=2v$.

For each of the first five aggregate terms in Section 2, separating
out the sixth term $u$ from $T_{AB}$, integrate the two current
moments. Also integrate the three moments of degrees zero through
two of $f_i(1-f_i)$ for each end, with the same transmissions.
They give the derivatives of the two current moments since
$F'=-F(1-F)$. The two lead intercepts both vary with $v$ and the
heat bias derivative includes $2N_H$.

Each center integral is enclosed with absolute error $10^{-15}$ by
Section 5. The program multiplies the sixth contribution by $m-1$
after integration. On the full box the intercept magnitudes are
below 3 and slopes lie in $[1/2,1]$. Thus Fermi differences,
$|F'|$ and $|F''|$ are bounded by $L=\exp(3-|x|/2)$. For example,
at positive $x$ both occupations are at most $L$, and at negative
$x$ both hole occupations are at most $L$. With $z=|x|$, a bound
on the sum of absolute Hessian entries for each residual row is
$$
 2m\int_{\mathbb R}((6+z)(1+z)^2+4(1+z))L\,dx < 50000m .
$$
Indeed every aggregate row has total transmission at most $m$, each
logit gradient has one-norm at most $1+z$, and the weight in the
heat integral is $2v+x$. Likewise the one-norm of the power gradient
is at most $\int (1+6(1+z)) L\,dx <2000$ by the single hot mode.
Both estimates follow by integrating monomials and using $e^3<21$.
These bounds also justify differentiation under the integral.

The checker constructs a rational approximate inverse $Y$ of $G'(y_c)$
and verifies
$$
 \begin{aligned}
 \|I-YG'(y_c)\|_\infty+50000m r\|Y\|_\infty&<1/10,\\
 \|Y\|_\infty\|G(y_c)\|_\infty&<r/2 .
 \end{aligned}
$$
As in the companion paper, the first inequality gives nonsingularity
of $Y$ and together they certify a contraction $y-YG(y)$ from the
box to itself. Enlarging the center power interval by $2000r$ on
each side now gives the [listed guarantees](banks.log), using
[the rational reference calculation](heat_intervals.py).

# 5. Validated quadrature

The checker adapts the analytic panel method of the earlier
few-pole study. The six terms, before the factor $m-1$, are each
in $[0,1]$. With $|x|>112$ the omitted portion of every current or
derivative integral is bounded by
$$
 2(2\cdot112^2+8\cdot112+16)e^{-53}<10^{-17}
$$
using $L$ and the weight $x^2$. For example, summing $e^{53}$
through degree 56 suffices to verify the inequality.

On $[-112,112]$ bisect recursively. For a panel of center $c$ and
half-width $h$ put $r'=4h$ and require $r'\le1$. For each filter set
$$
 A_+=g\prod_j(|c-z_j|+r'),\qquad B_+=\prod_j(|c-p_j|+r').
$$
Require $4(A_+^2+B_+^2)\le7D_0$, $D_0=A(c)^2+B(c)^2$. In the complex
disk of radius $r'$ centered at $c$ the variation of the denominator
is bounded by $A_+^2+B_+^2-D_0\le3D_0/4$, by expansion of the
products. The filter and its complement are analytic and bounded by
seven there. Each transmission term has at most three factors.
Each complex logit has imaginary part of magnitude at most one, so
its exponential has nonnegative real part. Thus both $|F|$ and
$|1-F|$ are at most one. Every integrand has modulus at most
$M=343\cdot2\cdot113^2$.

The checker forms a 44-node quadrature rule on $[-1,1]$ by exact
integration of the cardinal polynomials at the displayed rational
nodes. It verifies positivity and exact moments through degree 43.
The Cauchy coefficient bound gives a Taylor remainder at most
$(4/3)M4^{-44}$ on each scaled panel. Applying both integration and
the positive-weight rule to the remainder bounds the total error by
$$
 224\cdot(8/3)M4^{-44}<2\cdot10^{-17}.
$$

All real-node arithmetic uses integer scale $S_0=10^{36}$. Filter
fractions are floored on this grid. The product of up to three such
factors, including complements and its final floor, costs at most
$4/S_0$ in absolute error. For each logit $t$ the code approximates
$\exp(|t|/128)$ through degree 35. The argument is at most one,
the remaining tail is below $2/36!<1/S_0$, and flooring each term
costs at most $2/S_0$ per term by induction. Thus the initial relative
error is below $72/S_0$. Each of seven squarings and floors increases
relative error to at most twice the preceding error plus $1/S_0$.
The final error is below $10^4/S_0$ in relative terms. The logistic
reciprocal or complement then has absolute error below $2\cdot10^4/S_0$.

The product of a transmission term with a Fermi difference or density
therefore costs at most $10^5/S_0$ in absolute error, including
the density floor. Each of the 44 weights is floored to the grid.
Their original absolute sum is two. Even with the largest monomial
factor $112^2$, the resulting error is below $10^{-23}$ per unit
length. There is one further floor per signed moment per panel and
fewer than $10^5$ panels. This proves the stated $10^{-15}$ allowance,
including tails. All comparisons for the proof use rational endpoints.

# 6. Numerical exploration

The optional [search](search.py) varies real polynomial roots and
log gains using constrained optimization. Its two external filters
start from earlier few-pole examples or short variants. A third
filter starts concentrated at positive $x$. Floating-point stationary
probe equations are eliminated in each evaluation. The
[search replay](search.log) shows that three runs hit their iteration
limit. Their raw heat residuals are nonzero. For all nine examples
we rounded each gate parameter to five decimals and solved again
for all five state parameters, keeping the gates fixed. Only the
interval checks enter the result.

The [independent diagnostic](independent.py) instead constructs full
matrices on every node, uses a Householder basis for each group
and integrates all individual currents directly. The common scalar
phases of the three blocks can be chosen independently for this
real-axis check by Section 2. The simulation substitutes test phases
and makes no analytic claim for those phases. Its
[log](independent.log) covers the swap circuits as well.
