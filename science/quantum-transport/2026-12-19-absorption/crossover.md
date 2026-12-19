---
title: "Two thresholds for the same transmitted amplitudes"
subtitle: "A continuous reciprocal interpolation between reflection and absorption"
date: "19 December 2026"
geometry: margin=0.86in
fontsize: 11pt
---

**Proposed computer-assisted theorem.** Fix the bias, thermal conductances, six complex off-diagonal visible amplitudes and full scattering determinant of rows 2 and 3 of the [absorption study](absorption.md). Keep $p=.005$ of the incident probability outside those visible transmission paths at every energy. We construct a continuous family of symmetric rational devices that sends a fraction $\alpha$ of each visible input to the common cold reservoir's auxiliary channels and reflects $p-\alpha$ back to its sender, for every $0\le\alpha\le p$.

There is a single balanced branch in the state box specified below. Its gross power and hot heat obey
$$
  -4.80<P'(\alpha)<-4.70,\qquad 7<Q'(\alpha)<7.23,\qquad
  0<Q(\alpha)<1.51783<Q_* .
$$
There are two distinct thresholds. In each comparison the proposed engine wins strictly below the threshold and loses strictly above it.

| Direct comparator | Lower bound on threshold | Upper bound on threshold |
|:---|---:|---:|
| Unrestricted direct maximum $P_*$ at budget $Q_*$ | .00471430 | .00471436 |
| Best direct power at the actual heat $Q(\alpha)$ | .00471548 | .00471555 |

The second comparison applies both at exact heat equality and under the smaller cap. For instance a measured hot reflection probability $.00028510$ with absolute uncertainty $.00000050$ places this family strictly between the thresholds. It loses to the unrestricted direct maximum and beats every direct engine at its own heat. This statement assumes the stated family, including the calibrated total $p$. The thresholds refer to fractions of incident power, with no additional external costs.

## 1. A family of passive completions

Use the notation of sections 1–3 of the absorption study. In particular $v=1.538$, $s=1-p$, the three thermal conductances are .025, $x=E-2v$, and the lossless forward matrix $U$ uses the three pole triples common to rows 2 and 3. For $r=(p-\alpha)/(1-\alpha)$ put
$$
 C_r=\begin{pmatrix}
 \sqrt r Z&\sqrt{1-r}\,I_2\\
 \sqrt{1-r}\,I_2&-\sqrt r Z
 \end{pmatrix},\qquad Z=\operatorname{diag}(1,-1).
$$
With visible ports first in order $H,A,B,C$, followed by four cold auxiliary channels, take
$$
 L=\operatorname{diag}(I_2,U,I_4),\qquad
 S_\alpha=L\begin{pmatrix}
 \sqrt{1-\alpha}\, C_r&\sqrt\alpha I_4\\
 \sqrt\alpha I_4&-\sqrt{1-\alpha}\,C_r
 \end{pmatrix}L^\top .
$$
The middle matrix is a real symmetric orthogonal involution because $C_r$ is one. Its determinant is one by diagonalizing $C_r$ and evaluating the four two-dimensional blocks. Thus $S_\alpha$ is symmetric, unitary on the real axis, analytic and contractive above it, and has determinant $(\det U)^2$ for every $\alpha$. It attains the minimum determinant degree six proved by the two-by-two minor in the absorption study.

The identity $UZU^\top=-uwZ$ from that study makes each within-side visible block diagonal with reflection probability $p-\alpha$. The visible forward block is $\sqrt s\,U$. Each visible input deposits probability $\alpha$ in the four auxiliary outputs. At positive $\alpha$ the visible defect Gram matrix is $\alpha I_4$, requiring all four auxiliary modes for this visible law. At zero the auxiliary block decouples. The hidden amplitudes at the endpoints need not coincide with a particular auxiliary basis choice in the earlier constructions. The common occupation makes the grouped currents identical to those in the earlier rows.

Put $a=s|U_{11}|^2$, $d_1=s|U_{12}|^2$. Grouping the cold modes gives the electronic probabilities on $HB,HC,AB,AC,BC,HA$ in that order,
$$
       (a,\ s-a+\alpha,\ d_1,\ s-d_1+\alpha,\ \alpha,\ 0).           \tag{1}
$$
All changes are constant in energy. This makes a proof of strict monotonicity possible even through the readjustment of both floating states.

## 2. The exact parameter derivative

Let $y=(-a_A,-b_A,-a_B,-b_B)$ and $F=(I_A,J_A-2vI_A,I_B,J_B-2vI_B)^\top$ as in the earlier proof. For each probe write its two entries of $y$ as $(\theta,w)$, so $T=-1/w$ and $\mu=2v+T\theta$. Write $c=\pi^2/6$. At a fixed state the derivative in $\alpha$ of the corresponding two balance components is
$$
 G_i=\begin{pmatrix}
 v+T\theta\\
 (T^2\theta^2-v^2)/2+c(T^2-1)
 \end{pmatrix},\qquad
 D_yG_i\big|_{i}=\begin{pmatrix}
 T&T^2\theta\\
 T^2\theta&T^3(\theta^2+2c)
 \end{pmatrix}.                                                     \tag{2}
$$
The columns for the other probe vanish. These follow from the full-line Fermi moments of the constant added transmission in (1). They are the particle increment $\mu-v$ and the energy increment $(\mu^2-v^2)/2+c(T^2-1)$ after subtracting $2v$ times the particle increment. The raw hot outputs $P=v I_H$ and $Q=J_H$ have respective partial derivatives $-v^2$ and $3c-v^2/2$.

Use the six rows $Y_i$ of row 3 of [the input table](data.json). Define $R$ by
$$
 R_i=Y_i F\quad(1\le i\le4),\qquad
 R_5=P+Y_5F,\qquad R_6=Q+Y_6F .
$$
Write $R^{(4)}$ for the first four components. We enclose
$$
 R(y,\alpha)=R(y,0)+\alpha\,B(y),\qquad B=\partial_\alpha R
$$
using (2) and the raw hot derivatives. Each individual component in (2) is monotone separately in $\theta<0$, $T>1$ and $c>0$. For $c$ the checker uses Machin's formula for $\pi$ and successive alternating arctangent sums of lengths 12 and 13. Take separate scalar extrema at the corners before multiplying by signed rows.

## 3. Common branch and derivative bounds

The larger state box has center and component radii
$$
 \begin{aligned}
 y_c&=(-1.21642,-.85872,-1.68215,-.53036),\\
 h&=(.0013,.0007,.0014,.0008).
 \end{aligned}
$$
It contains both endpoint boxes from the absorption study. Use $\|u\|_h=\max_j|u_j|/h_j$ and the parameter interval $[0,.005]$. A second box used only for the threshold comparisons has
$$
 \begin{aligned}
 y_c&=(-1.21712311,-.85903219,-1.68141188,-.53070068),\\
 h_j&=.0000004,\qquad \alpha\in[.00471430,.00471555].
 \end{aligned}
$$
It lies inside the first.

For either box, the [checker](crossover.py) encloses the six values $R(y_c,0)$ and the matrix
$$
 A(y,\alpha)=D_y R(y,\alpha)-\begin{pmatrix}I_4\\0_{2\times4}\end{pmatrix}
$$
throughout the box. At $\alpha=0$ it uses the reflected row's integrated moments, with no fabrication or noise perturbations. The cuts, signed cell estimates, thermal derivatives, quadrature rules and tail charges are exactly those in section 6 of the absorption study, recomputed at the new center. In particular the derivative variation on a cell of maximum absolute energy $X$ uses the density factor $z/(1-z/2)$ with $z=h_{2i-1}+Xh_{2i}<1$. The variation multiplies the absolute signed moment plus its integration error, since the weight has fixed sign between cuts. For nonzero $\alpha$ add $\alpha D_y B$ from (2), taking both endpoint products with the interval for $\alpha$.

Let $d_i=\sum_j h_j\sup|A_{ij}|$ using these enclosures. The checks on each box give
$$
 \kappa=\max_{i\le4}d_i/h_i<.04,\qquad
 \max_{i\le4}\frac{\sup_\alpha |R_i(y_c,\alpha)|+d_i}{h_i}<.8 .
$$
Thus $y\mapsto y-R^{(4)}(y,\alpha)$ contracts the closed box strictly inside itself. Its fixed point solves the original balances since $D_y R^{(4)}$ is invertible and factors through the square matrix of the first four price rows. The implicit function theorem gives a smooth balanced branch $y(\alpha)$, the same in both boxes on the smaller interval. No global uniqueness of equilibria outside the larger box is asserted.

For this branch,
$$
 \|y'(\alpha)\|_h\le
 M=\frac{\max_{i\le4}\sup |B_i|/h_i}{1-\kappa}.
$$
Indeed differentiating $R^{(4)}=0$ gives the estimate by the inverse norm bound. For $i=5,6$ the desired total derivative belongs to the range enclosure of $B_i$ enlarged by $\pm M d_i$. In the larger box $M<300$. The rational tests give the derivative bounds in the theorem. At a specified $\alpha$ the outputs are enclosed by $R_i(y_c,0)+\alpha B_i(y_c)$ enlarged by $\pm d_i$. The upper bound for heat follows from monotonicity and the endpoint at $\alpha=.005$.

## 4. The two power comparisons

For the fixed comparison, evaluating the smaller box at $.00471430$ and $.00471436$ gives opposite strict signs of $P-P_*$. Strict decrease proves the first threshold.

Let $D(q)$ be the supremum of direct elastic power for a heat cap $q>0$. All five cold modes may be used. The single hot mode reduces them to an aggregate transmission in $[0,1]$, and every such transmission is achievable by coupling to one cold mode. For $q_1<q_2$, scaling the aggregate probability gives
$$
 (q_1/q_2)D(q_2)\le D(q_1)\le D(q_2).
$$
Hence $D$ is continuous and nondecreasing. For $q\le Q_*$ the same supremum holds at exact heat $q$. To see this put
$$
 f(u)=\frac{1}{1+e^u},\quad L_0(u)=\log(1+e^{-u}),\quad
 H_0(u)=\int_u^\infty L_0(t)\,dt .
$$
The direct step at nonnegative bias $u$ gives power $uL_0(u)$ and heat $q_s(u)=2uL_0(u)+3H_0(u)$, with $q_s'(u)=-L_0(u)-2uf(u)<0$. If this step gives at least $q$, mix any slack transmission at that bias with the step until the heat equals $q$, without decreasing power. If the step gives less than $q$, lower the bias to the unique value with $q_s=q$. This stays at or above the maximum-power bias and increases step power. Particle-hole reflection covers negative bias. Thus $P(\alpha)-D(Q(\alpha))$ is continuous and strictly decreasing.

For the lower end of the second threshold bracket use the [direct heat price argument](../2026-12-19-loss/tighter.md) with $\lambda=.00211$. At $u\le1$ direct power is at most $L_0(1)$ by monotonicity on that interval. For $u\ge1$, maximizing $P-\lambda Q$ pointwise gives transmission on $0<E-2u<(1/\lambda-2)u$. Extending this integral to infinity and bounding the removed negative tail gives
$$
 P-\lambda Q\le (1-2\lambda)uL_0(u)-3\lambda H_0(u)+4\lambda e^{-u/(2\lambda)} .
$$
Indeed $f_H-f_C\le e^{-u-(E-2u)/2}$ on the omitted tail. The exponential is below $10^{-13}$ by $1/(2\lambda)>30$. The derivative of the first two terms is $(1+\lambda)L_0-(1-2\lambda)uf$. It changes sign once since $L_0/f$ is strictly decreasing. The checker brackets the zero in $[1,2]$ by 50 rational sign bisections. At $\alpha=.00471548$ this gives a direct upper bound below the certified lower power of the proposed engine. At $\alpha=.00471555$ the direct step at $u=1.150977$ has strictly less heat and strictly more power. This proves the second threshold.

Run **python3 -B crossover.py** beside the original absorption checker and its input table, with the same dependencies. The [output](crossover.txt) reports rounded diagnostics. The comparisons use rational bounds. This is an AI-assisted proof proposal for independent review.
