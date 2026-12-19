---
title: "A global matched-heat bound for two reciprocal one-mode probes"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
---

**Proposed computer-assisted theorem.** At lead temperatures $2$ and $1$, with one mode at each lead and exactly two individually balanced one-mode Fermi probes, every reciprocal engine at positive hot heat no greater than the heat of the best direct engine satisfies
$$
 P\le0.390 .
$$
The bound includes arbitrary real biases, arbitrary probe potentials, all positive probe temperatures, internal probe coupling, and energy-dependent measurable reciprocal scattering. The same bound holds under exact equality of the heat input. Together with the earlier local construction, this places the two-probe power supremum in
$$
 (0.37038077406152,\ 0.390] .
$$
The lower endpoint relies on that construction. The new upper proof does not use its stationarity or local optimality. The upper bound also separates two probes from [unrestricted finite probe counts](../2026-12-19-contacts/README.md), which give more than $0.4316226$ even at exact heat and with one mode per probe.

# Model and pointwise reduction

Set $k_B=h_{\rm Planck}=1$, $\mu_H=0$ and $\mu_C=v>0$. Zero bias gives zero power. A negative bias is equivalent by particle-hole reflection. Work on the full energy line using $x=E-v$, $h=(x+v)/2$, $F(z)=1/(1+e^z)$. The hot and cold occupations are $F(h),F(x)$. Write $z_i=a_i+\beta_i x$, $\beta_i>0$, and $f_i=F(z_i)$ for each of $A,B$. Each terminal has a single channel. Allow all nonnegative reciprocal transmissions $T_{ij}=T_{ji}$ with incident sums at most one. This includes reciprocal unitary scattering. Write
$$
 j_i=\sum_jT_{ij}(f_i-f_j),\quad P=v\int j_H,\quad Q=\int E j_H.
$$
Each probe has $\int(1,x)j_i=0$. The direct reference is the full favorable exchange $x>v$ maximizing $v\log(1+e^{-v})$ over $v$. With $u$ its maximizing bias, the heat is
$$
 Q_*=2u\log(1+e^{-u})-3\operatorname{Li}_2(-e^{-u})<1.5209252.
$$
We assume $0<Q\le Q_*$. The [contact calculation](../2026-12-19-contacts/contact.md) gives the derivation and rational enclosure, rechecked here.

Use prices $p_H=p=v-\lambda(v+x)$, $p_C=0$, and any affine probe prices. For $\lambda\ge0$, the integrated reward is $P-\lambda Q$. An exchange $ij$ pays $(p_i-p_j)(f_i-f_j)$ per unit. It suffices to bound the best matching at each energy. In fact, orient the nonzero particle flows from higher to lower occupation. Decompose this acyclic flow into paths from net sources to net sinks. Replace each path by a direct link carrying its flow, using as transmission the flow divided by the occupation gap between endpoints. This gap is at least every individual gap on the path. The replacement respects all capacities and preserves net currents. It gives a bipartite fractional matching, a convex combination of integral matchings by bipartite matching integrality. This is the earlier [current projection](../2026-12-19-current-projection/README.md).

Consequently with $[t]_+=\max(0,t)$, form the positive part of each pair reward. The greatest payable amount is the largest sum on the three pairings
$$
 (HC,AB),\quad(HA,BC),\quad(HB,AC).
$$
Unused pairs may reflect independently. Integrating an upper bound on that maximum and adding $\lambda Q_*$ bounds $P$.

# A high-bias exclusion from six necessary contacts

The whole range $v\ge10$ can be excluded without subdivision in the state variables. This argument uses no heat constraint. Take $m=31/20$, $\lambda=0$ and $p_i=m z_i-x$ at both probes. The internal reward is nonpositive. The direct positive reward integrates to $v\log(1+e^{-v})<0.0005$. Separately at the hot and cold contacts use
$$
 D_b(t)=\sup_z(t-mz)(F(bt)-F(z)),
$$
at $(b,t)=(1/2,E)$ and $(1,x)$ respectively. Both functions are even. Their integrated sum is independent of $v$ by translation and is below $0.404$. The replay checks this by the [contact enclosure](../2026-12-19-contacts/envelope.py) at zero bias, grid spacing $1/40$, where the direct term vanishes.

Each of the following windows has integrated contact bound greater than $0.022$. This follows just by taking $z=(b+1/m)t/2$ in the supremum and integrating its two Fermi moments exactly with enclosures. The table gives rounded lower witnesses.

| Lead | Positive argument range | Trial integral on one sign |
|:---|---:|---:|
| Hot, inner | $[1,3.9]$ | 0.022502 |
| Hot, outer | $[4.75,6.75]$ | 0.022480 |
| Cold, inner | $[1,2.3]$ | 0.024727 |
| Cold, outer | $[4,6]$ | 0.026401 |

Here and below a window of one sign is a single interval. If $P\ge0.390$, in each window of each sign a probe must give strictly positive contact reward somewhere. Otherwise remove the corresponding entire window contribution, obtaining $P<0.404+0.0005-0.022$. The possible overcount of direct exchanges in this argument is harmless. A positive contact requires the actual probe logit strictly between $bt$ and $t/m$.

* Choose a probe $B$ serving the positive inner hot window and a probe $A$ serving the negative inner cold window. They must differ. Every energy in the latter is later than every energy in the former, while the logit must go from positive to negative. A probe logit is strictly increasing.
* The positive outer hot window must use $B$, since it too precedes the negative inner cold window. Similarly the negative outer cold window must use $A$, since it follows the positive inner hot window. Here $6.75<10-2.3$ and $3.9<10-6$.
* The negative inner hot window cannot use $A$. It would require $z_A>-3.9/m$ before the negative outer cold window where $z_A<-4/m$. Thus $B$ serves both inner hot signs. The positive inner cold window cannot use $B$, which earlier attained a logit above $4.75/2>2.3$. Thus $A$ serves both inner cold signs.

Taking the two secants gives $1/2<\beta_B<1/m$ and $1/m<\beta_A<1$. Write $T_i^{\rm temp}=1/\beta_i$ for temperature and $\mu_i=v-a_i/\beta_i$ for potential. From the positive inner hot contact,
$$
 \mu_B<3.9(1-m/2).
$$
The negative inner cold contact gives $\mu_A>v-2.3(1-1/m)$. Across the partition $\{H,B\}$ to $\{C,A\}$ the potential increases by at least $v-1.70$ and every temperature difference is at most one.

For two Fermi states, set $d=|T_i^{\rm temp}-T_j^{\rm temp}|$ and $w=\mu_i-\mu_j$. Integration on the favorable half-line gives
$$
 J_{ij}=\int [f_i-f_j]_+ = [w]_+ + d\log(1+e^{-|w|/d}). \tag{1}
$$
For $d=0$ the second term is zero. For example, if $i$ is hotter the logits cross at $(\mu_j-\mu_i)/d$ and the favorable energies are above the crossing. The two upper tail integrals give $d\log(1+e^{w/d})$, equivalent to (1). The colder case follows by reflection.

By probe balance the hot current integrates to the flow across this partition. Applying (1) separately to all four pairs yields
$$
 P\le 4v e^{1.70-v}\le40e^{-8.30}<0.01,
$$
a contradiction. This excludes the entire half-line.

# Compact coordinates and binary prices

Consider now $0\le v\le10$. The finite checker splits this interval into panels. Use the probe coordinates
$$
 d_i=\frac{2\beta_i}{1+2\beta_i},\qquad
 \alpha_i=\frac{a_i}{1+2\beta_i},\qquad
 z_i=\frac{\alpha_i+d_i x/2}{1-d_i}.
$$
Thus $0<d_i<1$. Use the closed coordinate ranges $d_i\in[0,1]$, $\alpha_i\in[-32,32]$ with the two intercept endpoints representing all farther values. This is sufficient for the clipped contact test below. At $|x|\le64$, $\alpha_i\ge32$ implies $z_i\ge32$ and the negative counterpart holds as well. Tests needing the true intercept explicitly exclude a cell touching these endpoints. Relabel probes so their represented coordinates obey $\alpha_A\le\alpha_B$.

The first test on a box uses $\lambda=0$ and probe prices chosen independently from $0,v$. Define
$$
 U_i=\int[\min(f_H,f_C)-f_i]_+,\qquad
 V_i=\int[f_i-\max(f_H,f_C)]_+ .
$$
The excess over the direct current $J_{HC}$ is at most the minimum of
$$
 U_A+U_B,\quad V_A+V_B,\quad
 U_A+V_B+J_{BA},\quad U_B+V_A+J_{AB}. \tag{2}
$$
For both probe prices zero, only the best hot link pays and its excess over the direct positive part is bounded by the first expression. For both prices $v$, use the cold link, giving the second. With $p_B=v,p_A=0$, the pairing $HC,BA$ is covered by direct plus $J_{BA}$. For $HA,BC$ if both pay, the sum before taking positive parts is the sum for $HC,BA$ before taking positive parts. If only one pays, the extra over direct is bounded by the corresponding $U_A$ or $V_B$ integrand. The remaining pairing pays zero. Interchanging names gives the other case.

Use $U_i\le\min(J_{Hi},J_{Ci})$ and $V_i\le\min(J_{iH},J_{iC})$. If $1\le T_i^{\rm temp}\le2$ and $z_i(v)\le v$, then $z_i\le\max(h,x)$ everywhere and $U_i=0$. Under the reverse inequality at $v$, $V_i=0$. The code bounds temperatures and shifted potentials $\nu_i=\mu_i-v$ by outward rounding the expressions
$$
 T_i^{\rm temp}=2(1-d_i)/d_i,\qquad \nu_i=-2\alpha_i/d_i
$$
in millionths. The test is skipped if a slope box touches $d_i<64/2^{18}$ or an intercept cap is touched. The zero tests at $v$ use $\nu_i\ge(1-T_i^{\rm temp})v$ or its reverse throughout the box.

Formula (1) increases in $w$ and in $d$, so take the two upper endpoints separately. For the logarithm, round $|w|/d$ down to thousandths with an additional upper cap of 64, then bound
$$
 \log(1+e^{-q})=-\log(1-F(q))
 \le F(q)+\frac{F(q)^2}{2(1-F(q))}.
$$
This follows by summing the geometric upper estimate on terms of order two and higher. The code uses the upper occupation enclosure there. It multiplies the resulting total current bound by the panel's largest bias.

# Affine prices and restricted contact rewards

The second test uses $\lambda\in[0,1/5]$, $1/4\le m\le2$, $-1\le s\le0$, $|r|+|t|\le3$, $|t|\le1$, $2|t|\le4m$ and
$$
 p_A=r+s x+m z_A-t,\qquad
 p_B=r+s x+m z_B+t.
$$
The extra intercept difference can help because the two probes must balance separately. The intervals for $z_i$ retain the labels of the two affine states, so each pairing pays for at most one use of either state.

Work on one rectangle consisting of a bias panel $v_-\le v\le v_+$ of width $b$ and one energy cell of width $e=1/n$ inside $[-64,64]$. For each probe use a range $[l_i,r_i]$ enclosing the values of $z_i$ over its parameter box and energy cell, clipped to $[-24,24]$ and rounded outward to thousandths. The true values beyond these two limits are understood to be possible whenever the corresponding endpoint is reached. To compute a range, use the extreme $\alpha_i$ and energy values, then choose the appropriate $d_i$ endpoint by the sign of $\alpha_i+x/2$. If a chosen endpoint is 1, the program uses the full outward extreme for that side.

## The internal pair

For $t=0$ the internal reward is nonpositive. For $t<0$ swap the labels in this calculation and replace $t$ by its absolute value. For $t>0$ only $0<y=z_A-z_B<2t/m$ can pay positively. Bound the reward by
$$
 (2t-my)y\,g(\max(0,l_B,-r_A)),\qquad
 g(u)=F(u)(1-F(u)).
$$
This follows from the mean value theorem since $g$ is even and decreasing on the positive half-line. The bound remains valid at clipped endpoints. Maximize the quadratic over
$$
 \max(0,l_A-r_B)\le y\le\min(2t/m,r_A-l_B).
$$
Use zero as the lower endpoint if $l_A=-24$ or $r_B=24$, and discard $r_A-l_B$ from the upper test if $r_A=24$ or $l_B=-24$. Empty positive ranges pay zero. The program compares the endpoints with the vertex $t/m$. This produces a constant upper bound for the internal edge throughout the cell.

## A single contact

At a grid corner a contact pays
$$
 J(z)=(u-mz)(F(a)-F(z)),
$$
where $a=h$ or $x$ and $u$ is the corresponding lead price minus the probe price with its $m z$ term omitted. The function is strictly concave in $F(z)$, as proved in the [contact paper](../2026-12-19-contacts/contact.md). Therefore its derivative with respect to $z$ changes sign only once, from positive to negative. A positive payoff requires $z$ between $a$ and $u/m$.

First restrict to the clipped range. The code brackets a maximizer on $[-24,24]$ by two searches on the thousandth grid using
$$
 J'(z)=(u-mz)g(z)-m(F(a)-F(z)).
$$
A lower bracket moves inward only on certified positive derivative, and an upper bracket only on certified negative derivative. A bracket endpoint may remain at its outer boundary. If the probe range lies wholly to one side of the final bracket, use the payoff at the nearer endpoint of that range. Otherwise, writing $[L,U]$ for the bracket, a bound is the larger of the two positive endpoint payoffs plus
$$
 \frac{(U-L)^2}{8}
 \big(2m+\max(|u-mL|,|u-mU|)\big)g(\max(0,L,-U)).
$$
This follows from the linear interpolation remainder applied to $J$ and $|g'|\le g$. Zero is always allowed. The search need not place any particular grid point at the true maximizer.

The loss from replacing an unrestricted $z$ by its clipped value, before taking positive parts, need only be controlled for profitable $z$. At $z>24$, if $a\ge24$ the entire profitable payoff is at most $|u-ma|e^{-24}$. If $a<24$, then $u\ge mz$ and the increase over $J(24)$ is at most $(u-24m)e^{-24}\le |u-ma|e^{-24}$. The negative tail follows by reflection. These errors are included in the uniform charge below. The argument works for all actual logits, including unbounded endpoint coordinates.

## Integrating over each rectangle

Take the largest of the three matching bounds at each grid corner, using the cell's internal bound and the restricted contact calculations. No single optimizer is assumed across an energy interval. At each evaluation point freeze the maximizing matching and its actual occupied contact logits. If an internal edge contributes, replace it by the constant upper bound just derived. The resulting smooth function dominates the selected reward at that point. At all four corners it is bounded above by the corresponding calculated envelope, up to clipping and arithmetic charges. In particular, none of the unknown probe slopes contributes to the following interpolation remainders.

For completeness put
$$
 \nu=\max(\lambda,|\lambda+s|),\qquad
 \sigma=\max(\lambda,|s|),
$$
$$
\begin{aligned}
 M_H&=\max\big(v_+,\ |t|+\max_{w=v_-,v_+}|(1+s)w-r|\big),\\
 M_C&=\max((1-\lambda)v_+,|r|+|t|),\\
 A_H&=M_H+\max(2\lambda,|2\lambda+2s+m|)|h|+(1-\lambda)b+\nu e,\\
 A_C&=M_C+\max(\lambda,|m+s|)|x|+(1-\lambda)b+\sigma e.
\end{aligned}
$$
These bound the absolute price gaps multiplying the hot and cold occupations throughout the rectangle after freezing. At the evaluation point the direct price is $v-2\lambda h=(1-\lambda)v-\lambda x$. A profitable contact has $|u-mz|\le|u-ma|$, with the hot expression $u-ma=(1+s)v-r\pm t-(2\lambda+2s+m)h$ and cold expression $-r\pm t-(s+m)x$. The last two terms of each $A$ bound the variation after freezing. Zero contact rewards may be dropped.

Let $J_0$ denote the resulting smooth function. The product rule, $|F''|\le g$ and $|(\log g)'|\le1$ give
$$
\begin{aligned}
 \sup |(J_0)_{vv}|&\le(1-\lambda+A_H/4)\frac{g(h)}{1-(b+e)/2},\\
 \sup |(J_0)_{xx}|&\le(\nu+A_H/4)\frac{g(h)}{1-(b+e)/2}
                  +(2\sigma+A_C)\frac{g(x)}{1-e}.
\end{aligned}
$$
Here we used $\exp(t')\le1/(1-t')$ for changes $0\le t'<1$. Two successive linear interpolations cost at most the first bound times $b^2/8$ plus the second times $e^2/8$. Integrate these nonnegative bounds in energy, extending them to the full line, using $dx=2\,dh$ and
$$
 \int_{\mathbb R}g=1,\qquad \int_{\mathbb R}|x|g(x)\,dx=2\log2<7/5 .
$$
This is the rational expression `err` in `replay.py`. The integrated bilinear interpolant is at most the larger of the two bias endpoint trapezoids, using the respective corner bounds from every energy cell. The code permits different bounds from the two cells at a shared endpoint.

## Tails

For each price choice the checker verifies that both hot and both cold expressions $u/m$ are affine with slopes in $[1/2,2]$ and intercepts of absolute value at most 12. Thus both lead logits and every profitable contact logit have the same sign and absolute value at least $|x|/2-12$ for $|x|>64$. The direct or external pair reward is bounded by
$$
 (40+8|x|) e^{12-|x|/2}.
$$
Indeed use $|p|$ on the direct exchange and $|u-ma|$ on the contacts, applying the checked price ranges. Both tails together cost at most $4(40+8\cdot66)e^{-20}$.

A nonzero $t$ is used only if at least one probe box has $\beta_i\ge1/10$, $z_i(64)\ge24$, $z_i(-64)\le-24$ and avoids the two intercept caps. A profitable internal exchange then has logit distance at most $2|t|/m\le4$. On both tails the entire intervening logit segment has magnitude at least $20+(|x|-64)/10$. The internal payoff integrates to at most $80e^{-20}$ since its quadratic factor is at most $t^2/m\le4$.

# Exact checker and scope

The grid has scale $K=10^3$ in energy and logit, $S=10^4$ in prices and $T=10^{13}$ in occupation. The checker uses the rational enclosure
$$
 \frac{999000499833374991}{10^{18}}\le e^{-1/1000}
 \le\frac{999000499833374992}{10^{18}},
$$
verified by alternating Taylor sums of orders seven and six. Repeated outward rounding of powers at scale $10^{18}$ bounds every needed nonnegative exponential argument with the negative sign. Convert to $F$ at scale $T$, checking an error at most two units, then use reflection for the negative arguments. Rounding $T F(1-F)$ down using the tabulated occupation and adding four gives an upper bound with error at most six units because $y(1-y)$ is 1-Lipschitz on $[0,1]$. The derivative test guards its sign with $10(|u-mz|+m)$ times one occupation unit, covering both the $g$ and difference errors. The mixed integer products use signed 128-bit intermediates.

Each external price magnitude needed for a clipped contact, each $|u-ma|$ and the direct price are below 300 on the finite grid. Allowing two external contributions per matching, an overall charge of $0.00002$ covers the grid and both tails since
$$
 4(40+8\cdot66)e^{-20}+80e^{-20}
 +128\cdot2\cdot300(e^{-24}+4/T)<0.00002 .
$$
In addition to this charge, the integrated interpolation error and $1.5209252\lambda$ are rounded up jointly into an integer fee at scale $SK$. All accumulated reward comparisons are exact.

The state boxes use coordinates scaled by $2^{18}$. At each prescribed split bisect the longest coordinate among those still splittable, weighting a slope-coordinate length by three and resolving ties in the order $(\alpha_A,d_A,\alpha_B,d_B)$. Discard a box only if its first intercept lower endpoint exceeds the second intercept upper endpoint. The tree string is read in preorder. A plus sign splits both children, an uppercase C verifies (2), and a lowercase letter selects an affine price test from the corresponding panel's list starting at a. Skipped boxes do not consume symbols. The checker requires both children to pass and consumes every symbol in the supplied tree. Thus neither the chosen price search nor any floating estimate enters the proof.

For reproduction use `python3 -B replay.py` with the sibling contacts folder in place. The Python stage checks the analytic constants, high-bias exclusion and every fee. It then compiles `verify.cpp` with undefined-behavior sanitization and passes the checked data and trees to the executable. This covers the entire bias range. The result assumes fixed one-mode capacities for both probes. The computed gap to the [local construction](../2026-12-19-local/README.md) remains positive, and no assertion of global optimality of that design follows. This is an AI-assisted proof proposal for independent review.
