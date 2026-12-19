# Compact directional price bounds and interpolation charges

## 1. The quantity interpolated

We use one mode at each terminal, temperatures $T_H=2,T_C=1$, chemical potentials $0,v$, and two independently balanced probes $A,B$. Set
$$
 x=E-v,\qquad F(y)=(1+e^y)^{-1},\qquad g(y)=F(y)(1-F(y)).
$$
The logits and prices are
$$
\begin{aligned}
 z_H=h=(x+v)/2,\quad &p_H=(1-\lambda)v-\lambda x,\\
 z_C=x,\quad &p_C=0,\\
 z_i=a_i+\beta_i x=\frac{\alpha_i+d_i x/2}{1-d_i},\quad
 &p_i=r+sx+m z_i+\tau_i,\qquad i=A,B,
\end{aligned}
$$
where $\tau_A=-t,\ \tau_B=t$ and $0<d_i<1$. For fixed probe coordinates the two probe logits are independent of $v$. The probe prices are affine in energy, so their integrated price against the probe currents vanishes. With heat budget $Q\le Q_*<1.5209252$ and $\lambda\ge0$, the power is bounded by
$$
 \lambda Q_*+\int_{\mathbb R} R(x,v)\,dx,\qquad
 R=\max_\pi R_\pi,\qquad
 R_\pi=\sum_i (p_i-p_{\pi(i)})F(z_i).                         \tag{1}
$$
Here $\pi$ sends an incoming column to an outgoing row. This holds for all bistochastic routings by linearity and permutation decomposition. The maximizing assignment orders its row prices increasingly with the column logits. Ties admit arbitrary consistent choices.

Every affine price test on a panel $0\le v_0<v_1\le20$ uses
$$
 0\le\lambda\le1/5,\quad 1/4\le m\le2,\quad -1\le s\le0,\quad
 |t|+|r|\le3,\quad |t|\le1,\quad 2|t|\le4m.
$$
For $L=H,C$ and $i=A,B$, put $U_{Li}=p_L-r-sx-\tau_i$ and $Y_{Li}=U_{Li}/m$. Each $Y_{Li}$ must have slope in $[1/2,2]$ and absolute intercept at most 14 for both endpoint biases, hence on the panel. Write $b=v_1-v_0$ and $e=1/n$ for the energy step. We require $b+e<2$, $n\ge10$, $2n\mid 1000$ and both bias endpoints in even thousandths.

## 2. The node bound

Exchange the occupations of $H,C$ if $p_H(F(h)-F(x))>0$, or equivalently $p_H(x-h)>0$. Keep their prices fixed. Put $F(y_L)$ for each lead occupation after this step. The maximal reward (1) is exactly
$$
 [p_H(F(h)-F(x))]_+ + \widetilde R,
$$
because the minimum assigned price-weighted occupation depends only on the multiset of occupations. Here $\widetilde R$ uses the exchanged occupations in both parts of the reward. Its lead pair does not pay. By the [directional projection](../2026-12-19-directional-law/law.md) (3), the resulting upper bound for (1) uses the direct positive part above plus four contacts and one internal term,
$$
 \sum_{L,i} [(U_{Li}-m z_i)(F(y_L)-F(z_i))]_+
 +[(m(z_A-z_B)-2t)(F(z_A)-F(z_B))]_+.                       \tag{2}
$$
A self-contained argument is to integrate simultaneously over occupation levels $u\in(0,1)$ and price levels $w$ between the extreme prices. Let $k$ be the number of rows below price $w$ with occupation below $u$, and $l$ the number above $w$ with occupation above $u$. Reassignment in increasing price order fills $\min(k,l)$ such low-price vacancies. Integrating this count gives the maximal reward by the layer representations of price and occupation. The unrestricted positive-pair sum integrates $kl\ge\min(k,l)$, proving (2).

For the separate binary cut test of the [two-probe ceiling](../2026-12-19-two-probe-ceiling/bound.md), no additional charge is required. With only two price values a maximizing permutation can be a matching. Pair the expensive columns sent to cheap rows with the cheap columns sent to expensive rows, and swap the paired columns, keeping all others fixed. The total priced reward is preserved. Thus the four cut bounds of that paper apply directly.

## 3. A rank bound independent of both probe slopes

Fix a target point and a sorted optimizer $\pi$ of (1) **before** the lead exchange. Write $D_i=p_i-p_{\pi(i)}$. If $p_{\pi(i)}>p_i$, among the columns up to and including the sorted rank of $i$ some $j$ has $p_j\ge p_{\pi(i)}$. Otherwise there would be at least that rank's number of prices strictly smaller than its order statistic. This $j$ satisfies $z_j\le z_i$. For $p_{\pi(i)}<p_i$ use the suffix to get $p_j\le p_{\pi(i)}$ with $z_j\ge z_i$.

For $i$ a lead, the witness $j$ is either the other lead or a probe. In the latter case replacing the probe logit in its price by $z_i$ can only increase the bounding gap, since $m>0$. Consequently at the target
$$
 |D_H|\le M_H+c_H|h|,\qquad |D_C|\le M_C+c_C|x|,
$$
where
$$
\begin{aligned}
 M_H&=\max\{v_1,\max_{v=v_0,v_1}|(1+s)v-r|+|t|\},&
 c_H&=\max\{2\lambda,|2\lambda+2s+m|\},\\
 M_C&=\max\{(1-\lambda)v_1,|r|+|t|\},&
 c_C&=\max\{\lambda,|m+s|\}.
\end{aligned}
$$
For example at $x=2h-v$, the hot price is $v-2\lambda h$ and the substituted probe price is $r-sv+(2s+m)h+\tau_j$. This argument bounds the price gap in an entire assigned column, even when its assignment is part of a longer cycle.

## 4. Whole-cell and endpoint interpolation

For a whole-cell test freeze the maximizing permutation **and** both target probe logits as $x,v$ vary to the corners. The corner values of this smooth expression are bounded by the respective permutation maxima for those frozen logits. They are therefore covered by node bounds (2) using ranges that include the full cell. No physical interpretation of the frozen values away from the target is required.

Set $\nu=\max(\lambda,|\lambda+s|)$ and $\sigma=\max(\lambda,|s|)$. Throughout the cell the frozen hot gap changes from the target by at most $(1-\lambda)b+\nu e$, and the cold gap by at most $(1-\lambda)b+\sigma e$. The probe columns are affine now. From $|F''|\le g$, one has
$$
\begin{aligned}
 |\partial_v^2 R_\pi|&\le(1-\lambda+|D_H|/4)g(h),\\
 |\partial_x^2 R_\pi|&\le(\nu+|D_H|/4)g(h)+(2\sigma+|D_C|)g(x).
\end{aligned}
$$
On the right the values are those of the smooth extension at the point of differentiation. A logit displacement of magnitude at most $q<1$ increases $g$ by a factor at most $1/(1-q)$ since $|(\log g)'|\le1$. Bound each $g$ by its target value times this factor with $q=(b+e)/2$ or $q=e$ respectively.

Two successive chord estimates cost at most $b^2/8$ times the cell supremum of the first displayed bound plus $e^2/8$ times that of the second. Integrate the nonnegative estimates at the target over $[-64,64]$ and extend to the line. Use $dx=2\,dh$, $\int g=1$, $\int |y|g(y)\,dy=2\log 2<7/5$. With
$$
\begin{aligned}
 H_* &= M_H+(7/5)c_H+(1-\lambda)b+\nu e,&
 B_H&=\frac{2}{1-(b+e)/2},\\
 C_* &= M_C+(7/5)c_C+(1-\lambda)b+\sigma e,&
 B_C&=\frac{1}{1-e},
\end{aligned}
$$
the integrated charges are
$$
 E_v=\frac{b^2}{8}(1-\lambda+H_*/4)B_H,\qquad
 E_x=\frac{e^2}{8}\big[(\nu+H_*/4)B_H+(2\sigma+C_*)B_C\big].   \tag{3}
$$
The node upper bound can contain six positive pairs, but each lead column contributes to the interpolated function only once.

For the endpoint test first interpolate in $v$ alone at the target $x$, using $E_v$ above. This leaves the two endpoint maxima with the actual probe logits. At each endpoint bias separately freeze a maximizing permutation at the target $x$, letting every logit vary with its true slope in the energy interpolation. This variant requires $0<d_i\le4/5$ and $|\alpha_i|\le1$ for the probes, in particular $0<\beta_i\le2$ and $|a_i|\le5$. Write $z_i=a_i+\beta_i x$ also for the leads. For any opponent of column $i$ bound the absolute price-intercept difference by $G_i$ and the absolute price-slope difference by $\Delta_i$. For $x'$ within the cell,
$$
 |D_i(x')|\le G_i+\Delta_i\big[(|z_i(x)|+|a_i|)/\beta_i+e\big].
$$
The absolute second derivative of the column is at most
$(2\beta_i\Delta_i+\beta_i^2|D_i(x')|)g(z_i(x'))$. Use $g(z_i(x'))\le g(z_i(x))/(1-\beta_i e)$ and integrate as before. The endpoint test replaces $E_x$ by
$$
 E_x'=\frac{e^2}{8}\sum_{i=H,C,A,B}
 \frac{\Delta_i(17/5+|a_i|+\beta_i e)+\beta_i G_i}{1-\beta_i e}.    \tag{4}
$$
Every parameter in the fraction can use an upper bound. This is the endpoint charge of the [three-probe separation](../2026-12-19-three-probe-separation/separation.md), now applied to columns of a directional permutation.

Both methods integrate an upper chord in energy, then use the larger of the two bias endpoint trapezoids since the bias weights are independent of $x$. The whole-cell version can use separate upper bounds from adjacent cells at a common node. The endpoint version needs only the node ranges. No differentiation of a maximizer, of a positive part or of the lead exchange rule is involved.

## 5. Energy tails

On $|x|=64+u$ with $u\ge0$, both $y_L$ and $Y=U_{Li}/m$ have the sign of $x$, with magnitudes at least $22+u/2$ and $18+u/2$ respectively. Reflect all logits and $U_{Li}$ together if necessary to obtain $y=y_L>0$ and $Y>0$. A positive contact requires $z$ strictly between $y$ and $Y$. If $Y<y$, its value is bounded by
$$
 m(z-Y)e^{-z}\le 2 e^{-1-Y}\le2e^{-19-u/2}.
$$
If $Y>y$, it is bounded by $m(Y-y)e^{-y}\le(28+4|x|)e^{-22-u/2}$. Summing the two bounds, the four contacts on both tails cost at most
$$
 16[2e^{-19}+(28+4\cdot66)e^{-22}].
$$
The direct term can pay only on the positive tail, where its price is at most 20 and $F(h)\le e^{-x/2}$, giving $40e^{-32}$.

If $t=0$, the internal reward vanishes. Otherwise require one probe to have slope at least $1/10$, $z_i(64)\ge24$ and $z_i(-64)\le-24$ throughout its actual box. The verifier excludes intercept caps when making this check. A paying pair has $|z_A-z_B|\le2|t|/m\le4$, so the intervening segment has magnitude at least $20+u/10$. The mean value theorem gives an upper bound $(t^2/m)e^{-20-u/10}\le4e^{-20-u/10}$, costing $80e^{-20}$ in total.

## 6. Clipping and integer evaluation

On $[-64,64]$, $|\alpha_i|\ge32$ forces $|z_i|\ge32$ with matching sign. Thus either intercept cap at $\pm32$ represents its entire outer half-line in the clipped tests. For fixed $\alpha_i,x$ the derivative in $d_i$ has the sign of $\alpha_i+x/2$, and the logit is increasing in $\alpha_i,x$. Outward node enclosures clipped at $\pm24$ therefore follow by endpoint evaluation, allowing a full outward extreme when a selected endpoint has $d_i=1$. The whole-cell range uses the left lower and right upper bounds. Interior tests requiring the true intercept exclude the caps.

For any lead contact, including after the occupation exchange,
$$
\begin{aligned}
 |U_{Li}-m y_L|&\le2(14+10+(3/2)64)=240,\\
 |U_{Li}-m z|&\le 2(14+2\cdot64+24)<340\quad (|z|\le24).
\end{aligned}
$$
For the first bound, either possible lead logit has intercept in $[0,10]$ and slope in $[1/2,1]$. If $z>24$ pays and $y_L\ge24$, the full contact payoff is at most $240e^{-24}$ by the between-endpoints property. If $y_L<24<z$, reducing $z$ to 24 improves its positive price factor and reduces its occupation difference by at most $e^{-24}$. Again the loss is at most $240e^{-24}$. The negative case follows by reflection. Thus only four such clipping costs arise.

For completeness the remaining node rules are as follows.

* For a lead contact use the smooth function $J(z)=(U-mz)(F(y)-F(z))$. It is strictly concave as a function of $F(z)$ by the [contact calculation](../2026-12-19-contacts/contact.md). Its derivative with respect to $z$ changes from positive to negative once. In the bracketing searches a lower endpoint moves inward only on certified positive derivative, and an upper endpoint only on certified negative derivative. A probe range lying wholly on one side uses its nearest endpoint. Otherwise bound by the larger positive endpoint reward of the bracket plus its squared length times $\sup(2m+|U-mz|)g(z)/8$, using separate suprema of the two factors. This is a chord bound on the smooth $J$ and also covers zero.
* For the internal contact interchange probe names if needed to have $t>0$. A paying logit difference $d=z_A-z_B$ is positive and at most $2t/m\le4$. Its payoff is $(2t-md)d$ times the average of $g$ between the logits. Maximize the quadratic over the possible difference interval, using 0 and 10 as safe outward endpoints on the respective unbounded sides. If the clipped ranges are $[l_i,r_i]$, the average is bounded by $g(\max(0,l_B,-r_A))$. For both lower endpoints nonnegative it is also bounded by the average of $g$ between those endpoints, by monotonicity applied at common interpolation fractions. Use the analogous upper endpoints on the negative side. These secants are rounded upward as in the [refinement](../2026-12-19-two-probe-refinement/refinement.md). This bounds the true internal contact even when a range touches a clipping cap.
* The integer table uses $K=1000$, $S=10^4$, $T=10^{13}$ for the logit grid, prices and occupations respectively. The exponential multiplier $e^{-1/K}$ lies between $q/10^{18}$ and $(q+1)/10^{18}$ for $q=999000499833374991$, by alternating Taylor sums. Directed multiplication and conversion to $F$ enclose each table value within $2/T$. Flooring the estimate of $Tg$ and adding four gives an upper bound within six units since $f(1-f)$ is 1-Lipschitz on $[0,1]$. The derivative test for $(U-mz)g(z)-m(F(y)-F(z))$ allows $10(|U-mz|+m)/T$. All secants and interpolation corrections use upper rounding. An external reward uses a tabulated occupation difference with error at most $4/T$, and $|p_H|<100$.

Consequently the finite-grid clipping and tabulation error is at most
$$
 128[4\cdot240e^{-24}+(4\cdot340+100)4/T].
$$
Together with Section 5 this is below $0.000006362$. The script [fees.py](fees.py) checks the common budget $0.00002$ by exact rational arithmetic using reciprocal positive Taylor sums. It rounds the sum of this budget, $1.5209252\lambda$ and (3) upward at scale $SK=10^7$. For (4) it supplies the same base without $E_x$, with the integer verifier adding the separately rounded endpoint energy charge. These are conditional bounds for each accepted price and box. Covering all boxes and certifying the heat cap are separate steps.
