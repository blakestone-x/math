# Removing every internal cycle costs a power of the mode count

Consider the [matched reciprocal engine](ring.md) at exact heat $Q_*$ or under the positive heat cap $Q_*$. Each external lead has one mode. Each Fermi probe $i$ can have any finite number $M_i$ of modes, any positive temperature and any potential. Both leads may contact the same probe. We take positive bias by particle-hole reflection. All transmissions may be arbitrary nonnegative measurable reciprocal probabilities respecting the capacities, with separate particle and energy balance at every probe.

Form the internal graph from probe pairs having positive transmission on sets of positive measure. Suppose it is a forest, with no restriction on the number of components. Put
$$
 C_e=\min(M_i,M_j)\quad(e=ij),\qquad C=\sum_e C_e .
$$

**Theorem.** The loss $\Delta=P_\infty-P$ from the unrestricted reciprocal ceiling satisfies
$$
 \boxed{\Delta\ \gtrsim\ (1+C)^{-1}.}
$$
In particular $C\le\sum_i M_i$ by rooting each component and charging each edge to its child. With $N$ one-mode probes every forest has loss at least order $1/N$. In contrast [one cycle](ring.md) attains order $N^{-2}$. The theorem does not determine the best rate among forests.

## 1. A test of the intercepts

Suppose for contradiction $(1+C)\Delta\to0$. Use the [matched saddle](../2026-12-19-support/matched_saddle.md). The biases approach $v_m$ and the heats approach $Q_*$ by its supporting line with strictly positive slope. Keep its four prices fixed near $v_m$. Write $a,\beta,\mathcal E$ as in that paper. The sum of the integrated contact score shortfall and the internal entropy $R$ is
$$
 \mathcal E(X;P_m)+\beta(P_m-P)+a(Q-Q_*)/2,
$$
by the [contact support identity](../2026-12-19-support/mixed.md). The first term is nonpositive by voltage concavity at the fixed optimal prices, and the last is nonpositive under the cap. Thus $R=O(\Delta)$ and the same holds for the shortfall.

Write $F(z)=(1+e^z)^{-1}$ and $x=E-v$. The lead logits are $a_H=(v+x)/2$ and $a_C=x$. Probe $i$ has logit $z_i=A_i+B_i x$, $B_i>0$. Use the notation
$$
 j_{li}=T_{li}(F(a_l)-F(z_i)),\qquad
 (q_i,m_i)=\sum_{l=H,C}\int(1,x)j_{li}\,dx .
$$
These demands agree with outgoing internal currents, by balance. Uniformly we have
$$
 \sum_{l,i}\int(1+|x|)|j_{li}|\,dx=O(1).                       \tag{1}
$$
Indeed include the direct currents at both leads for this estimate. At lead $l$ the sum of the positive parts of the individual $x$-weighted currents is bounded by $xF(a_l)$ on $x>0$ and $-x(1-F(a_l))$ on $x<0$. Both are integrable uniformly since biases stay bounded. The signed sums integrate to $Q-P$ and $P-Q$ by conservation. Thus negative parts are bounded in integral as well. On $|x|\le1$ use capacity.

Orient each internal edge $e=ij$ and write $(J_e,W_e)$ for its integrated currents in coordinates $(1,x)$. Removing the edge isolates a component on one side, so $W_e$ is the signed sum of the corresponding $m_i$. Thus $|W_e|\le K$ with a uniform constant $K$ by (1). This is the essential use of acyclicity.

Put $a_e=A_j-A_i$, $b_e=B_j-B_i$. The edge entropy is
$$
 R_e=a_e J_e+b_e W_e=\int |a_e+b_e x|\, T_{ij}|F(z_i)-F(z_j)|\,dx.
$$
For a bounded Lipschitz function $\chi$ we obtain
$$
 |\chi(A_i)-\chi(A_j)|\,|J_e|\le K_\chi(R_e+|b_e|),
 \qquad |J_e|\le K(C_e/|b_e|)^{1/3} R_e^{2/3}\quad(b_e\ne0).
$$
For the second bound split at $|a_e+b_e x|=t$. Inside use $|F'|\le1/4$, capacity $C_e$ and length $2t/|b_e|$. Outside use $R_e/t$. Choose $t=(R_e|b_e|/C_e)^{1/3}$ or a limit at zero.

Use the first estimate when $|b_e|\le\sqrt{C_e R_e}$ and the second otherwise. Since $C_e\ge1$, the product on the left of the first estimate is always at most $K'_\chi(R_e+\sqrt{C_e R_e})$. Summing by parts over the graph and applying Cauchy–Schwarz yields
$$
 \left|\sum_i q_i\chi(A_i)\right|\le K'_\chi(R+\sqrt{CR})\to0 .   \tag{2}
$$

## 2. Particle and logit moments away from zero slope

For every fixed $b>0$ we claim
$$
 \sum_{B_i\ge b}\bigl(|q_i|+|A_i q_i+B_i m_i|\bigr)\longrightarrow0.  \tag{3}
$$
Let $c_i$ denote the sum of $C_e$ over incident internal edges. A probe with $c_i=0$ has zero demand. Otherwise put $f_i=F(z_i)$ and define $h_i=f_i+\sum_j T_{ij}(f_j-f_i)/c_i$ using only internal transmissions. This is a convex combination. The two moments of $c_i(h_i-f_i)$ are $-q_i,-m_i$. This uses only the incident internal capacity, irrespective of the total number of probes with no internal links. Internal entropy is the sum of both directed Bernoulli divergences on each edge, weighted by its transmission. By convexity,
$$
 R\ge \sum_{i:c_i>0}c_i\int D(h_i\Vert f_i)\,dx .
$$
For $w=1$ or $w=z_i$, use
$$
 D(h_i\Vert f_i)\ge t w h_i-\log(1-f_i+f_i e^{t w}).
$$
This is nonnegativity of divergence to the exponentially tilted Bernoulli law. The logarithm has derivative $w f_i$ at zero and second derivative $w^2 g(z_i-t w)$ with $g=-F'$. For $|t|\le1/2$, its integrated second derivative is bounded by $K/B_i$ for both choices, by $g(u)\le e^{-|u|}$ and $dx=dz_i/B_i$. Choose the sign of $t$ separately at each probe. Multiplying by $c_i$, integrating and summing twice gives
$$
 |t|\sum_{B_i\ge b}\bigl(|q_i|+|A_i q_i+B_i m_i|\bigr)
 \le 2R+K_b C t^2.
$$
Take $|t|=\sqrt{R/(1+C)}$ or a limit. This proves (3) without any intercept or upper slope restriction.

## 3. Concentration at the optimal contacts

Let $Z_l(x)$ be the limiting optimal contact logits at $v_m$, and let $a_l^*(x)$ denote the lead logits there. Let $\Omega$ be the open contact region, outside the single closed direct interval. Write $j_l^*(x)=F(a_l^*(x))-F(Z_l(x))$. A contact at price $w$ and lead logit $a_l$ has score
$$
 (w-z_i+a_l)(F(a_l)-F(z_i))
$$
per unit transmission. Here $w=t a_H+d$ or $s a_C+e$, at the fixed saddle prices. The score is bounded by the lead's separate optimal support $H(a_l,w)$. Each such deficit weighted by $T_{li}$ is paid by the total nonnegative score shortfall, as in [the unrestricted saddle proof](../2026-12-19-support/saddle.md), Section 6.

For any fixed $X$ and $\eta>0$ call a contact good if
$$
 |x|\le X,\qquad x\in\overline\Omega,\qquad |z_i(x)-Z_l(x)|\le\eta .
$$
On the compact interval the total transmission outside these conditions tends to zero. Indeed use strict preference for direct exchange inside its limiting interval away from the endpoints, and strict maximization of each separate contact score elsewhere. Scores tend to minus infinity uniformly on this compact set as $|z_i|\to\infty$. Omit arbitrarily short endpoint neighborhoods. Likewise on strict contact intervals the transmission to probes at each lead tends locally in mean to one wherever $j_l^*\ne0$, since reflection then loses strictly positive score.

These estimates extend to the weighted currents needed here. On compact sets, for discarded contacts use
$$
 |z_i||j_{li}|\le (|a_l|+|w|)|j_{li}|
       +T_{li}\big[H(a_l,w)-(w-z_i+a_l)(F(a_l)-F(z_i))\big].      \tag{4}
$$
This follows since $(z_i-a_l)j_{li}\ge0$. For large $|x|$ both $|a_l|$ and $|a_l+w|$ exceed $c|x|$ with the sign of $x$, uniformly for some $c>0$. If $z_i$ has the same sign and $|z_i|\ge c|x|/2$, then $|j_{li}|\le T_{li} e^{-c|x|/2}$. Otherwise the contact score times transmission is at most $-c|x||j_{li}|/2$, paid by the deficit. Thus (4) gives
$$
 \lim_{X\to\infty}\limsup\sum_{l,i}\int_{|x|>X}(1+|z_i|)|j_{li}|\,dx=0 . \tag{5}
$$
Here and below the unlabeled limit superior is along the approaching sequence. On good contacts we may replace $j_{li}$ by $T_{li}j_l^*$ in any bounded test, at integrated cost $O_X(\eta)+o(1)$ by Lipschitz continuity. These facts give, for any bounded Lipschitz $\chi$,
$$
 \sum_{l,i}\int \chi(z_i)j_{li}\,dx\to
 \sum_l\int_\Omega\chi(Z_l)j_l^*\,dx .                             \tag{6}
$$

## 4. A hot interval and the lines that can meet it

We use the [endpoint and price bounds](../2026-12-19-support/matched_saddle.md). The two lead coordinates at the optimum are $a_H^*=v_m+y$, $a_C^*=v_m+2y=x$. Direct exchange wins for $l<y<h$, where $.32<l<.39$, $6.8<h<7.2$ and $2.135<v_m<2.145$. On a contact the optimizing displacement $L=Z-a$ from lead coordinate $a$ satisfies
$$
 L+(1-F(a))(e^L-1)+F(a)(1-e^{-L})=w .
$$
Here $.2157<t<.2160$, $.175<d<.176$, $-.3355<s<-.3352$ and $-.276<e<-.275$. The displacement has the sign of $w$ and $|L|\le|w|$.

Both curves $Z_H,Z_C$ are strictly increasing. We need
$$
 Z_H'(x)<.56,\qquad Z_C'(x)<1 .
$$
Indeed in the native coordinate $a$ at price slope $r=t$ or $s$,
$$
 \frac{dZ}{da}=\frac{1+r+g(a)/g(Z)}{D},\qquad
 D=1+(1-F(a))e^L+F(a)e^{-L}.
$$
The difference $D-1-g(a)/g(Z)=g(a)(e^L+e^{-L}-2)$ is nonnegative. This gives the cold bound. On the hot contact $D\ge2$ if $aL\ge0$ and $D\ge1+e^{-.176}$ otherwise, because opposite signs require $|L|\le d$. Thus $Z_H'\le(1+.216/(1+e^{-.176}))/2<.56$.

Fix the closed interval $I=[2.41,2.44]$ in the return logit.

* The cold contact before the direct interval has $a_C^*<2.925$. At $a=2.925$ its price is below $-1.25$. At $L=-.525$ the stationarity left side is at least $-.525+1-e^{.525}>-1.22$. Thus the cold return is below $2.4$ there and at every smaller coordinate. The cold contact after the direct interval has $x>15.735$ and return logit at least $(1+s)x+e>.6645x-.276>9$.
* The hot contact covers all of $I$ with strictly positive current before the direct interval. At $a=2.1,L=.31$ the stationarity left side exceeds $.66$ whereas $w<.63$. At $a=2.2,L=.24$ the left side is below $.51$ whereas $w>.64$. Thus each $z_0\in I$ occurs at a unique $x_0$ with $2.055<x_0<2.265$. Both test coordinates are below $v_m+l$.

All exponential comparisons here have ample margin and can for example use the Taylor sum for a positive argument $u\le 2.2$ through degree 18 with remaining tail at most $2u^{19}/19!$, and reciprocals.

### Separation at every possible limiting line

Let an increasing affine line $z=A+Bx$, $B>0$, or a vertical line, pass through such a hot point $(x_0,z_0)$. At each intersection with either graph $z=Z_l(x)$ on $\overline\Omega$, consider the signed current $j_l^*(x)$. There exists an affine function $L_0(z)$ from the following fixed list with
$$
 L_0(z)j_l^*(x)\ge0\quad\text{at every such intersection},
 \qquad L_0(z)\ge.005\quad\text{on }I:
$$
$$
 z+d/t,\qquad 4-z,\qquad 1,\qquad z-2.405 .                      \tag{7}
$$
We prove this explicitly.

First, a negative cold intersection before the direct interval requires $B>1$ for a nonvertical line. Its logit $z$ is below $2.4<z_0$ and below $x$, whereas $z_0>x_0$. The secant slope exceeds one. A cold intersection after the direct interval has $x>15.735$, $z<x$ and
$$
 .56<\frac{.6645x-.276-2.44}{x-2.055}
    <\frac{z-z_0}{x-x_0}<1 .
$$

* For $B\le.56$ there cannot be a positive cold intersection either. It would require $x<0$ and $z\le (1+s)x+e$, but $A=z_0-Bx_0>1$ and $B<1+s$. Only hot currents remain, and they have the sign of $z+d/t$ by monotonicity and the zero at $a=-d/t$.
* For $.56<B<1$ the anchored hot intersection is unique by the derivative bound. Every nonzero cold intersection before the direct interval has positive current and logit below $2.4$. Every one after it has negative current and logit above 9. Use $4-z$.
* For $B\ge1$, or for a vertical line, there is at most one intersection with each graph and no cold intersection after the direct interval. If the cold current is absent or nonnegative use 1. If it is negative use $z-2.405$.

This proves (7). Including vertical lines is essential because actual slopes have no upper bound.

## 5. Cancellation is impossible

Fix $b>0$ and a compact interval $|x|\le X$. Call a probe selected if $B_i\ge b$ and at least one of its good hot contacts has $z_i\in I$. Given any $\delta>0$, if $\eta$ is sufficiently small then each selected probe admits a choice $L_i$ from (7) satisfying
$$
 L_i(z_i(x))j_l^*(x)\ge-\delta
$$
on all its good contacts at both leads.

Indeed if this failed as $\eta\to0$, take the offending lines in the form $x=c_i+d_i z$ with $0<d_i\le1/b$. Their intercepts in this form stay bounded because of the selected points. Extract convergent coefficients and selected points, allowing $d_i\to0$. Their limit is one of the anchored lines of Section 4. Choose a valid function from (7) for this limiting line. A violating good contact for this choice on each offending line has a further subsequence converging to an intersection of the limiting line with one of the two closed contact arcs, with product at most $-\delta$, impossible.

Now choose any nonnegative Lipschitz function $\chi$ supported in the interior of $I$, strictly positive somewhere. The right side of (6) is strictly positive by Section 4. But we show the left side tends to zero.

First consider only $B_i\ge b$. On good contacts the test vanishes except at hot contacts of selected probes when $\eta$ is sufficiently small, because the cold return logits stay a fixed distance from $I$. Wherever it is nonzero, $j_H^*>0$ and $L_i(z_i)\ge.005$. Thus the absolute test contribution with the ideal currents on good contacts is at most
$$
 200\|\chi\|_\infty\left(
 \sum_{i\text{ selected},l}\int_{\rm good} L_i(z_i)T_{li}j_l^*\,dx
 +4X\delta\right).
$$
The error term uses the two lead capacities. Replace the ideal currents by actual ones at cost $O_X(\eta)+o(1)$ on this compact good set. Restore the discarded contacts in the sum. The cost tends to zero on compact sets for fixed $X,\eta$ by (4), and is uniformly small in the tails by (5) since the list has bounded coefficients. The complete sum tends to zero by (3) because each $L_i$ is affine. Thus the tested contribution from $B_i\ge b$ tends to zero. Here one takes $X$ large, then $\delta$ small, then $\eta$ small and finally the sequence limit.

For the remaining slopes $B_i<b$, replacing $\chi(z_i)$ by $\chi(A_i)$ costs at most $K_\chi b$ by (1). The resulting sum tends to zero by (2) after subtracting the contribution from $B_i\ge b$, which tends to zero by (3). Sending $b$ to zero contradicts (6). This proves the forest obstruction without temperature, potential or contact restrictions.
