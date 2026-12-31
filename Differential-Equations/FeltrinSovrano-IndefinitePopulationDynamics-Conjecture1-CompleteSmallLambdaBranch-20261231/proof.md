# Indefinite population diffusion: explicit exclusion and the complete small-strength solution branch

## Primary target and priority

G. Feltrin and E. Sovrano, *An indefinite nonlinear problem in population dynamics: high multiplicity of positive solutions*, Nonlinearity 31 (2018), 4137–4161, DOI 10.1088/1361-6544/aac8bb, arXiv:1712.03352v1, printed p.14, Conjecture 1, asks whether for sufficiently small positive λ, sufficiently large μ excludes positive solutions of

\[
u''+(\lambda a^+(t)-\mu a^-(t))g(u)=0,\qquad 0\le u\le1,
\]

with the four choices of homogeneous Dirichlet/Neumann endpoint conditions in (1.4). The source assumes a sign-changing L1 weight with two positive humps separated by a negative hump, locally Lipschitz g on [0,1], g(0)=g(1)=0, g>0 on (0,1), and g(s)/s→0 as s↓0. Its abstract and multiplicity theorem concern nontrivial solutions. In its literal definition "positive" only requires u>0 on the open interval, so the Neumann equilibrium u≡1 is a trivial exception that cannot disappear. Throughout, nontrivial positive means not identically 1 and not identically zero. By uniqueness of the initial-value problem, a nontrivial Neumann solution is strictly between zero and one throughout [0,T]; touching either endpoint at an interior or Neumann endpoint forces a constant. We explicitly retain trivial equilibria rather than claiming their elimination.

Direct follow-up: Feltrin, Sovrano and Tellini, *On the number of positive solutions to an indefinite parameter-dependent Neumann problem*, DCDS 42 (2022), 21–71, DOI 10.3934/dcds.2021107, arXiv:2101.03313v1, p.3 Theorem 1.1(ii), proves the conjectured conclusion in the special framework g(s)=s²(1−s) and symmetric piecewise-constant weight a=1 on [0,σ]∪[1−σ,1], a=−1 otherwise. It explicitly describes this as a positive answer to [5, Conjecture A] in that framework. We credit that preceding special case and stronger sharp transition result there. Theorem 1 below resolves the full generality of the 2017 preprint's Conjecture 1, with arbitrary sign geometry, quantitatively; it does not identify the transition at moderate λ for general weights. We additionally describe the entire small-λ Neumann branch for arbitrary Lipschitz g. No novelty claim for elementary maximum principles or Banach contraction.

Exact prior screen: own repo search 1712.03352 zero, raw WRS latest 14,045 and AIRR 5,021 records regex source IDs 1712.03352|2101.03313|Feltrin|Sovrano zero. Targeted historical/current web primary papers and author pages reveal the exact special case above, general multiplicity papers (Boscaggin–Feltrin–Sovrano, 2020, 1905.04671), and unrelated differently parameterized 2026 superlinear Dirichlet conjecture theorem. Independent priority gate required before publishing.

## 1. Explicit small-strength exclusion

Write A=∫_0^T a+>0, B=∫_0^T a−>0, and L>0 a global Lipschitz constant of g. Compactness of [0,1] makes the assumed local Lipschitz property global. Let u be a nontrivial solution in C¹ with absolutely continuous u', and M=max_{t∈[0,T]} g(u(t))>0.

Theorem 1. For the Neumann problem u'(0)=u'(T)=0, if λ L T A<1, every nontrivial solution satisfies

\[
\frac{\lambda A}{B}(1-\lambda L T A)
\le\mu\le
\frac{\lambda A}{B(1-\lambda L T A)}. \tag{1}
\]

For each of the other three endpoint choices, λLTA<1 implies no nontrivial solution for any μ≥0. No assumption on number or arrangement of the signs of a, or the superlinear behavior at zero, is needed.

Proof. In the Neumann case integrating the ODE gives
\[
Q:=\lambda\int a^+g(u)=\mu\int a^-g(u)\le \lambda A M .
\]
The two nonnegative terms in u'' have total masses both Q. Since u'(0)=0, each partial integral lies in [0,Q], so |u'(t)|≤Q. Hence osc u≤TλAM and osc g(u)≤LTλAM. For h=λLTA<1 this yields g(u(t))∈[(1−h)M,M] for every t. Substitution in the integrated equation proves (1).

For any endpoint choice containing a Dirichlet condition, −u''≤λa+M. Let w solve −w''=λa+M with the prescribed homogeneous conditions. Its Green kernel is nonnegative and bounded by T: for DD it is min(t,s)(T−max(t,s))/T; for DN (Dirichlet left) it is min(t,s); for ND it is T−max(t,s). In each case u≤w by applying the same nonnegative Green operator to −u''≤−w''. Therefore 0<max u≤λTA M≤λTAL max u because g(0)=0. Impossible for h<1. QED.

Corollary. Take λ*=1/(2LTA), μ*(λ)=2λA/B. Then all nontrivial positive solutions of the four source problems are excluded for 0<λ≤λ* and μ>μ*(λ). This proves the intended general Conjecture 1. For the literal Neumann positive definition u≡1 always survives. For fixed weight with μ=Kλ and K≠A/B, all sufficiently small λ exclude nontrivial solutions. Also for periodic boundary conditions u(0)=u(T), u'(0)=u'(T), (1) holds because Rolle gives a base point with derivative zero and the integrated positive and negative masses over a period are equal; partial integrals around a circular interval obey the same bound.

## 2. Complete small-λ Neumann solution branch

Theorem 2. Under the hypotheses above, there exists λ₀>0 depending only on T,A,B,L such that for 0<λ≤λ₀, every c∈(0,1) is the spatial mean of exactly one Neumann solution pair (u,μ), with u∈(0,1) and μ>0. All nontrivial solutions arise in this way. The map c↦(u,μ) is continuous, and

\[
u(t)=c+\lambda g(c)\bigl(w(t)+O(\lambda)\bigr),
\quad
\mu=\lambda A/B+O(\lambda^2), \tag{2}
\]

uniformly in c and t, where b=a+−(A/B)a− and w is the unique mean-zero solution of −w''=b with Neumann BC.

Proof. Define X as the real Banach space of mean-zero continuous functions on [0,T] with sup norm. For integrable mean-zero f, set Kf to be the mean-zero solution of −w''=f, w'(0)=w'(T)=0. Explicitly its derivative is −∫_0^t f(s)ds and its additive constant enforces mean zero. Thus ∥Kf∥∞≤T∥f∥₁ (bound its oscillation, noting zero mean). Take R₀=8TA and choose λ₀>0 small enough that λ₀LR₀≤1/2, λ₀LTA≤1/2 and 20TAλ₀ L≤1/2. Constants are deliberately inessential.

For v∈X, ∥v∥∞≤R₀, and c∈(0,1), the function u=c+λg(c)v lies strictly in (0,1), since g(c)≤ L min(c,1−c). Write

\[
r_c(v)(t)=g(c+\lambda g(c)v(t))/g(c),\quad
P(v)=\int a^+r_c(v),\quad N(v)=\int a^-r_c(v),\quad \rho(v)=P(v)/N(v).
\]

The ratio r is between 1/2 and 3/2, Lipschitz in v with constant λL. Then N≥ B/2, P≤3A/2, ρ≤3A/B. Define

\[
\Phi_c(v)=K[(a^+-\rho(v)a^-)r_c(v)] .
\]

The integrand has mean-zero integral by definition of ρ, and its L1 norm is exactly 2P≤3A (positive and negative supports disjoint). Thus ∥Φ_c(v)∥∞≤3TA<R₀. For v,z in the ball, ∥r(v)−r(z)∥∞≤δ:=λL∥v−z∥∞. The quotient difference obeys
|ρ(v)−ρ(z)| ≤ |P(v)−P(z)|/N(v) + ρ(z)|N(v)−N(z)|/N(v) ≤ 8Aδ/B.
Consequently the norm of the integrand difference is at most (A+3A)δ + (8A/B)δ(3B/2)=16Aδ, so ∥Φ_c(v)−Φ_c(z)∥∞≤16TAλL∥v−z∥∞≤1/2 ∥v−z∥∞. The contraction gives unique v_c in the ball. Setting u=c+λg(c)v_c, μ=λρ(v_c) yields exactly the ODE and boundary conditions. The map in c is continuous on (0,1) because Φ_c depends continuously on c at each v, and its common contraction constant <1 gives continuity of fixed points (the same reasoning applies to λ as a variable).

Conversely any nontrivial Neumann solution has mean c∈(0,1), and its integrated equation implies μ=λρ of its normalized v. By Theorem 1's proof, osc u≤TλAM and g(c)≥(1−λLTA)M, since c lies in [min u,max u] and |g(c)−M|≤L osc u. Hence ∥(u−c)/(λg(c))∥∞≤TA/(1−λLTA)≤2TA<R₀. It is a fixed point of Φ_c because it has mean zero, satisfies the ODE and Neumann conditions. The contraction's fixed point is unique. All solutions captured, without requiring a priori estimates except the elementary positive-mass inequality.

Finally on our uniform ball r=1+O(λ), ρ=A/B+O(λ), hence Φ_c(v)=K b+O(λ) uniformly. Substitute into fixed point to get (2). QED.

## 3. Sharp small-λ wedge and exact shape for the cubic reaction

Theorem 3. If g is C¹ on [0,1] with the same zeros and positivity, then uniformly in c∈(0,1),

\[
\mu(c,\lambda)=\lambda A/B+\lambda^2 g'(c)\frac{E}{B}+o(\lambda^2),
\quad E=\int_0^T b(t)w(t)dt=\int_0^T w'(t)^2dt>0. \tag{3}
\]

Therefore the infimum and supremum of μ admitting a nontrivial Neumann solution for a fixed sufficiently small λ have expansions λA/B+λ²(E/B)min_{[0,1]}g'+o(λ²) and analogous max. Every intermediate μ is attained by continuity; endpoint attainability depends on g. The width of the admissible band is asymptotic λ² E/B (max g'−min g')>0.

Proof. The fundamental theorem of calculus gives
\[
r_c(v)=1+\lambda v\int_0^1 g'(c+s\lambda g(c)v)ds.
\]
Uniform continuity of g' on the compact interval and (2) imply r=1+λw g'(c)+o(λ) uniformly. Expand the quotient ρ=P/N at (A,B) to obtain ρ=A/B+λg'(c)∫(a+−(A/B)a−)w/B+o(λ). The expression E is positive by integrating by parts and b≠0 (A,B>0 and disjoint supports). With w absolutely continuous derivative, boundary terms vanish. Uniform expansion and continuity prove the extrema and width. g' cannot be constant because a positive function with zero endpoint values is nonaffine. QED.

The full exact multiplicity for the cubic follows from smoothness, as detailed next. This result is not necessary for Conjecture 1 but provides a general small-strength diagram for the source's illustrative logistic reaction.

Theorem 4. For g(c)=c²(1−c) and arbitrary sign-changing L1 weight, for all sufficiently small λ>0 the branch c↦μ(c,λ) extends to a smooth function on [0,1], is strictly concave, increases initially and decreases eventually, and has a unique interior maximum at c_λ=1/3+O(λ). Its endpoint at c=0 equals μ₀=λA/B exactly, its endpoint μ₁=λA/B−λ²E/B+O(λ³) is strictly lower than μ₀, and its maximum μ_m=λA/B+λ²E/(3B)+O(λ³). The number of nontrivial solutions for positive μ is 0 if μ≤μ₁ or μ>μ_m; 1 if μ₁<μ≤μ₀ or μ=μ_m; and 2 if μ₀<μ<μ_m. The endpoints c=0 and c=1 are not counted.

Proof. In this cubic case the ratio r extends to all real c near [0,1], all small λ, by an exact polynomial formula obtained from Taylor expansion:

\[
r_c(v)=1+\lambda g'(c)v+\frac{\lambda^2}{2}g(c)g''(c)v^2+\frac{\lambda^3}{6}g(c)^2g'''(c)v^3 .
\]

Here all powers are pointwise products; no division remains. The mean-zero Banach space X is a closed subspace of continuous functions. Integration against a± and K are bounded linear operations in the appropriate sup/L1 norms. Consequently Φ_{c,λ} is a smooth (indeed real analytic) map of the ball's interior and the parameters near [0,1]×{0}, since N is bounded away from zero there. At λ=0, Φ=w independent of v and c; derivative in v is zero. The Banach-space implicit function theorem applied to v−Φ=0 gives a locally smooth fixed point near each (w,c,0), and compactness of [0,1] gives a common neighborhood of λ=0 and the closed c interval. Local solutions agree with the contraction branch for c∈(0,1), and agree on overlaps by local uniqueness (or the same uniform contraction estimate continued to a slightly larger compact c interval). We can thus differentiate the quotient expansion smoothly, obtaining (3) with O(λ³) remainder in C² norm on [0,1]. Explicitly, μ=λρ(c,λ), Taylor-expand the smooth ρ in λ, and its first two Taylor terms are A/B and λg'(c)E/B by the polynomial formula. Uniform bounds on c derivatives up to order 2 of the λ² remainder hold on a compact parameter neighborhood. Therefore ∂_c μ=λ²g''(c)E/B+O(λ³) and ∂²_c μ=λ²g'''(c)E/B+O(λ³), uniformly. For the cubic, g'=2c−3c², g''=2−6c, g'''=−6. Thus μ strictly concave, derivative positive at c=0 and negative at c=1, unique c_λ within O(λ) of 1/3. At c=0 the polynomial ratio is identically 1, so μ₀=λA/B exactly. At c=1, g'(1)=−1, giving stated endpoint; at c_λ the leading g' tends to 1/3, with error O(λ), giving μ_m expansion. Continuity and the two strictly monotone branches restricted to open (0,1) give the exact counts. Every solution counted once by its unique mean, from Theorem 2. QED.

## 4. Context

The proof needs only one-dimensional control of derivatives by integrated positive forcing. The source's two-hump and superlinearity assumptions remain sufficient but are unnecessary for this small-strength exclusion. The general branch theorem is a local small-λ statement, global in all nontrivial solutions and all positive μ at those λ. It does not claim uniqueness at arbitrary parameters, their dynamical stability, the value of the sharp moderate-λ transition, or the full higher-dimensional elliptic analogue. The 2022 exact special-case transition is not redone and remains a direct antecedent. 
