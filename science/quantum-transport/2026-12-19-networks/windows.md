---
title: "Few-contact power gains at matched heat"
date: "19 December 2026"
geometry: margin=0.94in
fontsize: 11pt
---

Three floating probes and two internal links suffice for a power gain above
$18.64\%$ over the most powerful direct elastic engine at the same hot
heat input. Four probes and the same number of internal links suffice
for $20.43\%$. All leads and probes have one mode each. Every open
exchange is a deterministic reciprocal swap. The probe temperatures
are distinct and strictly between the lead temperatures.

The [two-probe local maximum](../2026-12-19-local/README.md)
has a gain of $17.08064625\%$ under these conventions. The
[global bracket](../2026-12-19-contacts/README.md) for unrestricted
finite probe systems is $36.4397\%$ to $36.4415\%$. Here we give
explicit lower bounds at fixed resources. The global optima for fixed
probe counts remain open. The companion [rational construction](banks.md)
counts poles at the cost of allowing coherent mixing and equal states
within groups of probes.

# 1. Model and result

Use $k_B=h_{\rm Planck}=1$, temperatures $T_H=2$, $T_C=1$,
potentials $\mu_H=0$, $\mu_C=v>0$, and the full real energy axis.
For $x=E-2v$ and $F(z)=1/(1+e^z)$ set
$$
 f_H=F(v+x/2),\qquad f_C=F(v+x),\qquad f_i=F(a_i+b_i x).
$$
Probe $i$ has temperature $1/b_i$ and potential $2v-a_i/b_i$.
The reciprocal swap probability between ports $i,j$ is $T_{ij}$.
With unused modes reflected, define
$$
 j_i=\sum_{j\ne i}T_{ij}(f_i-f_j),\qquad
 (N_i,W_i)=\int_{\mathbb R}(1,x)j_i(x)\,dx.
$$
Each probe satisfies $N_i=W_i=0$, so it exchanges zero net
particles and energy. Power is $P=v N_H$ and hot heat is
$Q=2vN_H+W_H$. These are ideal transport quantities without losses,
external heat or additional loads.

For a direct one-mode engine, swapping at $x>0$ gives the pointwise
maximum at each bias. The resulting power is $v\log(1+e^{-v})$.
Its maximum occurs at the positive root
$\log(1+e^{-u})=u F(u)$. Uniqueness follows since
$\log(1+e^{-u})/F(u)$ decreases from $2\log 2$ to $1$.
Integrating at this bias gives the reference
$$
 P_*=u\log(1+e^{-u}),\qquad
 Q_*=2P_*-3\operatorname{Li}_2(-e^{-u}).
$$
Numerically $P_*\simeq0.316346711370$ and $Q_*\simeq1.520925068455$.
See the [matched-heat paper](../2026-12-19-matched-heat/README.md)
for the same comparator.

**Computer-assisted result.** For each row there is a reciprocal
permutation scattering matrix with the listed resources and $Q=Q_*$.
Power and percentage gains $100(P/P_*-1)$ have the strict lower
bounds shown. Each internal link is an unordered pair of probes ever
swapped. A band is a consecutive interval carrying one nonempty
matching. Reflected tails cost no bands.

| Probes | Internal links | Bands | Power above | Gain above |
|---:|---:|---:|---:|---:|
| 3 | 2 | 7 | 0.37531900 | 18.64166% |
| 4 | 2 | 8 | 0.38099258 | 20.43513% |
| 4 | 4 | 10 | 0.38195750 | 20.74015% |
| 5 | 6 | 13 | 0.38564522 | 21.90587% |
| 6 | 3 | 12 | 0.38676596 | 22.26014% |
| 6 | 9 | 16 | 0.38873123 | 22.88138% |
| 7 | 12 | 19 | 0.39145589 | 23.74267% |
| 8 | 4 | 16 | 0.39062849 | 23.48113% |
| 12 | 6 | 24 | 0.39571346 | 25.08853% |
| 12 | 36 | 32 | 0.39940848 | 26.25656% |
| 32 | 256 | 86 | 0.41143326 | 30.05770% |

# 2. The circuit

In [circuits.json](circuits.json) the hot and cold ports are $0$ and
$n+1$, with $n$ probes. Label the first $M$ probes $A_1,\ldots,A_M$
and the remaining $N=n-M$ probes $B_1,\ldots,B_N$.
The entry `edges` gives a list of disjoint pairs on each successive
band in `cuts`. Use the displayed decimal cuts exactly, with arbitrary
choices on the measure-zero set of boundaries. Outside $[-30,21]$
all modes reflect. Spectra are static at the selected bias.

The first row uses $M=2$, $N=1$. Write $B=B_1$.

| Lower edge | Upper edge | Swaps |
|---:|---:|:---|
| $-30$ | $-5.80$ | $HB$, $CA_2$ |
| $-5.80$ | $-0.47$ | $HB$, $CA_1$ |
| $-0.47$ | $0.19$ | $HB$, $CA_2$ |
| $0.19$ | $1.04$ | $HC$ |
| $1.04$ | $2.68$ | $HC$, $A_1B$ |
| $2.68$ | $6.11$ | $HC$, $A_2B$ |
| $6.11$ | $21$ | $HC$ |

Rounded values of $(v,a_1,b_1,a_2,b_2,a_3,b_3)$ are
$$
 (1.550179,1.311937,0.907420,1.132924,0.822886,1.704107,0.529773).
$$
Section 4 defines the exact values. Notice that $H$ and $C$ are
both available for direct exchange during every internal transfer.

The structure extends to more probes. Below a positive cut the
external leads swap with one $B$ and one $A$, respectively.
Above the cut and up to $21$ they swap directly. In the sparse
designs $M=N$ and every internal pair $A_i B_{M+1-i}$ uses the
same single band. Each branch is a path $H,B_{M+1-i},A_i,C$.
For example, the second row uses the external pairs
$$
 (B_1,A_2),\ (B_2,A_2),\ (B_2,A_1),\ (B_1,A_1),\ (B_1,A_2)
$$
on the cuts $-30,-11.26,-6.04,-1.32,-0.51,0.24$,
with internal swaps $A_1B_2,A_2B_1$ on $[1.60,4.48]$.

In the denser designs assign each pair $A_i B_j$ to the band
indexed by $i+j$. Equal sums give disjoint pairs. The
$MN$ links take $M+N-1$ successive bands. This prescription gives the remaining rows
with $M=\lceil n/2\rceil$. In all cases exactly $n$ lead-to-probe
pairs and one direct pair are used, in addition to the listed internal
links.

# 3. How to seed the search

The following splitting observation explains the use of repeated
lead contacts. Take a single lead occupation minus a single probe
occupation, $g$, on a finite interval $[L,Z]$. Assume one strict sign
change at $c$ and signed mean $d=\int xg/\int g>Z$. Such means outside
the contact interval are possible because the contributions have
opposite signs. For $L\le l<c$ define $r(l)>c$ by
$$
 \int_l^{r(l)}(x-d)g(x)\,dx=0.
$$
Opposite signs on the two sides imply existence and uniqueness,
$r(L)=Z$ and $r(l)\to c$ as $l\to c$. The intervals are nested.
For $I(l)=\int_l^{r(l)}g$, implicit differentiation gives
$$
 I'(l)=g(l)\frac{l-r(l)}{r(l)-d}.
$$
This has constant strict sign. Thus for $M$ copies one may cut at
the $M$ levels $I(l)=k I(L)/M$, $1\le k\le M$. The successive set
differences carry exactly $1/M$ of both moments. At any energy only
one copy is connected.

To use this with $M=N$, first seek a two-state aggregate solution,
multiplying the internal transmission by $M$ while keeping each lead
single-mode. For a finite interval of internal swaps disjoint from
the lead contacts, the two nested splits above, when applicable, give
a feasible starting schedule with one internal pair for each copy.
Their cut locations may differ between the two leads. The search then
varied the separate states and the cuts, optionally adding bands for
adjacent index sums. Unequal group sizes used the same ordering as
a heuristic. Short bands could be merged before the final solve.
Rounding the cuts to hundredths and solving only for the state produced
the certified inputs. The proof below requires no search convergence.

# 4. Exact feasibility

For fixed cuts let $y=(v,a_1,b_1,\ldots,a_n,b_n)$ and
$$
 G(y)=(Q-Q_*,N_1,W_1,\ldots,N_n,W_n).
$$
Take the decimal `state` as the center $y_c$ of a closed sup-norm
box of radius $r=10^{-15}$. The exact state is the unique zero of
$G$ there. We give the certificate, including existence.

For a single occupation on $[l,h]$ write $I=\int f$, $X=\int x f$.
Let $G_k=\int x^k f(1-f)$ on this interval. Integration by parts gives
$$
 b(G_0,G_1,G_2)=
 (f_l-f_h,\ l f_l-h f_h+I,\ l^2 f_l-h^2 f_h+2X).
$$
The derivatives of $(I,X)$ with respect to $a,b$ are
$-(G_0,G_1)$ and $-(G_1,G_2)$. Both lead intercepts use the
common $v$. The heat row includes $2N_H$ in the bias derivative.
The program [circuit.py](circuit.py) combines these terms for each
matched pair with opposite signs at its two ends.

The integrator [heat_intervals.py](heat_intervals.py) is copied from
the matched-heat study. For $z\ge0$ put $L=\log(1+e^{-z})$,
$D=-\operatorname{Li}_2(-e^{-z})$. Primitives of $F,zF$ are
$-L,-zL-D$. Reflection uses $F(-z)=1-F(z)$.
The arithmetic encloses $e^{z/64}$ through degree 39 with upper
remainder $2/40!$ for $0\le z\le64$, then squares six times.
Writing $q=F(z)\le1/2$ gives $L=-\log(1-q)$ and
$D=\operatorname{Li}_2(q)+L^2/2$, the latter by differentiation and
the value at $q=0$. The two positive series through term 140 each
have tail at most $2^{-140}$. Directed rounding uses integer scale
$10^{42}$ and the constant $\pi$ uses alternating Machin bounds.
The benchmark uses sign-checked bisection and monotonicity of $L,D$.
The interval endpoints entering the current and derivative sums are
rounded outward to multiples of $10^{-30}$.

On the box $1<v<3$ and $1/2<b_i<1$ with disjoint slope intervals.
At one energy each port has at most one partner. Since
$|F'|,|F''|\le1/4$ and $|x|\le40$ on the support, each logit gradient
has one-norm at most 41. For each residual the sum of absolute Hessian
entries is bounded by
$$
 80\left(46\cdot41^2/2+2\cdot41\right)<4\cdot10^6.
$$
This includes differentiation of $2v+x$. The power gradient one-norm
is at most $80(1+3\cdot41/2)<6000$.

Let $J=G'(y_c)$. The program proposes a rounded rational inverse $A$
by floating-point elimination. It verifies, using rational intervals
and induced maximum row sums,
$$
 \begin{aligned}
 \|I-AJ\|_\infty+4\cdot10^6 r\|A\|_\infty&<1/10,\\
 \|A\|_\infty\|G(y_c)\|_\infty&<r/2 .
 \end{aligned}
$$
The first inequality implies $A$ is nonsingular. The map
$y\mapsto y-A G(y)$ therefore contracts the box into itself, with
its fixed point exactly the desired zero. The checker expands
the center power enclosure by $6000r$ in each direction and divides
by the enclosed $P_*$. The [replay log](circuit.log) gives strict
bounds. Every gain in the table is rounded down again.

# 5. Passive rational approximation with exact balances

At fixed probe count the strict gains persist for some finite-order
rational reciprocal scatterer with distinct probe temperatures.
This consequence gives no small pole count and does not preserve
the restriction to a sparse set of internal links.

For each band map its ends affinely to $-1,1$, calling the result $q$.
Let $\Pi$ be the orthogonal projection onto the span of
$(e_i-e_j)/\sqrt2$ over its disjoint swaps. Write
$A=1+q^{2k}$, where $k$ is a positive integer. Take the spectral
factor $\Delta$ of $A^2+1$ with all zeros in the lower half-plane
and positive leading coefficient. Then
$$
 U=\frac{A+i}{\Delta}(I-\Pi)+\frac{A-i}{\Delta}\Pi
$$
is unitary on the real line, rational and analytic in the upper
half-plane, with finite limit at infinity. It is contractive there
by the maximum principle applied to scalar matrix elements between
unit vectors. Form $V$ as the product of all band factors and use
$S=VV^{\mathsf T}$.

Dividing out each common real-axis phase $(A+i)/\Delta$ gives a
factor tending to the identity off its band. Inside, it tends to
$I-\Pi-i\Pi$. At almost every energy at most one band is active,
so the limiting product with its transpose gives $I-2\Pi$ there.
This is exactly the desired permutation. All probabilities converge
almost everywhere. The common phase on unused ports ensures this
conclusion even when the factors do not commute.

On the state box, moment integrands and their first state derivatives
are dominated by an integrable polynomial times $e^{-|x|/2}$,
uniformly in $k$. Use $x$ as integration variable, choosing the
energy origin of the final filters at the resulting $2v$. Probability
errors times this common bound give uniform convergence of the
residual and its derivative. The strict contraction and power margins
therefore persist for all sufficiently large $k$, with the exact
state solved anew. For concrete small pole counts with different
probe conditions see [the companion proof](banks.md).
