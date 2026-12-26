# Microscopic drift ordering: exact scalar free energy, peak-dwelling transition, and uniform prefactor

**Status:** Independent internal mathematical audits passed. External expert review and priority remain provisional. Frozen pre-publication proof SHA256: `c7dd238b4fa028a89454f7d797d25643afa3f152738f13d38ff5ceacf04a397e`. All sequences Nc_N→finite λ, continuous strictly positive compact density; general density exponential scale only. Exact uniform prefactor. Source-motivated, not a numbered conjecture or claim for λ→∞ triangular arrays.


Companion to Franke–Wergen–Krug (FWK) arXiv1008.1482, *Records and sequences of records from random variables with a linear trend*, JSTAT2010 P10013, §3.2 fixed-N small-drift expansion and §5 intermediate drift question (source-motivated microscopic scaling, not an explicit numbered conjecture). Parent fixed-positive-drift spectral component classification and ordered small-c e||f||∞ theorem exact17471B SHA1adc7fe5b041e4c57114c29ae0a4a5b958677a4802cd3a340445a27a7c06aace. Here N c_N→λ finite, a different scaling from either parent fixed c or source fixed N expansion. We derive explicit scalar characterization and transition for arbitrary strictly positive continuous density on a compact interval, and sharper prefactor for uniform density. Classical Sanov/Varadhan, uniform order statistic exponential spacings (Rényi), and Lindley queue supremum are prior tools, not new claims. Conventional prior searches for FWK microscopic N c, ordering probability entropy/variational and uniform ramps located source fixed-N perturbation and general order statistic bounds (e.g. Ford uniform one-sided boundaries), but not this full scalar phase theorem. Priority provisional; no additional original conjecture count or external acceptance.

## 1. Statement

Let f:[0,1]→(0,∞) continuous with ∫_0^1 f=1, and iid Y_i with that density (zero outside [0,1]). Let P_N(c)=P(Y_1<Y_2+c<...<Y_N+(N−1)c). Assume c_N≥0 and λ_N=N c_N→λ∈[0,∞). Let M=max f. Then
  lim_{N→∞} N^(-1) log(N! P_N(c_N)) = Φ_f(λ).             (1)
For λ=0, Φ_f(0)=0. For λ>0, let κ_0=log(λ M). For each κ≥κ_0 and y∈[0,1] define w_κ(y)≥λ as the unique root on this closed increasing branch of
    log(f(y) w) −1 + λ/w = κ.                            (2)
Define T(κ)=∫_0^1 [w_κ(y)−λ]^(-1) dy, where inverse at zero is ∞ (Lebesgue integral). For κ>κ_0, T finite strictly decreases continuously toward zero as κ→∞. At κ_0 it is its monotone limit, possibly infinite. Choose κ_* as follows:
 - if T(κ_0)>1, take unique κ_*>κ_0 with T(κ_*)=1;
 - if T(κ_0)≤1, take κ_*=κ_0.
Then the explicit free energy is
    Φ_f(λ)=κ_*+ ∫_0^1 1/w_{κ_*}(y) dy.                   (3)
This is a one-dimensional monotone root and scalar quadratures, not an unsolved functional optimization.

For interpretation let r_0(y)≥1 solve log(f(y)r_0(y)/M)−1+1/r_0(y)=0, and C_f=∫_0^1 1/(r_0(y)−1)dy. Then T(κ_0)=C_f/λ. If C_f finite the exact phase boundary is λ=C_f: for λ<C_f the optimizer travels strictly forward through the entire untilted interval; for λ>C_f it spends exactly fraction 1−C_f/λ of its normalized time at maximizers of f (peak dwelling), and in this whole boundary phase
   Φ_f(λ)=log(λ M)+ (1/λ)∫_0^1 1/r_0(y)dy.              (4)
E.g. continuous triangular hump f(y)=A−B|y−1/2| with A−B/2>0, B>0 and normalize A−B/4=1, has finite C_f because r_0−1 comparable to |y−1/2|^1/2; thus genuine finite transition. A smooth nondegenerate interior quadratic maximum gives infinite C_f (inverse speed behaves order 1/|y−y0|). No blanket requirement that every positive continuous density transitions. Uniform f≡1 has C_f=∞ and Φ=log(1+λ).

In the interior region λ>0, T(κ_0)>1, the optimum conditional macroscopic ordered profile is unique: y(0)=0, y(1)=1, y'=w_{κ_*}(y)−λ, ordered shifted quantile q(u)=y(u)+λu; under the ordering event its empirical distribution converges in probability to this profile law (equivalently the quantile uniformly in probability). General boundary-phase optimizers are nondecreasing absolutely continuous y covering [0,1], traveling with the same velocity and allocating nonmoving time at maximizer set; every optimizer spends the stated fraction at maxima. We prove existence and this necessary/equivalence description, not detailed finite-size asymptotics or all conditional fluctuations.

Also Φ_f'(0+)=∫ f(y)^2 dy and Φ_f(λ)=log(λ M)+O(1/λ) as λ→∞. The first is a microscopic free-energy counterpart to FWK's fixed-N first derivative, and the latter is consistent with (not a proof of exchanging limits with) parent fixed-c small-drift spectral eM.

For uniform density f≡1, there is exact sharper equivalent for every sequence λ_N→λ finite:
  N! P_N(c_N) ∼ [1+(N−1)c_N]^N (1−a)^2 e^(2a),          (5)
where a=λ/(1+λ). Equivalently
  N! P_N(c_N) ∼ (1+λ_N)^N e^a/(1+λ)^2.
No λ_N→∞ equivalent here. General positive continuous f has exponential-scale result (1), not full prefactor.

## 2. Exact sorted integral and entropy upper

Write z_i=Y_i+(i−1)c_N, W_N=1+(N−1)c_N, W=1+λ. Ordering implies 0≤z_1<...<z_N≤W_N and individual ramps
  (i−1)c_N≤z_i≤1+(i−1)c_N.
Conversely these exact conditions describe event after sorting; map from original ordered coordinates has determinant1. For iid U_i uniform [0,1], order stats U_(i),
  N!P_N(c_N)=W_N^N E[ exp(Σ_{i=1}^N ℓ(W_N U_(i)−(i−1)c_N)) 1_{E_N} ],      (6)
where E_N is all ramp constraints and ℓ=log f, extended continuously outside [0,1] by clipping (bounded). Let ν_N empirical distribution of U_i, Q_ν generalized quantile on (0,1), q_ν=W Q_ν. Then
  L(ν)=∫_0^1 ℓ(W Q_ν(u)−λu)du
is bounded continuous under weak convergence of ν on compact [0,1] because quantiles converge a.e. u (away from countably many discontinuities of limit quantile) and ℓ continuous. The normalized sum in (6) differs uniformly over all empirical configurations from L(ν_N) by o(1), since for u∈((i−1)/N,i/N] the argument difference bounded by |W_N−W|+|λ_N−λ|+λ_N/N→0. Likewise E_N implies y_ν_N(u)=q_ν_N(u)−λu lies between −δ_N and 1+δ_N for all a.e. u with δ_N→0. Define closed sets A_δ={ν: y_ν∈[−δ,1+δ] a.e.}. Closedness follows by a.e. quantile convergence along weak limits. The sets decrease to A_0. Sanov theorem on compact probability measures with reference uniform law gives good rate D(ν||Unif). Its upper Laplace bound on A_δ with continuous bounded L yields
  limsup N^(-1)log(N!P_N) ≤ log W + sup_{ν∈A_δ}(L(ν)−D(ν||Unif)).
Let δ↓0. Compactness and upper semicontinuity of L−D imply supremum decreases to corresponding supremum on A_0 (choose approximate maximizing subsequence; A_0 nonempty, e.g. full uniform profile). Thus upper bounded by
  sup_{q} ∫_0^1 [log q'(u)+log f(q(u)−λu)] du,           (7)
where q is quantile of an absolutely continuous law on [0,W] of finite entropy, y=q−λu∈[0,1] a.e.; infinite-D ν do not contribute. Indeed under scaling q=WQ, differential entropy h(q(U))=log W−D(ν||Unif)=∫ log q'(u)du. The last identity is standard inverse derivative: if density of q(U) is g, then at a.e. sampled q(u) the CDF derivative g(q(u)) is positive finite and generalized inverse derivative q'(u)=1/g(q(u)), yielding h=−∫ log g(q(u))du. This still holds with disjoint support gaps, as quantile may jump or have singular increasing part. No assumption of absolute continuity of q in the upper bound. For λ=0, (7) is −D(g||f)≤0, and lower N!P_N≥1 because c_N≥0 and all Y sorted already success. This proves (1) for λ=0. Continue λ>0.

## 3. Global calibration, explicit optimizer and attainment

Because derivative with respect to w of left side (2) is (w−λ)/w²≥0, strictly positive above λ, minimum log(f(y)λ)≤κ_0, and tends∞ as w→∞, the branch w_κ exists uniquely, continuous in y,κ (including boundary by monotone inverse). For κ>κ_0, compactness gives w−λ bounded away0, and T properties stated by continuity and strict monotonicity. Monotone convergence gives boundary limit, so κ_* choice well defined.

Fix κ=κ_* and w=w_κ and p(y)=1/w(y)>0 continuous on [0,1]. For any feasible quantile q (7), y=q−λu has bounded variation, derivative v=q'−λ a.e. and q' positive a.e. for finite entropy. Concavity of log gives global tangent inequality, with equality iff v=w(y)−λ:
  log(f(y)(λ+v)) ≤ log(f(y)w)+(λ+v−w)/w = κ+p(y)v.        (8)
Let primitive H(y)=∫_0^y p(z) dz, K=max p. Choose right-continuous quantile convention inside (0,1); y has one-sided endpoints and values in [0,1] (a.e. constraint extends to one-sided limits by continuity of ramp). For t>s, monotonicity q gives y(t)−y(s)≥−λ(t−s), hence H(y(t))−H(y(s))≥−Kλ(t−s). Therefore function H(y(u))+Kλu is nondecreasing. Its derivative a.e. is p(y)v+Kλ by ordinary chain rule at differentiability points, and integral derivative of monotone function at most endpoint difference. Subtract Kλ to get
  ∫_0^1 p(y)v du ≤ H(y(1−))−H(y(0+)) ≤ ∫_0^1 p(y)dy.   (9)
This elementary argument handles upward jumps and arbitrary singular variation without incorrectly assuming q absolutely continuous. Equations (8),(9) prove global upper of (7) by (3).

If κ>κ_0, v_*(y)=w(y)−λ continuous positive on [0,1]. Time-coordinate integral t(y)=∫_0^y 1/v_*(z)dz maps bijectively to [0,1] by definition of κ. Its inverse y(u) is differentiable with y'=v_*(y). q(u)=λu+y(u) strictly increasing from0 toW with derivative bounded above/below away0, finite entropy. Tangent and endpoint inequality attain equality, value (3).

If κ=κ_0, T=T(κ_0)≤1 finite. Zero set of v_*={f=M} has Lebesgue measure0 (otherwise T∞). The integral t(y) as above finite, continuous strictly increasing onto [0,T]; since v_* continuous bounded above, inverse Lipschitz, absolutely continuous, and inverse derivative y'=v_*(y) a.e. (t'(y)=1/v_*(y) a.e. with v_*>0, and t maps null sets to null by absolute continuity). Pick any maximizer y0 and insert a dwell interval length1−T at first arrival y0, including an endpoint if desired. Result y Lipschitz nondecreasing, endpoints 0,1, y'=v_*(y) a.e., including dwell value where v_*=0. q'=λ+y'≥λ>0, finite entropy, equality (8),(9) still exact. Therefore (7) is explicitly attained.

To characterize equality for any maximizer of (7), both inequalities must be equalities. Equation (9) forces endpoints 0,1 and nondecreasing H(y)+Kλu to have no singular increment (total increments equal integral of a.e. derivative); hence it and H(y) are absolutely continuous. Since p bounded below positive, inverse H Lipschitz, y absolutely continuous. Strict concavity in (8) forces y'=v_*(y)≥0 a.e., so y nondecreasing. Interior v_* strictly positive implies unique inverse travel solution. Boundary case time spent outside zero set is exactly T by monotone AC change of variables: ∫(1/v_*(y)) y' du over v_*>0 equals ∫_{v_*>0} (1/v_*)dy=T, by truncation and substitution, and integrand in u equals1 there. Thus time at maxima exactly1−T. Conversely any such AC traveling/dwelling profile attains the inequalities. Equation (2) at κ=log(λM) gives w=λ r_0, T=C_f/λ and (4) follows. Near a strict maximizer where f drops linearly or quadratically, the expansion log r−1+1/r∼(r−1)^2/2 shows cusp/quadratic examples in statement and their integrability.

## 4. Entropy lower and conditional profiles

Although the maximizing q at upper bound lies on ramp endpoints, approximate by a strict-slack profile. Take δ=1/4 and q_0(u)=δ+(W−2δ)u, so q_0(u)−λu∈[δ,1−δ]. For fixed θ∈(0,1), q_θ=(1−θ)q_*+θ q_0, whose ramps have uniform slack θδ. It is strictly increasing AC with derivative bounded above/below uniformly as θ↓0, because q_* from construction is such. Let ν_θ be law q_θ(U)/W on [0,1] (U uniform), density relative to reference uniform bounded above/below on its own support. Its entropy finite, and by dominated convergence
  log W + L(ν_θ)−D(ν_θ||Unif) → Φ_f(λ).
Indeed q_θ→q_* uniformly, derivatives convex combination converge a.e.; log bounded and f continuous positive.

Use iid law ν_θ instead of uniform in (6). Under it, sorted samples have law q_θ(V_(i))/W for iid uniform V; by uniform empirical CDF LLN, sup_i |V_(i)−i/N|→0 in probability. The profile strict slack and continuity ensure ramp constraints E_N with probability→1, including W_N/W→1 and λ_N→λ error. The weighted exponent per N converges in probability to L(ν_θ) by empirical weak LLN, continuity L and uniform approximation. Also the log likelihood ratio per N of product ν_θ relative to uniform tends D(ν_θ||Unif) by LLN (density log bounded under ν_θ). For any ε>0 on good event of probability→1 under ν_θ, the expectation under uniform in (6) is at least exp[N(L(ν_θ)−D(ν_θ||Unif)−2ε)] times that probability: integrate using reciprocal density on the support. Thus liminf ≥log W+L−D, after ε→0 then θ↓0 equals Φ. This completes exact (1), no unproved path LDP beyond standard Sanov and elementary change of measure.

For conditional empirical law on ordering event, density relative to uniform empirical sample expectation proportional to weight and indicator in (6). On closed sets avoiding entropy optimizers the same compact Sanov upper gives strictly smaller exponent (good rate and upper semicontinuous functional ensure strict gap). Exact denominator exponential limit Φ then shows probability decays exponentially outside any open optimizer neighborhood. In unique interior case, this proves convergence weakly in probability to law q_*(U)/W. It has continuous strictly increasing CDF on [0,1] with full support, so quantile convergence uniformly in probability by inverse continuity and weak-to-uniform CDF convergence. Multiplying by W_N tends W. Thus macroscopically shifted sample conditional profile q*, untilted y*, as claimed. General boundary phase concentration near optimizer set, no assertion of unique allocation among multiple maxima.

## 5. Endpoint free-energy expansions

At λ=0, the scalar system extends smoothly from positive λ on interior branch: w=1/f, κ=−1, T=∫f=1. Since f bounded above/below positive, w uniformly positive, implicit function theorem for equation log(fw)−1+λ/w=κ works uniformly near (λ,κ)=(0,−1). The T equation has partial derivative ∂κT=−1 at that point; thus κ,w are differentiable in λ near zero and branch remains w>λ. Differentiating (2) at zero gives w'/w+1/w=κ', hence w'=w κ'−1. Differentiating T=∫ 1/(w−λ)=1 gives ∫(w'−1)/w²=0, i.e. κ'=2∫ f². Differentiate (3): Φ'=κ'−∫ w'/w²=∫ f². Correct comparison to source fixed-N derivative, no interchange of scaling limits.

For large λ>0, calibration with κ=κ_0 is a valid upper even if T(κ_0)>1: (8),(9) apply without attainment, and w≥λ, so Φ≤log(λ M)+1/λ. Lower via feasible profile y constant at any maximizer, q=λu+y0 with derivative λ, finite entropy, objective log(λ M). This is allowed as lower through strict-slack approximation (same change-of-measure proof; q' positive and bounded). It also follows that the explicit optimal value dominates this test profile since (7) attained. Therefore claimed O(1/λ) comparison. The parent spectral eM theorem uses N→∞ at fixed c then c↓0; this heuristic match is not an interchanging-limits assertion.

## 6. Uniform exact prefactor

For f=1, (6) becomes N!P_N=W_N^N P(E_N), with E_N constraints
  U_(i) ≥ (i−1)c_N/W_N,  1−U_(i) ≥ (N−i)c_N/W_N.
By classical normalized exponential spacings, take independent unit Exp variables E_1,...,E_{N+1}, S_i their forward sums and S=S_{N+1}, then U_(i)=S_i/S in distribution. Reverse endpoint sums T_j=E_{N+1}+...+E_{N+2−j}, j=1,...,N. Thus constraints identical to
  S_i≥a_N(i−1), T_i≥a_N(i−1), i=1,...,N,
where a_N=c_N S/W_N→a=λ/(1+λ) in probability by LLN. Fix a'∈(a,1). With probability→1 a_N≤a'. For any fixed K, the probability of any S_i<a'(i−1) for i>K is bounded by Σ_{i>K} e^(−c_{a'} i), by exponential negative-Laplace Chernoff (mean1). Same bound reverse sums (each has iid law) uniformly in N. Hence truncating both endpoint tests to first K incurs error tending zero uniformly as K→∞. For fixed K and N+1≥2K, the forward/reverse blocks independent; joint distributions fixed independent Exp blocks. By Slutsky a_N→a constant, continuity of all threshold inequalities at a due continuous sums (i=1 trivial), probability of truncated event tends product of the two endpoint finite survival probabilities. Let K→∞ to conclude P(E_N)→p(a)^2 where
    p(a)=P(S_i≥a(i−1) for all i≥1).
If a=0, p=1. For a∈(0,1), S_i are Poisson arrival times. The event is equivalent to Poisson(a j) process count N(aj)≤j for all integers j≥1. Thus p(a) probability partial sums of iid (Pois(a)−1) never exceed zero. For completeness compute this classical discrete workload zero probability directly. Let A_j iid Pois(a), increments B_j=A_j−1 have negative mean and moment-generating function <1 for some small positive exponent. The supremum W of partial sums including0 finite a.s. and has finite first moment by geometric Chernoff union. Using a two-sided iid sequence, its backward-supremum version yields stationary recursion W'=(W+A−1)_+ with W independent of new A. Then E(W'−W)=a−1+P(W=0,A=0), since integer W,A make correction to W+A−1 only when both zero, of size1. Thus p(a)=P(W=0)=(1−a)e^a exactly. This is Lindley classical queue identity applied at the two order-statistic endpoints, not new queue theorem.
Consequently P(E_N)→(1−a)^2 e^(2a)>0 and (5) follows. Moreover W_N=1+λ_N−λ_N/N, so W_N^N/(1+λ_N)^N→exp(−a). Multiply gives equivalent (1+λ_N)^N (1−a)^2 e^a, as written. λ=0 included. Original FWK small drift expansion is not uniform in N when λ fixed; this exact prefactor treats that scaling, but no λ_N→∞ or general f prefactor claim.

## Scope and sources

Primary FWK https://arxiv.org/pdf/1008.1482, §3.2 Eq43 fixed N first-order perturbation, §5 p16 asks intermediate drift; parent fixed-c result already independently audited (no novelty duplicated). Classical Sanov/Varadhan entropy bound and monotone inverse entropy formula, normalized exponential order spacings, Lindley recursion explicitly prior. Conventional current indexed primary searches for FWK joint small drift N c finite and entropy calibration, including uniform order statistic linear boundaries, found standard order-statistics and source perturbative results but not equivalent scalar phase solution. Exact all λ≥0 with c_N≥0 and Nc_N→finite λ, density f strictly positive continuous on finite interval (affine rescaling to [0,1] gives corresponding dimensionless λ). No arbitrary measurable/singular/unbounded density claim, no negative drift, no all-record process CLT, no accepted priority or external verification.
