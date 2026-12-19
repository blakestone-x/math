---
title: "Strict local optimality at matched heat with two balanced probes"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
---

The optimal routing in the neighborhood studied here returns to the contact pairing at high energy. The gain over the earlier return-band construction is small. The main advance is a matching upper bound with all five state parameters free and no restriction on how the reciprocal transmissions vary with energy.

The companion paper *A larger neighborhood from joint curvature* independently verifies the root and enlarges the certified radius tenfold.

# Statement

Use $h=k_B=1$, one mode each at $H,A,B,C$, $T_H=2$, $T_C=1$, $\mu_H=0$, $\mu_C=v>0$. Write $x=E-2v$, $F(u)=1/(1+\exp u)$ and $f_i=F(\alpha_i+\beta_i x)$, where

$$
y=(v,a,b,d,e),\qquad \alpha=(v,a,d,v),\qquad \beta=(1/2,b,e,1).
$$

Require $b,e>0$. For $i\ne j$ take measurable reciprocal transmissions $T_{ij}=T_{ji}\ge 0$ with $\sum_{j\ne i} T_{ij}\le1$ at each terminal. Reflect unused capacity, so $T_{ii}=1-\sum_{j\ne i}T_{ij}$. Define $j_i=\sum_j T_{ij}(f_i-f_j)$ and require $\int (1,x)j_i\,dx=0$ at $i=A,B$. The hot particle current $I=\int j_H$ gives power $P=vI$ with heat $Q=\int (2v+x) j_H\,dx\le Q_*$. There are no heat leaks. All integrals use the full line.

The direct elastic engine reaches maximum power $P_*=u\log(1+\exp(-u))$ at the positive solution of $\log(1+\exp(-u))=u F(u)$, with $Q_*=2P_*-3\operatorname{Li}_2(-\exp(-u))$. These formulas follow by opening the favorable half line $x>0$ and integrating. Uniqueness follows because $\log(1+\exp(-u))/F(u)$ decreases from $2\log 2$ to 1. Numerically $P_*\approx0.31634671137$ and $Q_*\approx1.52092506846$.

**Theorem.** There is an exactly balanced design with $Q=Q_*$, power $P_0$ and state $y_0$ satisfying

$$
\begin{aligned}
0.37038077406152&<P_0<0.37038077406154,\\
17.08064624957&<100(P_0/P_*-1)<17.08064624959 .
\end{aligned}
$$

For every admissible design with $\|y-y_0\|_\infty\le 3\cdot10^{-6}$,

$$
P\le P_0-0.01\|y-y_0\|_2^2,
$$

strictly for $y\ne y_0$. At $y_0$ the specified off-diagonal transmission probabilities are the only ones attaining $P_0$, up to changes on sets of measure zero. The construction uses symmetric permutation matrices at each energy and is therefore reciprocal unitary. No claim is made about uniqueness of scattering phases. This theorem is local in the five state variables. No closeness is required in transmissions. The state box contains the earlier nominal state

$$
(1.51406771,1.19472883,0.87075601,1.65638981,0.52779851).
$$

Rounded coordinates of $y_0$ are

$$
(1.514069199784,1.194730089757,0.870755899702,1.656391334430,0.527798633198).
$$

Use full swaps on the bands below, reflecting unused modes. The displayed endpoints are approximate. Exact values are defined by the root construction below.

| Edge | Active bands in $x$ |
|---|---|
| $HB$ | $(-\infty,-5.22478053)$, $(-5.11975296,z)$, $(t,\infty)$ |
| $AC$ | $(-\infty,-2.69482553)$, $(-2.47082156,z)$, $(t,\infty)$ |
| $HC$ | $(z,t)$ |
| $BA$ | $(1.34611886,5.14035157)$ |

Here $z\approx 0.18119255057$, $t\approx 16.83440288815$. The unbounded tails are part of the ideal mathematical optimum. The ideal tails give no tolerance or finite-order device guarantee.

# Universal price bound and equality

Write $k=(A,B,C,D,\lambda)$, $\lambda\ge 0$, and assign affine prices $p_i=r_i+s_i x$ by

$$
(p_H,p_A,p_B,p_C)=
(v-\lambda(2v+x),A+Bx,C+Dx,0).
$$

One swap pays $g_{ij}=(p_i-p_j)(f_i-f_j)$. Put

$$
S=[g_{HB}]_++[g_{AC}]_+,\quad D_1=[g_{HC}]_++[g_{BA}]_+,\quad O=[g_{HA}]_++[g_{BC}]_+,\quad
G=\max(S,D_1,O).
$$

The ten patterns consisting of full reflection, six single swaps and three double swaps have maximum reward $G$. For arbitrary reciprocal transmissions orient occupation currents down the strictly descending occupations, discarding zero-current edges. Decompose this acyclic flow into paths between terminals with positive and negative net currents. Send each path flow directly between its endpoints by dividing it by their occupation gap to obtain the new transmission. This preserves net currents and weakly reduces capacity consumption at each terminal. The compressed transmissions form a fractional matching in the source-sink bipartite graph. By integrality of bipartite matching they are a convex combination of ordinary matchings. Thus $\sum_i p_i j_i\le G$, and balance gives

$$
P\le \lambda Q_*+\int G\,dx.
$$

At an energy with distinct occupations and a unique maximizing swap pattern, equality forces the compressed matching to be that pattern. Every endpoint with nonzero net current is then saturated. A path of two or more edges would strictly reduce capacity at both of its endpoints in compression, impossible under this saturation. So the original transmissions must be the unique pattern too. At our root the strict sign and crossing tests below leave only finitely many exceptional energies. Equality of integrated rewards forces equality almost everywhere.

# A finite-dimensional smooth calculation

For each edge let $c_{ij}=(\alpha_j-\alpha_i)/(\beta_i-\beta_j)$ and $h_{ij}=(r_j-r_i)/(s_i-s_j)$ be the occupation and price crossings. Use twelve independent variables $w=(y,k,z,t)$. Define $L(w)$ as $\lambda Q_*$ plus the integrated rewards on

* $(-\infty,h_{ij})\cup(c_{ij},z)\cup(t,\infty)$ for $ij=HB,AC$,
* $(z,t)$ for $HC$,
* $(c_{BA},h_{BA})$ for $BA$.

This formula is smooth in a neighborhood checked below. At all internal movable zeros the reward itself vanishes. Thus derivatives in $k$ are the two moments at $A$, the two moments at $B$, and $Q_*-Q$. The cut derivatives are $R(z),-R(t)$ for $R=g_{HB}+g_{AC}-g_{HC}$. In particular a zero of the entire gradient gives both exact balance and heat equality. It also makes $L=P$.

Let $w_c$ be the twelve rational decimals in **root.txt**. The interval calculation in **certify.py** proves existence of a unique zero $w_0$ of $\nabla L$ in $X=w_c+[-10^{-19},10^{-19}]^{12}$. It takes $M$ equal to the inverse of the rational midpoint Hessian at $w_c$ and verifies

$$
\sup_{w\in X}\|I-M L''(w)\|_\infty<0.01,\qquad
\|M\nabla L(w_c)\|_\infty<10^{-21}.
$$

Here the matrix norm is the maximum absolute row sum. Hence $w\mapsto w-M\nabla L(w)$ contracts $X$ into itself. The output bounds use $L(X)$ and the direct-engine enclosure. Write $w_0=(y_0,k_0,z_0,t_0)$.

# Why nearby changes in states cannot help

Use the **fixed rational** $5\times5$ matrix $K$ in **price-matrix.txt**, setting $k=k_0+K(y-y_0)$. This explicit choice controls the upper bound throughout the state box without solving for optimal prices at its other points. Set $\rho=3\cdot10^{-6}$. Enclose $w$ in $Z$ by expanding $X$ independently by $\rho$ in each state coordinate, by $\rho\sum_j |K_{ij}|$ in price coordinate $i$, and by $30\rho,1200\rho$ in $z,t$. The multiplier stays strictly positive.

The checker verifies the following claims on this enlarged box.

1. For each edge the sign outside its two roots is $\operatorname{sgn}[-(\beta_i-\beta_j)(s_i-s_j)]$. It is positive for $HB,AC$ and negative for the other four. Root brackets give exactly the band ordering used above. Outside $[0,23]$ only $HB,AC$ can pay. The occupation crossing of $HC$ is identically zero.
2. On $[0,.16]$ and $[16.95,23]$ the pairing $S$ strictly wins. On $[.21,16.72]$ the pairing $D_1$ strictly wins. In the two gaps $O=[g_{BA}]_+=0$ and $g_{HB},g_{AC},g_{HC}$ are positive. Thus $S-D_1=R$. There $R'$ is respectively negative and positive. Interval subdivision proves the inequalities on 139 closed cells.
3. At $z_0\pm30\rho$ and $t_0\pm1200\rho$ the respective opposite signs of $R$ bracket both zeros uniformly in the state and price boxes. Denote the resulting smooth cuts by $z(y),t(y)$ along the selected affine prices. They agree with $z_0,t_0$ at $y_0$ and lie in the enlarged box. Consequently $U(y)=L(y,k,z(y),t(y))$ is the full ten-pattern price bound there.

At $y_0$, $U=P_0$ and $\nabla U=0$. Let $\xi=(y,k)$, $T=(I_5,K^\top)^\top$. The negative cut Hessian is diagonal in the sense that $L_{zt}=0$ and $L_{zz},L_{tt}<0$. Implicit differentiation gives

$$
U''=T^\top\left(
 L_{\xi\xi} - \sum_{j=z,t}\frac{L_{\xi j}L_{j\xi}}{L_{jj}}
\right)T.
$$

On all of $Z$ interval Schur pivots verify $-U''-0.02I_5\succ0$ for the displayed expression. This uses the variable order $e,v,b,d,a$. Integrate the second derivative along the segment from $y_0$ to $y$ to get the theorem. The same price bound and the equality argument establish uniqueness of routing at the center.

# Reproducing the certified derivatives

Run **python3 certify.py** with assertions enabled and both text files alongside. The proof uses the standard library only. Floating-point output is diagnostic. All tests use rational numbers or directed integer intervals of scale $10^{38}$.

For a logit $u=\alpha+\beta x$ put $g=F(1-F)=-F'$, $A(u)=-\log(1+e^{-u})$ and $B(u)=u A(u)+\operatorname{Li}_2(-e^{-u})$. Primitive functions of $F,xF$ are $J_0=A/\beta$ and $J_1=(B-\alpha A)/\beta^2$. By integration by parts the primitives of $x^k g$ for $k=0,1,2$ are

$$
G_0=-F/\beta,\quad G_1=(J_0-xF)/\beta,\quad G_2=(2J_1-x^2F)/\beta.
$$

Those of $x^k F''$ are $V_0=-g/\beta$ and $V_k=(kG_{k-1}-x^k g)/\beta$ for $k=1,2,3$. For current differences use $J_0-\min(x,0)$ and $J_1-\min(x,0)^2/2$ after forming $G_k$. The common step cancels. These primitives have finite limits at both infinities. The checker uses those limits directly.

Differentiating under fixed bands uses only these moments by the product rule, including $\partial_v\partial_\lambda p_H=-2$. For an internal simple moving zero $x_*$ bordering a positive band, the additional Hessian is

$$
\frac{(\nabla_\xi g_{ij})(\nabla_\xi g_{ij})^\top}{|\partial_x g_{ij}|}(x_*).
$$

Indeed $\partial_\xi x_*=-\partial_\xi g_{ij}/\partial_x g_{ij}$ and the sign of the slope accounts for the upper or lower endpoint. At an occupation zero this reduces to $|p_i-p_j|g_i/|\beta_i-\beta_j|$ times the outer square of the logit-difference gradient at fixed $x$. At a price zero it reduces to $|f_i-f_j|/|s_i-s_j|$ times the analogous price-gradient square. Derivatives involving $z,t$ follow from $R(z),-R(t)$.

To enclose $e^{-s}$, $0\le s\le64$, expand $e^{s/64}$ through degree 42 and add at most $2/43!$, reciprocate, then square six times. For $r=|u|$ take $q=F(r)\le1/2$. Then $A(r)=-\sum_{k\ge1} q^k/k$ and $-\operatorname{Li}_2(-e^{-r})=\sum_{k\ge1} q^k/k^2+A(r)^2/2$. Each tail after 154 terms is below $10^{-38}$. The identities $A(-r)=A(r)-r$ and $B(-r)=r^2/2-\pi^2/6-B(r)$ cover negative arguments. Machin's formula and alternating arctangent bounds enclose $\pi$. The direct benchmark root is bracketed by 84 interval sign bisections from $[1,5/4]$.
