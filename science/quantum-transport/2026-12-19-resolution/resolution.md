# Sharp calibration limits for a rational thermoelectric switch

A common displacement of all resonances preserves the pole count of each elastic scattering matrix. A measurement of the RMS displacement alone can give a misleading prediction of performance. At fixed standardized noise shape the ordinary variance gives the exact leading penalty. In a guarantee over **all** laws with the same RMS bound, rare errors on the thermal energy scale multiply that penalty by a factor strictly larger than one. We compute that factor, the optimal bias, and the exact interaction with the number of poles.

These are proposed asymptotic results for a specific lossless switch. The noise acts through a stationary mixture of elastic probabilities. A time-dependent drive exchanging energy with the carriers would need a different model.

## 1. Engine, error budgets and result

Use the full real energy line. Set $k_B$ and Planck's constant to one. Write
$$
 \begin{gathered}
 T_H>T_C>0,\quad \beta_i=1/T_i,\quad c=\beta_C-\beta_H,\quad
 F(x)=(1+e^x)^{-1},\quad g=-F',\\
 \mu_H=0,\quad \mu_C=V=(T_H-T_C)v,\quad v>0,\quad U=T_H v,\\
 \lambda_0=\frac{T_H\delta}{1-\delta},\qquad
 \lambda=v\lambda_0,\qquad y=\frac{E-U}{\lambda}.
 \end{gathered}
$$
Each of $H,A,B,C$ has one mode. A nominal reciprocal four-port switches between the pairings $(HC)(AB)$ and $(HA)(CB)$, with respective probabilities $W_\delta(y)$ and $1-W_\delta(y)$ and all other entries zero. Use rational scattering matrices analytic and contractive above the real axis, unitary on it, with determinant pole count at most $d$ including multiplicities.

The actual through probability is
$$
 G_\delta(y)=\mathbb E W_\delta(y-b-Z),\qquad |b|\le h,\quad
 \mathbb E Z=0,\quad \mathbb E Z^2\le s^2 .
$$
The displacement has a single law across all energies. The averaged response need not be rational. We consider two specifications.

* **Fixed shape.** $Z=s Z_0$ with a fixed centered law of variance one, independent of $\delta$. This includes unbounded laws with finite variance. The same result holds for worst-case noise from a fixed family of standardized centered laws of variance at most one with uniformly integrable squares and containing a unit-variance member.
* **RMS only.** All laws satisfying the two moment bounds are permitted. The law can vary with $\delta$.

In either specification, unknown systematic offsets $b$ may vary freely. The bounds $h,s$ may be fixed relative to $\lambda$ or given in **thermal units** by $h=H_0/v$, $s=S_0/v$, for fixed $H_0,S_0\ge0$. In the latter case the physical offset and RMS limits are $H_0\lambda_0$ and $S_0\lambda_0$, independent of the operating bias.

Choose one bias and nominal device before the errors. At each effective response require exact zero particle and energy currents at the Fermi probes $A,B$ with positive temperatures, and require positive hot heat $Q$ and efficiency $VI/Q\ge(1-\delta)(1-T_C/T_H)$, where $I$ is the hot particle current. Let $P_d$ be the supremum guaranteed power over such designs, taking the infimum over allowed errors. A balanced state may be selected for each error. Take zero if no positive guarantee is feasible. The achieving constructions below have unique balanced states in specified neighborhoods of the leads.

The single-mode direct power coefficient is $K_*$, with
$$
 K(v)=\tfrac98 V c g(v) U^2,\quad K_*=\max_{v>0} K(v),
 \qquad M=\max_{v>0} v^3g(v).
$$
For the noise penalty define
$$
 k_v(Y)=\int_{\beta_H}^{\beta_C}g(v+\beta Y)\,d\beta,
 \quad k=k_v(0)=c g(v),\quad
 \Lambda(v)=\max_{Y\in\mathbb R}\frac{k_v(Y)}{k},
 \qquad
 L=\begin{cases}s^2&\text{fixed shape},\\
 s^2\Lambda(v)&\text{RMS only}.
 \end{cases}
$$
For $h^2+L\ge1/4$ put $\Gamma(h,L)=0$. Otherwise put
$$
 u=\max\left\{\tfrac12+h,\,
 \frac{3+4h+\sqrt{9-8h+16h^2-32L}}8\right\},
 \qquad
 \Gamma(h,L)=\frac{16\sqrt3}{9}(u-2h)\sqrt{u(1-u)-L}.
$$

**Theorem.** With $n=\lfloor d/2\rfloor$,
$$
 \boxed{\displaystyle
 \lim_{\delta\downarrow0}\frac{P_d}{2K_*\delta^2}
 =R_n\,G,\qquad
 G=\max_{v>0}\frac{v^3g(v)}{M}\,\Gamma(h,L).}
 \tag{1}
$$
For a fixed operating bias simply evaluate the right side there. If $G>0$, the maximizing bias for the calibration factor $G$ is unique. When $d<4$ the power coefficient itself vanishes at every bias. For $n<2$ set $R_n=0$. Otherwise, by the [elliptic optimum](../2026-12-19-elliptic/optimum.md),
$$
 X=\pi\sqrt{2n},\quad q=e^{-X},\quad
 H(q)=1+24\sum_{j\ge1,\ j\ \mathrm{odd}}\frac{j q^j}{1-q^j},
 \qquad R_n=\frac{H-XqH'}{H^2}.
$$
When $G>0$ and $d\ge4$, a nominal design approaching (1) uses the same optimal elliptic profile as the ideal switch. Center it at $m=u-h$ in $y$ and scale its standard deviation to just below $\sqrt{u(1-u)-L}$. Thus the inverse design for any target fraction $r>0$ of the ideal two-pair switch is particularly simple. For this limiting coefficient, a finite pole count suffices exactly when $r<G$. The least count is $2\min\{n:R_n\ge r/G\}$. The criterion for strict improvement over the ideal direct coefficient is $2R_nG>1$.

## 2. Upper bound, including rare thermal excursions

Let $f_i(E)=F(\beta_i(E-\mu_i))$, $D=Q-UI$. Entropy production is $cD$, with each edge contributing a nonnegative amount. The efficiency condition is $0\le D\le\lambda I$. Probe balances give the cut identities
$$
 (I,D)=\int_{\mathbb R}(1,E-U)G_\delta((E-U)/\lambda)
       (f_H-f_C+f_A-f_B)\,dE . \tag{2}
$$
The individual entropy contributions on $HC$ and $AB$ use their **own** logit differences, which is important when discarding parts of the integral.

We recall the degree-independent localization argument of the [switch transfer](../2026-12-19-resonances/sharp-order.md). It applies to $G_\delta$ even after averaging. The single-mode hot heat bound gives $D\le\delta Q=O(\delta)$. The $HC$ entropy integral divided by $c$ is $\int(E-U)G_\delta(f_H-f_C)\,dE\le D$, so $G_\delta$ tends to zero in mean on fixed intervals centered at either lead potential. For bounded converging bias the weight is strictly positive away from one limiting point. For diverging bias it grows uniformly on the two intervals. On the complementary contacts $HA,CB$, entropy bounds the squared differences of occupations with weight $1-G_\delta$ by $O(D)$, by $-F'\le1/4$. Two separated subintervals at each lead yield points where the occupations approach those of the lead. Hence both affine logit coefficients in lead-centered energy converge to the lead values. Now the logistic density on these intervals is bounded below, and the weighted Gram matrices of $1,E-\mu_i$ stay positive definite. This gives coefficient errors $O(\sqrt D)$.

The two cut logit slope gaps therefore tend to $c$, with the $AB$ crossing within $O((1+V)\sqrt D)$ of $U$. Outside distances $C\lambda$ from their respective crossings the sum of absolute cut currents is at most $2D/(C\lambda)\le2I/C$. Inside, occupation differences are bounded by a constant times distance to the crossing, with an extra $O(e^{-v/2})$ factor if $v\to\infty$ since all logits there eventually exceed $v/2$. Taking $C=4$ gives $I=O(\lambda^2)$ with this extra factor for diverging bias. Thus any positive scaled guarantee requires biases bounded away from zero and infinity.

Take a subsequence approaching a positive scaled guarantee with bias tending to $v_0\in(0,\infty)$. Then $D=O(\lambda^3)$, both cut crossings differ from $U$ by $o(\lambda)$, and both occupation differences equal $k\lambda y+o(\lambda)$ on compact sets in $y$. In limiting expressions use $h,s,k,L$ at $v_0$. The block argument in the switch transfer bounds the degrees of the **nominal** rational probability by $2n$. Normalize its denominator coefficient vector to unit length and use interpolation at $2n+1$ fixed real points to bound the numerator coefficients. Pass to a limit $W\in[0,1]$ of degrees at most $2n$. Convergence is locally uniform off finitely many real zeros of the limiting denominator.

For each endpoint $b=\pm h$ first consider a fixed standardized law of variance one. Under the corresponding shifts, convergence to $\mathbb E W(y-b-sZ_0)$ holds almost everywhere by Fubini and bounded convergence, also for varying biases approaching $v_0$. The cut tail estimate gives convergence of $I/(2k\lambda^2)$ to the first moment of this shifted profile. Nonnegativity of the cut entropies gives a lower bound on $\liminf D/(2k\lambda^3)$ by its second moment, by first integrating on compact sets. In particular the second moment is finite and the first is positive. The mass is finite by boundedness near zero. Tonelli then gives the same finiteness for nominal mass and second moment, with positive nominal mass. Denote the mass, mean and standard deviation of $W$ by $A,m,\sigma$. In this case the two limiting bounds read
$$
 \frac{I}{2k\lambda^2}\longrightarrow A(m+b),\qquad
 \liminf \frac{D}{2k\lambda^3}
 \ge A\big((m+b)^2+\sigma^2+s^2\big). \tag{3}
$$

For RMS only use a different two-point law. Fix a nonzero maximizer $Y$ for $k_{v_0}$, whose existence is proved in Section 4. With the current values of $s,\lambda$ take
$$
 Z=\begin{cases}
 Y/\lambda&\text{with probability }p=s^2/(s^2+(Y/\lambda)^2),\\
 -s^2\lambda/Y&\text{with probability }1-p .
 \end{cases}
$$
This has mean zero and variance $s^2$. The central part converges locally as above with no variance contribution. The rare event has probability $O(\lambda^2)$ and vanishes locally in the scaled profile. The same tail estimate gives the same limiting current, and finiteness of mass and second moment follows from the central part. For entropy split the two atoms before restricting the integration. On the rare event use $E=U+Y+\lambda(y+b)$, with $y$ in a fixed compact interval. Both cut occupation differences tend to $Y k_{v_0}(Y)$ and both logit differences to $cY$, by the probe estimates. In $D/(2k\lambda^3)$ the extra contribution is thus at least
$$
 \lim_{\delta\downarrow0}\frac{pY^2 k_{v_0}(Y)}{k\lambda^2}
 \int W(y)\,dy=s^2\Lambda(v_0)A,
$$
where the compact intervals are enlarged after taking the limit. This proves (3) with $s^2$ replaced by $L$ in both specifications. The construction needs only a common displacement of the entire device.

By $D\le\lambda I$ we require
$$
 \sigma^2+L\le (m\pm h)(1-m\mp h)
$$
for both signs. The worse current is proportional to $A(m-h)$. A positive-density profile has $\sigma>0$, so $h^2+L<1/4$ is necessary. If $m<1/2$, replacing it by $1-m$ increases the objective without changing the available variance. Thus optimize over $m\ge1/2$. The scalar elliptic inequality gives $A\le2\sqrt3 R_n\sigma$, while $n<2$ precludes a nonzero profile with finite second moment. For $u=m+h$ the remaining objective up to a constant is
$$
 (u-2h)\sqrt{u(1-u)-L},\quad u\ge1/2+h .
$$
The logarithm is strictly concave on the feasible interval. The derivative has the sign of $-4u^2+(3+4h)u-2(h+L)$, giving the stated maximizer. The lower endpoint wins when $h+2L\ge1/2$. Since $V k U^2=(8/9)K(v)$, this proves the upper bound in (1).

## 3. Exact balanced probes and uniform attainment

Fix a feasible bias. Use the elliptic optimizer shifted and scaled as in Section 1 with strictly positive variance slack. Denote this fixed nominal profile by $W$, with mass $A$, mean $m$ and standard deviation $\sigma$. The [rational switch realization](../2026-12-19-resonances/sharp-order.md) gives a matrix of determinant degree $2n$ before averaging. All allowed effective profiles have uniformly bounded mass and first absolute and second moments in $y$.

Set
$$
 M_i=(\mu_i,\mu_i^2/2+\pi^2T_i^2/6),\qquad
 B(i,j)=\int(1,E)G_\delta((E-U)/\lambda)(f_i-f_j)\,dE.
$$
The full-line moments subtract the same filled sea. The exact balance equations are
$$
 M_A=M_H-B(H,B),\qquad M_B=M_C+B(A,C).
$$
On small closed moment balls centered at the leads, $M_i$ are smooth coordinates. Derivatives of $(1,E)f_i$ are uniformly bounded there for all real $E$. The map has derivative $O(\lambda)$ by the mass bound. Its displacement at the lead pair is $O(\lambda^2)$ by the first absolute and second moment bounds and the occupation crossing. Thus it contracts into the balls for small enough $\lambda$, uniformly over the errors. Its fixed point has $f_A-f_B=f_H-f_C+O(\lambda^2)$ uniformly on the line.

Use (2) and $f_H-f_C=(E-U)k_v(E-U)$. With $z=y+b+Z$, the two normalized quantities $I/(2k\lambda^2)$ and $D/(2k\lambda^3)$ equal, for $j=1,2$ respectively,
$$
 \int W(y)\mathbb E\left[z^j k_v(\lambda z)/k\right]dy+O(\lambda).
$$
For $j=1$ this is $A(m+b)+O(\lambda)$ by the bounded derivative of $k_v$ and the uniform second moment. For $j=2$ and fixed shape, dominated convergence gives $A((m+b)^2+\sigma^2+s^2)+o(1)$ uniformly in the bounded offset. Uniform integrability gives the corresponding upper bound for a family as in Section 1.

For RMS only write $z^2=(y+b)^2+2(y+b)Z+Z^2$. In the first term $k_v(\lambda z)/k$ can be replaced by one with $o(1)$ integrated error uniformly, by truncating $y$ and using $\mathbb E|Z|\le s$. In the cross term subtract $k_v(\lambda(y+b))$ using $\mathbb E Z=0$, giving an integrated error $O(\lambda s^2)$ by the derivative bound. In the final term bound the ratio by $\Lambda(v)$. This yields the uniform upper bound
$$
 D/(2k\lambda^3)\le A\big((m+b)^2+\sigma^2+L\big)+o(1).
$$
The strict slack ensures feasibility and positive currents for every allowed law. Sending the slack to zero after the small-deficit limit proves (1).

The same conclusion with $R_n$ replaced by one holds if the nominal through probability may be any measurable function between zero and one. For the upper bound use local weak-star subsequences in place of rational convergence. In testing against continuous compactly supported functions, translations by convergent shifts converge in $L^1$, so bounded convergence under the fixed noise law and the two-point argument still apply. The scalar mass inequality with constant one follows by comparing $W$ to the centered interval of the same mass at mean $m$ and integrating against $(y-m)^2-(A/2)^2$. That interval also gives the lower bound.

## 4. Bias choice and a critical RMS tolerance

For $v>0$ the maximum in $\Lambda(v)$ occurs at a unique negative displacement $Y=-t$. Indeed
$$
 t^2\frac{d}{dt} k_v(-t)=
 \int_{\beta_H t}^{\beta_C t}u[-g'(v-u)]\,du.
$$
For $t>0$ the integrand is positive below $v$ and negative above. The integral is strictly decreasing while its endpoints straddle $v$, and already negative when the endpoints are symmetric about $v$, because of the factor $u$. Positive $Y$ only decreases $k_v(Y)$. Consequently
$$
 v/\beta_C<t<2v/(\beta_H+\beta_C),\qquad \Lambda(v)>1.
$$
The root is simple, and $\Lambda$ is analytic and strictly increasing with strictly positive derivative. For any fixed negative $Y$ each ratio $g(v+\beta Y)/g(v)$ has positive logarithmic derivative $\tanh(v/2)-\tanh((v+\beta Y)/2)$.

A useful stronger fact is strict convexity of $\log\Lambda(e^x)$ in $x$. Write $t=\tau v$ and restrict $\tau$ to the closed interval just obtained. Put $a=1-\beta_H\tau$ and $b'=\beta_C\tau-1$, both in $[0,1]$. For this candidate displacement the ratio is the weighted average of
$$
 h_u(v)=\frac{\tanh(uv/2)}{2uvg(v)},\qquad u=a,b',
$$
with weights $a/(a+b')$, $b'/(a+b')$ and the continuous definition at $u=0$. For $z=uv$,
$$
 \frac{d^2}{dx^2}\log h_u(e^x)
 =v\tanh(v/2)+\tfrac12 v^2\operatorname{sech}^2(v/2)
 -\frac{z(z\cosh z-\sinh z)}{\sinh^2 z}.
$$
The last fraction is at most $z\tanh(z/2)$ by $z\le\sinh z$. Thus there is a strictly positive lower curvature bound on each compact $x$ interval, uniform in the candidate. Positive sums preserve log convexity by Hölder and suprema preserve it by taking logarithms. The lower curvature bound also persists by factoring out a common exponential of a quadratic. This proves the claim.

On its positive domain $\log\Gamma$ is jointly concave and nonincreasing in $h,L$. Indeed, up to a constant it is the supremum over $m\ge1/2$ of
$$
 \log(m-h)+\tfrac12\log\big(1/4-(m-1/2+h)^2-L\big).
$$
This expression is jointly concave in all three variables on a convex domain, so partial maximization preserves concavity. For either choice of units $h,L$ are convex functions of $x=\log v$, using log convexity for $L=S_0^2e^{-2x}\Lambda(e^x)$. The remaining $\log(v^3g(v))$ is strictly concave in $x$. Its exponential vanishes at the two extremes, giving existence and uniqueness of the maximizing bias whenever (1) is positive. With fixed relative tolerances and fixed shape this bias is the ideal $v_*$ satisfying $v_*\tanh(v_*/2)=3$. With relative RMS only and $s>0$ the maximizing bias is strictly smaller whenever feasible, since the optimal log variance term has a strictly negative derivative with respect to $L$.

**Thermal units.** For fixed shape any finite $H_0,S_0$ permit a positive coefficient at $d\ge4$, by choosing $v$ large enough. With RMS only a sharp threshold appears. Define
$$
 S_c(H_0)^2=\max_{v>2H_0}
      \frac{v^2/4-H_0^2}{\Lambda(v)} .
$$
The maximizer $v_c$ is unique by strict log concavity in $x$. The quotient tends to zero at both endpoints, using $\Lambda(v)\gtrsim e^v/v$ at large bias by taking $t=2v/(\beta_H+\beta_C)$. The coefficient is positive precisely when $S_0<S_c(H_0)$ and $d\ge4$. As $S_0$ increases to the threshold,
$$
 G\sim\frac{v_c^3g(v_c)}M\frac{16\sqrt3}{9}
 (1/2-H_0/v_c)\frac{\sqrt{\Lambda(v_c)}}{v_c}
 \sqrt{S_c(H_0)^2-S_0^2}.
$$
Indeed feasible biases approach $v_c$, $m\to1/2$, and $\sigma^2\le\Lambda(v)(S_c^2-S_0^2)/v^2$. Take $m=1/2$ at $v_c$ for the matching lower bound.

**Relative units.** Fix $0\le h<1/2$, $s_c^2=1/4-h^2$ and $\varepsilon=s_c^2-s^2\downarrow0$. Here the critical tolerance is the same for both models. The collapse rates differ. Put
$$
 C=\frac{3(\beta_C+\beta_H)^2}
        {16(\beta_H^2+\beta_H\beta_C+\beta_C^2)} .
$$
Then
$$
 \begin{aligned}
 G_{\rm fixed}&\sim\frac{16\sqrt3}{9}(1/2-h)\sqrt\varepsilon,\\
 G_{\rm RMS}&\sim\frac{1/2-h}{4M(Cs_c^2)^{3/2}}\varepsilon^2,
 & v_{\rm RMS}^2&\sim\frac{3\varepsilon}{4Cs_c^2}.
 \end{aligned}
$$
To see this, expand $g(v)=(1-v^2/4+O(v^4))/4$ uniformly in the bounded displacement parameter $\tau$. The maximum ratio is $\Lambda(v)=1+Cv^2+O(v^4)$ by maximizing $(2\tau\overline\beta-\tau^2\overline{\beta^2})/4$, with bars denoting uniform averages over the inverse-temperature interval. The maximizing $\tau=\overline\beta/\overline{\beta^2}$ lies in the stated interval. RMS feasibility forces $v\to0$, then $v=O(\sqrt\varepsilon)$ and $m\to1/2$. With $v=z\sqrt\varepsilon$, the available variance at $m=1/2$ is $\varepsilon(1-Cs_c^2 z^2+o(1))$, an upper bound for every mean. Maximizing $z^3\sqrt{1-Cs_c^2 z^2}$ gives the formulas. For fixed shape only the variance slack $\varepsilon$ is needed in the same argument.

## 5. Resolving the finite-order advantage

At small relative tolerances,
$$
 1-R_nG\sim24(1+X)e^{-X}+\tfrac83(h+A_* s^2),
 \qquad
 A_*=\begin{cases}1&\text{fixed shape},\\ \Lambda(v_*)&\text{RMS only},\end{cases}
$$
as $n\to\infty$, $h+s\to0$. Indeed $\Gamma=1-(8/3)(h+L)+O((h+L)^2)$ by differentiating at the interior ideal optimizer. Maximizing biases tend to $v_*$ by uniqueness, so bounding above at that limit and below by evaluating at $v_*$ gives the expansion. The first term is the elliptic pole loss. Thus the tolerance for an unknown offset is of order that loss, while centered RMS displacement can be of order its square root for comparable impact. There is no static miscentering penalty for a known offset which one can remove before selecting the nominal center.

The deficit limit is taken first for each fixed device order and set of scaled tolerances. These claims leave independent errors of individual poles, inelastic sidebands, and finite equilibration time open. The direct coefficient used for comparison is the ideal unblurred one. The [measurement analysis](blur.md) distinguishes physical shifts of the device from averaging observations in energy bins.

## 6. What additional calibration data would buy

An experiment may bound the contribution of exceptional displacements to the variance more reliably than it determines an entire distribution. Fix $C_0\ge1$, $0\le\eta\le1$. In addition to the RMS bound require
$$
 \mathbb E[Z^2\mathbf1_{|Z|>C_0s}]\le\eta s^2 .
$$
Then (1) remains sharp with
$$
 L=s^2\Lambda_\eta(v),\qquad
 \Lambda_\eta(v)=1+\eta(\Lambda(v)-1).
 \tag{4}
$$
The cutoff $C_0$ can be any fixed number at least one. Only the fraction of the **variance** assignable to the tail matters in this limit. The [sampling analysis](samples.md) shows why the number of observations needed to detect a harmful tail can be large.

For sufficiency, in the last $Z^2$ term of Section 3, the density ratio on $|Z|\le C_0s$ can be replaced by one with integrated error $o(1)$ uniformly by dominated truncation of $y$. On the remaining event, charge the upper bound $\Lambda(v)$, proving the claim. For necessity it remains to interpolate between the endpoints $\eta=0,1$. Let $0<\eta<1$, $s>0$. Place probability $p=\eta s^2\lambda^2/Y^2$ at $Y/\lambda$ and the remaining probability on the points
$$
 \pm s\sqrt{(1-\eta)/(1-p)}.
$$
These points lie within $[-s,s]$ for small $\lambda$, and one can choose their weights to center the law since the required mean shift is $O(\lambda)$. They have equal limiting conditional weights. This law saturates both budgets. The compact and displaced entropy calculations in Section 2 give contributions of $(1-\eta)s^2$ and $\eta s^2\Lambda(v)$ to the penalty. This proves (4).

For every fixed $\eta>0$, the bias and threshold statements in Section 4 apply with $\Lambda_\eta$ and $\eta C$ in place of $\Lambda$ and $C$, by the same log convexity argument. At $\eta=0$ the fixed-shape formulas apply. As $\eta\downarrow0$, in thermal units with fixed $H_0$,
$$
 v_c=\log\frac{2c}{\beta_C\eta}+o(1),\qquad
 S_c(H_0)=\tfrac12\left(\log\frac{2c}{\beta_C\eta}-1\right)+o(1).
$$
Indeed $k_v(-t)=[F(v-\beta_Ct)-F(v-\beta_Ht)]/t\le\beta_C/v$ at its maximizer. Taking $t=(v+\sqrt v)/\beta_C$ gives the matching large-$v$ equivalent. Consequently $\Lambda(v)\sim(\beta_C/c)e^v/v$. At the true maximizer the numerator tends to one, so both boundary densities tend to zero. Differentiating in $v$ with the maximizing $t$ held fixed gives $\Lambda'/\Lambda\to1$. The critical bias diverges as $\eta\to0$ by testing arbitrarily large fixed biases in the threshold formula. Its critical point equation
$$
 \frac{2v_c}{v_c^2-4H_0^2}=\frac{\eta\Lambda'(v_c)}{1-\eta+\eta\Lambda(v_c)}
$$
therefore gives $\eta\Lambda(v_c)\sim2/v_c$, proving both expansions. The small-deficit limit precedes this tail-budget limit.

## 7. Numerical checks

For $T_H=2$, $T_C=1$, the ideal bias is $v_*\approx3.24363735$. The worst thermal excursion at that bias is $Y\approx-4.15009593$ and the variance multiplier is $\Lambda(v_*)\approx6.33518398$. With no systematic offset, RMS-only calibration in thermal units has $S_c(0)\approx0.679914$. The following are the approximate RMS tolerances $S_0$ giving parity with the ideal direct power coefficient. Smaller tolerances give higher power.

| Determinant budget | Fixed shape | RMS only |
|---:|---:|---:|
| 4 | 1.131476 | 0.414691 |
| 6 | 1.507265 | 0.515019 |
| 8 | 1.587062 | 0.532725 |
| 12 | 1.620353 | 0.539730 |
| Unrestricted measurable switch | 1.626708 | 0.541041 |

For example, at $S_0=0.50$ the six-pole RMS design uses $v\approx2.919926$, $m\approx0.640308$ and $\sigma$ approaching a limiting width in $(0.29973358,0.29973360)$ from below. Its limiting guaranteed coefficient is about $1.05045K_*$. No four-pole switch can match the direct coefficient there.

The [numerical diagnostic](tradeoff.py) evaluates the inverse-temperature integral by Gaussian quadrature, checks it against the Fermi difference, and tests the bias optimization. It also integrates the original balanced-probe equations for the cubic
$$
 W(y)=\frac{4}{(x^3-x)^2+4},\qquad x=(y-0.60)/0.30
$$
at $v_*$, relative $s=0.15$ and $b=\pm0.04$. At $b=0.04$ and $\delta=10^{-5}$, the ordinary symmetric two-point shift gives $D/(2k\lambda^3 A)\approx0.522076$, below the normalized current $I/(2k\lambda^2 A)\approx0.639972$. The rare law of Section 2 with exactly the same variance gives $0.642117$ against $0.639971$, failing the efficiency requirement. This is a test of a deliberately fixed design. The optimized robust design adjusts both its center and width. Run `python3 -B tradeoff.py` with NumPy and SciPy for the [floating-point output](tradeoff.txt). The numerical checks are independent of the analytic proof.

### Exact checks for the design thresholds

The [rational certificate](calibrate.py) verifies all ten parity thresholds to intervals of width $10^{-7}$ and proves
$$
 0.67991394<S_c(0)<0.67991395.
$$
If calibration also proves that at most 1% of the variance budget can come from displacements beyond any fixed $C_0s$ as in (4), the critical $S_0$ rises to between $2.26587003$ and $2.26587004$. For RMS only at $S_0=0.50$ it verifies direct power ratios in $(0.808,0.809)$ for four poles and $(1.050450,1.050452)$ for six.

Here are details of the interval calculation. Put $H=F(v-t/2)$ and $C=F(v-t)$ for this paragraph only, with $g_H=H(1-H)$, $g_C=C(1-C)$. The optimizing $t$ solves
$$
 t(g_C-g_H/2)-(C-H)=0,\qquad v<t<4v/3 .
$$
Its left side decreases strictly in $t$ in this interval. The partial derivative in $v$ at the root is $t(g'_C-g'_H/2)+g_C-g_H>0$ where primes differentiate the density in its own argument. Indeed $0<t-v<v-t/2$. Thus $t(v)$ increases and bisection at two endpoints encloses the entire range. The envelope derivative is
$$
 \zeta=\frac{d\log\Lambda}{d\log v}=
 v\left(1-2F(v)+\frac{g_H-g_C}{C-H}\right).
$$
For RMS only, zero systematic offset and positive noise, the derivative of the log objective in log bias equals
$$
 3-v(1-2F(v))-\frac{L(\zeta-2)}{2(u(1-u)-L)}.
$$
For fixed shape use $\zeta=0$ and $L=S_0^2/v^2$. The optimizer is interior for $h=0$ and $0<L<1/4$. The checker brackets the unique maximizing bias by strict derivative signs, then evaluates the objective on this bracket. At positive values the maximum decreases strictly with noise by evaluating the smaller-noise objective at the larger-noise optimizer. Thus opposite signs of $2R_nG-1$ at the two tested tolerances certify each parity threshold.

All numerical seeds are rational inputs checked by the indicated inequalities. The certificate imports the [Fermi enclosures](../2026-12-19-matched-heat/heat_intervals.py) and [elliptic bounds](../2026-12-19-elliptic/budget.py), with square roots enclosed by scaled integer square roots. Run `python3 -B calibrate.py` with the sibling folders in place. The optional first argument selects their common parent. See the [check output](calibrate.txt).
