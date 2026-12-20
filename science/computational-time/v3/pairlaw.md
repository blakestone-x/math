# A two-point invariant for random orders in Einstein diamonds

**Research draft.** For a fixed dimension in the family specified below, the probability that two independently sampled points are comparable determines the entire distribution of every finite random order. It determines the sign of curvature by a single threshold. The probability ranges strictly from one to zero. If dimension is unknown, each possible value strictly between zero and one is compatible with every dimension in the family.

**Scope.** These are population statements. Observing one pair does not estimate its probability. The theorem requires the full open diamond with a finite positive Einstein volume density conformal to the flat metric. It does not classify arbitrary subsets, quotients, Weyl curvature, mixtures of different metrics, or arbitrary causal sets. In the qubit application of the companion note, the order first comes from composing filters.

## 1. Statement

Fix $D\ge3$ and $e=(1,0,\ldots,0)$. Write $[x,y]=x_0y_0-\mathbf x\cdot\mathbf y$, $q(x)=[x,x]$ and $\eta=-[\,\cdot\,,\,\cdot\,]$. Use $x<y$ for $y_0-x_0>|\mathbf y-\mathbf x|$. The sampling domain is $W=\{0<x<e\}$. Let $\rho$ be a positive $C^3$ integrable function on $W$. Draw independent points with density proportional to $\rho$ in affine coordinates and keep only their order. Suppose $g=\rho^{2/D}\eta$ is Einstein, meaning $\operatorname{Ric}_g=(D-1)K g$. Our sign convention assigns positive $K$ to de Sitter space. Multiplying $\rho$ by a constant changes the units of length.

**Theorem.** Put $P=q(x)$ and $Q=q(e-x)$. Then necessarily
$$
F(x)=\rho(x)^{-1/D}=A Q+B P+2[h,x-P e],\qquad A,B>0,\quad h_0>|\mathbf h|.
$$
Conversely every such $F$ gives an integrable Einstein density. The metric has constant sectional curvature $K=4(q(h)-AB)$ in the units determined by the chosen normalization of $\rho$. Define the dimensionless invariant
$$
\lambda=\sqrt{AB/q(h)}\quad (0<\lambda<\infty).
$$
At fixed $D$ all finite order laws depend only on $\lambda$. The probability $p_D(\lambda)$ of comparability of a random pair is continuous and strictly decreasing onto $(0,1)$, with
$$
p_D(1)=\frac{\Gamma(D)\Gamma(1+D/2)}{\Gamma(3D/2)}.
$$
Here $p_D$ is a probability for an unordered pair to have either possible orientation. Thus $K$ has the sign of $p_D(\lambda)-p_D(1)$. At $D=4$ the threshold is $1/10$.

This strengthens a calibration statement to an identifiability result within a restricted family. The flat threshold is the established Myrheim–Meyer ordering fraction. Curvature expansions of chain counts in small diamonds are also established [1,2]. Our argument below concerns global monotonicity and classification with no small-curvature expansion. Priority has not been established.

## 2. Reduction to one parameter

In flat coordinates, direct conformal transformation of the Ricci tensor gives [3]
$$
\operatorname{Ric}_g=(D-2)F^{-1}\partial^2F
+\left(F^{-1}\Box_\eta F-(D-1)F^{-2}|dF|_\eta^2\right)\eta.
$$
Here $\partial^2$ is the flat Hessian. Taking the trace-free part forces $\partial^2 F$ proportional to $\eta$. The factor is constant by equality of mixed third derivatives, since differentiating a diagonal component in any other direction gives zero. Thus $F=a+\ell(x)+c q(x)$ for a linear form $\ell$ and constants $a,c$. This is exactly the displayed parametrization with $A=F(0)$, $B=F(e)$ and a unique vector $h$.

The polynomial must be strictly positive on the entire closed diamond. If it vanished at a boundary point, it would be at most a constant times distance to that point. The diamond contains an inward solid cone there by convexity and nonempty interior. Integrating $F^{-D}$ over that cone diverges logarithmically or worse. At the equator $x=(1,\mathbf n)/2$ with $|\mathbf n|=1$ we have $F=h_0-\mathbf h\cdot\mathbf n$, proving the condition on $h$. Conversely $P,Q\ge0$ and $x-Pe$ is future causal since $q(x-Pe)=P Q$ and $x_0-P\ge0$. Positivity thus holds on the closed diamond under the stated conditions. Substitution gives $K=-4ac-|\ell|_\eta^2=4(q(h)-AB)$. Conformal flatness and the Einstein condition imply constant sectional curvature by the curvature tensor decomposition, also in dimension three.

Make an order-preserving change to the open future cone,
$$
y=\frac{x-Pe}{Q},\qquad x=\frac{y+q(y)e}{1+2y_0+q(y)}.
$$
Indeed $q(y)=P/Q$ and $q(y-y')=q(x-x')/(Q Q')$. Both formulas follow by expansion. The map sends $W$ onto the future cone by the displayed inverse. The derivative preserves future orientation on the central axis and hence everywhere by continuity. The inverse has the same property, so applying the derivative to line segments verifies order preservation in both directions. The absolute Jacobian is $Q^{-D}$. Consequently the unnormalized measure becomes
$$
\frac{dy}{(A+2[h,y]+Bq(y))^D}.
$$
Write $y=\sqrt{A/B}\,Lz$ where $L$ is a forward Lorentz transformation with $Le=h/\sqrt{q(h)}$. Such a map is obtained by a rotation and a two-coordinate boost. This again preserves order. Up to a global constant the measure is
$$
\frac{dz}{\left(\lambda(1+q(z))+2z_0\right)^D}.
$$
This proves sufficiency of $\lambda$ for all finite order laws, even for labelled samples. In original diamond coordinates the canonical representative is
$$
F_\lambda=1+(\lambda-1)(P+Q).
$$

## 3. A coupling that distinguishes every pair of parameters

Write $z=\exp(t)U$ with $q(U)=1$, $U_0>0$. The unit hyperboloid is hyperbolic space of dimension $D-1$, with distance $d(U,V)=\operatorname{arcosh}[U,V]$, origin $e$, and $r=d(U,e)$. The volume factor in these coordinates is $\exp(Dt)$ times hyperbolic volume. Indeed the flat line element is $\exp(2t)(-dt^2+ds_{\rm hyp}^2)$, and polar volume on the hyperboloid is $\sinh^{D-2}r\,dr\,d\omega$. The sampling law and the pair comparison are now
$$
\frac{dt\,d{\rm vol}_{\rm hyp}(U)}{(\lambda\cosh t+\cosh r)^D}
\quad\text{up to normalization},\qquad
|t_1-t_2|>d(U_1,U_2).
$$
The comparison follows by expanding $q(z_1-z_2)$. The $t$ here is a coordinate on the cone, distinct from the first affine coordinate of $x$.

For $j\ge0$ integer define
$$
J_j(s)=\int_0^\infty (\sinh r)^j e^{-s\cosh r}\,dr,\qquad s>0.
$$
Using the gamma integral for the negative $D$th power above, first draw an auxiliary positive scale $s$ with density proportional to
$$
s^{D-1}J_0(\lambda s) J_{D-2}(s).
$$
Given $s$, the time and hyperbolic position are independent, with respective densities proportional to $e^{-\lambda s\cosh t}$ relative to $dt$ and $e^{-s\cosh r}$ relative to hyperbolic volume. Each point has its own independent scale.

**Scale lemma.** For every integer $j\ge0$, $h_j(s)=-sJ_j'(s)/J_j(s)$ is strictly increasing. In the radial distribution proportional to the integrand of $J_j$, put $C=\cosh r$. Differentiation gives $h_j=s\,\mathbb E C$ and $h_j'=\mathbb E C-s\operatorname{Var}(C)$. For $j=0$, integrating the derivative of $\sinh r\,e^{-s\cosh r}$ gives $\mathbb E C=s\mathbb E(C^2-1)$, hence $h_0'=s((\mathbb E C)^2-1)>0$. For $j=1$, $J_1=e^{-s}/s$ suffices. For $j\ge2$, integrate the derivative of $\cosh r\,\sinh^{j-1}r\,e^{-s\cosh r}$. This gives
$$
h_j=j+(j-1)\mathbb E(1/\sinh^2 r).
$$
The last expectation is finite and strictly increasing in $s$, since raising $s$ tilts the distribution strictly toward smaller $r$ by a decreasing likelihood ratio. Boundary terms vanish in both integrations.

Fix $\lambda_2>\lambda_1$. The ratio of the two densities of $s$ is strictly decreasing by the lemma applied to $J_0(\lambda_2 s)/J_0(\lambda_1 s)$. The density ratio for $v=\lambda s$ increases strictly by the same lemma applied to
$$
J_{D-2}(v/\lambda_2)/J_{D-2}(v/\lambda_1).
$$
 A strictly decreasing density ratio crosses one once and gives strictly smaller quantiles, and conversely for increasing ratios. Thus using the same uniform quantile for both scales couples them with
$$
s_2<s_1,\qquad \lambda_2s_2>\lambda_1s_1
$$
at every interior quantile. Multiplying a scale by $\lambda$ preserves its quantile.

**Distance lemma.** For two independent points drawn from radially decreasing densities about a common origin on hyperbolic space, making either radial law stochastically smaller while keeping its angles uniform makes their distance stochastically smaller. To see this, fix a radius $R$ and a center $U$. The probability mass of the ball of radius $R$ about $U$ under the other density is nonincreasing in $d(U,e)$. By radial symmetry compare two centers on the same ray. Reflection in their perpendicular bisector exchanges the two balls. The part belonging only to the nearer ball lies on the side containing the origin. Each of its points is at most as far from the origin as its reflection, so the density there is at least as high. The reflection is a volume-preserving hyperbolic isometry, given in the hyperboloid model by reflection in the spacelike difference of the two centers. Integrating this mass over the first radius proves the assertion. The same argument on the real line uses ordinary intervals. For strictly decreasing positive even densities on the line, the mass of any interval of fixed positive length strictly decreases as its center moves away from zero.

Use independent scale quantiles for the two sampled points. Conditional on those quantiles, increasing $\lambda$ makes the absolute time gap strictly stochastically smaller at every positive threshold, by the scale and distance lemmas. It makes the hyperbolic distance stochastically larger. Conditional independence of the two gaps and their almost sure positivity imply a strict decrease of the comparison probability. Integrating over the two quantiles proves strict monotonicity. No joint pathwise ordering of entire random posets is claimed.

## 4. Range and calibration

Continuity at finite positive $\lambda$ follows by dominated convergence, since $F_\lambda$ is bounded away from zero on the closed diamond in any compact parameter range. Here are details at the two ends. Put $j=D-2\ge1$. For $s\downarrow0$,
$$
J_0(s)\sim\log(1/s),\qquad s^j J_j(s)\longrightarrow\Gamma(j).
$$
For the first estimate use $e^r/2\le\cosh r\le e^r$ and substitute $w=s e^r$ in the two bounds. For the second use $w=s\cosh r$, giving $\int_s^\infty(w^2-s^2)^{(j-1)/2}e^{-w}dw$. This integral is always bounded by $\Gamma(j)$. All $J_j(s)$ decay at least exponentially for $s\ge1$, by factoring out $e^{-(s-1)}$.

As $\lambda\downarrow0$, dividing the unnormalized scale density by $\log(1/\lambda)$ gives an integrable limit proportional to $s^{D-1}J_j(s)$. For $\lambda<e^{-1}$ a dominating multiplier is a constant times $1+|\log s|$ by the same bounds. Thus $s$ converges in law to a strictly positive finite variable and $\lambda s$ tends to zero in probability. The spatial distances remain tight. Conditional time densities have maximum at most $1/(2J_0(\lambda s))$, so the probability of a bounded time gap tends to zero by conditioning on the other time and truncating the probability bound at one. Consequently $p_D\to1$.

As $\lambda\to\infty$, using $v=\lambda s$ gives a density proportional to $v^{D-1-j}J_0(v)[(v/\lambda)^j J_j(v/\lambda)]$. Dominated convergence gives a limiting density proportional to $vJ_0(v)$. Now time gaps are tight but $s\to0$ in probability. The conditional hyperbolic density is bounded by $1/(|S^{D-2}|J_j(s))$, where $|S^{D-2}|$ is the area of the unit angular sphere. Every fixed-radius hyperbolic ball has the same finite volume, so the probability of a bounded spatial distance tends to zero. Hence $p_D\to0$.

At $\lambda=1$ the sample is affine uniform. The fraction of the diamond preceding $x$ is $P^{D/2}$ by a boost and a dilation. In scalar coordinates $u=x_0+|\mathbf x|$ and $w=x_0-|\mathbf x|$ the radial measure is proportional to $(u-w)^{D-2}du\,dw$ on $0<w<u<1$ and $P=uw$. Integrating twice the preceding fraction gives $(D-1)\mathrm B(1+D/2,D-1)$, the stated gamma ratio.

## 5. What one sample can establish

From $n$ independent observations the fraction of unordered pairs that are comparable has expectation $p_D$ and changing one point changes the fraction by at most $2/n$. The bounded differences inequality gives a two-sided tail bound $2\exp(-n\epsilon^2/2)$ at error $\epsilon$. Thus at known $D$, inverting the continuous strictly monotone function yields a consistent estimator, after clipping the estimate inside $(0,1)$ at thresholds tending to the endpoints. Treating all $\binom n2$ comparisons as independent would be incorrect.

Dimension can be recovered separately from the exponent of the height of this order. Since the density is bounded above and below on the closed diamond, the homogeneous longest-chain bound brackets the height by positive multiples of $n^{1/D}$ almost surely in a nested sample. A direct argument is also short. For the upper bound, map to $D$ independent linear coordinates strictly increasing on future vectors and enclose the image in a box. There is a constant $C$ bounding the density relative to the uniform box. The expected number of increasing subsequences as unordered sets of size $m$ is at most $(Cn)^m/(m!)^D$ by sorting one coordinate. Choose $m=\lceil c n^{1/D}\rceil$ with $c>\exp(1) C^{1/D}$ and sum the resulting tail probabilities. For the lower bound, place $m=\lfloor n^{1/D}/\log n\rfloor$ successive equal subdiamonds along the central axis. Each has probability at least $c'/m^D$ for some $c'>0$. The probability any is empty is at most $m\exp(-c'n/m^D)$, summable. One point from each gives a chain. Hence $\log H_n/\log n\to1/D$ almost surely even by these weaker bounds. This is an asymptotic method. It does not claim reliable rounding at current simulation sizes.

**Limitations.** The sign threshold is conditional on the Einstein family and dimension. For example, a nonuniform density outside the family can match the ordering fraction. Without independent clock calibration overall curvature in physical units cannot be obtained. The finite-law statement is equality in distribution, and does not reconstruct a particular realization from its observed ordering fraction.

## Sources and status

[1] M. Roy, D. Sinha and S. Surya, [The Discrete Geometry of a Small Causal Diamond](https://arxiv.org/pdf/1212.0631), equations (11)–(14) and §5. This gives the flat fraction with its factor-of-two convention and small-diamond curvature effects.

[2] G. W. Gibbons and S. N. Solodukhin, [The Geometry of Small Causal Diamonds](https://arxiv.org/pdf/hep-th/0703098), especially equation (36). The small-volume expansion is a precedent for curvature recovery.

[3] W. Kühnel and H.-B. Rademacher, [Conformally Einstein product spaces](https://arxiv.org/pdf/1607.03332), §§1–2 on the trace-free Hessian and conformal change of Ricci curvature. The conformal Einstein reduction is standard.

The independent quadrature and four-loop simulation for $D=4$ are described in the companion note curvature.md and implemented in curvature_check.py. The order-law reduction and global monotonicity argument are offered for independent assessment. The literature search was targeted and cannot establish priority.
