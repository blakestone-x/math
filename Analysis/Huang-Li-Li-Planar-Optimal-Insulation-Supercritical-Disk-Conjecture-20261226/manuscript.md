# Smooth ellipses refute the planar optimal-insulation disk conjecture strictly above the critical mass

**Post-audit status (December 26, 2026):** Two independent cold mathematical and primary-source checks passed: [geometry-audit.md](geometry-audit.md), [formal-audit.md](formal-audit.md). Frozen pre-status SHA-256 c3658c6fd041aee19fb2f3bf8fe9c9713f8c0850ead0986a179f0c18093bf63a. Historical candidate wording below describes the pre-audit state. Research priority remains provisional; no Lean or external peer review claim. See [priority review](priority-screen.md). 

**Candidate mathematical counterexample, pending independent cold verification and priority review.** Primary exact source Yong Huang, Qinfeng Li, Qiuqi Li, *Stability analysis on two thermal insulation problems*, J. Math. Pures Appl. 168 (2022) 168–191, DOI10.1016/j.matpur.2022.11.003, [arXiv2011.00291](https://arxiv.org/pdf/2011.00291), p4 after Theorem1.4, where the authors state (attributing to Bucur–Buttazzo–Nitsch) that the disk should minimize λ_m when m>m0 and that this remains open. We directly refute that quantified assertion, not merely the equality point. The original BBN arXiv1601.02146 §4 Theorem4.1 proves nonstationarity below m0; its accessible version does not itself contain the word conjecture, so cite Huang–Li–Li for the literal global conjecture statement and BBN for origin/model. Their Theorem1.4 local stability for each fixed m>m0 is not contradicted. No claim on sufficiently large m, unrestricted-dimension existence, or actual heat installations.

The proof is elementary after the exact critical eigenfunction construction; no differentiability of the optimized eigenvalue in the domain is needed. The essential move is to transport any one nonradial positive critical minimizing eigenfunction under a volume-preserving affine deformation rather than differentiating the unique radial branch from above.

## 1. Exact source model and result

For bounded smooth Ω⊂R^d and m>0 the classical thin-insulation decay functional from BBN and Huang–Li–Li Eq(1.8) is
Λ_m(Ω)=inf_{u∈H¹(Ω), ||u||₂=1} [∫_Ω |∇u|² + (∫_∂Ω |u|)^2/m].

Let B=B_R be the radius-R ball, S its surface area, μ its first nonzero Neumann eigenvalue, β_*=R μ/(d−1), m0=S/β_*. The threshold identity is prior Huang–Li–Li Theorem1.3 Eq(1.9), equivalent to μ m0=(d−1)S/R, and BBN Theorem3.1 gives Λ_m0(B)=μ. In d=2, μ m0=2π.

**Theorem A.** For every d≥2 and R>0, define A_t=diag(e^{(d−1)t},e^{-t},…,e^{-t}) and E_t=A_t B_R. For every sufficiently small t>0, Λ_m0(E_t)<Λ_m0(B_R)=μ. Consequently for every such fixed t there is η(t)>0 such that
Λ_m(E_t)<Λ_m(B_R)  for all m∈[m0,m0+η(t)).
In particular in d=2 the literal conjecture that the disk is a global minimizer for every m>m0 is false, even within smooth strictly convex ellipses arbitrarily close to the disk in C∞. This is a nonlocal comparison for fixed m>m0; η may tend to zero with t, so does not contradict strict local spectral stability of the disk at each fixed m>m0. We do not assert failure for all m>m0. In d≥3 the larger class has prior global nonexistence/counterexamples; the near-ball critical comparison is still valid but no separate classical d≥3 conjecture claim.

**Theorem B.** For any finite β>β_* (the convective Robin model of Della Pietra–Oliva 2025 DOI10.1007/s00526-025-03009-2), let m_c=S/β_*−S/β. Define
λ_(m,β)(Ω)=inf_{||u||₂=1, h≥0, ∫_∂Ω h=m} [∫_Ω|∇u|²+∫_∂Ω β u²/(1+βh)].
Then for each sufficiently small t>0, λ_(m_c,β)(E_t)<λ_(m_c,β)(B_R)=μ and the strict inequality likewise extends to m∈[m_c,m_c+η(t,β)). This is a distinct implication for the modern convection model, not a claim the 2025 authors explicitly posed the same global shape conjecture; their theorem concerns fixed ball symmetry. In the alternative imposed constant minimum thickness model (Bartels–Buttazzo–Keller arXiv2410.16050) total effective mass is m+|∂Ω|/β, so maintaining fixed free m is not maintaining fixed total mass when Ω changes. A separate fixed-total variant follows directly in §4, keeping this distinction explicit.

## 2. Direct construction of positive critical minimizing test

One can derive the necessary disk/ball critical eigenfunction from scratch, without using the full previous equality classification, as follows. The positive radial normalized first Robin eigenfunction r with constant coefficient β_* satisfies −Δr=μ r and trace U>0; the existence/eigenvalue follows from separation of variables: writing ν=d/2−1 and k²=μ, degree-one Neumann radial factor F(ρ)=Cρ^{-ν}J_{ν+1}(kρ), chosen positive and normalized so v(x)=F(|x|)x₁/|x| has L² norm1. Its boundary derivative F'(R)=0, and Bessel recurrence implies k J_ν(kR)=(d−1)J_{ν+1}(kR)/R. Radial r= C'ρ^{-ν}J_ν(kρ) then has logarithmic normal derivative −r'(R)/r(R)=R μ/(d−1)=β_*. It is positive because μ<λ_D(B). These standard ball facts were proved fully in the independently audited parent manuscript; they also follow from the exact prior m0 identity and continuity of the radial branch. Set V=F(R)>0. Radial r and angular v are orthogonal by parity, both normalized L².

Choose any a,b>0 with a²+b²=1 and bV<aU (classical). In the finite β case impose the stricter bV<aU(1−β_*/β), possible because β>β_*. Set u=a r+b v. Then u≥0 on the entire closed ball: it has strictly positive boundary trace aU+bVω₁, solves −Δu=μu, and a negative part in H_0¹ would contradict μ<λ_D by the Dirichlet Rayleigh inequality. Elliptic regularity or explicit Bessel functions gives smooth u.

For the classical energy, orthogonality and integration by parts show
∫_B|∇u|² = a²(μ−β_* S U²)+b² μ,
∫_∂B u=S aU,
so the total energy at m0=S/β_* is exactly μ. This achieves the prior ball value. Alternatively its lower bound follows by splitting spherical average and zero-mean component, as in parent. For finite β and m_c, the exact Cauchy lower and equality condition are
∫ βu²/(1+βh) ≥ (∫u)²/(m+S/β), equality iff u/(1+βh) constant.
Because the stricter b bound ensures min trace > (aU)/(1+βm_c/S), equality is achieved by positive h=u/(βc)−1/β with c=∫u/(S+βm_c). Its boundary energy again exactly β_*S a² U², and ball value μ by the same spherical-average lower bound. Thus in both cases u is a strictly positive normalized critical minimizer (no nonsmooth contact set needed).

## 3. Exact volume-preserving affine deformation calculation

Let D=diag(d−1,−1,…,−1) so trace D=0 and A_t=e^{tD}, det A_t=1 exactly. Transport u to E_t by u_t(A_t x)=u(x). Its L² norm remains1. Its bulk gradient integral is exactly
I(t)=∫_B (∇u)^T e^{-2tD} ∇u.
Thus
I'(0)=−2[d∫_B(∂₁u)^2−∫_B|∇u|²].  (1)

On the sphere x=Rω the surface Jacobian under A_t is j_t(ω)=|A_t^{-T}ω|, by the determinant-one cofactor formula. Accordingly
S_t=∫_∂B j_t,   J_t=∫_∂E_t u_t=∫_∂B u j_t,
j'_0(ω)=−ω·Dω=1−dω₁².
The unit sphere mean ω₁²=1/d and odd moments vanish, so S'_0=0 and J'_0=0 since u(Rω)=aU+bVω₁. In classical energy the boundary term is J_t²/m0, derivative zero. In finite β, for all small t the equality threshold c_t=J_t/(S_t+β m_c) remains strictly below min u_t by continuity and the chosen strict amplitude bound; hence positive h_t=u_t/(β c_t)−1/β has exact free mass m_c. Its boundary energy is J_t²/(m_c+S_t/β), also derivative zero. Thus in either model the complete transported Rayleigh energy derivative is exactly I'(0).

We show d∫(∂₁u)²−∫|∇u|²>0. The radial r contribution is zero by rotational invariance; mixed radial/angular derivative products vanish by parity under x→−x (r even, v odd, so ∇r odd and ∇v even). It suffices to compute for v=F(ρ)ω₁. Let A=F'(ρ)−F(ρ)/ρ, B=F(ρ)/ρ. Then
∇v=A ω₁ ω+B e₁,
∂₁v=Aω₁²+B,
|∇v|²=A²ω₁²+2ABω₁²+B².
Using Eω₁²=1/d, Eω₁⁴=3/[d(d+2)], the angular expectation of d(∂₁v)²−|∇v|² is
(d−1)[2 A²/(d(d+2))+2AB/d+B²].  (2)

For d>2 the quadratic form in (A,B) is strictly positive definite: its determinant is (d−2)/[d²(d+2)]>0 and diagonal positive. Since v nonzero, its integral with radial weight ρ^{d−1} is positive. For d=2 it equals (A+2B)²/4=(F'+F/ρ)²/4. Its integral is strictly positive since if F'+F/ρ vanished identically then F=c/ρ, which cannot be the regular nonzero angular-degree-one eigenfunction at the origin. Equivalently near R its value F'(R)+F(R)/R=V/R>0. In dimension 2 the exact difference ∫(∂₁u)²−∫(∂₂u)²=(πb²/2)∫₀^R ρ(F'+F/ρ)² dρ>0. Therefore (1) is strictly negative in every d≥2.

The Rayleigh value of the transported test at the critical m is smooth in t, equals μ at t=0 and has strictly negative derivative, so it is strictly smaller for all sufficiently small t>0. Taking the infimum on E_t preserves that strict upper bound. Geometry is exactly volume preserving, smooth, strictly convex; no approximation to volume or shape derivative theorem involved.

## 4. Strict extension above critical and fixed-total minimum-thickness convention

Fix any sufficiently small t>0 for which the transported value Q_t at critical mass is less than μ. In the classical model the very same transported u_t is an admissible test at every m>0 with energy I(t)+J_t²/m, continuous in m. On B for m≥m0 the exact value is λ_R(S/m) (the BBN radial branch, or spherical-average lower bound and constant layer). It is continuous at m0. Since the positive strict gap at m0 is between these two continuous expressions, it persists for every m in [m0,m0+η(t)) with some η(t)>0. This establishes a genuine supercritical counterexample rather than an endpoint objection. No continuity of optimized ellipse eigenvalue required.

In finite β the chosen transported trace has a *strict* fully-coated inequality at m_c for small t. The corresponding h_t(m) from c_t(m)=J_t/(S_t+βm) stays positive for all m near m_c, and yields continuous test energy I(t)+J_t²/(m+S_t/β). The ball exact m≥m_c branch λ_R(S/(m+S/β)) is continuous. Same strict-gap argument applies.

If instead one fixes a lower bound ℓ_min=1/β and total effective mass M as in Bartels–Buttazzo–Keller, the admissible free mass on E_t is M−S_t/β, not m_c. At M=M0=S/β_* there is margin M0−S/β=m_c>0, so for sufficiently small t the new free mass is positive. The fully-coated equality condition becomes u_t≥J_t/(βM0) and holds strictly by our original choice and continuity. Then optimal test h_t=u_t/(βc_t)−1/β with c_t=J_t/(βM0) integrates exactly to M0−S_t/β, and the total effective thickness ℓ_min+h_t has prescribed integral M0. The boundary energy J_t²/M0 has derivative zero as above. Therefore the same near-ball strict comparison at M0 and strict supercritical interval in M holds for every fixed ℓ_min<1/β_* having positive free mass. This complements their fixed-ball strict symmetry result; their shape numerical work explicitly distinguishes stationary asymmetric domains, so do not assert a numerical observation first.

## 5. Source and priority audit notes

- The exact literal global conjecture statement is in Huang–Li–Li arXiv2011.00291 printed p4, directly also indexed in published full-text snippet DOI10.1016/j.matpur.2022.11.003. It is attributed there to BBN. The same paper proves local disk stability for all fixed m>m0, which the above supercritical interval does not dispute. BBN original arXiv1601.02146 available version §4 proves nonstationarity strictly below m0; do not misattribute the exact stronger literal text to BBN as a quotation from that original.
- Prior Bartels–Buttazzo–Keller arXiv2410.16050 published DOI10.1186/s13662-025-03955-3 Proposition4.1 proves fixed-ball strict lower-bound symmetry breaking, and §6.2 reports numerical shape asymmetry even above m0 in three dimensions. Prior Huang–Li–Li already knows m0 formula. Our novel candidate claim is analytic planar strict supercritical ellipses using the degenerate critical spectrum and volume-preserving deformation; no new claim about already established strict-side or numerical results.
- Direct same-source search for optimal insulation disk conjecture counterexample above critical mass ellipse, thermal insulation disk conjecture ellipse Huang Li Li, and BBN conjecture disk large mass global minimizer solved returned the original/adjacent thermal literature or numerical works, no exact analytic planar ellipse counterexample. Source DOI main repo check must be repeated before release; previous Robin source direct query zero at freeze. Priority remains provisional, no external acceptance or hardware assertion.
- This is a substantive separate named *global-shape conjecture disproof* within the same broader insulation program; count once, not independently for all d, finite β, lower-bound formulation or critical point. The proof is self-contained using standard ball spectral facts and exact Jacobian, no dependence on unverified asymptotics, nonnumeric constants, or source shape differentiation.
