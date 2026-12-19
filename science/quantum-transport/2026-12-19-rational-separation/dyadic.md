---
title: "An explicit passive rational three-probe engine beyond the two-probe ceiling"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
---

**Proposed computer-assisted theorem.** At lead temperatures 2 and 1 with one mode per terminal, three separately balanced Fermi probes suffice for
$$
 Q=Q_*,\qquad P>0.3753029 ,
$$
using a symmetric, rational five-port scatterer that is analytic and contractive in the upper half energy plane and unitary on the real axis. It has **937 distinct poles** and **4,674 determinant poles counted with multiplicity**. All probe temperatures are distinct and strictly between the lead temperatures. The power exceeds the [two-probe ceiling](../2026-12-19-three-probe-separation/separation.md), which does not restrict rational order.

The starting [seven-band circuit](../2026-12-19-networks/windows.md) attains higher power by ideal swaps. Section 5 of that paper gives existence of sufficiently high rational orders at fixed probe count. We quantify an order here by placing zeros and poles of an auxiliary real rational function on several geometric scales. At each energy the ideal scattering matrix is a permutation. This makes the probability error quadratic in an amplitude error and is important for the estimate.

# Model and coordinates

Use $k_B=h_{\rm Planck}=1$, hot potential $0$, cold potential $v>0$, and the coordinate $x=E-2v$ of the seven-band circuit. Write $F(z)=(1+e^z)^{-1}$, $g=F(1-F)$ and use the five affine logits
$$
 v+x/2,\quad a_i+b_i x\ (1\le i\le3),\quad v+x .
$$
Set $f_i=F(z_i)$, label the leads $0,4$ and use
$$
 j_i=f_i-\sum_j|S_{ij}|^2 f_j,\qquad
 P=v\int j_0,\qquad Q=\int(2v+x)j_0.
$$
The target heat $Q_*\simeq1.520925068455$ is the input of the maximum-power direct engine. For $y=(v,a_1,b_1,\ldots,a_3,b_3)$ write
$$
 G(y)=\left(Q-Q_*,\ \left(\int j_i,\int xj_i\right)_{i=1}^3\right).
$$
Thus $G=0$ imposes the heat target and the particle and energy balances of every probe. We use the decimal center $y_c$ from the three-probe row of [circuits.json](../2026-12-19-networks/circuits.json). For the ideal schedule and the rational circuit use subscripts 0 and 1 on $G,P$. The rational circuit is designed in the coordinate $x$, then translated once to physical energy at the resulting bias.

# Construction

For a band $[l,r]$ of width $w=r-l$, write $u=(x-l)/(r-x)$. It is positive in the open band and negative outside. For three integers $M_1,M_2,M_3$ assigned to that band set
$$
 R(u)=\frac{N(x)}{D(x)}
 =\prod_{k=1}^3\prod_{j=-M_k}^{M_k}\frac{u-2^j}{u+2^j}.
$$
To obtain the real polynomials $N,D$ multiply each numerator and denominator by $r-x$. They are coprime. The degree of $N$ is $n=\sum_k(2M_k+1)$ and $D$ has smaller degree because each $j=0$ contributes a constant denominator. Let
$$
 B=D+\sqrt2\,N,\qquad \Delta\Delta^\#=B^2+D^2,
 \qquad \Delta^\#(x)=\overline{\Delta(\overline x)} .
$$
The right side has no real zero. Take all lower half-plane roots for the degree-$n$ spectral factor $\Delta$ with positive leading coefficient.

Let $\Pi$ be the real orthogonal projection onto the span of $(e_i-e_j)/\sqrt2$ for the disjoint swaps $ij$ in this band. Define the band matrix
$$
 U=\frac{B+iD}{\Delta}(I-\Pi)+\frac{B-iD}{\Delta}\Pi .
$$
It is unitary on the real line. It is analytic above the line with finite limit at infinity, hence contractive by the maximum principle on scalar matrix elements between unit vectors. Take $V=U_1\cdots U_7$ in table order and $S=VV^{\mathsf T}$. The transpose preserves the operator norm, so the resulting matrix is symmetric, contractive above the line and unitary on it.

| Interval | Swaps | $M_1,M_2,M_3$ | $n$ |
|:---|:---|---:|---:|
| $[-30,-5.80]$ | 03, 24 | 5, 25, 44 | 151 |
| $[-5.80,-0.47]$ | 03, 14 | 3, 23, 41 | 137 |
| $[-0.47,0.19]$ | 03, 24 | 1, 19, 39 | 121 |
| $[0.19,1.04]$ | 04 | 1, 20, 39 | 123 |
| $[1.04,2.68]$ | 04, 13 | 2, 20, 40 | 127 |
| $[2.68,6.11]$ | 04, 23 | 3, 21, 41 | 133 |
| $[6.11,21]$ | 04 | 5, 24, 42 | 145 |

The swaps specify target projections. Actual rational transmissions need not retain the sparse support of the ideal swaps.

## Exact pole locations and multiplicities

Zeros of $B\pm iD$ solve $R=(-1\mp i)/\sqrt2$. Since each factor of $R$ has modulus below one for $\Re u>0$ and above one for $\Re u<0$, the roots have purely imaginary $u$. The real fractional linear change of variable preserves the half-planes. On $u=-it$, $t>0$, the value of $R$ is $\exp(-i\Phi(t))$ where
$$
 \Phi(t)=\sum_{k=1}^3\sum_{j=-M_k}^{M_k}2\arctan(2^j/t).
$$
It decreases strictly with nonzero derivative from $n\pi$ to zero. Therefore the lower half-plane has $(n+1)/2$ simple zeros of $B+iD$ and $(n-1)/2$ of $B-iD$, using phases $3\pi/4$ and $5\pi/4$ modulo $2\pi$ respectively. They map to the open lower semicircle with diameter $[l,r]$. Different bands have disjoint open semicircles.

At a lower zero of $B+iD$, the determinant of $U$ has pole order $k=\operatorname{rank}\Pi$. At a lower zero of $B-iD$ it has pole order $5-k$. Other bands have no zeros or poles there. Thus $\det S=(\det V)^2$ has total pole count $5n+2k-5$ from this band, and all $n$ pole locations occur in the matrix. Summing gives the claimed counts.

# A uniform bound on all seven equations and power

For real $x$, divide the band matrix by its unimodular common scalar $(B+iD)/\Delta$. This leaves $I-\Pi+h\Pi$ with
$$
 h=\frac{1+\sqrt2 R-i}{1+\sqrt2 R+i} .
$$
The ideal half-swap uses $h_0=-i$ inside the band and $h_0=1$ outside. At almost every energy at most one ideal half-swap is active, so the ideal product and its transpose give the required permutation. The omitted scalar phases do not affect probabilities.

For $t=|u|$ put $\eta(t)=|R(t)|$. The single-band operator error $\tau=|h-h_0|$ satisfies
$$
 \tau^2\le4\eta(t)^2 .
$$
Inside the band use $|h+i|^2=4R^2/[(1+\sqrt2 R)^2+1]$. Outside use $|h-1|^2=4/[(1+\sqrt2 R)^2+1]$, the identity $|R(-t)|=1/\eta(t)$ and $(1+\sqrt2 R)^2+1-R^2=(R+\sqrt2)^2$. Removable exceptional points can be handled by continuity.

Telescoping unitary products bounds the full operator error after phase removal by $2\sum_{i=1}^7\tau_i$. In a row with ideal destination $j$, the total probability outside column $j$ is at most its square, bounded by $28\sum_i\tau_i^2$. The change of the corresponding outgoing current is bounded by this leakage times the occupation range.

Use the closed sup-norm state box of radius $r_0=10^{-6}$ about $y_c$. Throughout it $1<v<2$, each slope lies in $[1/2,1]$, and all absolute intercepts are below 2. The occupation range is bounded by $\min(1,e^{2-|x|/2})$. Thus the absolute errors for each component of $G$ and for $P$ are at most
$$
 112\sum_{i=1}^7\int_{\mathbb R}
 W(x)\eta_i(|u_i(x)|)^2\,dx,\qquad
 W(x)=(4+|x|)\min(1,e^{2-|x|/2}). \tag{1}
$$
We have $\sup W=8$ and $\int W=88$.

## Dyadic shells

The symmetric index sets imply $\eta(t)=\eta(1/t)$. For each integer $s\ge0$ take the shell
$$
 2^s\le\max(|u|,|u|^{-1})\le2^{s+1}.
$$
Its $W$ mass is at most 88. For $s\ge1$ it is also at most
$$
 32 w\left(\frac1{2^s-1}-\frac1{2^{s+1}-1}\right).
$$
In fact inside or outside the nearer endpoint, distance from that endpoint equals $w/(T+1)$ or $w/(T-1)$ respectively for $T=\max(|u|,|u|^{-1})$. The outer interval is longer. Use two sides of each of two endpoints and the bound 8. The shells from 60 onward together have mass at most $32w/(2^{60}-1)$.

To bound one chain $-M\le j\le M$ on $2^s\le t\le2^{s+1}$, pair $j\le s$ with $2s+1-j$ whenever the latter belongs to the chain. This uses every index above $s$. The product of the two absolute factors is at most
$$
 \left(\frac{2^{s-j}\sqrt2-1}{2^{s-j}\sqrt2+1}\right)^2.
$$
Indeed the log of a factor is $\log\tanh(|\log t-j\log2|/2)$, concave on either side of its zero factor. The sum is symmetric and concave between the two logarithmic nodes and has its maximum at their midpoint. An unpaired index below or equal to $s$ contributes at most $(2^{s+1-j}-1)/(2^{s+1-j}+1)$.

The checker replaces $\sqrt2$ by $1.414214$ in these increasing bounds, rounds products upward to $10^{-30}$ and uses rational shell masses. Beyond shell 59 it only uses $\eta\le1$. It gives a bound below $3.815\cdot10^{-8}$ in (1). Use $\epsilon=4\cdot10^{-8}$ below.

# Exact state adjustment

From the [network certificate](../2026-12-19-networks/circuit.py), rechecked here with $J=G_0'(y_c)$ and its rational approximate inverse $A$,
$$
 \|A\|_\infty<17,\quad \|I-AJ\|_\infty<0.1,\quad
 \|A G_0(y_c)\|_\infty<5\cdot10^{-16},\quad
 P_0(y_c)>0.3753190017 .
$$
The bound on the third quantity follows from that on $\|A\|_\infty\|G_0(y_c)\|_\infty$ in the network proof. The power gradient has one-norm below 16 at the center. For this last check, write $H$ for the hot occupation integrated on $[-30,21]$, $C$ for cold on $[0.19,21]$ and $B_3$ for probe 3 on $[-30,0.19]$. With $D_{i,j}$ the integral of $x^j g(z_i)$ over the corresponding interval, the only potentially nonzero entries, ordered as $v,a_3,b_3$, are
$$
 H-C-B_3+v(D_{C,0}-D_{H,0}),\qquad vD_{3,0},\qquad vD_{3,1}.
$$

For each ideal residual and the ideal power the sum of absolute Hessian entries is below 11,000 throughout the larger state box. To see this, put $u_0=1+|x|$. The one-norm of the logit gradient is at most $u_0$, and $|F'|,|F''|\le g$. Differentiating the affine weights of the moments gives as a common integrand bound
$$
 \sum_i (u_0^3+3u_0^2+4u_0)g(z_i).
$$
At each energy a port has at most one partner and the heat weight has derivative 2. Now $u_0\le5+2|z_i|$ and $dx/dz_i\le2$. The first three absolute moments of $g$ are bounded by $2,4,12$ respectively from $g(z)\le e^{-|z|}$, with total mass 1. Thus the integrated bound is at most $10(761+3\cdot81+4\cdot9)<11000$.

Consider the continuous map $y\mapsto y-A G_1(y)$. Continuity follows by the same integrable occupation bound used in (1). Its distance from $y_c$ on the box is at most
$$
 5\cdot10^{-16}+0.1r_0+
 17\left(\frac{11000}2 r_0^2+\epsilon\right)<r_0.
$$
This uses Taylor expansion only for the ideal network. Brouwer's theorem gives a fixed point, and $A$ is nonsingular by the inverse check. Hence $G_1=0$ exactly. The power there exceeds
$$
 0.3753190017-16 r_0-\frac{11000}2 r_0^2-\epsilon>0.3753029 .
$$
The slope boxes are disjoint and strictly between $1/2$ and 1. This proves the claim.

The order is a sufficient example, with no minimality assertion. Some poles are very close to the real axis. The proof includes no lower bound on damping, no upper bound on delay and no tolerance to component errors. It concerns an ideal mathematical network and is an AI-assisted proposal for independent review.
