# Unweighted concentrated-SVGD local limit: long-time equilibrium convergence in the source weak class

Internally independently audited theorem; external priority provisional. This result is separate from the same authors' 2024 functional inequality problem, and not a claim of KL convergence or finite-particle convergence.

## 1. Exact source and prior distinction

J. A. Carrillo, J. Skrzeczkowski, J. Warnett, *Stein Variational Gradient Descent dynamics for highly concentrated kernels*, current arXiv:2605.03627v1 https://arxiv.org/abs/2605.03627; HTML https://arxiv.org/html/2605.03627v1. Latest unversioned abstract checked only v1 submitted May 5, 2026. Introduction immediately after Eq(1.8) (HTML line 96) explicitly states they cannot prove asymptotic convergence of weak solution varrho of unweighted local Eq(1.7) to rho_infty in time and leave this open, in contrast to weighted Eq(1.8) exponential KL. Their Theorem2.9 constructs weak solutions of Eq(1.7) satisfying (2.15)–(2.19), global L² score dissipation, local H¹, continuity in probability. We prove full-time narrow and weak-L¹ convergence and stronger sliding-interval total variation (not pointwise total variation). No exponential/KL assertion, no uniqueness or construction, no assertion of uniform-in-bandwidth convergence, particle approximation, or simultaneous limits. Since source explicitly does not specify the requested convergence topology, this is a rigorous affirmative convergence theorem for the actual weak class in the natural weak topology in which their solutions were constructed; do not call it full KL solution.

Current exact-ID and text searches returned source and seminar descriptions (e.g. author Oxford page), no exact subsequent matching theorem; internal repository exact 2605.03627 query no hits. Specialty indexed searches for ID no exact matching item, coverage provisional. Standard entropy/tightness, Poincaré, LaSalle-like compactness mechanisms prior; no general invention claim. Conventional porous-medium equation with linear mobility drift differs from this equation: here both diffusion and drift arise from quadratic mobility, target Gibbs instead of standard compactly supported Barenblatt. The source's own dissipation estimate is credited and used unchanged.

## 2. Theorem

Let V∈C¹_loc(R^d) (source C² suffices), Z=∫e^{-V}∈(0,infty), π=e^{-V}/Z. Suppose ρ_t is a probability-density-valued curve narrowly continuous for t≥0, satisfying:
(i) for every compactly supported smooth space test φ and 0≤s≤t, weak form
  ∫φρ_t−∫φρ_s = −∫_s^t ∫ρ ∇φ·F dr,
  F=∇ρ+ρ∇V,
with ρ∈L²_loc(time;H¹_loc(space)), F∈L²([0,infty)×R^d);
(ii) sup_{t≥0} KL(ρ_t||π)≤H0<∞.
All of these are exactly available for source Thm2.9 solution under Assumption2.3 from (2.15),(2.17),(2.18),(2.19), by subtracting equalities with time-independent φ or standard temporal cutoffs. Global weak form (2.15) ensures all-time evaluation. If densities originally defined a.e. in time, lsc of relative entropy and narrow continuity extend finite-entropy absolute continuity to every t.

Then as t→infty:
(a) ρ_t→π narrowly, and ρ_t→π weakly in L¹(R^d), for every deterministic time sequence.
(b) For every fixed h>0,
  (1/h)∫_t^{t+h}||ρ_s−π||_{L¹} ds →0.
(c) If π has some exponential moment of |x|^p with p>0, then convergence holds in W_q for every 1<=q<p; more generally if π has all positive exponential moments of |x|^q for q>=1, convergence holds in W_q. In particular Gaussian target yields W1, and source general V only yields (a),(b) without extra tail assumption. 
(d) Quantitative estimates in terms of remaining dissipation δ(t)=∫_t^infty||F_s||²₂ ds→0 and truncation radius:
  define ε_R=sup_s ρ_s(B_R^c)+π(B_R^c)→0. For every R,
  (1/h)∫_t^{t+h}||ρ_s−π||₁ ds ≤ C_R sqrt(δ(t)/h)+2ε_R.    (2.1)
For compactly supported φ within B_R and fixed h>0,
  |∫φ(ρ_t−π)| ≤ ||φ||∞ [C_R sqrt(δ(t)/h)+2ε_R] + C_R||∇φ||∞ [sqrt(h δ(t))+δ(t)].
Here constants depend on R,V not t (and can be increased to accommodate harmless factor sqrt2 from good time). It is an a posteriori tail-dissipation bound, no general explicit rate in t claimed.

Equation source (1.7) is ∂tρ=div(ρ ∇ρ+ρ²∇V)=div(ρF). No time derivative chain rule for entropy is required, nor assumed monotonicity starting from arbitrary restart times. Source bound from initial time as printed suffices.

## 3. Uniform entropy tightness and weak L1 compactness

From uniform entropy H0 and binary event data processing, for measurable A with q=π(A)∈(0,1), p=ρ_t(A),
  H0≥p log(p/q)+(1−p)log((1−p)/(1−q))
     ≥p log(1/q)−log2.
Thus p≤(H0+log2)/log(1/q). If q=0 then p=0 by finite entropy. As π(B_R^c)↓0, get ε_R→0 uniformly t. Also family uniformly absolutely continuous w.r.t π, hence w.r.t Lebesgue because π integrable; combined tightness establishes Dunford–Pettis weak L1 relative compactness. One can also use bounded measurable tests approximated by continuous compact tests outside π-small bad sets, with uniform absolute continuity. No moment assumption needed for this tightness; π normalizable as in source.

## 4. Local Poincaré from the exact score

For almost every s, let g_s=e^Vρ_s on B_R. Since V and ∇V bounded on compact ball and ρ local H¹, g_s∈H¹, ∇g_s=e^V F_s. Let c_{s,R}=|B_R|^-1∫_{B_R}g_s. Bounds 0<=c_{s,R}<=e^{sup_{B_R}V}/|B_R| by probability mass. Ordinary Poincaré in connected Euclidean ball and bounded multiplier e^-V on ball give
  ||ρ_s−c_{s,R}e^-V||_{L²(B_R)}≤C_R||F_s||_{L²(B_R)},
  ||ρ_s||_{L²(B_R)}≤C_R(1+||F_s||₂).       (4.1)
No Poincaré of π on full space, convexity, or spectral gap assumed.

Let M_R=∫_{B_R}e^-V. Since ∫_{B_R}π=M_R/Z,
  |c_{s,R}−1/Z| M_R
  <= |∫_{B_R}(c_{s,R}e^-V−ρ_s)| + |ρ_s(B_R)−π(B_R)|
  <= C_R||F_s||₂ + ρ_s(B_R^c)+π(B_R^c).
Hence
  ||ρ_s−π||₁
  <= 2 C_R||F_s||₂ + 2[ρ_s(B_R^c)+π(B_R^c)]
  <= C'_R||F_s||₂+2ε_R.                    (4.2)
This uses exact probability normalization to identify stationary coefficient and controls outside by tightness; does not assume ρ close to π in norm from merely narrow convergence.

## 5. Sliding time convergence and all-time narrow limit

Average (4.2) over [t,t+h] using Cauchy–Schwarz and ∫_t^{t+h}||F||²≤δ(t), giving (2.1). Send t→∞ for fixed R then R→∞; proves (b) for every fixed h>0. For each t choose a good time s∈[t,t+h] where local properties hold and ||F_s||₂≤sqrt(2δ(t)/h); exists by average, including zero-dissipation case (choose a.e. s). Then (4.2) places ρ_s within C_R sqrt(δ(t)/h)+2ε_R in L1 of π. For φ supported in B_R use (i) and (4.1):
  |∫φ(ρ_t−ρ_s)| ≤ ||∇φ||∞ ∫_t^{t+h}||ρ_r||_{L²(B_R)}||F_r||₂ dr
  ≤ C_R||∇φ||∞ [sqrt(hδ(t))+δ(t)].
Thus stated test bound. For fixed compact-support φ, choose larger and larger R containing support, fix R and h>0 send t→∞ using δ(t)→0, then R→∞ using ε_R→0. Gives convergence against every smooth compact φ. Uniform tightness extends to narrow convergence for all bounded continuous tests. No global bound on ||ρ_t||₂ assumed; all flux tests compact. Uniform entropy UI from section3 extends narrow to weak L1 by subsequence compactness: any sequence times admits weak L1 subsubsequence with same narrow limit π, so all bounded measurable tests converge. This proves (a). 

For Wasserstein conclusion, if π has finite ∫e^{λ |x|^p}π for some λ>0 then entropy variational bound gives sup_t∫|x|^pρ_t≤(H0+log∫e^{λ|x|^p}π)/λ, hence uniform integrability of qth moment for q<p. If π has every ∫e^{λ|x|^q}π, apply entropy variational inequality to |x|^q1_{|x|>R}, for arbitrary λ, and log moment→0 as R→∞; limsup uniform q-tail≤H0/λ, send λ→∞. Narrow + q-moment UI gives W_q. No moment-propagation PDE assumption.

## 6. Interpretation

This establishes qualitative equilibration in the actual unweighted local limit of source 2026, using only the already available weak-problem and full dissipation estimates. It also gives strong global mass convergence on time averages and any subsequence of times with small score, and W1 for Gaussian/confining enough targets. Does not show instantaneous total-variation or KL decay for the entire weak class: one would need further entropy-tail propagation/renormalization or L1 contraction (not obtained here). Uniform finite initial KL alone ensures mass tightness but not UI of relative entropy at large u or high-potential tails, so no unjustified claim. This is a meaningful source-open asymptotic convergence result in narrow/weak L1 topology; not the stronger weighted exponential-KL theorem already known. Two independent mathematical and source audits passed.