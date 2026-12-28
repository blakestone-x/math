# Degenerate reversible interacting particle systems in two dimensions: finite-energy Gibbs reference, all recurrent ensembles and no time-periodic orbit

Companion to the [stationary KCM theorem](Stationary-Reversibility.md). Two internal mathematical/source audits passed. Arbitrarily degenerate finite-range rates and finite-energy reference probabilities; every invariant law-space ensemble supported on reversible stationary laws, no nonconstant periodic law orbits, and time-average attraction. No pointwise convergence or arbitrary Gibbs-component identification. Historical priority and external review remain provisional.

## Primary prior and scope
Martinelli–Shapira–Toninelli arXiv:2510.20461v1, §2.1 Remark2.16, explicitly d2 KCM entropy boundary log-loss. Jahnel–Köppl, *On the long-time behaviour of reversible interacting particle systems in one and two dimensions*, arXiv:2303.10640v2 (June6 2025), Prob. Math. Phys.6 (2025)479–503 DOI10.2140/pmp.2025.6.479, https://arxiv.org/html/2303.10640v2 . Direct §3.1 R3 requires all rates uniformly bounded away from zero (HTML lines217–221); their main theorem under R1–R4/S1–S3 has stronger attractor property, excludes periodic orbit and identifies all Gibbs laws. Our contribution is finite-range *arbitrarily degenerate* rates, for which Gibbs-identification is generally false (absorbing states), with law-space recurrence exclusion and time-average attraction. Prior Holley, *Free energy in a Markovian model of a lattice spin system*, CMP23 (1971)87–99 DOI10.1007/BF01877751 and Liggett classical entropy argument are credited. Jahnel–Köppl AAP33 (2023)4570–4607 DOI10.1214/22-AAP1926 treats translation-invariant laws and mild degeneracy, not unrestricted stationary law with arbitrary zeros; check its exact assumptions for priority if needed. Their later no-periodic paper on irreversible systems AHP2025 is distinct. Conventional indexed queries for degenerate/vanishing rates d2 reversibility yielded these adjacent results and original KCM source, no exact arbitrary-zero theorem. Direct specialty gate pending. Do not claim first d2 reversibility under positive rates.

## 1. Theorem
Let S be finite alphabet and Ω=S^{Z^d}, d≤2. Consider arbitrary nonhomogeneous single-site spin transition rates bounded uniformly above, depending on fixed-radius r neighborhood, generating usual Feller interacting particle system with semigroup P_t. Suppose there exists a reference reversible law π such that all finite cylinders have positive π mass and there is a finite constant Cπ for ratio of π masses of any two cylinder configurations differing at one site, uniform in finite region, site and patterns. This finite-energy assumption holds for any finite-alphabet finite-range Gibbs measure with uniformly bounded local energy differences (or uniformly nonnull one-site specification): condition on outside of one site and average its conditional odds over remaining coordinates. No uniqueness or translation invariance of reference π required.

A continuous law-space flow T_t on compact metric space M1(Ω) is defined by T_t(ν)=νP_t. Let R be set of reversible probability laws (hence stationary). Then:
(i) every stationary ν belongs to R;
(ii) every probability ensemble ℚ on M1(Ω) invariant under all T_t is supported on R;
(iii) every time-periodic orbit ν_t is constant in R;
(iv) for arbitrary ν0, the empirical law-space occupation distribution (1/T)∫_0^T δ_{ν0P_t}dt has all weak subsequential limits supported on R; hence for any open neighborhood U⊃R, fraction of time ν0P_t outside U tends to zero.
No claim that all subsequential pointwise time limits are reversible, or that ν0P_t converges. More generally all weak limit empirical ensembles (time averages) supported on R. Works on bounded-degree graph with nested finite exhaustion whose boundary anchor sets enter the next interior and satisfy Σ reciprocal boundary cardinality=∞; no graph growth assumption beyond this. State lattice theorem as main.

## 2. Exact finite entropy derivative without support assumption
For finite Λ, site x, unordered ζ,ζ' differing at x, define directed projected flux J_Λ^ν(ζ,ζ') as in parent. Always ≤C0 ν_Λ(ζ). Reversibility of π gives, for x whose full radius-r neighborhood inside Λ, pointwise π_Λ(ζ) c(ζ→ζ')=π_Λ(ζ') c(ζ'→ζ), obtained by local detailed balance under π (generator symmetry tested on disjoint cylinder indicators differing at x). In particular both directions of a present edge are positive. Thus for f=ν_Λ/π_Λ,
J−J'=k(ζ,ζ')(f(ζ)−f(ζ')), k=π_Λ(ζ)c(ζ→ζ')≥0.
Use ε>0 regularized relative entropy
F_{Λ,ε}(ν)=Σ_ζ π_Λ(ζ)(f(ζ)+ε)log(f(ζ)+ε).
This is bounded continuous on law space; along each trajectory its derivative exists and is bounded uniformly in ν for each fixed Λ,ε:
(d/dt)F_{Λ,ε}(ν_t)
=Σ_{x∈Λ} Σ_{pairs} (J−J') [log(f(ζ')+ε)−log(f(ζ)+ε)].
Indeed finite cylinder probabilities are continuously differentiable by local bounded generator and Feller property; +1 in derivative cancels via probability conservation. No zero log issue.

For interior x define D_{Λ,ε}^ν(x)=Σ_{pairs} k(f−f') log((f+ε)/(f'+ε))≥0. It increases as ε↓0 to D_Λ^ν(x)=Σ(J−J')log(J/J') in extended sense. If k=0 term zero; if one f zero and other positive, limit infinity. Interior contribution exactly −D_{Λ,ε}^ν(x). For arbitrary x (including boundary) define D_Λ as extended directed entropy without requiring rates local to Λ; it is nonnegative and marginal-monotone D_Λ≤D_Λ' by log-sum as parent.

For a boundary entropy contribution H_{Λ,ε}^ν(x), retain positive terms and orient f_H>f_L. Let A=J_HL and B=J_LH. A positive contribution requires B>A, hence f_L>0 (B≤C0 ν_L). Also A+B≤2C0 ν_L. The regularized logarithm difference log((f_H+ε)/(f_L+ε))≤log(f_H/f_L). Since π cylinder neighbor ratio≤Cπ, we have
Σ_positive (A+B) [log((f_H+ε)/(f_L+ε))]^2
≤ Σ_positive 2 C0 π_L f_L log²(f_H/f_L)≤C Σ_positive ν_H≤C'
uniformly (each high configuration incident to ≤|S|−1 pairs at x). Cauchy and elementary convexity of logarithm give
H_{Λ,ε}^ν(x) ≤ C sqrt(D_Λ^ν(x)),   H_{Λ,ε}^ν(x) ≤ C.
Both valid if D infinite (first trivial), second uses Σ(A+B)≤C. This is the key degeneracy-safe estimate, no need uniform positive ν mass at any time, no rate lower bound.

## 3. Decay recurrence averaged over invariant ensemble
Let ℚ be invariant under T_t. For each fixed Λ,ε, differentiating the constant ∫F_{Λ,ε}(T_tν)dℚ(ν) at t=0 is valid by bounded derivatives; obtain
∫ Σ_{x∈I_Λ} D_{Λ,ε}^ν(x) dℚ = ∫ Σ_{x∈∂_Λ} H_{Λ,ε}^ν(x)dℚ.
Uniform boundary upper bound yields finite ∫Σ_{I}D_Λ after monotone convergence ε↓0, bounded by C|∂Λ|. Use nested Λ_k=[−kr,kr]^d, I_k=Λ_{k−1}, ∂_k=Λ_k\Λ_{k−1}; r≥1. Let a_k=∫Σ_{I_k}D_{Λ_k}^ν(x)dℚ. Then a_k≤C|∂_k|≤Ck, nondecreasing by log-sum. For boundary term use larger D, finite ensemble integral because ∂_k⊂I_{k+1}; Cauchy over both ν~ℚ and sites gives
∫Σ∂ H_{Λ_k,ε}^ν≤C sqrt(|∂_k| ∫Σ∂ D_{Λ_{k+1}}^ν)≤C sqrt(|∂_k|(a_{k+1}−a_k)).
Let ε↓0 on interior. a_k²≤C' k(a_{k+1}−a_k). If any positive, reciprocal decrement ≥1/(C'k+a_k)≥c/k, contradiction by divergent harmonic sum. Hence a_k=0 all k. Countably many boxes/sites and nonnegative D imply ℚ-almost every ν has every interior D_Λ_k^ν(x)=0, so every pair flux equal in all those boxes. Sum to any finite local cylinder balance. By finite-range generator symmetry and frozen-exterior finite-volume reversible approximation (parent detailed argument), ν stationary reversible. This proves (ii); (i) take ℚ=δ_ν for stationary ν.

## 4. Periodic and time-average consequences
R is closed in M1(Ω): local balance is countable conjunction of zero continuous linear functionals of ν, with bounded local rates; equivalence to reversible law established above by finite-volume approximation. If orbit T_tν0 periodic of period P, ensemble ℚ=(1/P)∫_0^P δ_{T_tν0}dt invariant hence supported on R. Continuity t→T_tν0 and closed R imply every phase lies in R (otherwise neighborhood of nonreversible phase has positive time mass outside); each ν in R stationary, so orbit constant. (This includes nontrivial degeneracy/cylinder zero states; regularization handles them.)
For arbitrary ν0 and T→∞, compactness law space ensures precompactness of empirical ensembles ℚ_T. For any continuous F and s≥0,
|∫F∘T_s dℚ_T−∫F dℚ_T|≤2s ||F||∞/T.
Any weak limit invariant by Feller continuity T_s. By (ii) every limit supported R. If open U includes R yet subsequence ℚ_T(U^c)≥ε, weakly convergent subsubsequence and Portmanteau closed U^c contradict limit support. This is time-average attraction, not claim pointwise attraction as in prior positive-rate theorem. Finite-energy reference ensures R nonempty and original frozen KCM theorem recovered.

## 5. Source-safe credit
Jahnel–Köppl theorem R3 explicitly excludes arbitrary zero rates; their proof adds positivity propagation and more general summable long-range effects. This theorem does not establish Gibbs equality in degenerate case, which would fail even totally frozen dynamics; it establishes reversible stationary support and absence of time-periodic law. The new boundary estimate also improves d2 source KCM proof. No claim that general long-range rates or Gibbs specification without finite-energy ratio admitted. No reservoir/nonequilibrium physical claims. Direct WRS/Diderot exact KCM and related alias searches found no matching degenerate theorem; two independent audits passed. Historical priority remains provisional.

[Geometry audit](Audit-Geometry.md) · [Probability audit](Audit-Probability.md).
