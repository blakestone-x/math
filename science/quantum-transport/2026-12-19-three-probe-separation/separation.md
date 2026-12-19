---
title: "Three floating probes beat every two-probe engine at matched heat"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
---

**Proposed computer-assisted theorem.** Let $P_j$ be the supremum of ideal reciprocal power with at most $j$ individually balanced Fermi probes, one mode at every terminal, lead temperatures 2 and 1, and the heat input $Q_*$ of the maximum-power direct engine. The same notation may instead refer throughout to the cap $0<Q\le Q_*$. Then
$$
 P_0=P_1<P_2<P_3 .
$$
The new bound is
$$
 0.37038077406152<P_2\le0.37530<0.3753190017<P_3 .
$$
The strict separation from three probes exceeds $0.000019$ in power. It uses the [three-probe circuit](../2026-12-19-networks/windows.md) with seven swap bands and two links between probes. The lower bound on $P_2$ comes from the [strict local maximum](../2026-12-19-local/README.md), and the [one-probe theorem](../2026-12-19-one-probe/README.md) gives $P_0=P_1\simeq0.316346711370$. Disconnected probes can be added without changing either current.

The new step is an upper certificate over the whole two-probe parameter space. The [original bound](../2026-12-19-two-probe-ceiling/bound.md) gave $0.390$. A [secant estimate](../2026-12-19-two-probe-refinement/refinement.md) improved this to $0.380$. Here we retain the true dependence of the probe logits on energy inside each cell where their slopes are controlled. This allows tighter enclosures at the grid points. The new subdivision covers every bias, independently of both earlier trees.

# Setting and inherited estimates

Use the full energy line with $k_B=h_{\rm Planck}=1$, $\mu_H=0$, $\mu_C=v$ and $x=E-v$. Particle-hole reflection gives $v\ge0$ without loss. Write $F(z)=(1+e^z)^{-1}$, $g=F(1-F)$ and $f_i=F(z_i)$ with
$$
 z_H=h=(v+x)/2,\qquad z_C=x,\qquad
 z_i=a_i+\beta_i x,\quad \beta_i>0,\quad i=A,B .
$$
Each probe potential is arbitrary and each temperature is positive. For nonnegative symmetric measurable transmissions with row sums at most one, define
$$
 j_i=\sum_jT_{ij}(f_i-f_j),\quad
 \int(1,x)j_i=0\quad (i=A,B),\quad
 P=v\int j_H,\qquad Q=\int(v+x)j_H .
$$
This transmission class includes reciprocal unitary scattering. The hot budget satisfies $Q_*\simeq1.520925068455<1.5209252$ by the [contact calculation](../2026-12-19-contacts/contact.md).

Throughout the compact region we allow binary prices as in the original bound or the affine prices
$$
 p_H=v-\lambda(v+x),\qquad p_C=0,\qquad
 p_A=r+sx+mz_A-t,\quad p_B=r+sx+mz_B+t,\qquad \lambda\ge0 .
$$
The total integrated price reward is $P-\lambda Q$. At each energy its upper bound is the best matching reward, summing $(p_i-p_j)(f_i-f_j)$ over any choice of disjoint pairs. This follows by [current projection](../2026-12-19-current-projection/README.md). Unused channels may reflect. Add $\lambda Q_*$ after integration.

We use the same compact coordinates, ordering, binary cuts, prices and arithmetic rules as the original proof, with the internal secant estimate in the second proof. In particular
$$
 \alpha_i=\frac{a_i}{1+2\beta_i},\qquad
 d_i=\frac{2\beta_i}{1+2\beta_i},\qquad
 z_i=\frac{\alpha_i+d_i x/2}{1-d_i}
$$
permit boxes with $d_i\in[0,1]$. Each intercept endpoint $\pm32$ represents all farther values. On $|x|\le64$ the clipped contact ranges then cover all possibilities. Checks requiring the actual intercept exclude such endpoints. The existing charge $0.00002$ covers both energy tails, contact clipping at $\pm24$ and outward arithmetic errors. Its proof and the tail conditions on nonzero $t$ are unchanged.

# Five windows for high bias

For $v\ge10$ use the five-window argument of the second proof with $a=2.37$ and $m=31/20$. For clarity, assign $p_H=v$, $p_C=0$, $p_i=mz_i-x$ for the probes. Internal rewards are nonpositive. The direct integral is below $0.0005$. The contact envelope $\sup_z(w-mz)(F(bw)-F(z))$ at $(b,w)=(1/2,E),(1,x)$ has total integral below $0.404$, independent of bias by translation.

The midpoint trial $z=(b+1/m)w/2$ gives more than $0.030$ on each sign of the inner hot window $0<|E|<4.74$, on $4.74<E<7.63$ and on each sign of $0<|x|<2.37$. These are five separate intervals. If any lacks a strictly positive contact, $P<0.404+0.0005-0.030=0.3745$. For any possible counterexample all five must have a positive contact.

The negative cold window requires a probe $A$ with negative logit after both positive hot windows. Since logits increase, the other probe $B$ must serve both positive hot windows. Its logit exceeds $2.37$ on the outer contact, excluding it from the positive cold window. Thus $A$ serves both cold signs. The two secants and potential bounds from the second proof now give
$$
 1/m<\beta_A<1,\qquad \mu_A>v-a(1-1/m)>0.
$$
Indeed at a positive contact the logit is strictly between $bw$ and $w/m$. For $E<0$ the last display implies $z_A(E)<E/m$, forcing $B$ to serve the negative hot window as well. Consequently $1/2<\beta_B<1/m$ and $\mu_B<2a(1-m/2)$. Across $\{H,B\}$ to $\{C,A\}$ each potential increase exceeds $v-2$, as $a(1-1/m)+2a(1-m/2)<2$. Every temperature difference is at most one. Particle balance and formula (1) of the original bound imply $P\le4v e^{2-v}<0.014$. This proves the exclusion without a heat constraint.

# Interpolation with the true probe slopes

We now explain the new test on $0\le v\le10$. In each box where it is used the code requires $0<d_i\le4/5$ and $|\alpha_i|\le1$. Thus $0<\beta_i\le2$ and $|a_i|\le5$. Other boxes can still use the original tests.

Let the bias interval have endpoints $v_-,v_+$ and length $b$. The energy cell has length $e=1/n$, $n\ge10$. First interpolate in bias at fixed energy. Then at each endpoint bias interpolate in energy, with the actual parameters $a_i,\beta_i$ fixed. For either interpolation one need only freeze a maximizing matching at the point being bounded. Its smooth reward at each endpoint is bounded by that endpoint's optimal matching reward, even if the matching changes or individual terms become negative. The error estimates below are uniform over the possible matchings. This order of the two interpolations avoids any mixed derivative estimate.

## Bias interpolation

For both probes, $z_i$ and $p_i$ are independent of $v$ at fixed $x$. Only a pair involving $H$ contributes to the second derivative, with
$$
 |\partial_{vv} J|\le (1-\lambda+|p_H-p_j|/4)g(h)
$$
by the product rule and $|F''|\le g$. At the evaluation point a paying hot contact to probe $j$ has $|p_H-p_j|\le |p_H-r-sx\pm t-mh|$, since its logit lies between $h$ and the point where the price gap vanishes. Direct exchange has $p_H=v-2\lambda h$. Thus with
$$
 \begin{aligned}
 M&=\max\{v_+,|t|+\max_{w=v_-,v_+}|(1+s)w-r|\},\\
 c&=\max\{2\lambda, |2\lambda+2s+m|\},\qquad
 \nu=\max\{\lambda,|\lambda+s|\},\\
 A&=M+\tfrac75 c+(1-\lambda)b+\nu e ,
 \end{aligned}
$$
the integrated bias interpolation cost is at most
$$
 B_v=\frac{b^2}{8}\left(1-\lambda+\frac A4\right)
 \frac{2}{1-(b+e)/2} .
$$
This is the bias part of the original estimate. The gap varies by at most $(1-\lambda)b$ over this interpolation. Also $|(\log g)'|\le1$, $\int g=1$, $\int |u|g(u)\,du=2\log 2<7/5$ and $dx=2\,dh$. The extra $\nu e$ and $e/2$ in the expression are harmless. The code checks $b+e<2$.

## Energy interpolation

At fixed endpoint bias write $z_i=a_i+\beta_i x$, $p_i=\gamma_i+\delta_i x$ for all four terminals, including the leads. Let
$$
 I_i\ge\max_j|\gamma_i-\gamma_j|,\qquad
 D_i\ge\max_j|\delta_i-\delta_j|
$$
uniformly over the box. For any fixed matching the second derivative of its reward is bounded in absolute value by
$$
 \sum_i\beta_i g(z_i)
 \left[2D_i+\beta_i I_i+D_i(|a_i|+|z_i|)\right]. \tag{1}
$$
Indeed the product rule on the pair $ij$ produces $2(\delta_i-\delta_j)(f_i'-f_j')$ and $(p_i-p_j)(f_i''-f_j'')$. Use $|f_i'|=\beta_i g(z_i)$, $|f_i''|\le\beta_i^2 g(z_i)$ and $\beta_i|x|\le |z_i|+|a_i|$. Each terminal occurs at most once.

Over a cell, relative to the evaluation point, the logit changes by at most $\beta_i e$ and $g$ increases by a factor at most $1/(1-\beta_i e)$. The supremum of (1) on the cell is therefore bounded using $|z_i|+\beta_i e$ in the bracket and $g(z_i)/(1-\beta_i e)$ outside. Integrating that nonnegative error estimate over $[-64,64]$ and extending the integral to the line, the energy interpolation cost is at most
$$
 B_x=\frac{e^2}{8}\sum_i
 \frac{D_i(17/5+|a_i|+\beta_i e)+\beta_i I_i}{1-\beta_i e}. \tag{2}
$$
Here $\int \beta_i g(z_i)\,dx=1$ and $\int\beta_i |z_i|g(z_i)\,dx<7/5$ for every fixed true probe. The bound is uniform even if a probe slope tends to zero.

The resulting integrated bound uses the larger of the two endpoint-bias trapezoids plus $B_v+B_x$. For this test, contact and internal rewards at each grid point use the logit ranges for that point alone. The original tests used ranges enclosing an entire cell. With steeply changing logits this difference can remove substantial excess in the upper estimate.

## Arithmetic and replay

The program computes the intercept and slope enclosures of all four logits and prices at scale $S=10^4$. In particular the probe price intercept is $r\pm t+m\alpha_i/(1-d_i)$ and its slope is $s+m d_i/(2(1-d_i))$. The code uses outward integer division and the correct denominator endpoint for each intercept sign. It obtains $I_i,D_i$ by subtracting opposite endpoints. Each summand in (2) is rounded upward at scale $S$, then their sum times $e^2/8$ is rounded upward at scale $10^7$. The remaining charge $B_v+0.00002+1.5209252\lambda$ is rounded up separately at the latter scale. With $n\le500$, $|a_i|\le5$, $\beta_i\le2$, $|\gamma_i|\le14$, $|\delta_i|\le5$, these additional calculations fit in signed 64-bit integers.

In the preorder trees a plus sign calls for both children and uppercase C denotes a binary cut. A lowercase letter selects a price for the original whole-cell test. Uppercase letters select prices for the new endpoint test, with a hash sign replacing uppercase C in this alphabet. Prices in each panel are indexed from the first letter. The supplied plans guide the verifier but are never trusted as bounds. All comparisons use integer or rational arithmetic and analytic enclosures.

The [driver](replay.py) checks the heat budget, tail bounds, high-bias windows and the two charges listed in each price row. It then compiles the [integer verifier](verify.cpp) with undefined-behavior sanitization and passes all 200 panels and the full subdivision data to it. The verifier computes (2) separately for every endpoint test. The proof needs no assumption on how the price lists or the partitions were found.

This is an AI-assisted mathematical proposal for independent review. No sharpness claim for $P_2$ or $P_3$ follows.
