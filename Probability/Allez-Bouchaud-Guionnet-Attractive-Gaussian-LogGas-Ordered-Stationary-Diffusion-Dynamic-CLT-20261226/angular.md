# Critical attractive log-gas angular dynamics: a signed Poisson–Dirichlet diffusion lift

**Status:** Independent internal mathematical audits passed. External expert review and novelty remain provisional. Frozen pre-publication proof SHA256: `4e6b27351e788b672bc15e6fc73f50fff0b8932158da0d3bc747331e56c0a13d`. Prior marked Poisson–Dirichlet diffusion constructions: [Forman–Rizzolo–Shi–Winkel](https://arxiv.org/abs/2007.05250) and [Forman–Pal–Rizzolo–Winkel](https://arxiv.org/abs/2101.09307). Petrov projection is prior; exact factor-two clock and this actual attractive particle realization are the scope.


**Internally audited companion, 26 Dec 2026.** Builds on the preceding critical-window equilibrium signed-PD energy law. The even projection of our limit is Petrov's known two-parameter diffusion, with exact time factor two relative to arXiv:0708.1930v2. The contribution is a concrete critical attractive Gaussian log-gas angular realization and a signed moment-measure lift, not a new claim about existence of the unsigned PD diffusion itself. No statement of independent sign processes at different times; no physical-time radial skew-product claim is needed or made.

## 1. Statement

For N≥3 define the ordered spherical chamber
\[
 S_N=\{\omega\in\mathbb R^N:\ \sum_i\omega_i=0,\ \sum_i\omega_i^2=1,\ \omega_1\le\cdots\le\omega_N\}.
\]
Let c_N∈(-1,0] with N(1+c_N)→θ∈(0,∞). Give S_N probability measure π_N proportional to its intrinsic spherical surface measure times \prod_{i<j}|\omega_i-\omega_j|^{2c_N/N}. This is exactly the angular law of the centered attractive Gaussian equilibrium vector, independent of its radius and center by the radial decomposition of the preceding manuscript.

Close the tangential gradient form
\[
 \mathcal E_N(f,g)=\tfrac12\int_{S_N}\langle\nabla_S f,\nabla_S g\rangle\,d\pi_N
\]
on restrictions of smooth functions of the full centered unit sphere. This defines a conservative stationary reversible strongly local diffusion Ω_N(t) in S_N, with continuous paths for its stationary initial law. Define its signed energy-weighted random measure
\[
 \eta_N(t)=\sum_{i=1}^N\Omega_{N,i}(t)^2\delta_{\Omega_{N,i}(t)}\in\mathcal M_1([-1,1]).
\]
For every finite T, η_N converges in law in the continuous-path weak-measure topology on [0,T] to a unique-in-law stationary continuous Markov process η, reversible in stationarity. At every fixed time
\[
 \eta(t)\stackrel d=\sum_i P_i\delta_{\epsilon_i\sqrt{P_i}},
\quad P\sim\mathrm{PD}(1/2,\theta/2),\quad \epsilon_i\text{ iid fair, independent of }P.
\]

Its exact martingale generator on moment polynomials is as follows. Write a_k(η)=\int v^{k-2}\eta(dv), k≥2, a_2=1. For k≥3 set b_k=k(k-3)/2. Then
\[
 A a_3=-\frac32(\theta+1)a_3,\qquad
 A a_k=b_k a_{k-2}-\frac k2(\theta+k-2)a_k \ (k\ge4),
\]
and
\[
 \Gamma_A(a_k,a_l)=kl(a_{k+l-2}-a_ka_l)\quad (k,l\ge3).
\]
For any polynomial F of finitely many a_k, define AF by the usual second-order chain rule (one half the carré-du-champ multiplying second derivatives).

If p_N(t) is the descending sequence of squared Ω_{N,i}(t), padded by zero, then its continuous paths converge in the coordinatewise topology of the compact Kingman simplex to Petrov's stationary process with parameters (α,β)=(1/2,θ/2), time-rescaled by factor 2 relative to Petrov's original displayed generator (arXiv:0708.1930v2 p2 formula (*), §6 formula (6.2)). This identification is joint with η. In particular this is a diffusion-scale, not just one-time, microscopic angular connection.

## 2. Intrinsic weighted form construction and domain

Fix N and c. Positive finite angular normalization follows from the Gaussian radial factorization (the full Gaussian measure is integrable for c>-1 and the separated radial integral is positive finite). Collision sets have spherical surface measure zero. On the strictly ordered interior spherical chamber the density is smooth strictly positive. If smooth restrictions f_n tend to zero in L²(π_N) and their tangential gradients Cauchy in L², on every compact interior coordinate chart density is bounded above and below; the distributional tangential gradient limit must vanish there. Exhaust the interior; collision sets have π_N measure zero. Thus the form is closable, and its closed gradients agree with weak gradients on interior charts.

The initial core is dense in continuous functions on compact S_N: extend continuously to the full sphere (Tietze), approximate uniformly by restrictions of ambient polynomials, by Stone–Weierstrass. Markov contractions follow by smooth normal contractions approximating truncation in the form norm (standard gradient-form contraction proof using smooth one-Lipschitz approximations and the closure; derivative zero a.e. on constant-level sets of Sobolev functions). The closed gradient expression is strongly local since on every interior chart weak gradients vanish where the function is locally constant, and collision sets are reference-null. The form is regular by its defining core. The constant 1 belongs to the core and has energy zero, so the associated symmetric semigroup is conservative. The standard regular strongly local Dirichlet-form/Hunt process association yields a diffusion with continuous sample paths, outside an exceptional set of zero capacity (in particular π_N-null). The invariant probability is π_N by conservativity and symmetry; start there. No claim about all singular initial conditions or classical inverse-gap coordinate SDE is required.

For symmetric smooth spherical f such that the interior formal weighted Laplacian extends to a smooth or bounded continuous function g, the identity
\[
 \mathcal E_N(f,h)=-\int g h\,d\pi_N
\]
holds for arbitrary smooth spherical restrictions h as soon as the unnormalized integrands depend holomorphically on c on Re c>-1 (g may be polynomial in c). Indeed for real c>N/2 the weight vanishes with its derivative on chamber walls, and integration by parts on the sphere has no boundary term; one can extend the weight by zero across chamber walls, C¹, and integrate on the closed full sphere. The relevant local angular density integrability for all real c>-1 follows from the already-proved finite Gaussian radial integral and angular separation; for compact complex c strips, bound the product of powers by the sum of the weights at two extreme real parameters (the product of distances is one scalar D≥0); logarithmic derivatives dominated by shifting the strip slightly inward. Thus the unnormalized smooth-test identity extends analytically to the whole half-plane. Normalize for real c. By closure and bounded g the identity extends to all form tests, placing f in the actual self-adjoint generator domain. This will apply to every polynomial in the angular empirical power sums, including products.

## 3. Exact finite angular generator

Write δ=(N-1)(1+c). In the centered hyperplane H, let u=rω, R=r², T_k=\sum_i u_i^k. The weighted Gaussian generator from the stationary polynomial parent separates on the strict interior into radial and angular components
\[
 L=\partial_R(2R\partial_R)+(\delta-R-2)\partial_R+R^{-1} A_N,
\]
equivalently radial part 2R∂²_R+(δ-R)∂_R. This is just the polar Laplacian in dimension N-1 plus the radial log derivative of the homogeneous weight of degree c(N-1); the Gaussian potential acts radially. The angular part is one half the tangent Laplacian plus one half the gradient of the log angular weight. Consequently, for any smooth function of direction, its Gaussian formal generator is exactly R^{-1} times the angular generator, a purely local interior identity. No process time-change assumption is needed.

We have the centered polynomial formulas (proved in the preceding critical equilibrium companion)
\[
 LT_2=\delta-T_2,\quad LT_3=-3T_3/2,\quad
 LT_k=-kT_k/2+\frac{k(k-1)}2(1-(1+c)/N)T_{k-2}
 +\frac{ck}{2N}\sum_{s=0}^{k-2}T_sT_{k-2-s}\ (k\ge4),
\]
with T_0=N,T_1=0, and
\[
 \Gamma_L(T_k,T_l)=kl(T_{k+l-2}-T_{k-1}T_{l-1}/N).
\]
Let a_k(\omega)=T_k/R^{k/2}, a_0=N,a_1=0,a_2=1. Direct product and chain rules, using Γ_L(R,T_k)=2k T_k and Γ_L(R,R)=4R, give for k≥3
\[
 \begin{split}
 A_N a_k={}&-\frac{k}{2}(\delta+k-2)a_k
 +\frac{k(k-1)}2(1-(1+c)/N)a_{k-2}
 +\frac{ck}{2N}\sum_{s=0}^{k-2}a_s a_{k-2-s},\\
 \Gamma_{A_N}(a_k,a_l)={}&kl\left(a_{k+l-2}-a_ka_l-\frac1N a_{k-1}a_{l-1}\right).
 \end{split}
\]
For k=3, the displayed lower terms are zero because a_1=0. For detail on the radial correction, put h=k/2; L R^{-h}=-h R^{-h-1}(δ-R)+2h(h+1)R^{-h-1}, and Γ_L(T_k,R^{-h})=-2kh T_k R^{-h-1}; the −k/2 T_k confinement cancels the h R term, leaving −h(δ+2h−2) as displayed. The bracket product rule on the sphere subtracts both projected constant-normal and radial derivatives, giving the two negative terms. The formulas extend polynomially to all of S_N, including collisions, and hence are true generator-domain identities by Section 2. Products of a_k similarly belong to the generator domain. The process's Dynkin martingales are continuous and square integrable (bounded functions and generators), with predictable bracket given by Γ through the product identity.

For fixed k, |a_k|≤1 for k≥2. As N→∞, δ→θ, c→-1, and for k≥4 the two s=0,k-2 terms contribute ck a_{k-2}; s=1,k-3 vanish, and remaining terms are O_k(1/N) uniformly on S_N. Thus the displayed formulas converge uniformly, on these finite state spaces when viewed through the η_N coordinates, to the A and Γ_A formulas in Section 1. The k=3 special case is exact. The same uniform convergence holds for any fixed moment polynomial by its finite chain rule.

## 4. Tightness and limiting martingale equations

Let X=probability measures on [-1,1] with the weak topology, compact metrizable. The moment coordinates a_3,a_4,... separate points and furnish a compatible metric, for example \sum_{k≥3}2^{-k}|a_k(η)-a_k(ζ)|. They are uniformly bounded. All η_N paths are continuous, and for each fixed k their coordinates have drift and instantaneous bracket density uniformly bounded over N (ignore finitely many N if necessary; δ bounded along the sequence). By BDG for continuous martingales,
\[
 E|a_k(\eta_N(t))-a_k(\eta_N(s))|^4\le C_{k,T}|t-s|^2
\]
for s,t∈[0,T]: bracket increment ≤C_k(t-s), and drift increment ≤C_k(t-s). Coordinate tightness in C([0,T]) follows by Kolmogorov's criterion. For every tolerance, choose a fixed finite number of coordinates so the remaining metric tail is smaller, and use coordinate modulus tightness; compact state range and metric Arzelà–Ascoli give full tightness in C([0,T],X).

Any subsequential limit has the one-time stationary law of the critical equilibrium companion, since evaluation at fixed times is continuous and finite-N law stationary. All polynomial martingale identities pass to the limit: multiply the difference F(η_N(t))−F(η_N(s))−∫_s^t A_N F(η_N(u))du by a bounded continuous function of finitely many past evaluations at times≤s. Uniform convergence of the generators on finite state measures and uniform boundedness ensure replacement by the continuous AF function with vanishing error. Weak path convergence passes the expectation, and a monotone-class extension gives the martingale equations in the natural filtration. Joint finite-dimensional stationary reversal symmetry also passes, so every limit is stationary reversible.

## 5. Uniqueness of the signed measure-valued limit

For completeness we do not assume a pre-existing signed diffusion theorem. For each weighted-degree bound d, let V_d be the finite-dimensional space of formal polynomials in a_k, k≥3, assigning weight k to a_k, and treating a_2=1. A maps V_d to V_d by its explicit formula: each top term has the same weight, a_{k-2} lowers it, Γ term a_{k+l-2} lowers it, and product term a_k a_l preserves it. This argument is valid in the formal algebra; if polynomial restrictions obey extra identities on a support, no ambiguity arises from our use of the formal representation.

For any F∈V_d and t≥s, put G_u=e^{(t-u)A}F within that finite-dimensional formal space. Its coefficients are C¹, ∂_uG_u+AG_u=0. The limiting martingale equations for the finite basis of V_d and integration by parts with deterministic C¹ coefficient functions show
\[
 E[F(\eta(t))\mid\mathcal F_s]=(e^{(t-s)A}F)(\eta(s)). \tag{*}
\]
Every term bounded over the finite time interval, so no localization issue. Polynomials in the moment coordinates form a unital separating algebra dense in C(X), by the ordinary moment uniqueness on a compact interval and Stone–Weierstrass. Thus (*) determines all conditional continuous-function expectations. It determines finite-dimensional distributions recursively from initial law: approximate any continuous test by moment polynomials uniformly, use (*) at the last ordered time, and iterate. Continuous paths and their finite-dimensional distributions uniquely determine their law. Hence all subsequences have the same law, proving convergence.

Equation (*) also proves time-homogeneous Markov property under the limiting stationary law: conditional expectation of any continuous test of a future state is measurable with respect to the present state and depends only on the elapsed time, by uniform approximation and the displayed formula; extend to bounded Borel tests by the standard monotone class. A conditional transition may be chosen on stationary-almost-every states; no claim of a Feller extension to every arbitrary measure on [-1,1] or arbitrary initial state is included. The exact stationary marginal is signed PD by the critical equilibrium theorem, showing in particular that the limiting process is nontrivial.

## 6. Even projection and exact Petrov normalization

Let K be the compact Kingman simplex of decreasing sequences p_i≥0 with Σp_i≤1, with coordinatewise topology. As in Petrov §3, for p∈K associate
\[
 \nu_p=\sum_i p_i\delta_{p_i}+(1-\sum_i p_i)\delta_0
\]
on [0,1]. This map is continuous and injective. Indeed q_k(p)=Σp_i^k for k≥2 are continuous since p_i≤1/i gives uniform tail bounds, and separate points: the moments of ν_p recover the measure, and its positive atoms with their weights recover the list with multiplicities (atom mass divided by positive location). Compactness makes its inverse continuous on its compact image. Write q_1=1 by convention even on dust states.

For each η_N(t), push forward under v→v², giving exactly ν_{p_N(t)}. The pushforward map is continuous; the image of K above is closed. Consequently every limiting η(t) has the pushed-forward measure in that image simultaneously for all t (can use continuous paths and a dense set of times), and its continuous K-valued projection p(t) is uniquely defined by the inverse. Finite-N p_N paths converge jointly with η_N by continuity of this projection on the indicated closed subset. This avoids incorrectly demanding ℓ1 convergence on all times in the presence of possible dust on exceptional times.

The even coordinates are q_k=a_{2k}. The signed generator gives
\[
 A q_k=k(2k-3)q_{k-1}-k(\theta+2k-2)q_k,\qquad
 \Gamma_A(q_k,q_l)=4kl(q_{k+l-1}-q_kq_l),\quad k,l\ge2.
\]
Petrov's original q-coordinate index is shifted by one: his q_i=Σp_j^{i+1}; his generator at parameters (α,β), in our k indexing, has drift
k(k-1-\alpha) q_{k-1}-k(k-1+\beta)q_k
and carré du champ 2kl(q_{k+l-1}-q_kq_l). This follows directly from arXiv:0708.1930v2 p2 (*) or §6 (6.2), with q_1=1 under our indexing. At α=1/2, β=θ/2 these are exactly half our generator; thus p is Petrov's diffusion run at twice his original clock. This is identification in law, not merely coincidence of one-time stationary distributions: his theorem supplies the continuous Markov process on K and generator on the moment algebra, and the same finite-space uniqueness argument above applies to that algebra under the common initial PD law. The initial distribution is PD(1/2,θ/2) by the critical equilibrium result. Existing literature often uses a different factor1/2 in the formal differential generator; our time-factor statement refers explicitly to Petrov's original (*).

As an extra observable of the signed lift, a_3 is a nonzero signed moment with mean zero and exact lag covariance
\[
 E[a_3(t)a_3(0)]
 = \frac{3}{(\theta+2)(\theta+4)}e^{-\frac32(\theta+1)t}.
\]
The factor is EΣP_i³ from the marked PD equilibrium (all cross signs cancel), and (*) for a_3 gives the exponential. This illustrates information absent from unsigned even power sums; it is not a claim that marks propagate independently through all times.

## 7. Source and prior distinctions

- R. Allez, J.-P. Bouchaud, A. Guionnet, *Invariant β-ensembles and the Gauss-Wigner crossover*, arXiv:1205.3598v2. The attractive Gaussian model is the source setting, angular form is a mathematically specified related reversible dynamics rather than an assertion that all original negative-c collision conventions coincide.
- Parent critical-window signed-PD equilibrium source, exact 17649 B SHA256 32244a7586021489971af9c98a68e78cd17a3803c4dd968f35070979b0eeca7d, supplies the full marked ranked marginal and centered polynomial identities. Parent fixed-c ordered form companion supplies the compatible form method; the present compact angular proof is independently stated above.
- Petrov, arXiv:0708.1930v2, https://arxiv.org/pdf/0708.1930v2, main theorem p2 and §6 (6.2), gives the underlying unsigned PD diffusion itself, its reversibility and generator. Ethier's 2014 natural mass-one state space, and Ruggiero/Walker and subsequent Wright–Fisher finite-particle constructions (arXiv:1601.06064) are prior; this note does not claim first finite-dimensional approximation of Petrov's diffusion.
- Standard Pitman–Yor PD/GEM prior as cited in the equilibrium parent. Marked PD measure-valued dynamics are also prior in a broad sense (e.g. Feng–Sun arXiv:0903.0623, *Some diffusion processes associated with two-parameter Poisson–Dirichlet distribution and Dirichlet process*), and modern measure-valued PD/Fleming–Viot constructions. We specifically identify the signed energy coordinate dynamics generated by the finite attractive angular particle model, with its explicit odd-moment evolution. No general priority claim on marked PD diffusion.
- Current direct conventional prior queries on critical attractive Gaussian angular log gas and Petrov/PD diffusion found prior unsigned PD constructions and general marked PD diffusion work, but no exact critical negative all-pair Gaussian angular realization or the explicit signed generator above. Priority provisional; further independent literature/math checks required. No external submission or experimental claim.
