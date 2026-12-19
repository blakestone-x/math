---
title: "The matched-heat limit with arbitrarily many reciprocal Fermi probes"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
---

We give an exact four-multiplier formula at fixed bias for the power supremum of a reciprocal heat engine with one mode per external lead and any finite collection of separately balanced Fermi probes. Internal links between probes are allowed. At the maximum-power heat input of the one-mode direct engine with temperatures $2$ and $1$, the resulting proposed global bounds are

$$
 0.4316226<P_{\rm all}<0.431628 .
$$

The width of the interval is at most $5.4\times10^{-6}$ in units $k_B^2T_C^2/h_{\rm Planck}$. The relative gain lies between $36.4397\%$ and $36.4415\%$. These bounds apply under either the heat cap or exact equality of the heat input. The same supremum is obtained with one mode per probe if the finite number of probes is unrestricted. The upper bound applies to two one-mode probes as well. The construction for the lower bound uses more probes, so this does not resolve the two-probe optimum.

# Model and reference

Set $k_B=h_{\rm Planck}=1$, $T_H=2$, $T_C=1$, $\mu_H=0$ and $\mu_C=v>0$. A negative bias is equivalent by particle-hole reflection. Use the entire real energy line. Work in the coordinate $x=E-v$, so the two lead logits are $h=(x+v)/2$ and $x$. Write $F(z)=1/(1+e^z)$, $f_H=F(h)$ and $f_C=F(x)$. Each probe has logit $z_i=a_i+\beta_i x$, $\beta_i>0$, and occupation $F(z_i)$. Use reciprocal transmissions $T_{ij}=T_{ji}\ge0$ with incident sums no greater than each mode count and with unused capacity reflected. The outgoing currents are $j_i=\sum_j T_{ij}(f_i-f_j)$. Each probe satisfies $\int(1,x)j_i\,dx=0$. The upper bounds use only these assumptions. The constructions are reciprocal unitary.

Let $I=\int j_H$, $P=vI$, $Q=\int (v+x)j_H$. We optimize power at $0<Q\le\bar Q$. The direct optimum without a heat constraint uses $x>v$, giving $v\log(1+e^{-v})$. Its maximum $P_*$ occurs at the unique solution $u>0$ of $\log(1+e^{-u})=uF(u)$. At this power the heat input is

$$
 Q_*=2P_*-3\operatorname{Li}_2(-e^{-u}).
$$

These identities follow by integrating the Fermi functions on the favorable half line. Uniqueness follows since $\log(1+e^{-u})/F(u)$ decreases from $2\log2$ to $1$. We use $\bar Q=Q_*$ for the numerical results. The benchmark intervals are $0.31634670<P_*<0.31634672$ and $1.52092505<Q_*<1.52092508$.

# Exact contact formula

For $m\ge0$ let
$$
 D(a,u,m)=\sup_{z\in\mathbb R}(u-m z)(F(a)-F(z)).
$$

This function is nonnegative by $z=a$. Take $\lambda\ge0$, $r,s\in\mathbb R$ and put $p=v-\lambda(v+x)$, $b=r+s x$. Define

$$
 G(x,v)=\max\left\{
 p(F(h)-F(x)),\ D(h,p-b,m)+D(x,-b,m)
 \right\}.
$$

**Theorem.** For any fixed $v>0$ and $\bar Q>0$, the power supremum over all finite reciprocal probe systems equals

$$
 \min_{\lambda,m\ge0,\ r,s\in\mathbb R}
 \left\{\lambda\bar Q+\int_{\mathbb R}G(x,v)\,dx\right\}. \tag{1}
$$

It is immaterial to this supremum whether every probe is required to have only one mode. No upper bound on the total number of modes is given.

## Upper bound

Give the hot and cold leads the prices $p,0$ and each probe the affine price $b+m z_i$. Their integrated reward $\int\sum_i p_i j_i$ equals $P-\lambda Q$. Every internal probe exchange has nonpositive reward because
$m(z_i-z_j)(F(z_i)-F(z_j))\le0$. Each unit of external capacity used on a contact contributes at most its corresponding $D$. If the direct link uses fraction $t$, each lead has at most $1-t$ left for contacts. Thus the pointwise reward is at most $G$. This proves the upper bound for any number of probes. For example, choosing $\lambda=r=0$, $s=-1$, $m=1$ gives a finite bound. Each profitable contact has $z$ between the lead logit and $u/m$, so its tails decay exponentially.

## Contact designs before balancing

On a bounded measurable energy set allow a direct swap or separate hot and cold swaps with private probes. Reflection is allowed. A design uses finitely many probe logits. At a contact with a lead $\ell$ and logit $z$, let $j=\tau(f_\ell-F(z))$, $0\le\tau\le1$. Add the following three quantities over contacts only,

$$
 N=\sum\int j,\qquad W=\sum\int xj,\qquad
 R=-\sum\int z j .
$$

Keep $P,Q$ from all external operations, including direct swaps. Require $N=W=0$ and $R\ge0$. Here $R$ is the entropy available for internal exchanges. The set of attainable five-vectors $(N,W,R,Q,P)$ before imposing these requirements is convex. Indeed, between two finite designs choose the first on a measurable subset and the second on its complement. By Lyapunov's convexity theorem for nonatomic vector measures, the integral of the vector of differences on that subset can equal any prescribed common fraction of the total. Disjoint probe labels suffice for the two designs.

There is a strict feasible example with $Q<\bar Q$, $R>0$, $N=W=0$, and positive power. Use two separated bounded intervals above $x=v$, and small $\epsilon>0$ with $h+\epsilon<x-\epsilon$ throughout. At $H$ and $C$ take contact logits $h+\epsilon$ and $x-\epsilon$, respectively. Choose interior transmissions to give opposite currents $J,-J$ with $J>0$ small and constant on both intervals. This gives $R=\int(x-h-2\epsilon)J>0$. Vary the two hot transmissions by independent factors near one. The changes of $(N,W)$ span a neighborhood of zero, since the two interval means differ.

## Exact internal completion

Here we use the balancing argument of Blake Stone's 17 December probe-count analysis, also given in Section 4 of *The cost of approaching a directional power ceiling*. Its internal operations are reciprocal. For clarity, suppose $R>0$ and $N=W=0$. Merge identical probe states, giving them separate contact modes as needed. Add unused probe states if necessary to obtain distinct noncollinear vectors $y_i=(-a_i,-\beta_i)$. The demand for outgoing internal current at $i$ is $b_i=\sum\int(1,x)j$ over contacts with that probe. Thus $\sum b_i=0$, $\sum y_i\cdot b_i=R>0$.

Assign to every pair an antisymmetric vector current $J_{ij}=\alpha(y_i-y_j)$ with
$\alpha=R/\sum_{i<j}|y_i-y_j|^2>0$. The residual divergence demand $b_i-\sum_j J_{ij}$ is orthogonal to translations and to the field $y$. It can be restored by antisymmetric corrections perpendicular to the respective differences $y_i-y_j$. Indeed, a field annihilating every divergence of such corrections has each pair difference parallel to $y_i-y_j$. A noncollinear triangle forces a common scale on it. Each further vertex is fixed by two nonparallel directions to this triangle. The annihilator therefore consists precisely of translations plus multiples of $y$.

Each corrected current has strictly positive dot product with $y_i-y_j$. The vectors $(f_i-f_j)(1,x)$ realize every nonvertical direction in that open half-plane, because the sign of $f_i-f_j$ is the sign of $(y_i-y_j)\cdot(1,x)$. Bracket the desired direction with two nearby directions strictly inside the half-plane. The integrated vectors over small intervals about those energies still bracket it, hence positive finite multiples of those two vectors give exactly the required current. Divide each multiple across enough parallel channels that every transmission lies in $[0,1]$. A two-mode block with diagonal $\sqrt{1-\tau}$ and off-diagonal $i\sqrt\tau$ implements each swap probability $\tau$. All internal channels are separate from the contacts. Every probe now balances exactly.

One can also split the modes of each probe into one-mode copies at the same state. Pad the channel lists to a common power of two $K$ by reflection. Partition the energy axis into $K$ measurable shares with equal integrals on each share of all the original individual probe-channel particle and energy currents. Repeated nonatomic vector bisection suffices. On share $j$, cyclically relabel the channels of every probe by $j$ on both input and output. Each one-mode copy then receives $1/K$ of the original probe's total integrated currents, so is balanced. The external currents are unchanged and the scattering remains reciprocal unitary. For finite-band designs, the Hobby–Rice theorem gives the bisections with finitely many cuts by applying it to the moment densities restricted to each parent share. The number of cuts can be very large.

## Duality

Define $\Phi(n,w,a,q)$ to be the supremum of $P$ for contact designs with $N=n,W=w,R\ge a,Q\le q$, for now allowing $Q$ of either sign. The strict example gives a neighborhood of $(0,0,0,\bar Q)$ in its domain. The same pointwise bound as before with $\lambda=r=0,s=-1,m=1$ bounds $P-sW+mR$ above by a finite constant, so $\Phi$ is finite there. By convexity of the attainable vectors, $\Phi$ is concave. It has a supergradient at this interior point. By monotonicity its components can be written $(r,s,-m,\lambda)$ with $m,\lambda\ge0$. The resulting supporting inequality yields

$$
 \Phi(0,0,0,\bar Q)
 =\sup_{\text{contact designs}}\{P-rN-sW+mR+\lambda(\bar Q-Q)\}.
$$

For the reverse inequality use feasible vectors approaching the supremum, whose added terms are nonnegative. The unrestricted support on the right equals the integral in (1) plus $\lambda\bar Q$. To see this, take increasingly large bounded energy sets and increasing finite lists of logits of slope one and rational intercepts, dense at every energy in the limit. The largest reward among the resulting finite choices, including reflection, is measurable and attained by a measurable switching rule. Use independent labels on the two contacts. Monotone convergence proves the support identity, including the case $m=0$.

Finally, mix any feasible vector with an arbitrarily small proportion of the strict example to ensure $R>0$, and apply internal completion. Near the positive supremum, $Q>0$ then follows from $Q/2-P\ge0$, the nonnegative entropy production of the completed exchanges. The contact supremum is attainable in the limit by actual balanced probes. Together with the upper bound this proves (1).

# Uniform upper certificate at the reference heat

For this section take $\bar Q=Q_*$. The program `envelope.py` uses (1) only in the upper direction, so none of the contact completion or dual attainment arguments enter the upper certificate.

## Tangents at the two contacts

Assume $m>0$. Each maximizing $z$ lies between $a$ and $u/m$. As a function of $y=F(z)$ the objective is
$$
 \psi(y)=(u+m\log(y/(1-y)))(F(a)-y).
$$
Its second derivative is
$$
 -m\frac{F(a)(1-y)+(1-F(a))y}{y^2(1-y)^2}<0.
$$
Evaluate its tangent at $F(a+t)$ for an arbitrary real $t$. The larger tangent value at $0$ and $1$ bounds the objective on the entire open unit interval. With $A=u-m(a+t)$ this gives
$$
 D(a,u,m)\le\max\left(0,\frac{A-m+m e^{-t}}{1+e^a},
                    \frac{-A-m+m e^t}{1+e^{-a}}\right). \tag{2}
$$
For efficiency the checker takes a floating-point Newton proposal for $t$, rounded to a multiple of $10^{-10}$. It uses the equation
$$
 t+(1-F(a))e^t-F(a)e^{-t}+2F(a)-1=u/m-a.
$$
Its solution need not be certified since every trial tangent is valid. The two bounds in (2) and the direct reward are subsequently evaluated by directed integer arithmetic. The direct reward can be positive only when $p>0$ and $x>v$, since $0\le\lambda\le1/5$ throughout the certificate and $v\ge0$.

## Integrating between the nodes

The file `prices.txt` covers $[0,6]$ by 118 consecutive closed bias intervals. Each row contains integer endpoints in thousandths, a positive integer $n$, and four prices $(\lambda,m,s,r)$ in millionths. The prices remain constant on a bias interval. Write $v_-\le v\le v_+$, $d=v_+-v_-$, $e=1/n$. Consider any rectangle consisting of this interval and one energy grid cell of width $e$ in $[-64,64]$.

At each evaluation point $(x,v)$ in the rectangle, choose the maximizing alternative defining $G$, and if it is the contact pair freeze both maximizing logits as constant numbers. This gives a smooth function $J$ throughout the rectangle. It equals $G$ at the evaluation point and is at most $G$ at the corners. Different evaluation points may use different frozen functions. No smoothness of the choice between alternatives is required.

Put $\nu=\max(\lambda,|\lambda+s|)$, $\sigma=\max(\lambda,|s|)$. Define
$$
\begin{aligned}
 M_H&=\max(v_+,|(1+s)v_- -r|,|(1+s)v_+ -r|),\\
 M_C&=\max((1-\lambda)v_+,|r|),\\
 A_H&=M_H+\max(2\lambda,|2\lambda+2s+m|)|h|+(1-\lambda)d+\nu e,\\
 A_C&=M_C+\max(\lambda,|m+s|)|x|+(1-\lambda)d+\sigma e.
\end{aligned}
$$
These bound the absolute price differences multiplying the hot and cold occupations throughout the rectangle, respectively. Indeed, at the evaluation point a contact uses $|u-mz|\le|u-ma|$. Use $p=v-2\lambda h$, $p-b-mh=(1+s)v-r-(2\lambda+2s+m)h$ for the hot side, and $p=(1-\lambda)v-\lambda x$, $-b-m x=-r-(s+m)x$ for the cold side. The last two terms in each bound cover variation of the affine prices after freezing the logits.

Let $g=-F'$. Since $|F''|\le g$ and $|(\log g)'|\le1$, changes of the hot and cold arguments across the rectangle increase $g$ by factors at most $1/(1-(d+e)/2)$ and $1/(1-e)$, respectively. Here we used $\exp(t)\le1/(1-t)$ for $0\le t<1$. Differentiate the fixed alternative $J$ twice in each variable, keeping the other variable constant. The hot argument has slope $1/2$ in either variable. The cold argument varies only in energy. The product rule gives
$$
\begin{aligned}
 \sup|J_{vv}|&\le(1-\lambda+A_H/4)\frac{g(h)}{1-(d+e)/2},\\
 \sup|J_{xx}|&\le(\nu+A_H/4)\frac{g(h)}{1-(d+e)/2}
                  +(2\sigma+A_C)\frac{g(x)}{1-e}.
\end{aligned}
$$

Two successive linear interpolations show that $G(x,v)$ is at most its bilinear corner interpolant plus
$$
 (d^2\sup|J_{vv}|+e^2\sup|J_{xx}|)/8.
$$
The interpolant integrates to a convex combination of the two endpoint trapezoids. For the error integrals, extend the nonnegative bounds to the full real line, use $dx=2\,dh$ on the hot terms and
$$
 \int g(t)\,dt=1,\qquad \int |t|g(t)\,dt=2\log 2<7/5 .
$$
The resulting rational expression is the function `energy_bound`.

## Tails and unbounded bias

The checker verifies $0\le\lambda\le1/5$, $0<m\le2$, $-1\le s\le0$, $|r|\le1$ and that the two affine functions $(p-b)/m,-b/m$ have slopes in $[1/2,1]$ and intercepts of magnitude at most $6$. For $|x|>64$ both lead logits and both optimal contact logits thus have the same sign and absolute value at least $|x|/2-6$. All occupation differences are bounded by $\exp(6-|x|/2)$. Using $|p|$ for direct prices and $|u-ma|$ for the contact gaps gives
$$
 G\le (40+8|x|)\exp(6-|x|/2),\qquad
 \int_{|x|>64}G\le4(40+8\cdot66)e^{-26}<2\times10^{-8}.
$$

For $v\ge6$ choose $\lambda=r=0$, $s=-1$, $m=1.55$. Bound the maximum by the sum of the two contact terms and the positive part of the direct reward. The contacts now have $u_H=2h$, $u_C=x$. Their integrated sum is independent of bias by translation, hence is bounded by the same calculation at $v=0$, where the direct reward vanishes. The direct contribution is at most $v\log(1+e^{-v})\le6e^{-6}<0.015$. The full bound on this range is below $0.41959$.

## Arithmetic and result

The integer scales are $10^{10}$ for the energy grid and logit proposals, $10^6$ for prices and $10^{25}$ for exponential enclosures. To bound an exponential at a grid point the checker decomposes the absolute grid index into four base-1000 digits. For each digit position it builds a table of powers through exponent 999 by directed rounding, starting with the exponential of an argument at most $1/10$. The degree-25 Taylor sum is a lower bound there, and adding its last term once more is an upper bound by the geometric tail estimate. Four factors and their reciprocal enclose the exponentials at both signs. All divisions in an upper bound on a positive quantity round upward. The root interval $1.14455444<u<1.14455445$ and $Q_*<1.5209252$ follow from the exponential enclosures and consecutive alternating partial sums of orders 34 and 35 for the logarithm and dilogarithm.

The largest certified bound among the 118 intervals occurs on $[2.137,2.139]$, about $0.431627949$. Every comparison with $0.431628$ is rational. This proves the global upper result, including the possibility that a sequence of probe states or the bias escapes to infinity.

# Equal-heat lower certificate

Take $v=2.14$. The file `contacts.json` lists 126 consecutive contact bands with one intervening direct band. Each contact band has a private probe for each lead. A row contains
$$
 (l,r,z_H(l),z_H(r),z_C(l),z_C(r)).
$$
Treat decimal entries as exact rationals and interpolate both logits affinely on $[l,r]$. The 252 signatures are distinct and affinely span the plane. All satisfy $1/2<\beta_i<1$. The labels count signatures before assigning any internal modes.

Use unit contact transmission except for the hot contacts in the two zero-based rows listed in `control`. For these two unknown transmissions solve $N=W=0$ by the two-by-two moment matrix. The determinant interval excludes zero and both exact solutions lie strictly in $(0,1)$. Use a unit direct swap on the single gap. Before any other operations the resulting values, rounded for display, are

| Quantity | Value |
|:---|---:|
| First hot control | 0.999999002158 |
| Second hot control | 0.999998999877 |
| $R$ | 0.000000100002 |
| Heat input $Q$ | 1.520924899997 |
| $Q_*-Q$ | 0.000000168458 |
| Power | 0.431622665226 |

To match the heat input exactly, use an additional direct swap on the unused interval $[-40,-38]$ with constant transmission $(Q_*-Q)/Q_{\rm tail}$, where $Q_{\rm tail}$ is its heat at unit transmission. On this interval $v+x<0$ and $F(h)-F(x)<0$, so the swap increases heat input at a small cost in power. The transmission is about $0.2223020133$ and lies strictly between zero and one. The exact equal-heat power is enclosed above $0.4316226$, with relative gain over $36.4397\%$. The direct correction does not affect any probe balance. Internal completion now applies since $R>0$. No additional signatures are necessary for the completion. The separate note *One-mode probes with distinct states at unchanged lead currents* proves that even the split one-mode probes can be made distinct while keeping their temperatures strictly between the two lead temperatures.

For reproducibility, `lower_check.py` uses `heat_intervals.py` from the earlier matched-heat calculations. Write $L(z)=\log(1+e^{-z})$, $D_2(z)=-\operatorname{Li}_2(-e^{-z})$. Primitives of $F$ and $zF$ are $-L$ and $-zL-D_2$. For $z\ge0$, compute $q=F(z)$, $L=-\log(1-q)$ and $D_2=\operatorname{Li}_2(q)+L^2/2$. The last identity follows by differentiation and the limit at infinity. The two positive series at $q\le1/2$ have tails bounded by $2^{-140}$ after term 140. The exponential of $z/64$ uses the degree-39 Taylor sum and an upper error $2/40!$ before six squarings. Negative arguments use $F(-z)=1-F(z)$ and $\operatorname{Li}_2(-1)=-\pi^2/12$, with $\pi$ enclosed by the alternating series in Machin's formula. All bounds use exact fractions and directed rounding. The printed values are diagnostics. The exact balance equalities follow from the definitions of the three controls and nonsingularity, not from rounding small residuals to zero.

# Scope and references

The width of the power bracket does not include physical uncertainty. The number of internal channels needed for strict entropy completion can be enormous because direction brackets can be very narrow. The result imposes neither material size nor a bandwidth or delay budget. It assumes separately balanced ideal Fermi probes and makes no claim of uniqueness or stability of a floating solution at fixed scattering data. The certified two-probe lower example remains the smaller local optimum in *A strict local maximum at the direct engine’s heat input*. Closing the two-probe gap requires additional inequalities using the fixed internal resources.

The internal completion follows the probe-count argument by Blake Stone (17 December 2026) and the subsequent *The cost of approaching a directional power ceiling* (19 December 2026). For the bisection argument see C. R. Hobby and J. R. Rice, *A moment problem in $L_1$ approximation*, Proc. Amer. Math. Soc. **16** (1965), 665–670. For the convex support argument see R. T. Rockafellar, *Convex Analysis*, Princeton University Press (1970), Sections 23–25. This is an AI-assisted mathematical proposal for independent review.
