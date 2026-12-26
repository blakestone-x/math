# Grebenkov bounded-domain fixed-stock late depletion: exact square-root logarithmic correction and conditional allocation

**Status:** Independent internal mathematical audits passed. External expert review and priority remain provisional. Frozen pre-publication proof SHA256: `a71aa86336253e4d857f04bc7a1683c9ea1eea50849b61984b50e9c38771810f`. Only whole or separated smooth stock boundary components; no pointwise density, junctions, or arbitrary partial stock for long-time asymptotic.


Independent internal mathematical audits passed, 2026-12-26. D. S. Grebenkov, Depletion of resources by a population of diffusing species, PRE105,054402 (2022), arXiv2205.02449 https://arxiv.org/pdf/2205.02449, §II.C Eq27 gives the fixed-reactivity ground eigenmode and §III(ii) PDF p6 explicitly leaves the long-time depletion distribution in bounded regions dependent on subtle ground eigenmode analysis. We answer the logarithmic late-survival law, and every fixed-duration late crossing interval, for smooth bounded domains with stock on the whole boundary or on a nonempty union of entire connected boundary components (no mixed-condition junctions). This is a distinct long-time companion to the short-time phase law, not a claim of new Robin eigenvalue perturbation theory or pointwise density prefactor. Source primarily asks the density U_N, so this is a logarithmic distribution-level answer and leaves pointwise density asymptotic open. Direct source-ID repo search 2205.02449 returned no indexed entries; root confirmed no duplicate long-time lane, three earlier short-time notes separate. Same-author/direct prior search on fixed-local-time long-time bounded asymptotics found Grebenkov 1909.07677 typical local time/DTN, 2022 small-target approximation, 2026 time-dependent reactivity and the source, no matching fixed-threshold exact theorem. Robin first-order asymptotics known, notably Ognibene arXiv2407.19505, CPDE50(9)1174–1210 (2025), DOI10.1080/03605302.2025.2536098; we give simple smooth separated-boundary proof below to match geometry. Priority remains provisional, no independent expert acceptance.

## 1. Model and theorem

For each i=1,...,N allow a bounded connected C∞ domain Ω_i of R^{d_i}, including intervals, with compact smooth boundary, and Γ_i a nonempty union of entire connected boundary components. All particles are independently normally reflected Brownian motions, generator D_i Δ with D_i>0, fixed start x_i∈closure Ω_i. Same geometry and Γ across species is the source subclass. Normalize regulator scalar local time L_i(t)=∫_0^t 1_{Γ_i}(X_i(s)) dL_i^{total}(s) where inward unit-normal push is n(X)dL^{total}, same length normalization as source. Fix ℓ>0 and write T_ℓ=inf{t:Σ L_i(t)>ℓ}. Let λ_i be principal eigenvalue of −Δ with Dirichlet on Γ_i and Neumann on the other boundary components, and φ_i its strictly positive-in-interior L² normalized ground eigenfunction. Define
a_i=∫_{Γ_i}(∂_ν φ_i)^2 dS>0, A_i=D_i a_i, A=Σ A_i, Λ=Σ D_i λ_i,
where ν is outward normal and endpoints in d=1 carry counting surface measure.

Then as t→∞,
log P(Σ L_i(t)≤ℓ) = −Λ t+2√(Aℓ t)+o(√t),
and the same for strict < and P(T_ℓ>t). Uniform in starts on the compact closures. In particular for identical domain/stock/diffusivity these coefficients are N D λ and 2√(N D a ℓ), respectively. The late-survival minus-linear correction is positive and has order exactly √t, not a pure exponential with a polynomial prefactor. For every fixed h>0, the same formula holds for log P(t<T_ℓ≤t+h).

Moreover conditional on ΣL_i(t)≤ℓ, or <ℓ, or T_ℓ>t,
(L_i(t))_i → (ℓ A_i/A)_i
in probability. Every particle contributes a deterministic positive share of the exceptionally small remaining consumption; deviations have conditional probabilities ≤exp(−c√t+o(√t)) for fixed positive deviation size. No local-time fluctuation CLT, pointwise crossing density U_N(t), moving thresholds, growing N or mixed-interface expansion is claimed.

## 2. Spectral input with explicit smooth mixed boundary compatibility

Suppress i. Write Ω smooth bounded connected, Γ as above. λ>0 simple, φ positive in interior, −Δφ=λφ, φ=0 on Γ, ∂νφ=0 elsewhere, ∫φ²=1. Classical compact elliptic spectral theory and maximum principle/Hopf lemma apply: since Γ nonempty and smooth, ∂νφ≠0 (indeed negative) there, hence a=∫Γ(∂νφ)^2>0. No Dirichlet–Neumann junctions since boundary components compact and separated; all functions in following elliptic problems smooth up to boundary. The Robin form is
Q_q[u]=∫Ω|∇u|²+q∫Γ |u|², domain H¹(Ω),
associated with ∂νu+q u=0 on Γ and Neumann else. Let λ(q),φ_q its ground eigenvalue and positive L²-normalized eigenfunction. As q↑∞, λ_j(q)↑λ_j^mixed for each fixed j: upper by min-max using trace zero on Γ; lower by compactness of H¹ and trace plus q∫Γ u² bound for first j normalized eigenvectors, or monotone closed form convergence with compact embedding. The compactness argument gives λ_j limit and λ(q)→λ, φ_q→φ in L² by positivity and simplicity; λ₂(q) stays uniformly separated above λ for large q. Explicitly any subsequence of the first j orthonormal eigenvectors has weak H¹ and strong L² subsequential limits with trace zero on Γ, still orthonormal; energy of each linear combination no greater than liminf of its Q_q, yielding lower bound by min–max. Thus no new resolvent convergence theorem is needed.

Known Ognibene whole-boundary expansion is λ(q)=λ−a/q+O(q^-2) for this regularity. Here one can verify and also cover separated mixed boundaries by quasimode. Solve smooth mixed inhomogeneous spectral equation
(−Δ−λ)w=−a φ, w|Γ=−∂νφ, ∂νw=0 on ∂Ω\Γ.
Solvability via lifting w0 smooth with same boundary data and applying the Fredholm alternative on the orthogonal complement of φ. Green's identity gives exactly
∫Ω φ(−Δ−λ)w0=∫Γ w0∂νφ=−a,
so forcing −aφ−(−Δ−λ)w0 orthogonal to φ. Choose any such smooth w (additive multiple of φ irrelevant). Choose smooth v with v|Γ=−∂νw, ∂νv=0 on entire ∂Ω, by collar extension constant along normals near Γ and cut off inside, zero near other components. Now u_q=φ+w/q+v/q² lies exactly in the Robin operator domain: on Γ
∂νu_q+q u_q=∂νφ+w+(∂νw+v)/q+∂νv/q²=0;
Neumann elsewhere also exact. Its norm tends1 and
(−Δ−(λ−a/q))u_q=q^-2[(−Δ−λ)v+a w]+q^-3 a v.
Hence spectral theorem ensures an actual eigenvalue within O(q^-2) of λ−a/q. Since λ₂(q) stays away and only one ground eigenvalue near λ, this is λ(q):
λ(q)=λ−a/q+O(q^-2).
This proves the needed exact expansion without analyticity or derivative bounds. It matches classical full Dirichlet expansion; novelty not claimed for that spectral identity.

## 3. Uniform point-start Laplace transform estimate

Let K_q(t) be the positive semigroup generated by DΔ on Robin/Neumann boundary. The (standard) local-time Feynman–Kac formula is
M_t(q;x)=E_x exp(−qL(t))=(K_q(t)1)(x).
Check normalization by Itô on e^{-qL(s)} f(X_s): boundary derivative n·∇f−q f on Γ, zero iff ∂ν f+q f=0; Neumann elsewhere. Thus q (not Dq) is Robin inverse-length parameter. This follows equally from source's exponential threshold model Eq9–10. For all sufficiently large q≥1 and t≥1, there are uniform positive constants c,C (independent of q,t,x) such that
(c/q)e^(−Dλ(q)t) ≤ M_t(q;x) ≤ C e^(−Dλ(q)t).

Upper: K_q positivity and local-time FK domination by Neumann K_0. At any fixed initial unit time, sup_{x∈closureΩ} L²→point norm of K_q(1) ≤ corresponding uniform Neumann heat kernel bound. Apply to K_q(t−1)1 with ||K_q(t−1)||₂→₂=e^(−Dλ(q)(t−1)), and bounded λ(q)≤λ. Same heat kernel domination and eigenfunction property imply ||φ_q||∞≤C from L² normalization. Lower: K_q(t)1≥K_q(t)(φ_q/||φ_q||∞)=e^(−Dλ(q)t) φ_q(x)/||φ_q||∞. It remains to lower bound φ_q uniformly ≳q^-1 at boundary starts, where φ vanishes.

Interior local elliptic estimates with λ(q) bounded and φ_q→φ in L² give uniform convergence on every compact subset in Ω (bootstrap local H^s, Sobolev compact embedding, uniqueness of limit). Hence on Ω outside a thin open boundary collar and on its inner surface, φ_q≥c0>0 for q large. Signed inward distance s smooth on collar 0≤s≤s0, ||Δs||∞ finite, |∇s|=1. Choose K>||Δs||∞ and set f_q(s)=q^-1+(e^{Ks}−1)/K, with Δf_q=(K+Δs)e^{Ks}≥0. At outer collar boundary ∂ν f_q=−1; ∂ν f_q+q f_q=0 on Γ and ∂ν f_q≤0 elsewhere. On inner collar level f_q uniformly bounded q≥1, so choose constant c'>0 so φ_q−c'f_q≥0 there. On collar −Δ(φ_q−c'f_q)=λ(q)φ_q+c'Δf_q≥0 and its Robin/Neumann boundary derivative plus coefficient times itself is nonnegative. Testing with its negative part proves it nonnegative: Green weak inequality for w≥ supersolution, test w_- gives −∫|∇w_-|²−q∫Γ w_-²≥0, zero inner trace, so w_-=0. Thus φ_q≥c'/q throughout collar. Together with compact interior lower yields bound uniformly for all starts. Works also on multiple disjoint collar components, intervals, and Neumann-only outer components. No presumed uniform derivative convergence needed.

Consequently for every fixed s>0,
log M_t(s√t;x)=−Dλ t+(Da/s)√t+O(log t),
with constants uniform in x and uniformly in s on compact positive intervals. For joint independent local times Y_i=L_i(t), M_t(q_1,...,q_N)=∏ M_{i,t}(q_i;x_i), and
log M_t(s_1√t,...,s_N√t)=−Λ t+√t Σ A_i/s_i+O(log t).
All ordinary t→∞ limits below follow solely from these real-positive Laplace estimates. No unjustified complex contour inversion.

## 4. Exact scaled tilt and late survival

Let v=√t. Tilt the probability measure of vector Y=(Y_i)_i by
dQ_{s,t}/dP=exp(−s v ΣY_i)/M_t(sv,...,sv), s>0.
Under Q_{s,t}, each Y_i concentrates exponentially (speed v) about A_i/s². Indeed for small ε>0 and 0<r<s,
Q(Y_i≥A_i/s²+ε) ≤ exp(−rv(A_i/s²+ε)) M_t(sv,...,(s−r)v,...)/M_t(sv,...,sv).
Divide log by v; limsup ≤ −r(A_i/s²+ε)+A_i/(s−r)−A_i/s, negative for sufficiently small r because derivative at zero −ε. Similarly for lower deviation Y_i≤A_i/s²−ε, use parameter s+r and exp(+rv(A_i/s²−ε)), coefficient r(A_i/s²−ε)+A_i/(s+r)−A_i/s, again derivative −ε. If threshold negative event empty. A finite union bound gives vector concentration and quantitative exponential error. This proof is uniform starts and requires no differentiation of the eigenvalue expansion.

For survival upper, Markov exponential estimate at common q=sv:
P(ΣY_i≤ℓ) ≤ exp(svℓ)M_t(sv,...,sv).
Choose s*=√(A/ℓ), minimizing sℓ+A/s=2√(Aℓ), to get limsup (log P+Λt)/v≤2√(Aℓ).
For lower choose any 0<u<ℓ and s=√(A/u); tilt then ΣY_i→u in probability. Choose ε∈(0,min(u,ℓ−u)); event E={u−ε≤ΣY_i≤u+ε} has Q probability→1 and is inside strict survival. By inverse density,
P(ΣY_i<ℓ)≥M_t(sv,...,sv) exp(sv(u−ε)) Q(E).
Thus liminf≥A/s+s(u−ε)=2√(Au)−sε; let ε↓0 then u↑ℓ. Both strict and weak survive probabilities share exact logarithmic correction. Since sum L continuous nondecreasing, {ΣY_i<ℓ}⊂{T_ℓ>t}⊂{ΣY_i≤ℓ}; same limit even without ruling out positive-threshold atoms.

For conditional allocation take s=s*. For any fixed deviation event B={max_i|Y_i−ℓ A_i/A|>ε}, the above tilt bound Q(B)≤exp(−c v+o(v)). Undo tilt on ΣY_i≤ℓ gives P(B,ΣY_i≤ℓ)≤M_t(s*v)exp(s*vℓ) Q(B). Divide by survival probability, whose log differs from log M+s*vℓ only by o(v). Result ≤exp(−c v+o(v)); same for strict or T_ℓ>t by sandwich and same denominator. All allocations positive since each a_i,D_i positive.

## 5. Fixed late crossing interval

Fix h>0. There is a uniform c_h>0 such that for every current particle location x in closure of (say) Ω_1, it has probability ≥c_h to accumulate stock local time >ℓ over the next interval h. A direct proof uses prior deterministic Skorokhod continuity from the short-time partial-boundary companion: for each x choose a finite rectifiable path in closure to z∈Γ_1, followed by fixed stationary outward drive accumulating ℓ+1 at z during h (same controlled path construction as short-time proof). Since Γ is union of boundary components, stock is relatively open and the integrated regulator mass lower semicontinuous under uniform driver perturbation there. Brownian law has positive support probability in every uniform neighborhood of this deterministic drive displacement (Cameron–Martin for chosen piecewise AC finite-action path, standard BM small-ball positivity). Joint driver continuity includes initial point, so same neighborhood of increments works for all x' near x; compact closure finite subcover gives positive uniform minimum. No strong lower bounds in h required. Markov property and independent particles now yield
c_h P(Σ_i L_i(t)<ℓ) ≤ P(t<T_ℓ≤t+h) ≤ P(Σ_i L_i(t)≤ℓ).
On the left, continuity ensures T_ℓ>t while additional consumption by one particle >ℓ forces T_ℓ≤t+h. Thus same two logarithmic terms for every fixed h. Do not infer pointwise density by dividing by h or differentiating; all statements about survival and fixed-width interval probabilities are exact with stated precision.

## 6. Consequences and limitations

For interval (0,L), both endpoints stock, normalized φ=√(2/L)sin(π x/L), λ=π²/L², a=4π²/L³. Thus identical species log survival =−N D π² t/L²+4π√(N D ℓ t/L³)+o(√t), explicit check. One endpoint stock, other Neumann, φ=√(2/L)sin(π x/(2L)), λ=π²/(4L²), a=π²/(2L³), giving −N D π²t/(4L²)+2π√(N D ℓ t/(2L³))+o(√t). Full ball can compute constant by Rellich: ∫∂Ω (x·ν)(∂νφ)^2=2λ, hence for ball radius R, a=2λ/R. Classical identity not novel.

Compared with early depletion active subsets, conditioned late survival makes all particles share consumption in proportion to normal flux-square geometric coefficients. Late exponential leading rate is the Dirichlet/mixed eigenvalue sum even when ℓ>0, and the finite positive stock increases survival through the √t correction. No claim for partial open patches with mixed interface singularities where normal derivative may fail L² and Robin asymptotic can differ. No density or exact polynomial prefactor, large-N scaling, drifting domains, measurement or hardware results. Standard spectral/FK/Schilder tools credited. 
