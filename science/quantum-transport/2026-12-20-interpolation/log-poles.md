# Two outer poles and one pole per stable state

Use the [three-edge construction](../2026-12-20-multistability/chain.md) and the rational scattering convention of [the weak-coupling theorem](../2026-12-20-multistability/poles.md).

**Theorem.** Fix any two positive lead temperatures, any $n\ge1$, and any $0<\alpha<1$. For suitable lead chemical potentials a symmetric rational inner four-port with $n+2$ simple determinant poles has at least $n$ stable equilibria with distinct lead currents and at least $n-1$ additional regular saddles. All indicated probe temperatures are positive and all indicated probe chemical potentials are strictly between the lead values. Uniformly in real energy every port sends less than $\alpha$ of its probability elsewhere. Each port is one mode.

The chosen bias is essential to this construction. For unequal lead temperatures a further pole suffices to prescribe the number of stable states with positive output power. This result gives no temperature inclusion bound. The resonant rows use only the three pairs of a path, but the full coherent transmission matrix can have nonzero entries on other pairs. The proof does not assert minimal pole count.

## 1. The two outer contacts

Use the physical energy $E=N x$, lead inverse temperatures $u=1/T_C$, $v=1/T_H$ and scaled probe logits
$$
         N[a_i+b_i(x-r_i)],\qquad (r_A,r_B)=(0,1).
$$
Lead $C$ has logit $N[-L+u x]$ and $H$ has $N[-K+v(x-1)]$. We will pin the intercepts to $a^*=(-L,-K)$, with $L,K>0$. In the following limit $N$ is fixed and finite.

For a parameter $t\downarrow0$ let the isolated outer contacts at $r_i$ have probabilities
$$
     \rho\frac{\kappa_i^2t^2}{(x-r_i)^2+\kappa_i^2t^2},
       \qquad (\kappa_A,\kappa_B)=(3,1),\quad 0<\rho<\alpha.
$$
Use moments $1,x-r_i$, dividing the physical currents by $N\rho t^2$, and write $P_i,S_i$ for the corresponding residuals. For the isolated contact define $d_A=u,d_B=v$, and
$$
  D_i(y)=F(N[a_i+b_i y])-F(N[a_i^*+d_i y]).
$$
Then
$$
         tP_i\to \pi\kappa_i D_i(0),\qquad
         S_i\to \kappa_i^2\operatorname{pv}\int_{\mathbb R}
                                      \frac{D_i(y)}{y}\,dy.       \tag{1}
$$
These limits hold in $C^1$ on compact positive-slope coefficient neighborhoods. The first is the Cauchy approximate identity. For the second subtract $D_i(0)$ on $|y|\le1$ before taking the limit. This does not change the integral, by oddness of the kernel $y/(y^2+\kappa_i^2 t^2)$. The remaining numerator is uniformly $O(|y|)$ there and exponentially small at infinity, also for first coefficient derivatives. The unscaled derivative $\partial_{b_i} P_i$ stays bounded as $t\to0$ by the same subtraction applied to $-N g(N[a_i+b_i y])$, where $g=F(1-F)$, since $\partial_{b_i}D_i$ contains a factor $y$.

At $a_i=a_i^*$ the integral in (1) is exactly
$$
                \log(d_i/b_i).
$$
Indeed it vanishes at $b_i=d_i$ and its derivative in $b_i$ equals $-N\int g(N[a_i^*+b_i y])\,dy=-1/b_i$. This logarithm is the reason a single outer pole can supply both a pinning constraint and a finite slope equation.

## 2. Arranging the internal resonances

The other $n$ isolated pair contacts couple $A,B$ at distinct centers $x_j>1$, with peak probability $\rho$ and half-widths $t^2 w_j/\pi$. Their moments in the normalization above converge in $C^1$ to those of point masses of weights $w_j$. Thus at the pinned intercepts the limiting slope equations, writing $b=b_A,c=b_B$, are
$$
\begin{aligned}
 0&=9\log(u/b)+\sum_l w_l x_l(f_A-f_B)(x_l),\\
 0&=\log(v/c)-\sum_l w_l(x_l-1)(f_A-f_B)(x_l).
\end{aligned}                                                     \tag{2}
$$
Choose $X=3/2$, $L=X e u$ with $e=\exp(1)$, and small $\eta>0$. Set
$$
\begin{aligned}
  b(x)&=\frac{L}{x+\eta},&
  w(x)&=\frac9x\log\frac{b(x)}{u},\\
  c(x)&=v\exp[-(x-1)w(x)],&
  K&=(X-1-\eta)c(X),\\
  x_j&=X+4j\eta,& w_j&=w(x_j),\qquad 1\le j\le n.
\end{aligned}
$$
At $\eta=0$ we have $b(X)=eu$, $c(X)=ve^{-3}$ and
$$
      \frac{c'(X)}{c(X)}
        =-\frac9{X^2}[\log(b(X)/u)-(X-1)]=-2=-\frac1{X-1}.
$$
The weights are positive. The centers of the two Fermi steps for the target slopes $(b(x_j),c(x_j))$ are $x_j+\eta$ and $x_j-\eta+O_n(\eta^2)$, respectively. The second assertion follows from the derivative above and exact agreement at $x=X$. The lead centers $L/u$ and $1+K/v$ lie strictly above and below this cluster for small $\eta$. The hot label $H$ in this construction simply denotes the lead of inverse temperature $v$.

As in [the path proof](../2026-12-20-multistability/chain.md), at fixed small $\eta$ only the sample $x_j$ lies strictly between the two steps. On sufficiently small disjoint neighborhoods of the targets the occupation differences converge to $\mathbf1_{l=j}$ in $C^1$ as $N\to\infty$. The limiting equations in (2) then have exactly the designated target in each neighborhood, with Jacobian $\operatorname{diag}(-9/b,-1/c)$. For large finite $N$ there is a regular solution in each, with the negative slope Jacobian having positive definite symmetric part.

One may ensure the $n-1$ additional saddle branches by the same regular perturbation in $K,w_l$ as in Section 3 of [the path proof](../2026-12-20-multistability/chain.md). Indeed the first residual still has strictly negative $b$ derivative and strictly positive $c$ derivative. After solving it for $b$, the two parameter derivative formulas there are unchanged, since both logarithms in (2) are independent of the perturbed parameters. The logits cannot agree identically at a reduced zero, since this would require $b=u,c=v$ and coincident lead centers. Thus the intervening regular zeros with negative slope determinant exist after arbitrarily small perturbations.

## 3. Simultaneous realization and the error from interference

Choose $d>0$ small and $\rho=4d/(1+d)^2<\alpha$. For each of the $n+2$ centers $z_j$ with half-width $\gamma_j$ as above take a real vector $q_j$ supported on its designated two terminals, with squared entries $1/(1+d),d/(1+d)$. In the $x$ variable use
$$
 W_{ji}=\sqrt{\gamma_j}\,(q_j)_i,\qquad
 S(x)=I-2iW^\top(xI-\operatorname{diag}(z_j)+iWW^\top)^{-1}W.
$$
The physical device is $S(E/N)$. The [scattering identity](../2026-12-20-multistability/poles.md) gives symmetry, rational innerness and the stated isolated probabilities. The poles are simple and strictly lower for small $t$. Indeed the diagonal entries of the effective pole matrix are $z_j-i\gamma_j$. Off-diagonal entries involving row $j$ are $O(\sqrt{\gamma_j\gamma_k})$, so the correction to each pole is $O(\gamma_j t)$ by the Schur complement near the distinct center. The determinant zeros are reflected into the upper half-plane. No cancellation occurs.

The two outer contacts have orthogonal port supports and so their scatterers combine exactly without cross transmission when no internal rows are present. For the full device we show that the difference between each off-diagonal probability and the sum of the isolated probabilities has integrals $o(t^2)$ against all current and derivative weights. This strengthened error is needed because the outer widths are of order $t$.

On the real axis away from the centers, put
$$
 R(A)=(I+iA)^{-1},\qquad U(A)=2R(A)-I,\qquad
 A=\sum_j \gamma_j q_j q_j^\top/(x-z_j).
$$
Then $S=U(A)$, and $\|R(A)\|\le1$ for every real symmetric $A$. In particular $U$ is 2-Lipschitz in operator norm. Work on fixed bounded disjoint neighborhoods of the centers.

* Near an outer center the internal rows perturb the Cayley matrix by $O(t^2)$. The off-diagonal entries of the two-outer-row background are bounded by a constant times $t/(t+|x-r_i|)+t$. Hence the integrated probability discrepancy is $O(t^3\log(1/t))$ there, including the negligible isolated internal tails.
* Near an internal center write $A=B+D$, where $D$ is the rank-one row term for that resonance and $B=O(t)$ is the rest. With $p=t^2/(t^2+|x-z_j|)$ one has $\|R(D)-I\|=O(p)$. The resolvent identity gives
$$
 \|U(B+D)-U(B)-U(D)+I\|=O(t p).
$$
Indeed $R(B+D)-R(B)= -i R(B+D)D R(B)=O(p)$, by both the uniform norm bound and the bound by $\|D\|$. In $R(B+D)-R(D)=-iR(B+D)B R(D)$ subtract $R(B)-I=-iR(B)B$ to obtain the estimate. The off-diagonal entries of $U(B)$ are $O(t)$, and its $AB,BA$ entries are $O(t^2)$ since the pure outer background has no such entries. The only off-diagonal entries of $U(D)$ are on this pair and are $O(p)$. Thus cross terms cost $O(t^2p)$, and the displayed error in amplitudes costs $O(t p(t+p))$ in probabilities. Both integrate to $O(t^3)$ or smaller. The background itself differs from the pure outer amplitudes by $O(t^2)$, giving probability errors $O(t^3)$.
* Outside the neighborhoods, the background of just the outer rows has off-diagonal entries $O(t/(1+|x|))$. The additional internal rows change the amplitudes by $O(t^2/(1+|x|))$. Thus the total discrepancy is $O(t^3/(1+x^2))$ there.

All bounds extend across the centers by continuity. Current weights, including the energy factors and first coefficient derivatives, are uniformly bounded with exponential tails on compact positive-temperature neighborhoods for fixed $N$. This proves the claimed $o(t^2)$ error. The amplitude estimates also show that the maximum total leakage at any port is at most $\rho+o(1)$ uniformly on the real line. It is strictly below $\alpha$ for sufficiently small positive $t$.

## 4. Persistence and currents

The rescaled system $(tP,S)$ now converges in $C^1$ to the triangular system with (1) in its first block and (2) in its second at $a=a^*$. Its limiting zeros are regular. Uniform convergence of first derivatives and the usual fixed-inverse contraction argument yield nearby exact equilibria. For $(P,S)$ the negative intercept block is $t^{-1}$ times a matrix converging to a strictly positive diagonal matrix. The other blocks remain bounded, including the upper right block by the derivative estimate after (1). At the indicated stable branches the limiting negative slope block has positive definite symmetric part. Hence the full negative Jacobian has positive definite symmetric part for small $t$, also in physical coordinates by congruence. The stability and one-unstable-direction conclusions follow as in [the many-state proof](../2026-12-20-multistability/many.md), Section 6, with the fast scale now $t^{-1}$.

Finally probe balance and the $o(t^2)$ estimate show that the current from lead $C$ divided by $N\rho t^2$ tends to the point-mass internal particle current as $t\to0$. That current in turn tends to $w_j$ on branch $j$ as $N\to\infty$ before the optional regular perturbation. The $w_j$ are positive and strictly decreasing along the cluster, so their strict order persists after the choices above. The indicated states are thus distinguishable by electrical current, with no lower bound asserted on its magnitude.

## 5. Selecting power signs with one more weak pole

Suppose $T_H>T_C$ in the construction above. Then $\mu_C=NL/u>\mu_H=N(1+K/v)$. For any $0\le k\le n$, one may arrange exactly $k$ positive powers among the $n$ indicated stable states, with the others negative and all their hot heat inputs positive. The device now uses at most $n+3$ simple poles, with the same uniform leakage bound and the same strict probe chemical potential inclusion.

Indeed fix the previous parameters through $N$ and the optional perturbation. Before adding the direct pole, write $-J_j,-Q_j$ for the limits of the hot particle and heat currents divided by $N\rho t^2$ at these stable roots as $t\to0$. The $J_j$ are strictly positive and distinct by Section 4. The $Q_j$ are finite by the moment estimate and probe balance: up to errors tending to zero the hot lead is attached only to probe $B$, so its two outgoing moments equal the negatives of the internal moments from $A$ to $B$.

Choose a positive number $D$ greater than exactly $k$ of the $J_j$ and different from all of them. Take a new center $x_0$ strictly above all other centers, with $N x_0$ above the lead occupation crossing and
$$
                  D(Nx_0-\mu_H)>\max_j Q_j .
$$
Add a two-port row on $H,C$ as in Section 3 with half-width
$$
           \gamma_0=\frac{t^2 D}{\pi[f_H(x_0)-f_C(x_0)]}.
$$
Here the occupations are evaluated at physical energy $N x_0$. The denominator is positive. It can be very small, but it is fixed before taking $t\to0$. The estimates of Section 3 apply unchanged: the two-outer-row background has zero $HC,CH$ entries, just as for $AB,BA$. The limiting two probe equations are unchanged, and the new contributions to the two normalized hot observables are $D$ and $D(Nx_0-\mu_H)$. Hence the prescribed strict signs, ordering, stability and heat inequalities hold for sufficiently small positive $t$.
