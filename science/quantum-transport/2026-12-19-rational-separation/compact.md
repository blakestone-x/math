---
title: "A reciprocal five-port with 171 distinct poles beats every two-probe engine"
date: "19 December 2026"
geometry: margin=0.90in
fontsize: 11pt
---

**Proposed computer-assisted theorem.** A symmetric rational five-port with one mode per port, three individually balanced Fermi probes and lead temperatures 2 and 1 has
$$
 Q=Q_*,\qquad P>0.3753016,
$$
with 171 distinct poles and 844 determinant poles counted with multiplicity. The scattering matrix is analytic and contractive in the upper half-plane and unitary on the real axis. The three probe temperatures are distinct and strictly between the two lead temperatures. The heat $Q_*\simeq1.520925068455$ is that of the maximum-power direct engine. Power exceeds the [two-probe bound](../2026-12-19-three-probe-separation/separation.md) of $0.37530$, which permits arbitrary measurable reciprocal scattering.

The [seven-band circuit](../2026-12-19-networks/windows.md) supplies the target permutations. Here the power and balances are verified for the actual rational matrix with its overlap and phase interference. No bound on the speed of convergence to ideal swaps is needed. The order is a sufficient budget. We make no claim of minimality or tolerance to pole drift.

# 1. Model and design

Take $k_B=h_{\rm Planck}=1$, $\mu_H=0$, $\mu_C=v$ and use $x=E-2v$ over the real line, as in the seven-band calculation. Label ports $0,1,2,3,4$, with the hot and cold leads first and last. Let $F(z)=(1+e^z)^{-1}$, $g=F(1-F)$, and put
$$
 z_0=v+x/2,\qquad z_i=a_i+b_i x\ \ (1\le i\le3),\qquad z_4=v+x .
$$
For a fixed matrix profile in $x$ write $f_i=F(z_i)$, $T_{ij}=|S_{ij}|^2$ and define
$$
 j_i=\sum_jT_{ij}(f_i-f_j),\quad N_i=\int j_i,\quad W_i=\int x j_i,\quad
 P=vN_0,\quad Q=2vN_0+W_0.
$$
The exact state is the solution near the decimal center given below, enforcing $Q=Q_*$ and $N_i=W_i=0$ for the three probes. The final matrix profile in physical energy is translated by the resulting $2v$.

## Elementary rational matrices

For each interval $[l,r]$ in the table let $u=\kappa(x-l)/(r-x)$. Form the real rational function
$$
 R=\frac{N}{D}=\prod_{j=-m}^m\frac{u-q^j}{u+q^j},
 \quad B=D+cN,\qquad \Delta\Delta^\#= B^2+D^2 .
$$
Clear $r-x$ in each factor to obtain real polynomials $N,D$. Their finite and projective roots are disjoint since the real fractional linear map sends their respective roots to positive and negative numbers. Here $\Delta^\#(x)=\overline{\Delta(\bar x)}$. Choose all lower half-plane roots for the spectral factor $\Delta$, with positive leading coefficient. It has degree $n=2m+1$ since $B^2+D^2$ has degree $2n$, no real zero and positive leading coefficient.

The table lists one or two disjoint pairs for each interval. Let $\Pi$ project orthogonally onto the span of the corresponding $(e_i-e_j)/\sqrt2$. Put
$$
 U=\frac{B+iD}{\Delta}(I-\Pi)+\frac{B-iD}{\Delta}\Pi,\qquad
 V=U_1\cdots U_7,\qquad S=VV^{\mathsf T}.
$$
Take the product in table order. Each $U$ is unitary on the real line, rational and analytic above it, and has a finite limit at infinity. Applying the maximum principle to scalar matrix elements between unit vectors gives contractivity above the line. Transposition preserves the operator norm, proving the stated properties for $S$.

| Interval | Pairs | $m$ | $q$ | $c$ | $\kappa$ |
|:---|:---|---:|---:|---:|---:|
| $[-30,-5.80]$ | 03, 24 | 8 | 1.85 | 0.5 | 1/32 |
| $[-5.80,-0.47]$ | 03, 14 | 13 | 2 | 1.25 | 1/2 |
| $[-0.47,0.19]$ | 03, 24 | 11 | 2.1 | 2 | 1 |
| $[0.19,1.04]$ | 04 | 13 | 2 | 2 | 3/4 |
| $[1.04,2.68]$ | 04, 13 | 14 | 2 | 3 | 5/4 |
| $[2.68,6.11]$ | 04, 23 | 14 | 2 | 2.5 | 3 |
| $[6.11,21]$ | 04 | 9 | 1.85 | 1.5 | 128 |

All constants are exact rationals. Every matrix factor is evaluated at every energy. The interval and pair labels define the rational functions, without restricting the transmissions to those intervals or pairs.

## Exact pole count

For $c=\sqrt2$, roots of $B\pm iD=0$ have $R=-(1\pm i)/\sqrt2$. They have purely imaginary $u$ since the factors of $R$ all have modulus below one when $\Re u>0$ and above one when $\Re u<0$. With $u=-it$ and $t>0$ the phase of $R$ is minus
$$
 \Phi(t)=\sum_{j=-m}^m 2\arctan(q^j/t).
$$
This decreases strictly from $n\pi$ to zero. The lower half-plane contains $(n+1)/2$ roots of $B+iD$ and $(n-1)/2$ roots of $B-iD$, from phases $3\pi/4$ and $5\pi/4$ modulo $2\pi$ respectively. The fractional linear map preserves half-planes. Varying $c$ continuously to its table value cannot change either count with multiplicity. No root can cross the real line or infinity since $N,D$ have no common projective root.

To verify distinctness the checker forms the product of the seven $B^2+D^2$ after clearing all denominators and reducing coefficients modulo the prime $1000003$. It checks degree 342 and constant greatest common divisor with its formal derivative. Hence the original product is square-free. Each lower root belongs to exactly one band. At a lower root of $B+iD$ the determinant of that $U$ has pole order $k=\operatorname{rank}\Pi$. At a lower root of $B-iD$ its order is $5-k$. No other band cancels it. Thus $\det S=(\det V)^2$ has degree contribution $5n+2k-5$ in poles from that band. Every lower root occurs in the matrix. Summing gives 171 distinct poles and determinant degree 844.

# 2. Verified integration of the complete five-port

Remove each scalar phase $(B+iD)/\Delta$ along the real line. The normalized factor is $I+(h-1)\Pi$ with $h=(B-iD)/(B+iD)$. This normalization preserves all probabilities. For quadrature we continue the normalized matrix entries analytically on small disks. For a normalized entry $s_{ij}(z)$ the continuation of its probability is $s_{ij}(z)\overline{s_{ij}(\bar z)}$.

## A disk bound from each real fractional linear factor

Bisect $[-112,112]$ adaptively. On a panel with center $x_0$ and half-width $d$, use a complex disk of radius $t=4d\le1$. For each band, if the center is in its interval set $Y=R$ and otherwise $Y=1/R$. Write $Y$ as a product of real linear fractions $A_j/C_j$ in $x$. At the center suppress the argument of each coefficient and require $|C_j|>t|C_j'|$. Throughout the disk
$$
 \left|\frac{A_j(z)}{C_j(z)}-\frac{A_j}{C_j}\right|
 \le d_j=\frac{t|A'_j C_j-C'_j A_j|}
 {|C_j|(|C_j|-t|C'_j|)} .
$$
An upper bound on $|\Im Y|$ follows by expanding the difference from the real center value,
$$
 |\Im Y|\le
 \prod_j\left(\left|\frac{A_j}{C_j}\right|+d_j\right)-
 \prod_j\left|\frac{A_j}{C_j}\right|.
$$
The checker rounds the first running product up and the second down at scale $10^{12}$. Require the bound to be at most both $1/(2c)$ and $c/4$.

When $Y=R$, write $h=(1+cY-i)/(1+cY+i)$. Because $|\Im(cY)|\le1/2$, the modulus is at most 3 and the denominator is nonzero. When $Y=1/R$, use
$$
 h=\frac{c+(1-i)Y}{c+(1+i)Y}
 =-i\,\frac{Y+c(1+i)/2}{Y+c(1-i)/2}.
$$
Now $|\Im Y|\le c/4$ gives the same conclusion. This also covers a pole of $R$ by cancellation. The normalized band matrices have norm at most 3 on the disk, so each normalized scattering entry has modulus at most $3^{14}$ and each continued probability has modulus at most $3^{28}$.

## Moments and error budget

For each of the ten pairs the checker integrates the eight functions
$$
 T_{ij}(f_i-f_j)x^h,\quad h=0,1,
 \qquad T_{ij}g(z_k)x^h,\quad k=i,j,\quad h=0,1,2 .
$$
Every logit has imaginary part at most one on the disk, so $|F|,|1-F|\le1$. A common modulus bound is $M=2\cdot113^2\cdot3^{28}$. The checker constructs 56 rational nodes on $[-1,1]$ and positive weights by exact integration of the cardinal polynomials. It verifies all polynomial moments through degree 55. The Taylor remainder on a scaled panel is at most $(4/3)M4^{-56}$ by the disk bound. Applying integration and quadrature to that remainder costs at most
$$
 224\cdot(8/3)M4^{-56}<10^{-13}.
$$
On the tails $|x|>112$ each logit has the sign of $x$ and magnitude at least $|x|/2-2$ in the state box below. Real probabilities are at most one. Thus the omitted moments cost at most $2(2\cdot112^2+8\cdot112+16)e^{-54}<10^{-17}$ by direct integration.

At real quadrature nodes the program uses integers at scale $S_0=10^{36}$. The normalized coefficient for a pair update is
$$
 \alpha=(h-1)/2=-i D/(B+iD).
$$
Its real and imaginary parts are each floored once from exact fractions. To right-multiply the running matrix, add $\alpha$ times the difference of columns $i,j$ to column $i$ and subtract it from column $j$. Round each real and imaginary correction down to the grid. Within a band the updated column pairs are disjoint. The coefficient rounding changes the multiplier by operator norm at most $2\sqrt2/S_0$. The update floors cost at most $\sqrt{40}/S_0$ in Frobenius norm. The exact band is unitary and the approximate running matrix has Frobenius norm below 3 by induction, starting at $\sqrt5$. Thus each step adds less than $15/S_0$ to the Frobenius error. The final product with its transpose and the single probability floor cost less than $2000/S_0$ per probability including propagated error.

For logistic values the program uses [the network filter enclosures](../2026-12-19-networks/banks.md), Section 5. The reduced exponential series and seven floored squarings give absolute error at most $2\cdot10^4/S_0$ in each occupation. Real probability and occupation products, density flooring, the 56 weight floors and one final signed-moment floor per panel together cost less than $10^{-20}$ after integration. For instance allow $10^5/S_0$ per unweighted product before multiplying by $x^h$, use weight sum 2 and $|x|^h\le112^2$, and allow $10^5$ panels. The replay uses 1,245 panels. Each of the eight moments per pair is enclosed within $10^{-12}$.

# 3. Exact heat and balances

Take the seven coordinates $(v,a_1,b_1,a_2,b_2,a_3,b_3)$ in that order. The decimal center is

~~~
1.549967071181304
1.311698888156818    0.907401966942994
1.132691068285058    0.822879415294985
1.703900031579190    0.529775612550327
~~~

Use a closed sup-norm box of radius $\rho=2\cdot10^{-9}$. Here $1<v<2$, each absolute intercept is below 2 and the three probe slope intervals are disjoint and inside $(1/2,1)$. Let
$$
 G=(Q-Q_*,N_1,W_1,N_2,W_2,N_3,W_3).
$$
Every transmission is fixed in $x$ when differentiating. The derivative of $F(a+bx)$ in $(a,b)$ is $-g(a+bx)(1,x)$. Both lead intercepts use $v$ and the heat row has the additional derivative $2N_0$. Thus the enclosed moments give $G$ and $J=G'$ at the center.

A uniform bound on each residual's sum of absolute Hessian entries is 11,000. Put $u_0=1+|x|$. Since $|F'|,|F''|\le g$ and each transmission row sums to one, a common integrand bound after the product rule is
$$
 \sum_i (u_0^3+3u_0^2+4u_0)g(z_i).
$$
Indeed the largest affine weight is bounded by $4+|x|$ and has derivative at most 2. Use $u_0\le5+2|z_i|$ and $dx/dz_i\le2$. The density $g$ has mass one, and its first three absolute moments are at most $2,4,12$ since $g(z)\le e^{-|z|}$. Integration therefore gives at most $10(761+3\cdot81+4\cdot9)<11000$. Likewise $\int |j_0|\le\int\min(1,e^{2-|x|/2})=12$, and the power gradient one-norm is below $12+2\cdot10\cdot9<200$.

For a rational approximate inverse $A$ the checker verifies
$$
 \|A\|_\infty<18,\qquad
 \|I-AJ\|_\infty+11000\rho\|A\|_\infty<1/10,\qquad
 \|A\|_\infty\|G\|_\infty<\rho/2
$$
at the center. Hence $A$ is nonsingular and $y\mapsto y-A G(y)$ contracts the box into itself. Its fixed point enforces all seven equations exactly. Subtracting $200\rho$ from the center power enclosure gives $P>0.3753016$. The final shift of the energy origin by $2v$ preserves the pole counts and passivity.

# 4. Independent numerical check

The optional [five-port reconstruction](port_check.py) continues the lower roots from $c=\sqrt2$ to the design values and forms the complex spectral factors explicitly. Two Gauss–Legendre calculations give power near $0.37530205867$. The smallest reconstructed pole damping is approximately $1.36\cdot10^{-5}$ in the chosen units. These floating-point diagnostics are separate from the proof.

The calculation permits arbitrarily accurate placement of resonances and adjustment of the bias and probe states. It gives no laboratory performance, stability or manufacturing tolerance. This AI-assisted model result is proposed for independent review.
