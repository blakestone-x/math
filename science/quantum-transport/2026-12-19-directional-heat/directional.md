---
title: "A strict directional advantage with two floating probes at matched heat"
date: "19 December 2026"
geometry: margin=0.85in
fontsize: 11pt
---

**Computer-assisted result.** With a single mode in each lead and in each of two Fermi probes, allowing directional scattering increases the best matched-heat power. A piecewise permutation attains a power $P_{\rm d}$ with
$$
              0.37428424456118044<P_{\rm d}<0.37428424456118045.
$$
This is more than $1.0539\%$ above the [global reciprocal maximum](../2026-12-19-two-probe-optimum/optimum.md) of $0.37038077406153\ldots$. A passive rational unitary with the same four ports can approach $P_{\rm d}$ with both balances exact on both probes and exact heat $Q_*$. The directional value is locally optimal among **all** measurable doubly stochastic probability matrices. We do not establish global optimality among directional devices.

## 1. Conventions and a short strict comparison

Use $k_B=h_{\rm Planck}=1$, $T_H=2,\ T_C=1$, $\mu_H=0,\ \mu_C=v>0$ and $x=E-2v$. In the order $H,A,B,C$, write
$$
 z=(v+x/2,\ a+bx,\ d+ex,\ v+x),\qquad
 f_i=F(z_i),\qquad F(u)=\frac1{1+\exp u}.
$$
Here $y=(v,a,b,d,e)$ with $b,e>0$. The matrix $\tau$ is doubly stochastic, with $\tau_{ij}$ the probability from column $j$ into row $i$. The outgoing particle-current densities, power and hot heat are
$$
 j_i=f_i-\sum_j\tau_{ij}f_j,\qquad
 P=v\int j_H,\qquad Q=\int(2v+x)j_H.
$$
Integrate over the whole line in $dx$. Require $\int(1,x)j_i=0$ at $A,B$. The heat cap is $Q\le Q_*$, where $Q_*$ is the heat of the direct maximum-power engine in the [reciprocal local proof](../2026-12-19-local/frontier.md). Our constructions have equality.

For $k=(A,B,C,D,\lambda)$ with $\lambda\ge0$ use prices
$$
      p=(v-\lambda(2v+x),A+Bx,C+Dx,0).
$$
The letters naming terminals are distinct from the scalar coefficients in this formula. The integrated priced objective $\int\sum_i p_i j_i$ equals $P-\lambda Q$ at balance.

Even without the new numerical root, a three-cycle on one short interval suffices for a strict improvement. Freeze the state and prices of the reciprocal maximizer. At $x=1/2$ it swaps the leads and reflects both probes. Keep the hot row unchanged and send the hot input into $A$, and the $A$ input into $C$, leaving $B$ alone. This changes the priced density by
$$
                       p_A(f_A-f_H)>0 .
$$
Indeed $p_A>0$ and $a+b/2<v+1/4$ by the [reciprocal root enclosure](../2026-12-19-local/root.txt). Use this change on $[1/2,1/2+\eta]$. Its priced gain is positive to first order in $\eta$. By the [five-jump inverse](../2026-12-19-heat-cost/balance.md), displacements $O(\eta)$ of five old boundaries restore the four probe moments and heat exactly. These remote displacements cost $O(\eta^2)$ in priced objective since the two neighboring rewards agree at every nominal boundary. The net gain therefore survives at exact balance, where it is a power gain. This argument keeps all five physical state parameters of the reciprocal maximum unchanged.

## 2. Optimizing the directional assignment

For each energy sort the four rows by increasing $p_i$, and the four columns by increasing $z_i$. Match like ranks, writing $\sigma(i)$ for the assigned column at row $i$. This minimizes $\sum p_i f_{\sigma(i)}$ by rearrangement, since occupations decrease with logit. By the Birkhoff theorem it also minimizes the corresponding linear functional over doubly stochastic matrices. It is unique when all ranks on both sides are strict. Hence at any feasible state
$$
       P\le L(y,k)=\lambda Q_*+\int\sum_i p_i(f_i-f_{\sigma(i)})\,dx .
$$
There are at most twelve moving cuts since every rank changes only at a pairwise affine crossing. The assignment is a permutation, hence physically unitary.

The [certified root](stationary.txt) gives ten decimal centers. The exact point $(y_*,k_*)$ is the unique zero of $\nabla L$ within $10^{-22}$ of these centers in each coordinate. Its approximate values are
$$
 \begin{aligned}
 y_*&=(1.533815848,1.228236773,.874634851,1.683161093,.528975237),\\
 k_*&=(.189255589,.072959826,1.145330942,-.102047576,.067127675).
 \end{aligned}
$$
The assignment on each interval is recorded as a word of four incoming columns, in row order $H,A,B,C$. For example BHCA means that $H$ receives $B$, $A$ receives $H$, $B$ receives $C$ and $C$ receives $A$. Use the exact crossings of the sorted lists. The displayed cuts are rounded.

| Left endpoint in $x$ | Incoming columns |
|---:|:---:|
| $-\infty$ | BCHA |
| $-5.22801937$ | HCBA |
| $-5.15423725$ | BCHA |
| $-2.59396985$ | BAHC |
| $-2.43751215$ | BCHA |
| $0$ | BHCA |
| $0.31706453$ | CHBA |
| $0.81567178$ | CABH |
| $1.31610492$ | CBAH |
| $5.46305665$ | CABH |
| $8.12804335$ | ACBH |
| $11.22349968$ | ACHB |
| $19.78160086$ | BCHA |

At this point all six price and six logit crossings are simple and distinct, so $L$ is smooth in a neighborhood. Motion of cuts gives zero net first derivative contribution by equality of adjacent rewards. Therefore
$$
    \nabla_k L=\left(\int j_A,\int xj_A,\int j_B,\int xj_B,Q_*-Q\right).
$$
Its vanishing proves exact feasibility. Then $L=P_{\rm d}$ at the root.

## 3. Exact verification of the derivatives

The [checker](verify.py) imports the arithmetic and benchmark functions of [the reciprocal checker](../2026-12-19-local/certify.py). The latter paper gives the primitive identities and their directed error bounds. All interval bounds use integers at scale $10^{38}$. Print formatting plays no role in the tests.

For each parameter box the routine **assignment** encloses all twelve crossings by direct interval division. It uses the identity $z_H=z_C$ at zero. Between successive enclosed cuts it verifies the two sorted orders strictly at one common interior point. On each exterior interval it uses a point one unit beyond the outermost enclosure. This certifies every permutation throughout the box.

For each matched row $i$ and column $h=\sigma(i)$ write $p=p_h-p_i$ and $z=z_h$. The corresponding integrand after regrouping by column is
$$
                    p\,(F(z)-\mathbf1_{x<0}).
$$
The subtraction cancels in the column sum. Holding all endpoints fixed, the gradient in a parameter direction $j$ is
$$
    p_j(F(z)-\mathbf1_{x<0})-p\,g(z)z_j,\qquad g=-F'.
$$
Here subscripts on scalar functions denote parameter derivatives. The mixed derivative in directions $j,l$ is
$$
 p_{jl}(F(z)-\mathbf1_{x<0})
  -(p_j z_l+p_l z_j)g(z)+p F''(z)z_j z_l .
$$
The only nonzero second derivative of an individual price is $\partial_v\partial_\lambda p_H=-2$ and its transpose. Thus the fixed-interval integrals require precisely moments through orders one, two and three of the centered occupation, $g$ and $F''$. The imported **endpoint** computes their primitives, including both infinities. The extra case at $x=0$ in **end** uses the continuous right-hand values. All terminal slopes are strictly positive throughout the verification. Exponential tails give integrable bounds for all these derivatives.

For the remaining Hessian terms let $r$ be the left reward minus the right reward at a switching point $X$. At a simple cut $r_x(X)<0$. Differentiating $r(X)=0$ in parameters gives the boundary correction $\nabla r\,\nabla r^\top/|r_x|$ with gradients at fixed energy. At a price crossing of rows $i,j$, let $h,l$ be their two assigned columns on the left. The correction is
$$
 \frac{|f_h-f_l|}{|p_i'-p_j'|}\,
      \nabla(p_i-p_j)\nabla(p_i-p_j)^\top .
$$
At a logit crossing of columns $h,l$, let $i,j$ be their assigned rows on the left. The correction is
$$
 \frac{|p_i-p_j|\,g(z_h)}{|z_h'-z_l'|}\,
     \nabla(z_h-z_l)\nabla(z_h-z_l)^\top .
$$
Primes here denote energy derivatives. These formulas follow by factoring $r$ as a price difference times an occupation difference, up to sign. They include the fixed crossing at zero whose gradient factor vanishes.

Write $X_c$ for the decimal point, $B$ for its radius-$10^{-22}$ cube, and $M$ for the exact inverse of the midpoint of the interval Hessian at $X_c$. Integer comparisons verify
$$
 \sup_B\|I-M L''\|_\infty<1/100,\qquad
 \|M\nabla L(X_c)\|_\infty<10^{-24}.
$$
The matrix norm is the maximum absolute row sum. Thus $X\mapsto X-M\nabla L(X)$ contracts $B$ into itself, giving the required zero. Evaluation on the full cube certifies the power interval in the statement.

## 4. Strict local optimality

Allow arbitrary measurable directional transmissions with doubly stochastic probabilities. In the five state variables the following holds on the specified cube.
$$
     P\le P_{\rm d}-0.02\,\|y-y_*\|_2^2
          \qquad(\|y-y_*\|_\infty\le5\cdot10^{-6}).
$$
Use the [decimal price matrix](prices.txt) $K$ as exact rational entries and take $k=k_*+K(y-y_*)$. Expand the root box by the cube radius in the state coordinates, and in each price coordinate by that radius times the absolute row sum of $K$. The same sorting tests work on this larger box and the heat price stays positive.

With $T=(I_5,K^\top)^\top$, the Hessian of this upper bound is $A=T^\top L'' T$. Given its interval enclosure, take the hull of each transposed pair of entries. For each of the sixteen sign choices $s$ up to common reversal, let $A^s$ use the upper endpoint wherever $s_i s_j>0$ and the lower endpoint elsewhere. Then $u^\top A u\le u^\top A^s u$ for all vectors $u$ with that sign choice. The checker verifies positive symmetric elimination pivots for each $-A^s-0.04 I_5$ by exact fractions. The local claim follows by integrating the second derivative along segments from the stationary state. At $y_*$ the strict sorting off finitely many energies forces the stated probabilities for equality almost everywhere.

## 5. Passive rational realization

For fixed $y_*$ the ideal vector of four balance errors and heat error is $\nabla_k L$. Its derivative $L_{kk}''$ at $k_*$ is positive definite, verified on the root box by the same sign test applied to $-L_{kk}''$ with zero margin. Therefore the five prices can serve as routing controls. Work on a sufficiently small closed parameter ball, with the sorted order of cuts unchanged.

Decompose each interval permutation as an ordered product of transpositions. For each factor let $q_n$ be the order-$n$ Fejér mean of the interval indicator on the circle $(x-i)/(x+i)$. Use for its transposition matrix $J$ the gate
$$
 \left[I+\left(\frac{1+iq_n}{1-iq_n}-1\right)(I-J)/2\right]^2 .
$$
This is a rational unitary on the real line and gives $I,J$ for controls zero and one respectively. Multiply all gates in the required order. Each control belongs to $[0,1]$, varies continuously with endpoints and converges to its target in local $L^1$ uniformly over the ball. Indeed translation through angle $u$ changes the indicator in circle $L^1$ by $O(|u|)$ uniformly, the Fejér kernel concentrates at zero, and the change of variable has bounded inverse derivative on compact real intervals. Thus the product probabilities converge in the same sense by a finite telescoping sum. Multiply the whole matrix by scalar factors $(x-z)/(x-\bar z)$ for every upper half-plane pole $z$ with the maximum multiplicity over the entries. This cancels those poles, preserving all real probabilities. The maximum principle applied between unit vectors gives contractivity in the open upper half-plane, since each matrix has a finite unitary limit at infinity.

The moment and power maps of these matrices converge uniformly on the ball to the ideal maps by the compact estimates and exponential occupation tails. Probabilities are continuous in the controls regardless of the pole cancellation. Use the ideal moment vector as local coordinates on a small closed ball about zero. In these coordinates the exact rational-device equations are $u+e_n(u)=0$ with continuous errors converging uniformly to zero. Brouwer applied to $-e_n$ yields a zero tending to zero. This proves approach to $P_{\rm d}$ with exact heat and balances. The argument gives no useful bound on the needed rational degree.

This is an AI-assisted research proposal for independent review.
