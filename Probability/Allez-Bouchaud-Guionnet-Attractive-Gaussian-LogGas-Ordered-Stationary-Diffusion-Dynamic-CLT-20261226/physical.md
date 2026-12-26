# Critical attractive Gaussian log gas: actual physical-time signed microscopic cloud process

**Status:** Independent internal mathematical audits passed. External expert review and novelty remain provisional. Frozen pre-publication proof SHA256: `d2a016a1f961944dbd619f41e84faa126ce03b3d4a474e4d9d923787587234d5`. Prior marked PD/Bessel processes credited; actual stationary polynomial Markov limit, not all-state SDE uniqueness or global angular-clock inverse.


**Exact candidate companion, 26 Dec 2026.** This extends the fixed-c actual ordered diffusion and the critical-window stationary signed-PD microscopic law to actual Gaussian physical time. It is not an assertion that every possible negative-c collision convention is equivalent, nor a radial inverse-clock claim at zeros, nor claimed first construction of general marked Poisson–Dirichlet/Bessel-mass processes. Intrinsic angular process treated separately.

## 1. Main theorem

Let the actual stationary ordered Gaussian diffusion of the weighted-form parent have law at time zero
\[
 d\mu_{N,c}\propto e^{-\sum_i x_i^2/2}\prod_{i<j}|x_i-x_j|^{2c/N}\,dx
\]
on the ordered chamber in R^N. Its form is half the usual gradient energy and generator on symmetric polynomials is
\[
 L_Nf=\tfrac12\Delta f-\tfrac12x\cdot\nabla f+
 \frac cN\sum_{i<j}(\partial_i f-\partial_j f)/(x_i-x_j).
\]
The closed-form construction and actual polynomial generator domain (including products) were established in the parent, using unnormalized holomorphic integration by parts for all -1<c≤0. Start in its invariant probability. All paths below use this fixed process, not an arbitrary singular SDE realization.

Assume -1<c_N≤0 and N(1+c_N)→θ∈(0,∞). Write U_{N,i}=X_{N,i}−\overline X_N and define finite positive measures
\[
 \xi_N(t)=\sum_i U_{N,i}(t)^2\delta_{U_{N,i}(t)}
\]
and R_N(t)=ξ_N(t)(R). For every finite T, ξ_N converges in law, in C([0,T],M_f(R)) where finite measures carry their usual weak topology (bounded continuous tests), to a unique-in-law continuous stationary reversible Markov process ξ. At each fixed time its law is
\[
 \xi(t)\stackrel d=\sum_i R P_i\delta_{\epsilon_i\sqrt{R P_i}},
 \quad R\sim\mathrm{Gamma}(\theta/2,2),\quad
 P\sim\mathrm{PD}(1/2,\theta/2),
\]
all independent of iid fair ε_i. This is precisely the unnormalized stationary signed cloud of the critical equilibrium companion, now as physical-time dynamics.

Write t_k(ξ)=\int x^{k-2}\,\xi(dx), k≥2; t_2=R. Its limiting martingale generator on all such moment polynomials is
\[
 B t_2=\theta-t_2,\quad B t_3=-3t_3/2,\quad
 B t_k=-kt_k/2+[k(k-3)/2]t_{k-2}\quad(k\ge4),
\]
\[
 \Gamma_B(t_k,t_l)=kl\,t_{k+l-2}\quad(k,l\ge2).
\]
For any polynomial define B by the second-order product or chain rule. The continuous total mass R is the stationary CIR diffusion
\[
 dR=(\theta-R)dt+2\sqrt R\,dW,\qquad R(0)\sim\mathrm{Gamma}(\theta/2,2).
\]
In particular there is no obstruction to this formulation at R=0, which is attainable when θ<2. We make no claim that a single global time-changed angular path through such zeros is independent of the radial process. For instance the odd physical-time mode satisfies the exact stationary covariance
\[
 E[t_3(\xi(t))\,t_3(\xi(0))]=3\theta e^{-3t/2}.
\]
This differs from the intrinsic angular clock covariance.

## 2. Exact finite generator and estimates

Let T_k=Σ_i U_i^k, T_1=0,T_0=N, δ_N=(N−1)(1+c_N). As in the critical equilibrium and angular companions, the actual Gaussian generator gives
\[
 L_N T_2=\delta_N-T_2,\quad L_N T_3=-3T_3/2,
\]
\[
 L_N T_k=-kT_k/2+\frac{k(k-1)}2(1-(1+c_N)/N)T_{k-2}
 +\frac{c_Nk}{2N}\sum_{a=0}^{k-2}T_aT_{k-2-a}\quad(k\ge4)
\]
and
\[
 \Gamma_{L_N}(T_k,T_l)=kl(T_{k+l-2}-T_{k-1}T_{l-1}/N).
\]
These are generator-domain statements, not formal pointwise singular coordinate SDE uses. In particular, the usual Dynkin martingale for any symmetric polynomial (continuous, square-integrable in stationarity) and its product identities hold; brackets are the displayed carré du champ. The centered polynomials used here are symmetric.

At every fixed time R_N=T_2 is Gamma(δ_N/2,2) from polar decomposition, and |T_k|≤R_N^{k/2} for all k≥2. All orders of R_N moments bounded uniformly in N. Also δ_N→θ. For fixed k, the martingale decomposition of T_k has drift bounded in absolute value by C_k(1+R_N^{k/2}), and instantaneous bracket density bounded by C_k R_N^{k-1} (the second negative correction is nonnegative when k=l). The finite generator on any fixed moment polynomial differs from B on the same formal polynomial by finite sums of products of T_j with coefficients tending to zero; this uses c_N→-1, two zero-index terms when k≥4, and the exact T_2,T_3 formulas separately. Every such difference converges to zero uniformly in L^p at any fixed time for every finite p by the stationary moment bounds; the bounds do not depend on time.

In particular
\[
 E\sup_{0≤t≤T}R_N(t)^p\le C_{p,T}<\infty,\qquad p\ge2.
\]
Indeed R_N=R_N(0)+∫_0^t(δ_N−R_N)ds+M_N with bracket 4∫R_N ds. For the supremum drop the nonpositive drift −∫R_N, leaving R_N(0)+δ_N T+sup|M_N|, and BDG and stationarity give E sup|M_N|^p≤C_p E(4∫R_N ds)^{p/2}≤C_{p,T} by Jensen. Consequently sup|T_k| moments of every finite order uniformly bounded.

For each fixed k, BDG and integral Hölder also give
\[
 E|T_k(t)-T_k(s)|^4 \le C_{k,T}|t-s|^2.
\]
For the drift use E(∫_s^t |L_NT_k|du)^4≤(t-s)^3∫ E|L_NT_k|^4=O((t-s)^4). For the martingale use E(∫_s^t Γ(T_k,T_k)du)^2≤(t-s)∫ EΓ²=O((t-s)^2). Both estimates use only stationarity and bounded gamma moments. Thus all coordinate paths tight in C([0,T]).

## 3. Measure-path tightness and martingale passage

Define the closed state space
\[
 \mathcal X=\{\nu\in M_f(\mathbb R):\operatorname{supp}\nu
 \subset[-\sqrt{\nu(\mathbb R)},\sqrt{\nu(\mathbb R)}]\}.
\]
The weak topology of finite positive measures includes convergence of total mass. The condition above is closed: under weak convergence total masses converge, so any open interval separated from the limiting radius is eventually disjoint from supports, hence carries zero limiting mass. For K<∞, the subset X_K of total mass≤K is compact: all measures then on [-√K,√K] with uniformly bounded mass, and the condition is closed. Every ξ_N(t) lies in X. Restricted to X_K, all t_k are continuous and separate finite measures by compact-support polynomial approximation. Thus the map ν→(t_k)_{k≥2} from X_K to a countable product is a continuous injection from a compact space, with continuous inverse on its image; finitely many coordinate moduli control the weak-measure modulus to any given accuracy by uniform continuity of this inverse. The same t_k are continuous everywhere on X (in any converging sequence the masses, hence supports, are uniformly bounded).

The uniform supremum R_N bound yields compact containment in X_K over [0,T] with arbitrarily high probability as K grows. Coordinate tightness and the preceding compact metric argument give full tightness of ξ_N paths in C([0,T],X): on the compact containment event apply Arzelà–Ascoli via finitely many coordinate modulus conditions, with error tolerance chosen successively in a summable sequence. The process starts stationary. Any subsequential limit ξ is continuous and stationary, with all one-time marginals fixed by the critical signed-PD equilibrium theorem. Indeed evaluation is continuous and that theorem proves joint radial/gamma and marked angular convergence; on compact mass truncations the map to ξ is continuous.

Passing martingale equations is legitimate despite unbounded polynomials. For any formal F of finitely many t_k and bounded continuous h of finitely many past evaluations, the exact finite-N expectation of h times the Dynkin martingale increment is zero. Replace L_N F by BF under the integral by the uniform L1 estimate above. The functions F and BF on X are continuous and at most polynomial in R (since |t_k|≤R^{k/2}). On a bounded sup-mass path set all terms are bounded and continuous; cut off continuously according to sup_t R(t), which is continuous on path space. The tails of all terms have uniformly vanishing expectation by the supremum gamma estimate of arbitrarily high order, and the limit has the corresponding finite sup moments by Fatou/weak convergence with truncation. Thus weak path convergence passes the martingale identity for F and BF; the same monotone-class argument extends past tests to the natural filtration. Reversibility in stationarity passes by path reversal (or finite-dimensional reversal).

In particular for R the martingale M has drift θ−R and bracket 4∫R ds by the B formulas for R and R². A continuous martingale with that bracket has a representation as ∫2√R dW after enlarging with an independent Brownian increment on zero-clock sets if necessary. Stationarity R(t)∼Gamma(θ/2,2) yields zero Lebesgue occupation of R=0 by Fubini, so even the zero-clock addition is unnecessary beyond completion of the usual stochastic representation. This is the classical CIR equation, whose nonnegative law is unique (standard square-root diffusion existence/uniqueness or direct conditional Laplace transform). When θ<2 it is not valid to assume R remains uniformly away from zero over finite intervals. Our proof did not.

## 4. Full multitime law uniqueness without high-power moment determinacy

The limiting B preserves every finite-dimensional space V_d of formal moment polynomials with variables t_k assigned weight k, k≥2. Its top homogeneous part on a monomial of weight d is −d/2 times that monomial, with all remaining terms of weight d−2 (constant θ from variable t_2 reduces by 2). For every subsequential limit, exactly as in the compact angular proof, the polynomial martingale identities and the finite-dimensional deterministic coefficient exponential imply
\[
 E[F(\xi(t))\mid\mathcal F_s]=(e^{(t-s)B}F)(\xi(s)),\qquad F\in V_d. \tag{*}
\]
Indeed all evaluations on a fixed finite horizon and all deterministic coefficient products/derivatives have finite requisite moments by the sup-mass estimate, so the resulting martingale is a true integrable one. Thus (*) holds by backward polynomial ODE.

This fixes all mixed polynomial moments of any finite list of states, starting from their initial stationary polynomial moments. For example multiply (*) by an earlier product of moment polynomials and condition repeatedly; all products integrable by the same moment bounds. However a single high-degree coordinate such as t_8 need not have a moment-determinate marginal from its raw high-power moments alone. The next argument avoids that mistake.

Fix time points t_1,...,t_m and denote R_i=R(t_i). At each fixed time R_i has strictly positive gamma law and exponential moments for real exponent<1/2. Hölder gives E exp(a ΣR_i)<∞ for all 0<a<1/(2m), regardless of dependence. First the vector of all radii is jointly moment determinate by its Laplace transform near zero.

For any list of homogeneous monomials F_i in the signed moment polynomials of ξ(t_i), write their weighted degrees d_i. Consider the finite signed Borel measure on R_+^m
\[
 \sigma(dr_1\cdots dr_m)
 =E\left[\prod_{i=1}^m F_i(\xi(t_i));\
 (R_1,\ldots,R_m)\in d(r_1,\ldots,r_m)\right].
\]
Its total variation is bounded by the radial joint law multiplied by \prod r_i^{d_i/2}. Thus it too has an exponential moment in a neighborhood of zero, using the preceding Hölder bound with slightly smaller a. ALL its multivariate moments are fixed by (*) since multiplying by radial powers just adds t_2 factors. They uniquely determine this finite signed measure: its multivariate Laplace transform analytic on a neighborhood of zero is given by its absolutely convergent moment series; equality extends to the imaginary axes via the identity theorem coordinate by coordinate on common strips, hence Fourier uniqueness. Equivalently apply uniqueness successively to signed measures after exponential tilting. No use of determinate high powers is made.

At each fixed time, R_i>0 almost surely. Define the normalized angular probability measure of that state by
\[
 \eta_i=\frac1{R_i}\,(x\mapsto x/\sqrt{R_i})_\#\xi(t_i)\in\mathcal M_1([-1,1]).
\]
Then its angular moment a_k=\int v^{k-2}dη_i=t_k(\xi(t_i))/R_i^{k/2}. Thus for any bounded Borel function H of the radius vector, the mixed moment of normalized angular monomials, multiplied by H, is exactly
\[
 \int H(r)\prod_i r_i^{-d_i/2}\,\sigma(dr).
\]
This integral is absolutely convergent since the total variation domination cancels the denominators, and all r_i>0. It is therefore fixed by the determined signed measure. Angular polynomials separate probability measures on the compact interval and are dense in their continuous function algebra; their products are dense in continuous functions of the finite list of angular measures. By uniform approximation, and taking bounded measurable radial tests H, the full joint law of ((R_i,η_i))_{i=1}^m is uniquely determined. The physical state is recovered by multiplying the angular probability measure by R_i and scaling its location by √R_i. Thus all finite-dimensional laws of ξ are uniquely determined. This argument works across zero visits between observation times because only positivity at individual fixed times was used; a fixed-time gamma marginal never vanishes. Continuous path laws uniquely determined by finite-dimensional laws, so all subsequential limits coincide, proving the desired full convergence.

## 5. Markov property in stationarity

For clarity, finite-dimensional uniqueness is not by itself an assertion of Markov property. Fix s<t and consider conditional laws of ξ(t) given its natural past F_s, or given only ξ(s); both are regular conditional probability kernels (for the former one can condition on the Polish path restriction). By (*) they have the same conditional polynomial moments, equal to the evaluation of e^{(t−s)B}F at the present state. This equality holds simultaneously for the countable monomials on a full-probability set. For either kernel, the conditional integral of exp(aR(t)) is finite almost surely for each fixed rational a∈(0,1/2) by the integrability of the stationary law; similarly positivity of R at the fixed time holds almost surely conditionally. On this event the single-time signed radial weighted-measure determination of Section 4 applies to the two conditional distributions: their shared polynomial moments determine the radial law and each signed radial measure, and then their joint normalized angular-energy law. Thus the two kernels agree almost surely. Moreover the conditional polynomial moments depend only on elapsed time and state; stationarity makes the present-state conditional kernels time-homogeneous (up to the stationary-null exceptional sets). This proves Markov property under the stationary law. We do not claim an arbitrary-start unique martingale problem or strong Markov extension to all possible unbounded signed measures.

As an exact covariance consequence, t_3 has mean zero and stationary square moment 3θ, by the signed-PD equilibrium moments (conditional independent signs leave Σ U_i^6). B t_3=−3t_3/2, hence (*) yields
E[t_3(\xi(t))t_3(\xi(0))]=3θ e^{-3t/2}. All other polynomial multitime expectations are likewise given by finite-dimensional matrix exponentiation and the explicit critical equilibrium polynomial moments.

## 6. Point-cloud interpretation and scope at zero

Weighted weak-measure topology on ξ is chosen deliberately: all small particles near zero carry quadratic energy and may disappear into an aggregate at zero in general paths, whereas at any fixed time the signed PD equilibrium has no dust. To recover a genuine locally finite point measure away from 0, for continuous compact test f supported in the punctured line,
\[
 \sum_i f(U_{N,i})=\int f(x)/x^2\,\xi_N(dx).
\]
Extend f(x)/x² continuously by zero near the origin. It is bounded continuous on R. Therefore the path of every such tested *counting* observable converges continuously in distribution jointly for any finite collection of tests. For limiting paths, fixed-time law gives locally finite integer counting measure away from 0; simultaneously all times this remains valid: for a compact interval away from 0, the number of finite particles there is bounded by supR_N divided by its distance-to-zero squared; on a pathwise representation of convergence one can pass to subsequences on each compact set to obtain locally finite counting measures as limits by standard vague compactness of uniformly locally bounded counting measures. Equivalently the subset of locally finite counting measures is vaguely closed in all locally finite positive measures. The transform ξ→x^{-2} ξ restricted to the punctured line is continuous in the vague topology, hence the limiting transformed cloud is a continuous vague path of locally finite counting measures. No sign or ranking continuity assumption at ties is needed.

The same punctured-line tests hold for the uncentered cloud. Indeed G_N=√N \bar X_N is standard stationary OU by the actual symmetric generator on the linear center and its bracket, so E sup_{t≤T}|G_N(t)|² bounded uniformly (direct martingale estimate); then sup|\bar X_N|→0 in probability. On compact containment R_N≤K over [0,T] and shifts small enough, at most K/a² particles can contribute to either test for any fixed f whose support is distance at least 2a>0 from the origin. The difference in their tested counts is uniformly at most K/a² times the modulus of continuity at sup|\bar X_N|, tending to zero in probability. This is an actual physical-time microscopic point-cloud limit; energy weighting of the uncentered cloud would retain the independent Gaussian center energy as dust at zero, so we claim weighted convergence only for the centered cloud and unweighted punctured-line convergence for both.

## 7. Source and prior distinctions

- Allez–Bouchaud–Guionnet arXiv:1205.3598v2 formal attractive Gaussian log gas; this follows the specified actual ordered weighted-form process of the parent, not every unspecified collision-push convention.
- Parent stationary physical diffusion exact 23851B SHA9303fdc965fcf3eba8ec61b4fcd70fc281842695d095fa8b8c3886fe0d79d0d7. Parent critical signed-PD equilibrium exact 17649B SHA32244a7586021489971af9c98a68e78cd17a3803c4dd968f35070979b0eeca7d. Intrinsic angular Petrov lift companion exact 18202B SHA4e6b27351e788b672bc15e6fc73f50fff0b8932158da0d3bc747331e56c0a13d. This note is distinct actual physical clock, not an unproved global clock identification.
- Prior Petrov arXiv:0708.1930v2, existing marked PD/Fleming–Viot and Bessel excursion particle processes: Forman–Pal–Rizzolo–Winkel arXiv:2007.05250, https://arxiv.org/abs/2007.05250, and ranked-mass identification arXiv:2101.09307. Their measure-valued diffusions arise by Bessel-excursion superprocess construction and normalization/time change and are highly related to this signed-mass stationary law. We do NOT claim a new first Bessel-mass or marked PD process as an abstract object, nor assert exact equivalence to a specific prior process without comparing its generator and normalization. The new scoped candidate is actual critical attractive Gaussian many-particle convergence, explicit signed physical-time polynomial dynamics and full law identification via a radial-weighted moment method. Direct conventional current searches located general PD/Bessel-mass and marked dynamics literature but not the attractive Gaussian critical microscopic limit source; priority provisional.
- CIR classification, polynomial Markov semigroup techniques, and Dirichlet form association are standard prior. No external acceptance, first-proof or physical hardware claims.
