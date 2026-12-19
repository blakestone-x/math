# Returning from the scaled dual to physical currents

Take the remaining subsequence of the outer bound. Put $x=y/L$, $A=u/L$, $B=w/L$. Scaled logits are $Z_i=(x_i-x_H)/(cL)$, in the order $0,ax+A,bx-B,x$ for $H,A,B,C$. With affine prices $W_i(x)$ satisfying $W_H=0$, $W_C=1-x$, probe balance gives

$$
I/3\le I-D/L=\sum_{ij}\int(W_j-W_i)j_{ij}\,dE.
$$

Use the prices for the **actual** scaled slopes and offsets at each step, taking a subsequence with stabilized signs as needed. One may assume $|a|+|1-b|<1/4$ at every step because a limiting sum of $1/4$ or more was handled by (1). The one-mode gain in the scaled problem is $G_{ij}=(W_j-W_i)(Z_j-Z_i)$. On any fixed compact interval in $x$, the physical integrand equals $cL t_{ij} G_{ij}(g(v_0)+o(1))$ uniformly by the mean value theorem, where $v_0$ is the positive limiting bias parameter. The substitution $dE=L\,dx$ supplies one more factor of $L$.

For the prices in the finite box and the large-offset case, every cross edge has positive gain only on a common bounded interval in $x$. Indeed, the logit and price differences have opposite slopes bounded away from zero, and their intercepts are bounded along the subsequence. Contact gains are nonpositive in the large-offset case. In the finite box, for a contact slope $a_i$ bounded away from zero, the gain $k_i D_i(|a_i|-D_i)$ again has bounded positive support. For $a_i\to0$, the support may escape. Its total positive contribution is bounded by $cL^2 k_i a_i^2/24=o(L^2)$ using $g\le1/4$ on the entire real line, including the case $a_i=0$. Thus the mode estimates bounding six times the integrated scaled gain by $1+\max(2,N)$ yield

$$
I/3\le \frac{c L^2}{6}\left[g(v_0)(1+\max(2,N))+o(1)\right].
$$

Multiplying by $3V/\delta^2$ gives the desired bound since $V=(T_H-T_C)v$ and $L/\delta\to3 T_H v_0/2$.
