# Generic near-critical exponential cutoff and exact point probabilities for exterior catalytic branching

28 December 2026. Two independent cold internal mathematical/source audits passed. Companion to critical PMF 12413B and transient all-moment 19743B. This extends later Grebenkov §5 conjecture beyond the critical point into an open neighborhood on both sides, not arbitrary distant sub/supercritical rates.

## 1. Source and theorem

Grebenkov, *Diffusion-Driven Surface Autocatalysis in Exterior Domains*, arXiv2606.14133v2, J Phys A59 465004 (2026), DOI10.1088/1751-8121/aebf3b, https://arxiv.org/html/2606.14133v2 §5 lines488–493 proposes generic exterior terminal point probabilities with k^-3/2 universal prefactor and geometry-dependent exponential cutoff in both noncritical phases. Exact sphere already proved; no novelty in scalar Catalan result. Critical case established in prior companion. Here arbitrary smooth exterior Ω⊂R^d, d≥3, same pure binary local-time catalyst without deaths, q threshold profile q_*≥0 smooth nonzero, normalize relative rate q=θ q_* so critical θ=1. Ω connected, Γ compact smooth, even multiple obstacles. Let Λ exterior harmonic DtN and φ>0 normalized with Λφ=q_*φ; U=P0φ. Define A_j=∫Γ q_* φ^j, j=1,2,3 (all positive). Parameter θ near1.

**Theorem.** For some η>0 depending on geometry/profile, every θ∈(1−η,1+η), θ≠1, has exact terminal finite-population point law
                 P_x(N∞=k) ∼ c_θ(x)/(2√π_geom) z_*(θ)^(-k) k^(-3/2)
for every x∈clΩ; c_θ(x)>0 and z_*(θ)>1. The singularity z_*(θ) and amplitude c_θ are real analytic in θ near1, with
 z_*(θ)=1+[(A_2)^2/(4 A_1 A_3)](θ−1)^2+O(|θ−1|³),
 c_1(x)=√(A_1/A_3) U(x).
At θ<1 terminal population finite a.s.; θ>1 terminal finite law defective, and the mass missing is
                 P_x(N∞=∞)=(A_2/A_3)(θ−1) U(x)+O((θ−1)^2),
locally uniformly x as θ↓1. This is exact exponential cutoff at each fixed near-critical nonzero θ−1, not a joint kθ crossover (although leading cutoff scale ∼(θ−1)^−2 follows). At θ=1 recover pure critical PMF proved in companion. No assertion at arbitrary far-from-critical θ, where global extremal branch regularity of a nonlinear boundary equation requires additional work.

## 2. Exact fixed Perron mode for the whole family

Let K_θ=(Λ+θ q_*)^-1 θ q_*, acting on C(Γ), positive compact first-reaction location operator. Let a_θ=1−K_θ1>0 everywhere. These facts same as critical PMF companion, hold every θ>0; a_θ and K_θ1 each have positive minima. K_θ depends real analytically and complex-holomorphically on θ in a neighborhood of1 (bounded inverse perturbation of elliptic resolvent or K_θ expressed using (Λ+q_*)^-1):
 K_θ=θ [I+(θ−1)(Λ+q_*)^-1 q_*]^-1 K_1.
Because Λφ=q_*φ, exactly
 K_θ φ=θ/(1+θ) φ, and ℓ(K_θ h)=θ/(1+θ) ℓ(h), ℓ(h)=∫Γ q_* φ h.
The left identity follows by selfadjoint Λ+θ q_* inverse applied to q_*φ. In particular same positive left/right eigenvectors for *all* relative rates, and spectral radius of K_θ exactly θ/(1+θ) by weighted sup norm, even where q_* vanishes. This is a particularly useful structural simplification.

For boundary PGF G_θ(z)=E[z^{N∞};N∞<∞], |z|<1, first-reaction identity
 G=z a_θ+K_θ G².
Define v=1−G, ε=1−z. Then
 (I−2K_θ)v+K_θ v²=ε a_θ.                          (2)
Interior PGF is z+P0(G_boundary−z), as before. The first-event proof does not require finite expectation or terminal extinction. For real z↑1, limiting v is survival probability (infinite terminal population) and equation holds by monotone convergence and smoothing compactness. More generally G(z) continuous boundary function by compact K_θ mapping bounded data to equicontinuous family, uniformly in θ near1.

## 3. Which local solution is physical

First show critical v=0 at z=1 from earlier critical companion; equivalently apply projection below. Compactness uniformly near θ=1 implies v at z=1→0 uniformly as θ→1: any sequence of bounded solutions 0≤v≤1 has subsequence uniformly converging by (2) rewritten v=2K_θ v−K_θ v², and limit solves critical equation. Projection then forces v=0. This proves the near-critical actual extinction probabilities lie in the local analytic chart, not assumed.

For all θ≤1, multiply (2) at ε=0 by ℓ and then by (1+θ):
                   (1−θ)ℓ(v)+θℓ(v²)=0.           (3)
Nonnegativity implies q_*v=0 everywhere and then equation forces v=0 even if q_* vanishes outside a catalytic patch. For θ>1, strict survival probability positive: take small t>0 such that tφ≤1 and t≤(θ−1)/(θ maxΓ φ). Then
 K_θ(2tφ−t²φ²) ≥ (2t−t² maxφ) θ/(1+θ) φ ≥ tφ.
Map h↦K_θ(2h−h²) is monotone on [0,1]. Survival of the binary embedded first-event genealogical tree is the maximal fixed point, given by descending iteration starting from all-one (probability of arbitrarily deep genealogy). Infinite genealogy iff infinite terminal population, since binary finite branching tree and no killing; finite time explosion ruled out prior companion. Thus v≥tφ>0. This shows physical θ>1 branch at z=1 is nonzero, selecting the correct side of the fold.

## 4. Exact analytic fold

Let P h=φ ℓ(h)/ℓφ and Q=I−P as in critical companion. Write v=tφ+w, ℓ(w)=0. At θ=1 the restriction of I−2K_1 to Q space is invertible as already proved from simple zero of Λ−q_*, Fredholm index zero and left orthogonality. Thus analytic implicit function theorem solves complementary part Q(2) as w=w(t,ε,δ) near (0,0,0), with δ=θ−1. Since (I−2K_θ)φ proportional to φ exactly for all θ, w(0,0,δ)=0, ∂_t w(0,0,δ)=0, so w=O(|ε|+|t|²) uniformly δ near0. The remaining scalar equation after applying ℓ and multiplying by (1+θ) is exactly
                −δ A_2 t + θ ℓ((tφ+w)^2) = ε A_1.       (4)
Here ℓφ=A2 and ℓ(φ²)=A3. Derivative in ε at origin −A1 nonzero, hence solve ε=E(t,δ) analytic. E(0,δ)=0, ∂_t E(0,δ)=−δ A2/A1 exactly, ∂²_t E(0,0)=2A3/A1. Thus
 E(t,δ)=(−δ A2 t+A3 t²)/A1+O((|t|+|δ|)^3)
near origin, and E_tt bounded below positive in a real neighborhood. Unique nearby critical point t_*(δ) analytic by IFT for E_t=0:
 t_*(δ)=δ A2/(2A3)+O(δ²),
 ε_*(δ)=E(t_*(δ),δ)=−δ² A2²/(4A1 A3)+O(δ³).
Set z_*=1−ε_*(δ)>1 for δ≠0 sufficiently small. Define v_*=t_*φ+w(t_*,ε_*,δ), G_*=1−v_*, which is uniformly near1 and positive.

For δ<0, physical v=0 at z=1 so t=0>t_*; for δ>0 physical t>0 and small by §3, and E(t,δ)=0 has just two nearby roots, one zero and the other t0=δ A2/A3+O(δ²)>t_* by strict local convexity and analytic factorization E=t[-δ A2/A1+(A3/A1)t+O(δt+t²)]. Thus in both cases physical branch at z=1 has E_t>0. For δ≠0 this also proves analyticity in z at1 by IFT in t. To identify actual PGF immediately below1, note uniform convergence of real boundary G(z) as z↑1 by compact K_θ. For z near1−, the physical t is thus near t0, and unique analytic root in local chart by E_t>0; identity theorem matches actual PGF. (At δ=0 use critical companion.)

For increasing z from1 to z*, ε decreases to ε_*; the larger-t root of strict convex E is analytic throughout ε>ε_* near fold, with t decreasing to t_*; this entire interval lies in chart for small δ. Thus physical PGF continues along real positive axis through [1,z*), and at z* has a genuine square-root singularity:
 t=t_*+L_δ √(1−z/z_*)+O(1−z/z_*),
 L_δ=√[2z_*/E_tt(t_*,δ)]>0.
Indeed factor E(t,δ)−ε_*=(t−t_*)² H(t,δ) with H positive at fold; invert analytic coordinate (t−t_*)√(H/z_*). Let ψ_δ=φ+∂_t w(t_*,ε_*,δ) (partial t at fixed ε, δ); ε_t=E_t=0 at fold, so this is the full branch derivative. ψ_δ positive uniformly for δ small since φ positive and w_t near0. The coefficient in G is
 c_θ|Γ=L_δ ψ_δ,       c_θ(x)=L_δ (P0 ψ_δ)(x) interior.         (5)
All terms analytic in δ (positive square root of analytic positive function). At δ=0 the coefficient equals √(A1/A3)φ, matching critical. This also proves survival expansion at θ>1 from t0 and w(t0,0,δ)=O(t0²), then interior harmonic extension at z=1.

## 5. Radius of convergence and exclusion of competing singularities

We justify why this local analytic branch gives *true* exponential cutoff, not just a formal saddle of the nonlinear equation. For each fixed x boundary or interior, actual PGF has nonnegative coefficients, radius ≥1, and real-axis analytic continuation through [1,z*) as just proved, with nonvanishing square-root singularity at z* (positive ψ and P0 positivity). Pringsheim's theorem prevents the radius of convergence of a nonnegative-coefficient power series from terminating at a smaller positive real point where an analytic continuation along the interval exists. Hence radius exactly z* for every start. Moreover coefficient series converges absolutely at z* with real sum G_* by Abel monotone limit. On compact boundary, sums of positive continuous coefficients increase to continuous G_*, thus uniformly by Dini. (Continuity of coefficients follows directly from first-reaction recursion, starting with a_θ.) For |z|≤z* these series therefore define continuous C-valued PGF and are analytic inside by uniform majorants; at the positive radius they agree with G_*. The interior extension follows by P0.

At fold differentiate the full equation (2) along t, ε=E(t,δ), E_t=0, obtaining
                    2 K_θ(G_* ψ_δ)=ψ_δ.            (6)
Thus positive operator T_*=2 K_θ(G_*·) has weighted ψ_δ-sup norm exactly1. For any z on circle |z|=z*, z≠z*, PGF positivity and consecutive probabilities P(N∞=1)=a_θ>0 and P(N∞=2)=K_θ a_θ²>0 uniformly on Γ imply
 |G(z,x)|≤(1−c_z) G_*(x) uniformly x∈Γ
with c_z>0: retain the first two complex summands a_θ z and p2 z², strict triangle inequality for their unequal arguments, compactness supplies uniform gap, and other summands bounded by their absolute masses. Consequently I−2K_θ(G(z)·) invertible by Neumann series in ψ_δ-weighted sup norm. Analytic IFT extends PGF through every such circle point, locally identifies with original series via continuity. Combine finite covering away from fold with slit Puiseux neighborhood to obtain Δ-domain around circle |z|=z*. There is no second equally dominant singularity or periodic support effect.

The Puiseux expansion in §4 is convergent in √(1−z/z*) and starts G=G_*−c_θ√(1−z/z*)+O(1−z/z*), including analytic linear term and next nonanalytic order 3/2. Classical square-root singularity transfer (Flajolet–Odlyzko) yields exact kth coefficient asymptotic in theorem, with factor z_*^-k. All terminal probabilities refer to finite values; in supercritical case defective mass is separate and has the first-order formula above. No use of an unnormalized conditional PGF expansion.

## 6. Prior and scope

Direct later source §5–6 predicts generic exponential cutoff and 3/2 prefactor, proves them for sphere. Classical positive functional equations, Fredholm analytic fold, Pringsheim and singularity transfer are standard priors. The novelty is local extension into both phases for all smooth geometry/rate profiles, exact geometric quadratic coefficient and amplitudes, not general abstract fold theory. Same exact ID live repo searches and direct WRS/Diderot/Luminary gates as both immediately preceding manuscripts, no matching prior found beyond credited analogous finite-type branching, sphere and source operator. Historical priority provisional. This is a rigorous near-critical interval depending on chosen geometry and q_*, not a global all-rate theorem, and does not imply a joint n→∞, θ_n→1 uniform crossover. No physical implementation, experiment or external action.

Additional analytical prior explicitly credited: Johannes F. Morgenbesser, *Square root singularities of infinite systems of functional equations* (2010), [DOI 10.46298/dmtcs.2782](https://dmtcs.episciences.org/en/articles/2782), and classical Drmota–Lalley–Woods/analytic combinatorics. This is a source-specific compact Robin renewal and exact fold analysis rather than novelty of the generic analytic square-root mechanism. No external priority or peer review.
