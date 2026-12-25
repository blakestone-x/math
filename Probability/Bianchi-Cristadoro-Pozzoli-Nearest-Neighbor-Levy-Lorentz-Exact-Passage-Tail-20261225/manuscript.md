# Exact first-passage tail in the nearest-neighbor Lévy–Lorentz gas: the normal-control boundary, all standard scenery regimes

Internally independently audited mathematical result, 25 December 2026. Geometry2 and Predual2 cold mathematical audits passed. Exact independently audited original source 19,013B SHA256 1c7fa13eb050f0a4ec1f635e3bca9079c66fd5b2614248d3026fef79486f4956. Independent receipts: Bianchi-Cristadoro-Pozzoli-Nearest-Neighbor-Levy-Lorentz-Gamma-Constant-Independent-Cold-Audit-Geometry-20261225.md (6,803B) and Bianchi-Cristadoro-Pozzoli-Nearest-Neighbor-Levy-Lorentz-Gas-Exact-Passage-Tails-Independent-Cold-Audit-Predual2-20261225.md (5,104B). Audited v2 (19,644B SHA256 92f287780e9b248f745aed0aaabdcd5ec0ee46c49084e7ba8fcb534f3be87218) changed only review metadata. This v3 adds an earlier primary-version scope clarification in Sections 1 and 7; all mathematical arguments and statements remain identical. No external expert review, no Lean formal verification, and priority provisional. Distinct complement to Bianchi–Cristadoro–Pozzoli, not a claim to solve all heavy-jump-control regimes.

## 1. Source and statement

Alessandra Bianchi, Giampaolo Cristadoro and Gaia Pozzoli, *Ladder costs for random walks in Lévy random media*, Stochastic Processes Appl.188 (2025),104666, DOI10.1016/j.spa.2025.104666, arXiv:2206.02271v2 (13 April 2025), study a symmetric control walk with stable-domain index β∈(0,2) (Assumption a1, §2.2). Their Theorem2.2 leaves a gap between heavy-scene first-ladder cost tail exponents in some recurrent heavy-jump regimes. They explicitly identify the classical nearest-neighbor Lévy–Lorentz gas as the simple symmetric control case (§2.4, equation (2.13)), outside β∈(0,2); its continuous first crossing time is the ladder length minus ladder height, (2.14)–(2.15). Their earlier arXiv:2206.02271v1, Sections 3.3.2–3.3.3 pp.21–22, explicitly included β=2 and already proved the finite-mean scenery exponent x^{-1/2} for ladder length and first crossing when β∈(1,2], with unspecified constants. Its heavy-scenery exponent bounds likewise included β=2. This is essential prior: the finite-mean exponent is not new; here its exact prefactor for simple symmetric control is computed, the index-one scenery boundary is treated sharply, and the heavy-scenery exponent gap at β=2 is closed with an exact coefficient. We resolve this precise nearest-neighbor normal-control boundary, not their full β<2 exponent gap. The exact nearest-neighbor result distinguishes the fixed random environment, averaged over environment and path, from an averaged nonhomogeneous Markov approximation.

Let S be simple symmetric nearest-neighbor random walk on Z starting at 0. Independently take iid strictly positive finite edge lengths ζ_j, j∈Z, between points ω_{j-1},ω_j, with ω_0=0. The discrete position is Y_n=ω_{S_n}. Let T=inf{n≥1:S_n=1} (a.s. finite), L=∑_{r=1}^T |Y_r−Y_{r-1}|. Thus Y_T=ζ_1. Let V=L−ζ_1, the first-crossing time of (0,∞) for the physically interpolated path at speed one, exactly in source (2.15). The annealed distribution integrates the environment and walk. Let φ(s)=E e^{-sζ_1}. 

**Theorem.** Both V and L have the following common exact tail equivalences.
* If μ=Eζ_1∈(0,∞), then P(V>x)∼P(L>x)∼sqrt(2μ/π)x^{-1/2}.
* If 1−φ(s)∼c s log(1/s) as s↓0 with c>0 (the usual positive index-one infinite-mean normal-domain boundary, e.g. P(ζ>x)∼c/x), then P(V>x)∼P(L>x)∼sqrt(c/π) sqrt(log x/x).
* If 1−φ(s)∼c s^γ, c>0, 0<γ<1, put ν=1/(1+γ), ρ=1−ν=γ/(1+γ). Then
    P(V>x)∼P(L>x)∼K_γ x^{-ρ},
    K_γ = Γ(1−ν)/(ν Γ(ν)^2) · (2^γ c)^ν/(1+γ)^{2ν}.                 (1)
Equivalently, if P(ζ>x)∼a x^{-γ}, then c=a Γ(1−γ) by Karamata. The theorem makes no claim for arbitrary slowly varying scenery beyond the stated three regimes, quenched tails, or non-nearest-neighbor controls. It supplies a complete exact leading asymptotic in the original nearest-neighbor Lévy–Lorentz gas for the standard normal-domain powers.

We use the ordinary Brownian excursion local time normalization: e:[0,1]→R_+ is standard variance-one normalized Brownian excursion; L_e(t) its occupation density at level t so ∫_0∞ L_e(t)dt=1. Before evaluating the constant, the directly probabilistic formula is
    K_γ = Γ(1−ν)/(sqrtπ Γ(ν)) (2^γ c)^ν E[D_γ^ν],
    D_γ=∫_0∞ [(σ/2)L_e((σ/2)u)]^γ du, σ=√2.                         (2)
This expression and the evaluation (1) are derived separately below.

## 2. Exact critical branching representation

The negative-edge crossing counts before the first hit of +1 form one critical Galton–Watson generation process with independent offspring distribution P(K=k)=2^{-k-1}, k≥0. Set Z_0=1. At level 0, before the terminal upward step the number Z_1 of downward excursions from 0 to −1 is geometric on {0,1,...}: each visit to 0 chooses up or down fairly, and every negative excursion returns almost surely. Within each such excursion, before returning to the preceding level, the number of subexcursions from −1 to −2 has the same independent geometric law. Continue recursively. These are independent offspring counts across vertices by independent walk steps and the strong Markov property when an excursion returns. Equivalently encode the path before the final upward step by the contour traversal of a rooted ordered tree: downward steps create a child in visit order; each upward step before the final one returns to the parent. Each vertex has geometric offspring by the fair choices at that depth, and the unique tree/path bijection also directly gives the claimed independent product probability. Thus Z_j is the number of downward crossings from −(j−1) to −j for j≥1, and the same number of upward crossings. Let N=∑_{j≥0} Z_j be total progeny, finite a.s. The path duration in steps is 2N−1.

This geometric law has mean1, variance2. A particular ordered tree with n vertices has probability ∏_v 2^{−k_v−1}=2^{−(2n−1)}, since ∑k_v=n−1. There are Catalan C_{n−1} such trees. Hence P(N=n)=C_{n−1}2^{−(2n−1)}, n≥1, and Stirling gives
    p_n:=P(N=n)∼ (2√π)^{-1} n^{-3/2},
    p_n≤C n^{-3/2},  P(N>n)∼π^{-1/2} n^{-1/2}.                   (3)
The traversed positive edge has length ζ_1 once; every visited negative edge is traversed twice per downward crossing, so exactly
    V=2∑_{j≥1} Z_j ζ_{1−j},        L=V+ζ_1.                         (4)
Here the edge index 1−j corresponds to interval [−j,−j+1] on the control lattice. ζ_1 independent of V, and all scenery is independent of the tree. Therefore the conditional Laplace transform of V given the full tree is ∏_{j≥1} φ(2s Z_j), a finite product using φ(0)=1.

## 3. Conditioned tree scaling and uniform bounds

Condition on N=n. Let H be tree height and W width (maximum generation size, including root). Two prior standard results are used explicitly.

* Drmota–Gittenberger, *On the profile of random trees*, Random Struct. Algorithms10(4),421–451 (1997), DOI10.1002/(SICI)1098-2418(199707)10:4<421::AID-RSA2>3.0.CO;2-W, Theorem1.1 (direct PDF https://www.geometrie.tuwien.ac.at/bgitten/preprints/profile.pdf), proves normalized generation profile converges in C[0,∞) to Brownian excursion local time under a critical simply generated model whose weight generating function analytic around the critical solution τ. Here weights all1, generating function (1−t)^−1, τ=1/2, period1, variance σ²=2. Using their interpolated generation profile, n^-1/2 Z_{floor(u√n)} (linearly interpolated) converges weakly to (σ/2)L_e(σu/2).
* Addario-Berry–Devroye–Janson, *Sub-Gaussian tail bounds for the width and height of conditioned Galton–Watson trees*, Ann. Probab.41 (2013), DOI10.1214/12-AOP758, arXiv:1011.4121, Theorems1.1,1.2 and Corollary1.3, give all fixed positive moment bounds E[(H+1)^r|N=n]+E[W^r|N=n]≤C_r n^{r/2}.

For 0<γ<1, concavity gives
    S_γ:=∑_{j≥1}Z_j^γ≤(H+1)^{1−γ} n^γ,
    E[S_γ|N=n]≤C n^p,   p=(1+γ)/2.                                  (5)
The conditioned profile convergence and height tightness imply
    n^{-p} S_γ ⇒ D_γ.                                                (6)
Indeed on each bounded u-interval, linearly interpolated and step profiles differ by o_P(1) uniformly since weak tightness in C implies uniform small mesh oscillation; power γ continuous on nonnegative bounded sets. Then the step function integral equals the discrete power sum divided by n^p, up to root n^{-p}. Tail beyond a fixed u-bound is zero on H/√n below it; the heights are uniformly tight and the limiting excursion has a.s. compact support. This proves (6). By (5) and all height moments, D_γ has finite every positive moment (apply weak convergence plus truncation or Fatou); D_γ>0 a.s. since normalized occupation profile integrates one.

For the index-one boundary we also need the entropy estimate
    ∑_{j≥1} Z_j log Z_j /(n log n) → 1/2 in conditional probability, (7)
with 0 log0=0. The sum equals (n−1) log(n−1) minus the entropy of the generation masses weighted by n−1. Jensen gives lower bound (n−1)log((n−1)/(H+1)); upper bound (n−1)log W. Because H,W=O_P(√n), the bounds after division by n log n tend at least and at most 1/2 respectively (choose fixed tightness bounds then send n→∞). This argument does not need logarithmic integrability at zero.

## 4. Conditional Laplace transforms at the matching size scale

Let ψ(s)=1−φ(s). Because φ(s)→1, −log φ(s)∼ψ(s) as s↓0. The stated asymptotic equivalence is uniform on 0<s≤ε as ε→0. Define a positive scale B(s)→∞ by
    B(s)=s^{-1}  (finite mean),
    B(s)=[s log(1/s)]^{-1}  (index-one boundary),
    B(s)=s^{-γ/p} = s^{-2γ/(1+γ)} (0<γ<1).
For each case and every integer n=n(s) with n/B(s)→t∈(0,∞), we compute conditional F_s(n)=E[1−e^{-sV}|N=n].

* Finite mean: ψ(u)∼μu by monotone convergence of (1−e^{-uζ})/u. Since W=O_P(√n), max_j 2s Z_j=o_P(1). It follows by uniform asymptotic and ∑_{j≥1} Z_j=n−1 that ∑−logφ(2sZ_j)=2μ s(n−1)(1+o_P(1))→2μ t. Hence F_s(n)→1−e^{-2μt}.

* Index-one boundary: for n∼tB(s), even 2s n→0. Therefore
    ∑−logφ(2s Z_j) = (1+o(1)) 2cs [(n−1)log(1/(2s))−∑ Z_j log Z_j].
On n≥2, terms nonnegative for sufficiently small s. With log n/log(1/s)→1 and (7), the bracket asymptotic in probability is (n/2)log(1/s), hence exponent→c t. Thus F_s(n)→1−e^{-ct}. 

* Heavy γ<1: n∼tB(s), 2s n→0 since 2γ/(1+γ)<1. Thus ∑−logφ(2sZ_j)=(1+o(1)) c (2s)^γ S_γ. By (6) and s^γ B(s)^p=1, exponent ⇒2^γ c t^p D_γ. Bounded continuous exponential gives F_s(n)→E[1−exp(−2^γ c t^p D_γ)].

In each case the limit function f(t) continuous on (0,∞), by bounded convergence in the heavy case. The convergence is uniform over n/B(s) in a fixed compact [ε,M] in the sense sup_{ε≤n/B(s)≤M}|F_s(n)−f(n/B(s))|→0: failure produces a subsequence n(s) with ratio converging to t in that interval, contradicting the established sequential result.

We next bound small tree sizes independently of convergence. For numbers x_j∈[0,1], 1−∏x_j≤∑(1−x_j). Also ψ(u)≤C u for finite mean; ψ(u)≤C u(1+log^+(1/u)) for index one; ψ(u)≤C u^γ in heavy regime, for all u>0 by extending constants to large u where ψ≤1. Thus for small s>0 and n≥1:
    F_s(n)≤C (n/B(s))  (finite mean or index one),
    F_s(n)≤C (n/B(s))^p (heavy).
For index one, each nonzero Z_j≥1 so 1+log^+(1/(2sZ_j))≤C log(1/s), and sum Z_j≤n. For heavy, use (5). Of course F_s≤1.

## 5. Summing over all tree sizes, exact Tauberian constant

By (3), for fixed 0<ε<M, the restricted sum of p_n F_s(n) for εB(s)≤n≤M B(s), multiplied by B(s)^{1/2}, tends by uniform convergence and Riemann sums to
    (2√π)^−1 ∫_ε^M t^−3/2 f(t) dt.
At small n≤εB(s), if exponent bound p_* is 1 (finite mean/index one) or p>1/2 (heavy), then using p_n≤C n^-3/2 the rescaled error ≤C ε^{p_*−1/2}; this follows from ∑_{n≤k}n^{p_*−3/2}≤C k^{p_*−1/2} and includes n=1, where V=0. For n≥MB(s), rescaled mass ≤C M^-1/2. Consequently
    1−E e^{-sV} ∼ B(s)^−1/2 (2√π)^−1 ∫_0∞ t^-3/2 f(t) dt.           (8)
Finite μ integral is 2√π √(2μ); index-one integral is 2√π√c, by integration by parts. In heavy case, by Tonelli, with ν=1/(2p)=1/(1+γ), substitution u=(2^γ c D_γ)t^p shows
    ∫_0∞ t^-3/2 (1−e^{−a t^p}) dt = 2 Γ(1−ν) a^ν, a>0.
Indeed transformed integral is (1/p)a^ν ∫_0∞u^{-1−ν}(1−e^{-u})du, the last Γ(1−ν)/ν by integration by parts and pν=1/2. D_γ moments finite. Hence (8) becomes
    1−E e^{-sV} ∼ √(2μ)s^1/2  (finite);
    1−E e^{-sV} ∼ √c [s log(1/s)]^1/2  (index one);
    1−E e^{-sV} ∼ [Γ(1−ν)/√π] (2^γ c)^ν E[D_γ^ν] s^{γ/(1+γ)}
          (heavy).
By the monotone-tail Karamata Tauberian theorem, for 0<r<1 and c'>0, 1−E e^{-sV}~c' s^rℓ(1/s) implies P(V>x)~c'/Γ(1−r) x^{-r}ℓ(x), since (1−E e^{-sV})/s is Laplace transform of the decreasing tail. This yields asserted finite/index-one constants and heavy formula (2). For L=V+ζ_1 the Laplace transform factors and ψ(s)=o(1−E e^{-sV}) in every regime (exponents compare strictly, and at index one s log(1/s)=o(√{s log(1/s)})). Thus both tails share the same leading law. This establishes the theorem with the functional expression (2) independent of the next evaluation.

## 6. Closed Gamma evaluation of the local-time moment

We give this optional equivalent exact coefficient calculation using classical Ray–Knight and Bessel equations. All normalizations explicit, so no guessing Brownian excursion scale.

Let X_y be the local-time profile under positive Brownian excursion measure with variance-one Brownian motion and occupation-density normalization. The excursion Ray–Knight theorem says the push-forward by local times, up to a constant choice of excursion-measure normalization, is the canonical excursion measure of the Feller branching diffusion
    dX_y=2√X_y dB_y,     generator 2x d²/dx², absorbed at zero.
See the classical Ray–Knight excursion version, e.g. Lambert–Simatos–Zwart, *Scaling limits via excursion theory*, Ann. Appl. Probab.23(6)2357–2381, DOI10.1214/12-AAP904, proof of Theorem5.1 explicitly using pushforward by local times to the excursion measure of the corresponding Feller diffusion (their variance convention rescales the noise). Use canonical Feller excursion intensity ℕ normalized by ℕ(sup X>h)=1/h; equivalently its post-hit-h law is the Feller diffusion started at h and stopped at extinction, and intensity hitting h is 1/h. This is canonical from its critical natural-scale martingale: limit x^-1 P_x(hit h before0)=1/h. A fixed multiplicative normalization of Brownian excursion measure is immaterial, and will be calibrated by the total area below.

Let A_γ(X)=∫_0∞ X_y^γ dy, and for λ>0 let v_γ(x)=E_x exp(−λ A_γ(X)) for the Feller diffusion until extinction. Its ODE on x>0 is
    2x v''=λ x^γ v, or v''=(λ/2)x^{γ−1}v,
    v(0)=1, v bounded.                                               (9)
In fact the unique displayed bounded decaying positive solution is the Feynman–Kac transform: stop on [ε,M] and at finite time, apply Itô to exp(−λ∫X^γ)v(X). Remove M (probability reaching it before extinction ≤x/M by nonnegative martingale), and ε↓0 or finite-time bound↑∞; extinction finite a.s. for critical Feller diffusion (P_x(X_y>0)=1−exp[−x/(2y)]→0, standard Laplace formula or direct generator check), bounded v and v(0)=1 give equality.

Under ℕ, conditional after first hit of h is the diffusion started h; as h↓0, for each nontrivial continuous excursion the first hit tends to time zero and its subsequent integral increases to full A_γ. The hitting sets increase to all nontrivial excursions. Monotone convergence thus gives
    ℕ[1−exp(−λ A_γ)] = lim_{h↓0} [1−v_γ(h)]/h.               (10)
First verify normalization using γ=1, when v_1=e^{-√(λ/2)x}; hence ℕ[1−e^{-λ A_1}]=√(λ/2). Lévy transform uniqueness gives the A_1 intensity density t^-3/2/(2√(2π)) on t>0 (integrate 1−e^{-λt}). This area is Brownian excursion duration by occupation formula. Conditional on A_1=t, the original positive Brownian excursion is a normalized duration-one excursion stretched in time by t and in space by √t, independently scaled; this is the standard Brownian excursion scaling/disintegration of Itô's measure. The induced profile therefore has law √t L_e(y/√t), whence conditional A_γ law t^p J_γ, p=(1+γ)/2, J_γ=∫L_e(y)^γ dy. Thus the above calibrated lifetime density and Tonelli yield
    ℕ[1−e^{-λ A_γ}] = Γ(1−ν)/√(2π) λ^ν E[J_γ^ν],              (11)
using the same integral as §5, with ν=1/(1+γ).

To solve (9) for 0<γ<1, put p=(1+γ)/2, a=√(λ/2)/(1+γ), ν=1/(1+γ)∈(1/2,1). Direct substitution x^{1/2}k(2a x^p) into (9) yields modified Bessel equation z²k''+zk'−(z²+ν²)k=0. The decaying solution normalized to 1 at zero is
    v_γ(x) = [2a^ν/Γ(ν)] √x K_ν(2a x^p).
The standard modified Bessel expansions for noninteger ν, 0<ν<1, give
    K_ν(z) = (Γ(ν)/2)(z/2)^−ν(1+O(z²))
           + (Γ(−ν)/2)(z/2)^ν(1+O(z²)) as z↓0.
Thus v_γ(x)=1+[Γ(−ν)/Γ(ν)] a^{2ν}x+o(x), since 2p=1+γ>1. Positivity and exponential decay at +∞ are standard K_ν properties, so the verification above applies. Inserting linear coefficient into (10), using Γ(−ν)=−Γ(1−ν)/ν, gives
    ℕ[1−e^{-λ A_γ}] = Γ(1−ν)/(νΓ(ν)) · (λ/2)^ν/(1+γ)^{2ν}.
Comparing with (11) yields E[J_γ^ν]=√(2π)/(νΓ(ν)) · 2^{-ν}/(1+γ)^{2ν}. The profile scale in §3 gives D_γ=(σ/2)^{γ−1} J_γ, σ=√2. Since (1+γ)ν=1, we obtain
    E[D_γ^ν] = √π/[ν Γ(ν)(1+γ)^{2ν}].
Substitute into (2) to conclude the closed Gamma formula (1).

## 7. Prior and independent verification scope

Exact primary BCP arXiv:2206.02271v2 §2.2 Assumption a1 excludes β=2, §2.4 discusses physical Lévy–Lorentz gas first-passage relation (2.15). Their earlier arXiv:2206.02271v1 §3.3.2 pp.21–22 (finite-mean ladder length) and §3.3.3 p.22 (finite-mean continuous crossing) already covered β∈(1,2], including β=2, with tail K x^{-1/2} (or same-power bounds) without this exact nearest-neighbor prefactor. Their v1 heavy-scenery bounds explicitly included β=2. We directly checked both versions and credit those earlier finite-mean exponent and heavy bounds. The exact constants and missing heavy exponent for nearest-neighbor control are the distinct results; their heavy-jump exponent gap for β<2 is not resolved by this normal-control result. The critical GW contour and Catalan law, conditioned tree-profile convergence and height bounds, Ray–Knight/Feller excursion measure identification, Brownian scaling, Bessel solution and Karamata theorem are established mathematical machinery, credited explicitly. We claim the combination for exact fixed-medium annealed first-crossing and first ladder length tail through the three regimes, not novelty of any general tool.

Closest related physics: Radice–Onofri–Artuso–Pozzoli, *Statistics of occupation times and connection to local properties of nonhomogeneous random walks*, arXiv:2001.10736v1, directly viewed PDF pp.6,10 equations (49),(53),(54), Fig8, gives superdiffusive exponent α/(1+α) for the **averaged Lévy–Lorentz gas model** using a nonhomogeneous transition process, not this original fixed iid edge environment and not this exact prefactor. This exponent itself thus has a related precedent. Bianchi–Cristadoro–Lenci–Ligabò and other Lévy–Lorentz gas work establish typical scaling limits, not sufficient for the rare first ladder tail at fixed starting scatterer. Vezzani–Burioni *Fast rare events in exit times distributions of jump processes*, arXiv:2309.16227v2, Phys Rev Lett132 (2024)187101, address fast rare exit at a distant opposite boundary, distinct from long-time first crossing of the origin here. Conventional searches for BCP title and nearest-neighbor heavy-scene first-passage exact tail found those works and related Lévy walks, not this exact theorem. Direct WRS full index across12,635 docs gave zero pages for source identifier 2206.02271, author triple Bianchi Cristadoro Pozzoli, ladder length Lévy random medium, ladder length Galton Watson scenery and ladder costs Levi scenery. EvidencePress cached full catalog454 no source/title/author or related Lévy–Lorentz hit. Direct Hexagon queries Bianchi Cristadoro Pozzoli, ladder costs Levy, Levy Lorentz first passage each returned 0 works. Further priority screening provisional: no external review, no Lean proof. 
