---
title: "The global maximum of reciprocal two-probe power at matched heat"
date: "19 December 2026"
geometry: margin=0.85in
fontsize: 11pt
---

**Proposed computer-assisted theorem.** With one mode at each terminal, lead temperatures $2,1$ and two floating Fermi probes, the global maximum of reciprocal power is the [previous stationary value](../2026-12-19-local/frontier.md)
$$
 \boxed{0.37038077406152 < P_0 < 0.37038077406154.}
$$
This holds both at the heat $Q_*$ of the maximum-power direct engine and under the cap $Q\le Q_*$. Every maximizer uses the same five state parameters and the same swap pattern almost everywhere, up to particle-hole reflection and relabeling the probes. The power gain over the direct maximum is about $17.08064625\%$. This is a result for ideal measurable scattering. Finite rational filters can approach the maximum but cannot attain it.

The new estimate is global. It strengthens the [previous upper bound](../2026-12-19-three-probe-separation/separation.md) of $0.37530$ by excluding all states outside the [local cube](../2026-12-19-basin/larger.md) of radius $0.010$. Two independent trees serve different purposes. The exterior tree bounds arbitrary positive temperatures and unrestricted potentials. In the remaining compact region a price vector fixed across each box allows interpolation at just 32 vertices. One-sided curvature estimates keep the interpolation cost small, even when the best pairing changes. Both verifiers use integer arithmetic.

# 1. Model and quantitative statement

Set $k_B=h_{\rm Planck}=1$, $\mu_H=0$, $\mu_C=v$ on the full energy line. The occupation function is $F(z)=1/(1+e^z)$. Use $x=E-2v$, with the four occupations $f_i=F(z_i)$ given by
$$
 z_H=v+x/2,\quad z_A=a+bx,\quad z_B=d+ex,\quad z_C=v+x.
$$
Each probe is an equilibrium reservoir with inverse temperature $b>0$ or $e>0$, and arbitrary potential. For symmetric measurable probabilities $T_{ij}=T_{ji}\ge0$ with $\sum_{j\ne i}T_{ij}\le1$, put
$$
 j_i=\sum_{j\ne i}T_{ij}(f_i-f_j),\qquad
 P=v\int j_H,\qquad Q=\int (2v+x)j_H .
$$
Both probes separately satisfy $\int(1,x)j_i=0$. There is no heat leak or control cost. The [benchmark](../2026-12-19-contacts/contact.md) has $Q_*=1.520925068455\ldots$ and direct power $0.316346711370\ldots$. Zero bias gives zero power. Reflecting $E$ and all potentials, while reflecting the transmission profiles, preserves heat and power and lets us take $v\ge0$.

Write $y=(v,a,b,d,e)$ and let $y_0$ be the exact [certified root](../2026-12-19-local/root.txt) in the first five coordinates, within $10^{-19}$ of the listed decimals. Numerically,
$$
 y_0\simeq(1.5140691998,1.1947300898,0.8707558997,1.6563913344,0.5277986332).
$$
After reflection let $\delta$ be the smaller Euclidean distance to $y_0$ over the two probe labelings. Our quantitative conclusion under the cap is
$$
 P_0-P\ \ge\ \min\left\{10^{-8},\,0.010\,\delta^2\right\}.       \tag{1}
$$
In fact the exterior and middle exclusions below show that every state with $P\ge P_0-10^{-8}$ has $\delta\le0.001$.

The [local theorem](../2026-12-19-local/frontier.md) constructs the optimum using full swaps in the following bands. Reflect every unused mode. Endpoints are rounded here and defined exactly there.

| Pair | Active intervals in $x$ |
|:---:|:---|
| $HB$ | $(-\infty,-5.22478053),\ (-5.11975296,z),\ (t,\infty)$ |
| $AC$ | $(-\infty,-2.69482553),\ (-2.47082156,z),\ (t,\infty)$ |
| $HC$ | $(z,t)$ |
| $BA$ | $(1.34611886,5.14035157)$ |

Here $z\simeq0.18119255$ and $t\simeq16.83440289$. This construction uses symmetric permutation matrices and $Q=Q_*$. The same theorem proves uniqueness of the probabilities almost everywhere at $y_0$, without requiring unique phases. The [larger cube estimate](../2026-12-19-basin/larger.md) gives
$$
 P_0-P\ge0.010\,\|y-y_0\|_2^2
 \quad\text{for}\quad \|y-y_0\|_\infty\le0.010 .
$$
Sections 2 through 5 give $P<0.370380761$ unless a labeling belongs to this cube. This proves (1) and the theorem.

# 2. Prices and exterior exclusion

Put $p_H=v-\lambda(2v+x)$, $p_C=0$, with affine $p_A,p_B$ and $\lambda\ge0$. Let $g_{ij}=(p_i-p_j)(f_i-f_j)$. The [current projection theorem](../2026-12-19-current-projection/README.md) bounds $\sum_i p_i j_i$ by the best ordinary matching reward. One proof routes the current downhill in occupation, compresses each source-to-sink path to a single edge using its larger occupation difference, then uses fractional matching integrality on the resulting bipartite graph. Compression weakly decreases incident capacities. By probe balance and the heat cap,
$$
 \begin{split}
 G&=\max\{[g_{HB}]_++[g_{AC}]_+,\ [g_{HC}]_++[g_{AB}]_+,
            \ [g_{HA}]_++[g_{BC}]_+\},\\
 P&\le \lambda Q_*+\int G(x)\,dx .
 \end{split} \tag{2}
$$
These prices need only be feasible for the bound. Their discovery is outside the verification.

Use shifted variables
$$
 Y=(v,r,b,t,e),\qquad r=a-v,\quad t=d-v
$$
where henceforth $t$ denotes the offset of the second probe. The exterior calculation proves $P\le0.3703807$ unless, after relabeling, $Y$ lies in
$$
 R=[1.15,1.95]\times[-.55,-.12]\times[.75,.96]\times[.04,.30]\times[.50,.58]. \tag{3}
$$
We detail all changes from the [previous compact proof](../2026-12-19-three-probe-separation/separation.md).

For $v\ge12$ the [five-window proof](../2026-12-19-two-probe-refinement/refinement.md) gives $P<0.369$. The exterior script recomputes the three window lower bounds $>0.0354$ with endpoints $5.2,9.4,2.6$, the total contact upper bound $<0.404$, the direct tail $<0.0001$ and the four-edge cut $<0.003$. If a window is missed the sum is below $0.404+0.0001-0.0354$. Otherwise the same monotone-logit argument forces the four-edge cut.

For $0\le v\le12$ run the previous verifier with 240 new panels, the new power threshold and an extra leaf type. The [binary cuts, clipped contacts, compactification](../2026-12-19-two-probe-ceiling/bound.md), [internal secant estimate](../2026-12-19-two-probe-refinement/refinement.md) and [true-slope interpolation](../2026-12-19-three-probe-separation/separation.md) apply unchanged. Their formulas use the actual bias endpoints. For clarity about the extension from 10 to 12, the exterior energy variable is $X=E-v=x+v$ and its affine probe prices have the form $r_0+sX+m z_i\pm t_0$. With the previous price restrictions, the sum of the two profitable contact price gaps is at most
$$
 |1-\lambda-m/2|v +2(|r_0|+|t_0|)
  + (|\lambda+s+m/2|+|s+m|)|X| \le 40+8|X|.
$$
The same upper bound holds for the direct price. The contact zero locations still have slopes in $[1/2,2]$ and intercepts of magnitude at most 12, tested for each row. The previous tail and clipping proof thus retains its uniform $0.00002$ charge. On $|X|\le64$ the lead logits remain in the table and each contact gap at a lead logit remains below 300.

For a probe with slope $\beta$ the exterior variables are
$$
 z=\frac{\alpha+uX/2}{1-u},\qquad
 \beta=\frac{u}{2(1-u)},\qquad
 z\big|_{x=0}-v=\frac{\alpha+(3u/2-1)v}{1-u}.
$$
Relabel in increasing represented $\alpha$ as before. At the new marker **@**, the verifier requires both actual intercept ranges away from their caps and both $u<1$. It checks the slope bounds in (3) at both endpoints and the offset bounds after multiplying by $1-u$. The latter expressions are affine separately in $\alpha,u,v$, so their corner checks are sufficient. Only such leaves may defer to the middle calculation. The complete exterior replay accepts 7,986 binary cuts, 692,295 whole-cell bounds, 81,277 endpoint bounds and 334,618 deferred boxes.

# 3. One-sided interpolation in five state coordinates

On a closed box in $Y$ take a single vector $(A,B,C,D,\lambda)$, with
$$
 p_A=A+Bx,\quad p_B=C+Dx,\quad 0\le\lambda\le1/2 .
$$
Let $U(Y)$ denote the right side of (2). For full coordinate widths $h_j$ we use
$$
 \sup_{\rm box} U \le \max_{\rm vertices} U
             +\tfrac18\sum_{j=1}^5 K_j h_j^2.                         \tag{4}
$$
Here $K_j$ only needs to bound the integrated **negative part** of the second derivative of the active matching with respect to coordinate $j$, uniformly at each state. A simultaneous supremum inside the energy integral is unnecessary.

Indeed fix the other four coordinates and the energy. Along the remaining coordinate, each matching reward is analytic. Apart from identical functions the differences have finitely many zeros on the closed interval. At a change of maximizer the first derivative can only jump upward. For an interval $[\ell,h]$, the excess over the linear interpolant at $s$ is thus bounded by integrating the negative part of the active smooth second derivative against
$$
 \frac{(\min(s,u)-\ell)(h-\max(s,u))}{h-\ell},\qquad \ell\le u\le h.
$$
This follows by integration by parts on each smooth piece, with a nonpositive term for each upward jump. Integrate in energy and use Tonelli on the nonnegative upper bound. At **each** $u$, bound the integrated negative part by $K_j$. The kernel has integral $(s-\ell)(h-s)/2\le(h-\ell)^2/8$. Successive interpolations give (4).

## Estimating the negative part

Write $z_i=\eta_i+\beta_i x=v+o_i+\beta_i x$ and $p_i=p_i^0+s_i x$. All boxes lie inside $0<\eta_i<3$ and $1/2\le\beta_i\le1$. For each terminal and sign $\epsilon\in\{-1,1\}$ consider the operation on $\epsilon z_i\ge0$. In an active matching a term $(p_i-p_j)F''(z_i)$ can contribute negative curvature only if
$$
 \epsilon z_i\ge0,\qquad \epsilon(z_i-z_j)\ge0,\qquad
 \epsilon(p_j-p_i)\ge0 .                                              \tag{5}
$$
In fact $F''$ has the sign of its argument and a paying pair has $(p_i-p_j)(z_j-z_i)\ge0$. Dropping a zero pair is always allowed.

Test (5) on each half-line $x=\pm u,\ u\ge0$. Replace the constant and the coefficient of $u$ in each inequality by separate upper bounds over the box. For $z_i-z_j$ cancel the common $v$ first. Discard an opponent only if the resulting three half-lines have empty intersection with $u\ge0$ for both signs of $x$. The code uses cross multiplication of integer endpoints.

Let $\eta_i\in[a,c]$, $\beta_i\in[b,d]$ for this paragraph. For the retained opponents set
$$
 \begin{split}
 I&=\max\left(0,\ \max_j\sup\left\{
    \epsilon(p_j^0-p_i^0)-
    \epsilon(s_j-s_i)\eta_i/\beta_i\right\}\right),\\
 J&=b^{-1}\max(0,\max_j(s_j-s_i)).
 \end{split}
$$
Use separate upper bounds in the supremum, with $\eta_i/\beta_i\in[a/d,c/b]$. With no retained opponents take $I=J=0$. Since $x=(\epsilon u-\eta_i)/\beta_i$ at $u=|z_i|$, the absolute price gap in the adverse term is at most $I+Ju$.

The first four half moments $m_j=\int_0^\infty u^j|F''(u)|\,du$ are
$$
 (m_0,m_1,m_2,m_3)=(1/4,1/2,2\log 2,\pi^2/2).
$$
Integrate by parts using $F(0)=1/2$, $-F'(0)=1/4$, $\int_0^\infty F=\log 2$ and $\int_0^\infty uF(u)\,du=\pi^2/12$. Hence the integrated negative curvature from this sign of terminal $i$ has intercept and slope bounds
$$
 \begin{split}
 k_{i,0}^{\epsilon}&=(I m_0+J m_1)/b,\\
 k_{i,2}^{\epsilon}&=b^{-3}\max_{\eta\in\{a,c\}}\left[
 I(m_2-2\epsilon\eta m_1+\eta^2 m_0)
 +J(m_3-2\epsilon\eta m_2+\eta^2 m_1)\right].
 \end{split}                                                          \tag{6}
$$
The second formula multiplies by $x^2$ for a slope derivative. The expression in brackets is nonnegative and convex in $\eta$. Sum each bound over both signs to obtain $k_{i,0}$ and $k_{i,2}$.

For $r,b,t,e$ in (4) use $k_{A,0},k_{A,2},k_{B,0},k_{B,2}$ respectively. For $v$, every logit shifts at rate one, while only $p_H$ has nonzero price derivative $1-2\lambda$. In a pair containing $H$ the extra term is
$$
 2(1-2\lambda)\big(-g(z_H)+g(z_j)\big),\qquad g=F(1-F).
$$
As $\int g(z_H)\,dx=2$, use $K_v=4(1-2\lambda)+\sum_i k_{i,0}$. This completes the interpolation argument.

# 4. Bounding a vertex without solving a switching equation

The [middle checker](middle.cpp) uses $S=2^{55}$, with physical units $1/S$. It first rounds (3) outward to multiples of $2^{-32}$. The preorder [choices](choices.txt) specify exact midpoint cuts by coordinate numbers 0 through 4. A label **L** requires the whole box to be in the local cube. A label **P** gives five signed price integers at scale $2^{40}$. The replay checks all price restrictions and charges (4) by upward arithmetic. The two half moment brackets used in (6) are $1.38629<m_2<1.38630$, $m_3<4.93481$. Section 5 documents the further arithmetic charges.

For a local label, use the center rounded to nine decimal places,
$$
 (1.514069200,\ 1.194730090,\ .870755900,\ 1.656391334,\ .527798633).
$$
Check both corners $Y_-,Y_+$ after transforming to $y=(v,v+r,b,v+t,e)$. Coordinate monotonicity encloses every point. The required distance to the rounded center is strictly below $0.009999990$ in the maximum norm. The root enclosure proves that the distance to $y_0$ is then below $0.010$.

For a price label the replay computes a separate upper bound for (2) at each of the 32 vertices. It uses $Q_*<1.5209250685$. At a vertex round the hot price intercept downward to the $1/S$ grid. Work on $[-96,96]$. Enclose each crossing of two distinct logit lines or price lines by a pair of adjacent grid points. Charge the resulting one-unit slivers separately. On each remaining interval the order of logits and of prices is fixed and checked exactly at its midpoint. Thus each of the three pairings selects a fixed subset of positive edges, with identically zero edges omitted.

Two order tests simplify the calculation. A lone edge is dominated if another positive edge contains both its occupation gap and its price gap. Also, if the same two terminals give the highest occupation and price, and the lowest occupation and price, swapping these two and using the complementary edge if profitable is optimal. To see this, write the reward of a permutation $\pi$ as
$$
 \sum_i p_i f_i-\sum_i p_i f_{\pi(i)}.
$$
Reverse ordering minimizes the second sum. Pairing the two extremes achieves this on the extreme rows and leaves just two rows, where the better of identity and exchange gives reverse order. Ties are harmless.

Where several candidates remain, split into intervals of width at most 8. On each interval $[l,h]$ choose any baseline pattern, here the one with the largest computed sum of endpoint scores. A competitor's reward minus the baseline takes the form
$$
 D(x)=\sum_i (u_i+w_i x)F(z_i).
$$
For each $i$ let $G_i$ bound $g(z_i)$ on this interval, using its endpoint values and $1/4$ if zero may lie in the logit range. A second derivative bound is
$$
 |D''|\le M=\sum_i G_i\big(2|w_i|+\max_{\xi\in\{l,h\}}|u_i+w_i\xi|\big),
$$
since $\beta_i\le1$ and $|F''|\le g$. Hence $D$ is at most its chord plus $M(h-l)^2/8$. Take the positive part of this upper bound at both ends and integrate the connecting trapezoid. Convexity of the positive part makes this an upper bound for $\int[D]_+$. Add these fees over competitors. A large fee triggers further bisection or a split near an estimated crossing. Every terminal interval pays its full fee, even at the recursion limit. The selected baseline is integrated by primitives, merging adjacent identical choices. The validity of the result is independent of the quality of the baseline and of the split points.

# 5. Arithmetic ledger for the middle calculation

All errors in this section are absolute and given in units $1/S$. The [Python stage](middle.py) verifies the heat and half moments using the [contact enclosures](../2026-12-19-contacts/heat_intervals.py). The [C++ stage](middle.cpp) uses signed 64-bit values and signed 128-bit products. It checks narrowing conversions in the fixed-point routines. Both stages require assertions, and the replay enables undefined-behavior sanitization with recovery disabled. No floating-point operations enter the inequalities.

## Tail and contact rounding

At $|x|\ge96$, each occupation differs from its common limiting value by at most $e^{3-|x|/2}$. Every pair has absolute price difference at most $4+|x|$. Allowing two pairs per matching and both tails gives
$$
 \int_{|x|\ge96}G(x)\,dx\le16(4+96+2)e^{-45}<4/S .
$$
Rounding the single hot price intercept on the remaining interval costs at most 192 units, since one matching uses at most one hot edge. A one-unit sliver around a line crossing costs at most 400 units, since $2(4+96)<400$. These fees are included before any further approximations.

## Fermi table

For $u\ge0$ set
$$
 L=\log(1+e^{-u}),\qquad A(u)=-L,\qquad B(u)=\operatorname{Li}_2(-e^{-u}).
$$
Then $A'=F$, $B'=-A$. On the grid of step $1/2048$ up to 42, Python encloses $F,A,B$ within one unit. It bounds $e^{-1/2048}$ by alternating Taylor sums through orders 13 and 12, then takes powers with outward rounding at scale $2^{120}$. Use
$$
 L=\sum_{j\ge1} F^j/j,\qquad -B=\tfrac12L^2+\sum_{j\ge1}F^j/j^2.
$$
The second identity follows by differentiation and the limit at infinity. Both series have tails bounded by $2^{-80}$ after 80 terms since $F\le1/2$. Beyond 42 all three functions are below one unit in magnitude.

For intermediate arguments, first round the logit down to the $1/S$ grid. Take the absolute value and form quartics about the nearest table point with displacement $|\tau|\le2^{-12}$. Writing $f=F$ at that point and $g=f(1-f)$, the four nonconstant coefficients of $F$ are
$$
 c_1=-g,\quad c_2=-g(2f-1)/2,\quad
 c_3=-g(1-6g)/6,\quad c_4=c_2(1-12g)/12 .
$$
The other quartics follow by integration. To bound the Taylor remainder, the sum of absolute coefficients of the polynomial for $F^{(j)}$ in $F$ is at most $2^j j!$. Indeed differentiation multiplies the polynomial derivative by $F^2-F$, starting at degree one. The same fifth derivative bound holds for $A,B$ by the derivative identities. Thus the quartic remainder is at most $(2|\tau|)^5\le 1/S$.

Each rounded multiplication or division in these formulas costs less than or equal to one unit. The table error gives at most two units in $g$, hence at most 32 units in each nonconstant coefficient, including those obtained by integration. For example, $2f-1$ has error at most two, $1-6g$ at most twelve and $1-12g$ at most 24. In Horner evaluation the coefficient errors are multiplied by positive powers of $|\tau|$, and the sum of multiplication errors is below two units. Together with the constant table entry, Taylor remainder and initial logit rounding, eight units suffice for each function. Use $F(-u)=1-F(u)$ for negative logits.

## Scores and chords

At each chord endpoint the price evaluations have error at most one unit with respect to the already rounded prices. An occupation difference has error at most 16 units and an absolute price gap is at most 100. The endpoint error of a difference of two matching scores is therefore below 8,000 units, including the four product roundings. This charge is added together with the second derivative correction before taking positive parts. The maximum of the endpoint values of $g$, computed from rounded occupations, is covered by adding 16 units. Use $1/4$ instead if the two occupations could straddle $1/2$. Evaluation of the affine coefficients $u_i+w_i\xi$ in $M$ adds one unit to their absolute values. The correction $M(h-l)^2/8$ and the trapezoid fees round upward.

## Exact integrals up to bounded arithmetic errors

For a terminal with $y=\eta+\beta x$, subtract the same step $\mathbf1_{x<0}$ from every occupation. It cancels in all differences. Primitives for the resulting occupation and its first moment are
$$
 \begin{split}
 U(x)&=A(|y|)/\beta +\mathbf1_{y<0}y/\beta-\mathbf1_{x<0}x,\\
 V(x)&=xA(|y|)/\beta+
 \begin{cases}
 B(y)/\beta^2,&y\ge0,\\
 x^2/2-(B(-y)+\eta^2/2+\pi^2/6)/\beta^2,&y<0
 \end{cases}
 -\mathbf1_{x<0}x^2/2.
 \end{split}                                                          \tag{7}
$$
Direct differentiation on the pieces and $B(0)=-\pi^2/12$ give continuity and the desired derivatives. The checker cancels the common $x$ or $x^2/2$ terms before evaluation. Rounding $y$ downward cannot change the test $y<0$. Formula (7) uses $\pi^2/6=-2B(0)$ from the table.

Since $\beta\ge1/2$, the error of $A/\beta$ is at most 17 units. Including $\eta/\beta$ gives at most 18 in $U$. In $V$ the product with $x$ costs at most $96\cdot17+1$, the two divisions of $B$ at most $4\cdot8+3$, the correction involving $\eta^2/2+\pi^2/6$ at most $4(2+2)+3$ and a remaining half-square at most two. Thus 1,800 units suffice for $V$. A single edge integral over a chosen interval uses four primitive pairs, with constant and linear price coefficients bounded by 4 and 1 respectively. The checker adds 10,000 units per such integral, more than $4(4\cdot18+1800)$, and rounds the final products upward.

## Certificate totals

The middle traversal accepts 60,596 priced boxes and 1,357 local boxes. The maximum depth is 52. Across 1,939,072 vertex evaluations, the largest integer upper bound including the full charge (4) is
$$
 \frac{13344373255314812}{2^{55}}<0.370380761.
$$
This maximum occurs in priced box 45486 at vertex 3, with bit zero specifying the bias. The replay reports the maximum and its stopping test uses the floor of $0.370380774\cdot2^{55}$. Together with (3), this excludes every state outside the local cube. The proof uses the [exterior log](replay.log) and [middle log](middle.log) as reproducible records. The programs recompute every bound from the two trees and their price data.

# 6. Consequences for rational devices

Apply (1) to causal rational four-ports analytic and contractive in the upper half energy plane and unitary on the real axis, with reciprocal probabilities. No such finite rational matrix attains $P_0$. A rational transmission probability agreeing almost everywhere with zero on an open interval must vanish identically, contradicting the required full swap on a different interval.

The [degree and delay theorem](../2026-12-19-heat-cost/cost.md) and the [location budget theorem](../2026-12-19-locations/locations.md) impose a radius $3\cdot10^{-5}$ on the same five state parameters. They use the same heat cap and individual balances, one mode per terminal, and the same rational class. Their constructions have symmetric amplitudes and exact heat. For absolute loss $P_0-P\le\varepsilon\le9\cdot10^{-12}$, (1) gives
$$
 \delta\le 10\sqrt\varepsilon\le3\cdot10^{-5}.
$$
Thus the state restriction is automatic. Permuting probes preserves every budget. For negative bias the analytic reflection $S_{\rm scat}(z)\mapsto\overline{S_{\rm scat}(-\bar z)}$ also preserves the class, determinant multiplicities, number of distinct pole locations and peak proper delay. Indeed the proper delay matrix at real $E$ becomes the conjugate of the original one at $-E$.

Consequently all those local asymptotic laws hold globally, both under the cap and at equality. For $L=\log(1/\varepsilon)$, minimum determinant degree and minimum peak proper delay satisfy
$$
 d_*(\varepsilon)\sim\frac{7}{2\pi^2}L^2,\qquad
 \inf D_{\rm peak}=\Theta(\varepsilon^{-1}).
$$
The two orders can be reached together. Here $D_{\rm peak}$ is the supremum of the largest eigenvalue of $-i S_{\rm scat}^\dagger S_{\rm scat}'$ on the real energy line at fixed reference planes. The [lower estimate](../2026-12-19-heat-cost/speed.md) also gives $\liminf D_{\rm peak}(P_0-P)>0.01168$ along every approaching sequence.

With at most $k\ge1$ distinct determinant pole locations and unrestricted multiplicities, the [uniform formula](../2026-12-19-locations/uniform.md) applies without any state hypothesis. Write $k'=\min(k,\lceil L\rceil)$. Then
$$
 d_k(\varepsilon)\asymp k'D_{k'}(\varepsilon),
$$
where $D_{k'}$ is the finite allocation minimum in equation (1) of the [location paper](../2026-12-19-locations/locations.md). In particular the orders for one and two locations are $\varepsilon^{-1}$ and $\varepsilon^{-3/4}$, and for three through seven the order is $\varepsilon^{-1/2}$. Order $L$ distinct locations suffice for order $L^2$ determinant degree, and no smaller asymptotic order suffices. These statements import the rational approximation arguments of those papers. The new input is the uniform localization of every approaching sequence. The ideal maximum itself uses neither rational approximation nor the delay estimates.

# 7. Scope and verification

This result compares ideal heat engines at a particular pair of temperatures and heat budget. It does not optimize arbitrary temperature ratios or establish stability, manufacturing tolerance or net performance after control costs. The scripts and data are described in the [replay guide](README.md). The optional [quadrature comparison](quadrature.py) integrates the unpruned maximum directly at selected vertices. It is a diagnostic and enters no inequality. The most useful independent checks are the coordinate change in the exterior tree, the sign conditions in (5), the order of integration in (4), and the fixed-point allowances for the chord tests and primitives.

This is an AI-assisted research proposal for independent review.
