---
title: "A finite power cost for using only two or three distinct Fermi states"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
---

**Proposed computer-assisted bounds.** In the reciprocal engine at lead temperatures 2 and 1 and the maximum-power direct engine's heat $Q_*$, give each external lead a single mode. Permit any finite number of individually balanced Fermi probes and any finite mode count at each. Let $P^{[k]}$ be the supremum when at most $k$ different probe states occur. Then
$$
 P^{[2]}<0.43154,\qquad P^{[3]}<0.43162 .
$$
These upper bounds hold for $0<Q\le Q_*$ as well. The [unrestricted contact construction](../2026-12-19-contacts/README.md) exceeds $0.4316226$ at exact heat with one mode at each probe. Thus no repetitions of three fixed states, even allowing the three to vary arbitrarily from one design to the next, can close the gap.

A state here specifies both temperature and chemical potential. The result is compatible with attaining the unrestricted supremum as a limit with two prescribed distinct temperatures and arbitrarily many potentials. For a comparison using only two states, [the four-band construction](../2026-12-19-networks/split.md) has a limiting relative gain of about $36.2073\%$ over the direct maximum power. The [large-resource theory](../2026-12-19-resource-rates/README.md) gives asymptotic orders. This note gives absolute bounds at two small state counts.

# Contact loss

Set $k_B=h_{\rm Planck}=1$, $x=E-v$ over the real line and $\mu_H=0,\ \mu_C=v$. By reflection take $v>0$, since zero bias gives zero power. Write
$$
 F(z)=(1+e^z)^{-1},\qquad g=F(1-F),\qquad
 a_H=(v+x)/2,\quad a_C=x .
$$
Each probe has an increasing affine logit $z_i(x)$ and occupation $F(z_i)$. Each lead has occupation $F(a_L)$. Currents satisfy $j_i=\sum_j T_{ij}(f_i-f_j)$ with nonnegative symmetric transmissions and row sums bounded by mode counts. Both $\int j_i$ and $\int xj_i$ vanish separately for each probe. Then $P=v\int j_H$ and $Q=\int(v+x)j_H$. The reference heat is $Q_*\simeq1.520925068455$.

Use the [contact proof and its prices](../2026-12-19-contacts/contact.md). On each bias interval $p_H=v-\lambda(v+x)$, $p_C=0$ and $p_i=r+sx+mz_i$ with $m>0$, $0\le\lambda\le1/5$. Thus the price reward integrates to $P-\lambda Q$ and internal pairs have nonpositive reward. At a lead let $a=a_L$, $u=p_L-r-sx$ and
$$
 J(z)=(u-mz)(F(a)-F(z)),\qquad D_L=\sup_z J(z).
$$
The contact bound integrates the larger of the direct reward and $D_H+D_C$, then adds $\lambda Q_*$. Indeed each unit of direct transmission leaves at most the remaining fraction at each lead. The checker recomputes this bound with the sibling's rational enclosures.

On $x<v$ the direct reward is nonpositive, so the true reward has a further deficit at least $\Delta_H+\Delta_C$, where
$$
 \Delta_L=D_L-\max\bigl(0,\max_i J(z_i)\bigr)\ge0.
$$
All losses below concern this region only. Allowing a different choice of maximizing label at every observation is valid, even when lead contacts are shared among several probes.

The unique optimizing logit $z^*$ solves $R_a(z^*)=u/m$ with
$$
 R_a(z)=z+\frac{F(a)-F(z)}{g(z)},\qquad
 J'(z)=-m g(z)(R_a(z)-u/m).
$$
Indeed $R_a$ ranges over the real line and
$$
 R_a'(z)=1+F(a)e^z+(1-F(a))e^{-z}\ge1+2\sqrt{g(a)}.
$$
The root increases in $u$ and $a$. Integrating the derivative from the maximum, stopping at radius $\rho$ if necessary, gives
$$
 D_L-J(z)\ge c\min\{\rho^2,|z-z^*|^2\},\qquad
 c=\frac m2 (1+2\sqrt{g(a)})g(|z^*|+\rho). \tag{1}
$$
This covers a skipped contact by using $z=a$, for which $J=0$.

# A finite set of observations

At each sampled lead and energy, enclose $z_i^*$ by $[L_i,U_i]$, using $i$ now as an observation index. Use a lower bound $c_i$ on (1) and set
$$
 d_i=c_i\min\{\rho_i^2,\operatorname{dist}([L_i,U_i],[a_i^-,a_i^+])^2\}.
$$
Here $[a_i^-,a_i^+]$ encloses that lead's logit. If the sum of the nonnegative observed losses is less than all retained $d_i$, every retained observation uses a genuine label with $|z_i-z_i^*|<\rho_i$ and pays a loss at least $c_i|z_i-z_i^*|^2$.

Suppose a set of observations has a linear relation $\sum_i w_i z_i=0$ on its assigned logits. Write
$$
 B(w)=\frac{\operatorname{dist}\bigl(0,\ \sum_i w_i [L_i,U_i]\bigr)^2}
 {\sum_i w_i^2/c_i}. \tag{2}
$$
Use zero for a zero weight vector. By Cauchy–Schwarz the total loss is at least $B(w)$ subject to the preceding small-loss assumption. For a single label on a collection of points, any weights annihilating constants and $x$ give a relation. For three points the weights
$$
 (x_3-x_2,\ x_1-x_3,\ x_2-x_1)
$$
work. For longer lists the code takes a weighted least-squares affine fit to the interval midpoints, with weights $c_i$, then uses $c_i$ times the residual as $w_i$. The two normal equations give the required annihilation, checked exactly. Rescaling all $w_i$ by any common nonzero factor changes nothing.

The energies in each test are $x_j=b_j+\theta$ with the same translation $\theta\in[-1,1]$. Within each lead the centers have spacing at least two. Integrating observed losses over $\theta$ therefore counts each lead and energy at most once, apart from endpoints of measure zero. All relations annihilating $1,b_j$ also annihilate $x_j$.

## Two distinct states

At both leads take centers $(-8,-2.1,0.5)$. The code checks the two optimal logit intervals at each energy are separated by more than the sum of the chosen radii. Otherwise this trial contributes zero. Under the small-loss assumption, the hot and cold labels at each energy must therefore be different. With at most two states, their sum is the same affine function of energy at all three points, regardless of swaps of the labels.

Use the three-point weights on both leads, producing six weights in (2). Take the minimum of (2), the six $d_i$ and the trial threshold. This remains a valid lower bound even when the small-loss assumption fails. The checker tries several radius choices, taking the greatest certified lower bound on each translation cell.

## Three distinct states

The centers are
$$
 \begin{aligned}
 H &: -13.5,-11.5,-9.5,-7.5,-5.5,-3.5,-1.5,0.5,\\
 C &: -8,-6,-4,-2,0 .
 \end{aligned}
$$
Keep observations for which the checker finds a radius with $d_i\ge8\cdot10^{-6}$. For fewer than four retained observations on either lead return zero. Otherwise take the minimum of this threshold and the following instances of (2).

* Every triple using both leads, with the three-point weights.
* The entire retained hot list, using its least-squares relation.
* Every list obtained by deleting one retained cold observation, using its least-squares relation.

To verify sufficiency suppose total loss is below the threshold. If one label serves a triple using both leads, the first case applies. Otherwise any label serving both leads serves exactly one observation on each. Two such labels are impossible because they leave at least two observations on each lead for the one remaining label, giving a mixed triple. If one such label occurs, the two remaining labels each serve a single lead. All but one cold observation then share a label. If there is no such label, at least one lead uses just one label. Either the full hot case applies, or all cold observations share a label and any single deletion works. This proves the stated minimum without assuming how any label varies with $\theta$.

# Exact certificate

The [checker](check.py) recomputes all bias panels of the earlier [contact enclosure](../2026-12-19-contacts/envelope.py), including the high-bias bound for $v\ge6$. When a panel already satisfies a desired bound, its corresponding correction is zero. On all other panels the checker verifies $s<0,\ s+\lambda<0$ and $x<v$ in each sampled interval. Both $u$ and $a$ are then nondecreasing in $v$ and $x$. Thus the lower and upper corners of a translation and bias rectangle suffice to bracket each optimizing logit. Newton iteration only proposes brackets. The code verifies opposite signs of
$$
 (mz-u)g(z)+m(F(a)-F(z))
$$
at the endpoints using rational exponential enclosures.

The checker divides $[-1,1]$ into 200 equal cells for two states and 1,000 for three. It uses radii from $0.05,0.1,0.2,0.3,0.4,0.5$. In the first test, trial thresholds choose radii and additionally cap each lower bound. In the second test only the fixed threshold is needed. Every cell bound holds uniformly over its translation interval and its entire bias panel. Multiply each loss bound by the cell width and sum, then subtract from the contact upper bound. All unobserved losses are nonnegative.

Coordinates use scale $10^7$, occupations $10^{14}$ and lower estimates of $c_i,d_i$ and (2) use $10^{16}$. The factor $\sqrt{g(a)}$ is bounded from below by integer square root, and denominators in (2) are rounded upward. The comparisons with the targets are rational. The largest resulting bounds are below $0.431538411$ and $0.431619060$, respectively, proving the strict claims.

This AI-assisted certificate concerns the ideal reciprocal model. Neither upper bound is asserted sharp.
