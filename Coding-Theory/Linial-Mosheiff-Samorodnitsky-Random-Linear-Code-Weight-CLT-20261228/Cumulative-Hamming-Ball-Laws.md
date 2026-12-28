# Cumulative random-binary-code Hamming weight laws: geometric shell transfer, exact Poisson-kernel variance, and complete escape at half radius

December 28, 2026. Two independent internal mathematical/source reviews and director reconstruction passed. External review and novelty provisional. Companion to the [full finite-shell CLT](README.md) and [variance-escape base](Variance-Escape-Spectral-Covariance.md). New claims concern cumulative and near-edge weighted radial observables, exact rank-conditioning distinction and variance, not a new named conjecture count. All prior low-count regimes explicitly credited.

## 1. Model and theorem

Throughout n→∞, m/n→λ∈(0,1), D=2^m, Q=2^n. K has m-by-n independent uniform binary entries and C=ker K. For any nonempty deterministic set S of nonzero binary vectors let X_S=|C∩S|, N_S=|S|, µ=N_S/D. Exact mean µ and variance µ(1−1/D) follow from independence of each two distinct nonzero binary vectors under parity-check K. Let Z_S=(X_S−µ)/√[µ(1−1/D)].

For the lower Hamming ball excluding origin B_R={x:1≤|x|≤R}, suppose R_n/n→γ∈[0,1], R_n≥1. All statements for fixed exact variance normalization refer to these iid parity checks unless explicitly conditioned.

(A) For 0<γ<1/2 and µ_n→∞, including arbitrary diverging µ at h(γ)=λ, we have

 Z_B ⇒ N(0,v_ball),    v_ball = (1/π)∫_{θ}^{π−θ} (1−r)/(1−2√r cos t+r) dt,

where h is binary entropy base two, δ∈(0,1/2) solves h(δ)=1−λ, a=√γ(1−γ), c=1−2δ, θ=arccos min{1,c/(2a)}, r=γ/(1−γ). The integral is explicit,

 v_ball=(2/π)[ arctan(k cot(θ/2)) − arctan(k tan(θ/2)) ],

k=(1+√r)/(1−√r), continued by v_ball=1 at θ=0. It lies in (0,1], equals one exactly when λ≥1−h(1/2−a), and the exact variance escaped to rare events is 1−v_ball. This v differs from the individual-shell arcsine central mass (generally not equal). An exact explicit integral suffices; no closed-form elementary arctan at θ=0 without taking its limit.

(B) If γ≥1/2, then Z_B→0 in probability, and all unit variance escapes. This holds at γ=1/2 regardless of radius offset, including R−n/2=o(n) of either sign, in every fixed 0<λ<1; it persists when R=n (random nullity still causes rare fluctuations). If γ=0, or γ<1/2 and µ→0, then Z_B→0 in probability and all variance escapes by a first moment bound. If 0<γ<1/2 and µ→µ0∈(0,∞), X_B⇒Pois(µ0) and Z_B⇒(Pois(µ0)−µ0)/√µ0, with zero escaped variance. This latter bounded-mean lower-tail law is prior to this work in much stronger marked-total-variation form (Mergen 2026), and is included only for a complete phase diagram. Thus all fixed proportional radii in iid parity-check model are classified along subsequences where the mean has a limit in [0,∞].

(C) For upper Hamming tails U_R={x:R<|x|≤n}, with R/n→γ>1/2, the same result as (A) applies with γ replaced by 1−γ, when µ_U→∞. Bounded nonzero mean gives Poisson, vanishing mean gives degenerate standardized weak limit, as above. If γ≤1/2 with U_R nonempty and excluding zero, normalized U has zero weak limit by the reflected argument. At γ=1, sublinear upper-tail radius implies µ_U→0. The local Poisson proof below treats both lower and upper tails. A fixed finite collection of abundant shells and narrow tails has joint Gaussian law as specified below, with exact cross covariances. In particular different radius offsets tending infinitely apart give asymptotic independence under this scaling; fixed offsets within a common rate have a nontrivial spectral kernel.

(D) For uniform deterministic (n−m)-dimensional binary subspace (conditioned full rank K), take its own exact mean and variance. When γ<1/2 the lower ball and when γ>1/2 the upper tail have size o(2^n), so all above laws transfer with asymptotically equivalent normalization. For γ>1/2 the *lower ball* is the complement of the rare upper tail within all nonzero vectors, and its centered count is exactly the negative centered upper count, with identical fixed-dimension variance. Hence natural standardized lower count has the reflected upper-tail law, with exact same Gaussian variance v_ball in abundant phase, sign-reversed standardized Poisson in bounded-mean phase, and zero weak limit in vanishing-mean phase. At γ=1/2 the natural fixed-dimension ball standardized count also tends to zero, all variance escapes, as long as it is defined. At R=n the fixed-dimension variance is exactly zero, so no natural standardized variable exists; exclude that deterministic case (and any empty-subset analogue).

For each scalar finite-variance unit-normalized sequence above with weak limit V of finite second moment, escape means

 lim_{L→∞} limsup_n E[Z² 1_{|Z|>L}]
 =lim_{L→∞} liminf_n E[Z² 1_{|Z|>L}]=1−E V².

No fixed-rank variance transfer by total variation of unbounded moments is asserted. The theorem is not a statement for empirical translated-ball process uniformly over all centers or for other ensembles.

## 2. Source and prior context

Linial–Mosheiff *On the weight distribution of random binary linear codes*, arXiv:1806.08392, RSA56 (2020), 5–36, DOI10.1002/rsa.20879, §6.2 asks normalized shell distribution and inter-shell correlations. Alex Samorodnitsky, arXiv2205.02051, DOI10.1002/rsa.21214, links moments to Krawtchouk norms. Their source question is for individual shells in proportional, exponentially abundant regime. The full binary shell CLT just established in the base files is used here, including its mixed matroid bound and radial Hellinger decorrelation; classical Krawtchouk recurrence arcsine limit Ledoux 2005 EJP10 DOI10.1214/EJP.v10-282 credited. The cumulative count theorem is a substantial companion, not a second source conjecture.

Recent Doron–Leonov–Mosheiff–Navas–Resch–Ribeiro *Discrepancy for Random Linear Codes*, arXiv2606.24471v3 November2 2026, https://arxiv.org/abs/2606.24471, gives simultaneous relative-error 1±o(1) Hamming-ball counts for all translated radius-ρ balls at rate above capacity. That is much stronger in uniformity over centers, but only a relative first-order discrepancy statement; it does not give normalized fixed-origin central fluctuation law, variance escape, or the iid-rank distinction. Direct Mosheiff homepage and recent Technion/HUJI seminars confirm discrepancy scope, as independently recorded in binary CLT audit.

Hao–Huang–Livshyts–Tikhomirov, arXiv1912.12833, gives superpolynomial approximation to minimum Hamming weight distribution. Gökhan Mergen, *Stopped Inclusion–Exclusion for Random Linear Codes: Exponential Total-Variation Approximation and Linear Expurgation Beyond the First-Moment Barrier*, December17 2026, https://www.gokhanmergen.com/agentic-information-theory/papers/gilbert-varshamov-stopped-sieve.html (direct abstract lines13–17), claims exponential TV approximation of the entire marked lower-tail word process for fixed interior radius and expected hit count at most a small linear εn. This prior directly subsumes lower-ball bounded-mean Poisson and the weak Gaussian law in its modest divergent-mean subregime, including fixed low-count shells. That prior is explicitly credited; no first claim there. The new theorem gives all abundant means, including exponential, and its Poisson-kernel variance can be strictly below one. A direct elementary finite-mean argument is provided for consistency and upper tails. No claim Mergen full private manuscript was read where only public abstract is accessible.

## 3. Shell theorem validity extends to any divergent expected shell count

In the existing full shell CLT proof, the only use of λ<h(γ) is the estimate for the Fourier sup norm of the shell character function f_i, namely N_i^-1/2=o(D^-1/2). This is exactly N_i/D→∞. All other steps use i/n→γ∈(0,1), m/n→λ∈(0,1), atomless arcsine law, entropy cutoff, radial squared-density property and the two little-o sup bounds after truncation. Therefore the identical proof applies at any prescribed sequence with N_i/D→∞ even if h(γ)=λ. This includes arbitrarily slow divergence. In that endpoint the variance formula is consistent with standard normal wherever low-count independent approximations already apply. We do not require any additional comparison of entropy exponents.

For subsequent transfer we recall the exact shell covariance kernel of the finite-dimensional weak limit, when two anchors share γ and have offset d:

 K_γ(d)=(1/π)∫_{θ}^{π−θ} cos(dt)dt.

For diverging absolute shell index differences the covariance is zero. This follows in the base from finite paths in tridiagonal Jacobi operator and spectral cutoff. It remains valid under N_i/D→∞ by the identical cutoff proof. Distinct shell raw finite-n covariance is exactly zero. Identical repeated shells are simply identified, hence kernel at d=0 equals weak variance.

## 4. Geometric coefficient transfer

For any deterministic nonzero set S use Fourier function f_S=N_S^-1/2 Σ_{x∈S} χ_x. Orthogonality gives L² norm one and exact representation Z_S=(D−1)^-1/2 Σ_{a≠0} f_S(K^Ta). The linear map F→(D−1)^-1/2 Σ_{a≠0} F(K^Ta) is an isometry from mean-zero real functions on uniform F2^n to L² of K, by pairwise independence. Thus any L² approximation by shell functions has the identical L² error for normalized code-count variables, uniformly in n. This does not require high-moment controls for the omitted shell tail.

For B_R with R/n→γ<1/2, let N_j=binom(n,j). Then

 f_B=Σ_{j=0}^{R−1} √(N_{R−j}/N_B) f_{R−j}.

For each fixed j, N_{R−j}/N_R→r^j, r=γ/(1−γ). Indeed N_{k−1}/N_k=k/(n−k+1). For all k≤R and large n this ratio is bounded above by fixed r_*<1, so uniform geometric domination proves N_B/N_R→1/(1−r), and coefficient vector converges in ℓ² to c_j=√(1−r) r^{j/2} for j≥0. In particular for each fixed j, N_{R−j}/D→∞ whenever N_B/D→∞, including entropy-boundary divergent means. The analogous reflected upper-tail expansion anchors at R+1, coefficients on positive offsets c_j, with r=(1−γ)/γ when γ>1/2.

Truncate at offset j≤J fixed. The finite shell CLT applies jointly to all retained shells, and to arbitrary finite collections of such truncated balls or tails. Its weak variance for a single lower ball cutoff is

 V_J=Σ_{j,l≤J} c_j c_l K_γ(l−j)
    =(1/π)∫_{θ}^{π−θ} |Σ_{j≤J} c_j e^{−ijt}|² dt.

(The sign of l−j does not matter since cos even.) Uniform L² tail bound ≤Σ_{j>J} r_*^j→0 lets us remove truncation after taking n→∞. More formally, for bounded Lipschitz test functions the expectation difference is at most Lipschitz constant times L² error; finite Gaussian covariance converges as J→∞ because K is compression of orthonormal circle characters, operator norm≤1. Alternatively uniform convergence of the absolutely summable geometric series directly gives the integral. Thus

 V = (1/π)∫_{θ}^{π−θ} |√(1−r)/(1−√r e^{−it})|² dt,

the stated Poisson kernel. Upper tail sign reversed in exponent gives the same squared magnitude after reflection γ↔1−γ. On [0,π] the kernel integral divided by π equals one by geometric Fourier series, and it is strictly positive continuous, so V=1 exactly at θ=0 and V>0 always for γ∈(0,1/2), λ∈(0,1) with finite θ<π/2. Integrating using tan(t/2) substitution gives the displayed arctan difference.

We state the joint profile transfer explicitly. Each observable has a shell anchor i_{j,n} with i_{j,n}/n→γ_j∈(0,1) and coefficients c_{j,k,n} on shell index i_{j,n}+k, normalized ℓ² and converging in ℓ²(Z) to c_{j,k}; assume every fixed offset carrying nonzero limiting coefficient has divergent expected shell count. These include lower tails with offsets k≤0, upper tails k≥0 and single shells k=0. For two anchors separated by eventually fixed signed integer d=i_{l,n}−i_{j,n}, necessarily γ equal. Let P_j(t)=Σ_{k∈Z} c_{j,k} e^{ikt} in L²([−π,π],dt/(2π)), and similarly P_l. Then limiting covariance is

 V_jl=(1/π)∫_{θ}^{π−θ} Re[e^{idt} conj(P_j(t)) P_l(t)]dt.

For diverging absolute offset d the covariance is zero. This is obtained from finite coefficient truncations as above: cross spectral compression bounded by one, Cauchy–Schwarz controls the L² approximations, and real coefficients imply the half-circle cosine formula. Diagonal V_jj similarly integrates |P_j|². Cramér–Wold gives joint centered Gaussian, possibly degenerate, provided each pair has fixed offset or diverging offset; arbitrary sequences classified by subsequences. Finite-n raw covariance is shell coefficient inner product (not the weak-limit compressed Gram). No assertion of full infinite-dimensional convergence.

## 5. Total variance escape at half and beyond

For lower ball R≥1 define spectral law µ_B of z=1−2|U|/n under f_B(U)^2 times uniform measure. Its first moment is exactly

 ∫ z dµ_B = (1/(nN_B)) Σ_{l=1}^n |B_R∩(B_R+e_l)|
           = 1−[(n−R)N_R+n]/(nN_B).

This follows by Fourier multiplication and counting directed internal hypercube edges. The ball excludes zero, so each of its n weight-one vectors has one lost edge to zero; each of its N_R outer boundary vertices has n−R lost edges; if R=1 both counts remain disjoint. Formula remains valid at R=n. If R/n→γ≥1/2 then N_R/N_B→0: for any fixed J, eventually R large and N_{R−j}/N_R tends (γ/(1−γ))^j≥1 for each fixed j (and diverges when γ=1, j≥1). Thus N_B≥(J+1)(1−o(1)) N_R or stronger, then send J→∞. Also N_B→∞. Since z∈[−1,1], mean→1 implies µ_B⇒point mass at 1 by Markov's inequality on 1−z.

Choose dual binomial cutoff k_n exactly as in base but with ε_n=1/n (there is no need for the largest spectral atom bound). Then k_n/n→δ>0 with D·P(W≤k_n)=O(1/n), W∼Bin(n,.5). Let F_B=f_B 1_{k_n≤|U|≤n−k_n} minus its mean. Since E f_B=0 and ||f_B||₂=1, union bound over D−1 dual messages plus deterministic centering estimate gives truncated Y−Z_B→0 in probability, exactly as in base. But central spectral band |z|≤1−2k_n/n has mass→0 under µ_B⇒δ_1. Hence ||F_B||₂²→0. Isometry gives Y→0 in L², so Z_B→0 in probability. This is not an application of the balanced Hellinger CLT to an atom at 1; it is simpler total spectral mass removal. No assumptions on distance from half at sublinear scales.

For upper set U_R with R/n→γ≤1/2, xor by all-ones translates it to lower closed ball 0≤|x|≤n−R−1. Fourier f gains only the unit-modulus character χ_{1…1}, so squared spectral measure equal. Its edge-loss count has outer term only (not missing-origin term), and same N_boundary/N→0. If U_R comprises nonzero words and is nonempty, f_U mean zero and preceding dual cutoff applies. If user reads “both full code” models, note rank-conditioned case below.

## 6. Prior-aware finite-mean and vanishing-mean phases

For any nonempty S with µ→0, E X_S=µ so P(X_S>0)≤µ→0; normalized Z→0 in probability because on X=0 its value −√(µ/(1−1/D))→0.

For balls or tails at fixed interior rare radius with µ→µ0∈(0,∞), elementary factorial moment argument suffices. This is already covered for lower tails by stronger Mergen prior. For any fixed k, a rank-r tuple of k distinct nonzero vectors in S has probability D^-r of inclusion. For r=k, count N_S^k(1+o(1)) because dependent lists are at most O_k(N_S^{k−1}) (choose basis labels inside S, finitely many binary relations). For r<k, some remaining vector must be a sum of s≥2 chosen independent basis vectors (not zero or one column, since all k vectors nonzero distinct). Ignoring independence when bounding assignments, pick r independent random choices from S, and require one such prescribed sum to lie in S. For lower interior γ<.5 each uniform S word has |x|/n→γ by geometric shell concentration (ratio bound). For upper interior γ>.5 same by reflection; each vector's normalized sign bias z→1−2γ in probability. Conditional on weights the XOR bias of s independent uniform radial words has mean product of biases and variance O_k(1/n), uniformly, as proved in binary radial Hellinger lemma. Hence normalized XOR bias converges in probability to (1−2γ)^s, whose absolute value strictly less than |1−2γ| because γ∈(0,1), γ≠.5. It is strictly outside required lower or upper tail. Thus P(sum∈S)→0, and each prescribed dependent rank-r chart count o(N_S^r), multiplied D^-r gives o(1) for bounded µ. Factorial moments (X)_k→µ0^k. Ordinary method of moments or factorial moment criterion yields Poisson convergence. N_S exponentially grows since finite positive µ, so counting asymptotics are valid. The same argument holds for individual shell at fixed rare radius, although that is not needed here and lower low-count cases prior. For γ=0 lower or γ=1 upper, log N_S=o(n) and λ>0 imply vanishing µ automatically (if subset nonempty).

The entropy-boundary range µ→∞ uses full binary shell argument as in §3, not this factorial moment argument, which would lack uniform bounds for growing expectation. Prior Mergen covers expected count O(n) below fixed small linear constant, so no novelty claim for that overlapping standard-normal law. For all exponentially large means the full Gaussian shape with Poisson-kernel variance is the novel central result.

## 7. Fixed dimension and exact escaped variance

Conditional on K full row rank, C uniform among (n−m)-dimensional subspaces. Failure probability ≤(2^m−1)2^-n→0 by union bound for a≠0 with K^Ta=0. For fixed dimension, let B=2^(n−m) and p=(B−1)/(Q−1). Each nonzero word inclusion has probability p. For distinct nonzero words (always independent over F2), joint probability p(B−2)/(Q−2). Thus

 E X_S=N_S p,   Var(X_S)=N_S p(1−p)(1−(N_S−1)/(Q−2)).

When N_S/Q→0, variance ratio to iid µ(1−1/D) tends one; normalized shift of means ≤C√(N_S D)/Q→0 uniformly N_S≤Q, since m/n<1. This validates weak law transfer via bounded observables and normalization change. It applies to lower γ<.5 and upper γ>.5, including rare means. When N_S≤(Q−1)/2, variance ratio merely bounded away from zero and infinity uniformly, which is sufficient to transfer zero weak limit.

Uniform fixed-dimension total nonzero codeword count B−1 deterministic, so X_B+X_U=B−1 exactly. The natural centered variables are negatives with equal variance whenever nonzero variance. At γ>.5 use upper tail law; when R=n tail is empty and both variances zero, excluded. At γ=.5 select whichever of B_R and U_R has smaller N_S≤(Q−1)/2. Each has iid zero weak limit from §5, so selected variable tends zero (both possible choices, take subsequences if necessary), weak transfer via bounded variance ratio and vanishing center shift. Negative complement preserves zero limit. Thus fixed rank central-half variance escape is not merely rare row-rank failure.

Finally for any unit-variance standardized Z_n with weak limit V above (Gaussian including zero, or standardized Poisson), for fixed threshold L>0 outside atoms of |V|,

 E min(Z_n²,L²)→E min(V²,L²), P(|Z_n|>L)→P(|V|>L).

Because E Z_n²=1 exactly, E Z_n² 1_{|Z_n|>L}=1−E min(Z_n²,L²)+L²P(|Z_n|>L). Let L→∞ through continuity points; integrability of V² gives limit 1−E V² since L²P(|V|>L)→0. Monotonicity in L then gives same iterated limsup/liminf over unrestricted L. This proves escape exactly and second-moment UI iff E V²=1 without transferring unbounded moments under matrix-rank conditioning.

## 8. Direct current priority gate

In addition to binary shell base gate and direct Mergen prior above, WRS live 13,646 papers searched Hamming ball count (six unrelated), Hamming ball Gaussian (0), random code weight count (three unrelated), weight enumerator Gaussian (one unrelated), cumulative weight distribution (18 unrelated), 2606.24471 (0), gilbert-varshamov-stopped-sieve (0). Diderot live326 Hamming ball, random linear code, Krawtchouk, 2606.24471 zero, weight enumerator only unrelated optimal locally repairable code multiplicity paper. Conventional focused searches for exact cumulative random-code CLT, Hamming-ball variance escape and Krawtchouk Gaussian found primary LM/Samorodnitsky, current Mosheiff discrepancy, Hao et al minimum-distance, Mergen marked process, and unrelated random coding channel scaling. Direct Mergen abstract December17 2026 updated Dec19/25, citation and scope explicitly stated in §2. Bounded priority search only, no absolute novelty claim. The lower-ball moderate expected hit regime is prior-derived when covered by Mergen. No external peer review or Lean claim for this analytic theorem.