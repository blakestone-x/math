# Critical attractive Gaussian log gas: an exact signed Poisson–Dirichlet condensation law

**Status:** Independent internal mathematical audits passed. External expert review and novelty remain provisional. Frozen pre-publication proof SHA256: `32244a7586021489971af9c98a68e78cd17a3803c4dd968f35070979b0eeca7d`. Exact gamma radial law and signed energy partition, not absolute convergence of signed cloud sums.


**Internally audited companion, frozen 2026-12-26.** The Gaussian equilibrium model of Allez–Bouchaud–Guionnet (arXiv:1205.3598v2, Eq.11 after normalizing the confinement and noise; negative-c formal interaction), previously treated at fixed c by the static AWK companion, admits a different microscopic critical-window limit. This note proves a ranked-energy and signed-point-cloud law under the equilibrium measure alone. It does not identify original unspecified collision pushes, claim arbitrary nonequilibrium convergence or a critical-window temporal process, or treat the nonnormalizable exact c=-1 finite ensemble.

## 1. The theorem

Let N≥2, -1<c_N≤0, and let X=(X_i) have Gaussian log-gas law
\[
 d\mu_{N,c}(x)=Z_{N,c}^{-1}e^{-\sum_i x_i^2/2}\prod_{i<j}|x_i-x_j|^{2c/N}\,dx .
\]
Suppose
\[
 N(1+c_N)\longrightarrow \theta\in(0,\infty).
\]
Write U_i=X_i-\bar X, R_N=\sum U_i^2, P_{N,i}=U_i^2/R_N. List the P_{N,i} in decreasing order (ties may be resolved arbitrarily), with corresponding signs ε_{N,i}=sgn(U_i). Zero mass entries may be padded with arbitrary signs. Then jointly
\[
 \left(\sqrt N\bar X,\ R_N,\ (P_{N,(i)})_{i\ge1},\ (\epsilon_{N,(i)})_{i\ge1}\right)
 \Rightarrow
 (G,\ R,\ (P_i)_{i\ge1},\ (\epsilon_i)_{i\ge1}),
\]
where G is standard normal, R is Gamma(shape θ/2, scale 2), P has two-parameter Poisson–Dirichlet law PD(1/2, θ/2) (discount first), and all four objects are independent; ε_i are iid fair signs. The topology is ordinary real convergence, ℓ1 for ranked masses, and product topology for signs.

In particular, the centered signed point cloud away from zero converges vaguely in distribution to the random counting measure
\[
 \sum_{i\ge1}\delta_{\epsilon_i\sqrt{R P_i}}
\]
on the punctured real line. This holds also for the uncentered cloud because \bar X→0 in probability and the number of points bounded away from zero is tight. The maximum absolute centered and uncentered particle locations converge in law to \sqrt{R P_1}. Unlike macroscopic AWK collapse to δ_0, a nontrivial microscopic cloud survives at the unit spatial scale.

## 2. Exact radial decomposition

The integrability threshold c>-1 follows from the Gaussian Mehta integral; it was also proved directly with collision-stratum local coordinates in the fixed-c static companion. All moments are finite. Orthogonal normal/center decomposition x=G 1/√N+u on the (N-1)-dimensional subspace Σu_i=0 gives an exactly independent standard normal G and vector u with density proportional to Gaussian times the homogeneous Vandermonde weight in that subspace. In polar coordinates u=r ω, the radial density is proportional to
\[
 r^{N-2+c(N-1)} e^{-r^2/2}\,dr.
\]
Indeed there are N(N-1)/2 homogeneous factors with exponent 2c/N. Angular integral finite and positive by total integrability and the positive finite radial integral. Hence exactly
\[
 R_N\sim \operatorname{Gamma}(\delta_N/2,2),\quad \delta_N=(N-1)(1+c_N),
\]
and R_N is independent of ω, hence of all normalized signed masses. G independent of both. As δ_N→θ, all moments of R_N converge to those of R (and all finite orders uniformly bounded).

## 3. Stationary polynomial identity, valid also at negative c

The symmetric polynomial operator
\[
 Lf=\tfrac12\Delta f-\tfrac12\sum_i x_i\partial_i f+
 \frac cN\sum_{i<j}\frac{\partial_i f-\partial_j f}{x_i-x_j}
\]
is polynomial because the numerator vanishes on the indicated hyperplane. For fixed N, E_{\mu_{N,c}} Lf=0 for every symmetric polynomial and every real c>-1: first integrate by parts for real c>N/2, where the Vandermonde density has no boundary term and its derivative locally integrable. Both unnormalized sides are holomorphic in Re c>-1 by compact-strip domination by integrable weights of extreme real parameters, using an extra smaller Gaussian exponent for polynomial factors and collision logarithms. Therefore the unnormalized identity extends by the identity theorem. Normalize only for real c>-1. This is precisely the stationary-polynomial identity already used in the parent static proof; no stochastic SDE need be assumed here.

Put T_k=Σ U_i^k, T_0=N, T_1=0. The generator formula and the chain rule for polynomial products give
\[
 LT_2=\delta_N-T_2,\qquad LT_3=-3T_3/2,
\]
and for k≥4,
\[
 LT_k=-kT_k/2+
 \frac{k(k-1)}2(1-(1+c)/N)T_{k-2}
 +\frac{ck}{2N}\sum_{a=0}^{k-2}T_aT_{k-2-a}.
\]
For completeness, ∂_i T_k=k(U_i^{k-1}-T_{k-1}/N); ΔT_k=k(k-1)(1-1/N)T_{k-2}; the difference of coordinate derivatives is k times the difference of U_i^{k-1}; summing the quotient over unordered pairs gives k/2 times Σ_a(T_aT_{k-2-a}-T_{k-2}). Thus the displayed expression and the two special cases follow exactly. Also
\[
 \Gamma(T_k,T_l):=L(T_kT_l)-T_kLT_l-T_lLT_k
 = kl(T_{k+l-2}-T_{k-1}T_{l-1}/N).
\]
For k≥2, |T_k|≤R_N^{k/2}; hence all polynomial moments in T_2,T_3,... uniformly bounded and convergence of each coefficient of the finite expression below permits passage in expectations, with every explicit 1/N remainder vanishing in L1.

More precisely, regard t_2,t_3,... as formal variables of weight k, and define the formal second-order operator A by
\[
 A t_2=\theta-t_2,\quad A t_3=-3t_3/2,\quad
 A t_k=-kt_k/2+b_k t_{k-2}\ (k\ge4),\quad b_k=k(k-3)/2,
\]
and
\[
 \Gamma_A(t_k,t_l)=kl t_{k+l-2}.
\]
On any fixed formal polynomial F, E A F(T)=o(1) under our sequence of equilibrium laws. Indeed LT_k terms converge as stated (two summands with a=0 or k-2 contribute ck T_{k-2} for k≥4, while a=1 terms zero and remaining T_aT_{k-2-a}/N bounded in L1); similarly Γ correction vanishes. A preserves weighted degree or lowers it by two; its top homogeneous part acts by minus half that degree. Therefore by induction on weighted degree, E F(T) has a unique limit for every polynomial F, determined by the exact limiting stationary equation and E1=1. This avoids unverified assumptions about joint moment determinacy on unbounded spaces.

## 4. All distinct-index moments, including signs

For a list a=(a_1,...,a_j) with all a_i≥2, define H_a(T)=Σ_{i_1,...,i_j distinct}∏ U_{i_l}^{a_l}, and H_empty=1. This is a universal polynomial in the T_k by inclusion-exclusion on label partitions, independent of N. Use the same formal polynomial H_a(t). For any k≥2,
\[
 t_k H_a=H_{(k,a)}+\sum_{l=1}^j H_{a+k e_l}.
\]
Here a+k e_l means replace only a_l by a_l+k. The carré-du-champ identity
\[
 \Gamma_A(t_k,H_a)=\sum_l k a_l H_{a+(k-2)e_l}
\]
holds either by the universal product-derivation rules and inclusion-exclusion, or by the exact finite-N gradient formula and dropping the projected-gradient correction. For the former argument, start with t_k=T_k, naive uncentered coordinate derivative; then Γ(t_k,t_l)=kl t_{k+l-2}; for H_a the disjoint-index definition differentiates each monomial in each of its j chosen slots. All resulting exponents remain ≥2, so this is a universal formal identity (the identities are polynomial identities for all sufficiently large finite N in unrestricted variables).

For d=Σ a_l, the key exact formal identity is
\[
 A H_a=-\frac d2 H_a+
 (\theta+j-1)\sum_{l:a_l=2}H_{a\setminus l}
 +\sum_{l:a_l\ge4} b_{a_l}H_{a-2e_l}. \tag{1}
\]
Here removal deletes the selected slot; repeated slots contribute with their multiplicity. The exponent 3 has zero lowering coefficient.

Detailed proof by length induction: the length-one case is exactly At_k. Write a=(k,A') with j-1=m entries h_i, and use
H_a=t_k H_{A'}−Σ_i H_{A'+k e_i}.
Apply the product rule to the first term and the induction hypothesis to each shorter list. Top homogeneous terms combine to -d H_a/2. For an old slot i lowered or removed, expand the product t_k H of the shortened/lowered list by the multiplication identity. Every merger with a different slot h≠i cancels exactly with the corresponding term from A H_{A'+k e_h}, because both have length m and the same lowering coefficient. The only remaining merger in an old slot equals H_{A'+(k-2)e_i} when both k,h_i≥3, with coefficient
b_k+b_{h_i}+k h_i-b_{k+h_i}=0,
where b_3=0. This identity follows from b_x=x(x−3)/2. In the case k=3, where lowering k would formally give an exponent 1, the coefficient is zero and that term is omitted; same for h_i=3. If h_i=2 and k≥3, the corresponding merger is H_{(k,A'\setminus i)}, with coefficient b_k+2k-b_{k+2}=1; the old slot's deletion coefficient therefore increases from θ+m−1 to θ+m. If k=2 and h_i≥3, the coefficient is b_{h_i}+2h_i-b_{h_i+2}=1 multiplying H_{A'} (deletion of the new slot). If both are 2, the coefficient is 4-b_4=2 times H_{A'}, one unit for deletion of the new slot and one for deletion of that old slot (these lists coincide up to permutation). Thus each old slot contributes one to deletion of a new 2, whose original coefficient θ becomes θ+m, and each old 2 gets one to its own original deletion coefficient θ+m−1. All unmerged lowerings retain their b coefficients. This proves (1), including all repeated-2 cases.

Let M(a)=lim E H_a. The stationary identity (1) yields
\[
 \frac d2 M(a)=(\theta+j-1)\sum_{l:a_l=2}M(a\setminus l)
 +\sum_{l:a_l\ge4} b_{a_l}M(a-2e_l).
 \tag{2}
\]
This determines M by decreasing d or list length, with M(empty)=1. If some a_l odd, M(a)=0 by induction: all surviving terms still have an odd exponent, and lowering 3 is absent. If all a_l=2n_l even, n_l≥1, then
\[
 M(a)=\theta(\theta+1)\cdots(\theta+j-1)\prod_{l=1}^j(2n_l-3)!!,\quad (-1)!!=1. \tag{3}
\]
Indeed for n_l=1, its deletion term divided by the proposed M is 1, since the factor θ+j−1 exactly cancels the last factor in the rising factorial. For n_l≥2, b_{2n_l}/(2n_l-3)=n_l, so each corresponding lowering contributes n_l times M. The sum equals d/2 M. This also proves all signs, not merely even one-particle moments.

## 5. Identification with gamma-scaled signed Poisson–Dirichlet

By the Pitman sampling formula for PD(α,β), for integers n_i≥1, B=Σ n_i,
\[
 E\sum_{i_1,...,i_j\ distinct}\prod P_{i_l}^{n_l}
 =\frac{\prod_{r=1}^{j-1}(\beta+r\alpha)}{(\beta+1)_{B-1}}\prod_{l=1}^j(1-\alpha)_{n_l-1}.
\]
Here (x)_m=x(x+1)...(x+m−1). This is the standard EPPF for the specified partition of B sampled labels into j blocks of those sizes, and follows from the usual PD paintbox with exchangeable sampling; no ordering factor is missing since the blocks are distinguished. Take α=1/2, β=θ/2. Independent R∼Gamma(θ/2,2) has E R^B=2^B(θ/2)_B. Thus
\[
 E R^B E\sum_{\mathrm{distinct}}\prod P_{i_l}^{n_l}
 =\theta(\theta+1)\cdots(\theta+j-1)\prod_l(2n_l-3)!!.
\]
With independent fair ε_i, set Y_i=ε_i√(R P_i). Any distinct-index moment with some odd exponent is zero by sign independence. All even distinct-index moments are precisely (3). Products of T_k=Σ U_i^k expand as finite sums of H lists by set partitions of the distinguished factors. It follows that the moment recursion identifies all mixed moments with those of Σ Y_i^k, k≥2.

To obtain an actual joint ranked law without a high-power unbounded moment-determinacy gap, normalize first. Set V_i=U_i/√R_N. The random probability measure
\[
 \eta_N=\sum_i V_i^2\delta_{V_i}
\]
is supported on [-1,1]. The angular variables are independent of R_N by Section 2, hence for any list of nonnegative integers r_1,...,r_m,
\[
 E\prod_l\int v^{r_l}\,\eta_N(dv)
 =\frac{E\prod_l T_{r_l+2}}{E R_N^{\sum_l(r_l+2)/2}}.
\]
The denominator tends to a strictly positive number; gamma moments of any real exponent ≥0 converge. The just-proved identification and independent R in the candidate show that these limits are the corresponding mixed moments of
\[
 \eta=\sum_i P_i\delta_{\epsilon_i\sqrt{P_i}}.
\]
The space of Borel probability measures on the compact interval [-1,1] is compact metrizable in its weak topology. Continuous coordinate maps η→∫v^r dη separate probability measures (ordinary polynomial approximation); finite polynomials of these maps separate points, contain constants and form an algebra. Stone–Weierstrass and compactness therefore give convergence in distribution η_N→η. No claim of moment determinacy of high powers on the unbounded real line is needed.

## 6. From the weighted angular measure to the marked ranked sequence

The standard PD(1/2,θ/2) partition has sum 1 a.s., infinite positive masses, and pairwise distinct masses a.s. The latter follows, for example, from its size-biased GEM representation by independent continuous Beta(1/2,θ/2+i/2) stick fractions: for each pair of finite size-biased indices, conditioning on all earlier fractions and on the later independent continuous fraction gives zero probability of equality; take a countable union. Consequently the atom locations of η have pairwise distinct absolute values in (0,1], with mass equal to location squared; there is no atom at zero.

For any deterministic sequence of angular measures of the finite form η_N converging weakly to such an η, fix a positive cutoff avoiding all atom absolute values, and finitely many disjoint neighborhoods of the limit atoms above that cutoff. Each neighborhood can be chosen so narrow that two finite particles therein would give total weight at least twice the square of its lower absolute endpoint, greater than the limit atom mass. Weak convergence (choose endpoints carrying no η mass) then forces exactly one particle in each such neighborhood for all sufficiently large N. Its sign and absolute coordinate converge by arbitrarily shrinking the neighborhood. Outside these neighborhoods and above the cutoff there can be no particle eventually, since each would carry mass bounded below by cutoff² and the limiting mass in the compact complement is zero. Thus all fixed ordered coordinates and associated signs converge. The sorted masses sum to 1 for every finite N and in the limit; coordinatewise convergence plus this common mass gives ℓ1 convergence by truncating at a large fixed index. This proves the needed sequential continuity at every typical η, restricted to the finite/limit measures of the indicated form; apply the continuous mapping principle or Skorokhod representation in the compact measure space. Ties at finite N do not affect the result.

The exact independence of the center G, radial R_N and angular measure already proved, and their marginal convergence, prove the joint law stated in Section 1. Point-cloud convergence on the punctured line follows by any compactly supported continuous test away from zero: there are at most R_N/a² particles of magnitude ≥a, and for each fixed radius the marked-rank convergence gives the result. More explicitly after a Skorokhod coupling R_N→R and ℓ1 angular mass convergence, all particles outside a fixed finite ranked prefix have magnitude bounded above by sqrt(R_N times the next normalized mass), which can be made smaller than the support's distance to zero. Adding \bar X=G/√N changes only finitely many tested particles, uniformly under the same prefix truncation. The maximum convergence is immediate.

As an illustrative exact consequence, the limit expected centered sum of fourth powers equals θ, and the limiting radius has variance 2θ. Their ratio after independence gives EΣ P_i²=1/(θ+2), and more generally EΣP_i^n=(2n−3)!!/[(θ+2)(θ+4)...(θ+2n−2)] for n≥1 (empty product at n=1). The expected number of points bounded away from zero is finite. A single Gaussian or independent unconditioned Poisson cloud is not the joint law; the exact PD EPPF captures the correlations.

## 7. Source and prior scope

- R. Allez, J.-P. Bouchaud, A. Guionnet, *Invariant β-ensembles and the Gauss-Wigner crossover*, arXiv:1205.3598v2, https://arxiv.org/pdf/1205.3598v2; source Eq.11 formally admits negative interaction, Gaussian equilibrium parent normalization as stated. The critical-window ranked law here is a follow-on to that attractive equilibrium model, not asserted to be an explicitly formulated PD conjecture or a solution of every negative-drift pathwise problem.
- Parent fixed-c attractive static proof: immutable repository commit 0bfc9205e4a20f049d89ff085307646b79e0b2e1, Probability/Allez-Bouchaud-Guionnet-Attractive-Gaussian-LogGas-Static-AWK-Polynomial-CLT-20261225/manuscript.md. That argument supplies the integrability/analytic polynomial identities; its CLT at fixed c separately concerns normalized empirical polynomial moments and does not describe the present microscopic cloud.
- C. Dunkl, *Planar Harmonic and Monogenic Polynomials of Type A*, arXiv:1609.02166, https://arxiv.org/pdf/1609.02166, pp1–2 and §3 explicitly treats the same κ=c/N>−1/N Gaussian weight and polynomial Gaussian pairing. Algebraic identities in Sections 2–3 are standard generalized Gaussian/Dunkl structure with the analytic proof supplied for scope; they are not newly claimed spectral algebra.
- J. Pitman, M. Yor, *The two-parameter Poisson–Dirichlet distribution derived from a stable subordinator*, Ann. Probab. 25 (1997), 855–900, https://statistics.berkeley.edu/tech-reports/433; standard PD/GEM and EPPF prior.
- Conventional current prior searches for negative beta Gaussian ensemble critical scaling, attractive Gaussian log gas PD condensation, and author/source terms located distinct nearest-neighbor attractive Dirichlet/PD spacing models and fixed positive-beta/log-correlated Gibbs examples, not this Gaussian all-pair negative-κ critical window. Repository exact author/source and PD search located the existing static AWK program, no duplicate critical signed energy law. This is provisional priority only. No external review, publication, or experimental claim.
