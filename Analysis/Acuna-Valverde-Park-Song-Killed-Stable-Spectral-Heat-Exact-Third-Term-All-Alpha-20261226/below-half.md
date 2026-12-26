# Exact killed stable spectral heat content for α≤1/2: square-integrable killing-rate phase and critical logarithmic coefficient

**Review status:** Internally audited mathematics; original frozen source SHA256 `ccb2c947c70bf4b7af8c7e3b50ba3727055396ce7713cdaa7dd80710f87cb302`. No external peer review or settled priority.

Final companion to frozen parent Cauchy third-term theorem (15163 bytes) and all α>1/2 third-term theorem (14699 bytes), single consolidated research program. Source Park, Higher order terms of the spectral heat content for killed subordinate and subordinate killed Brownian motions related to symmetric α-stable processes in R, Potential Analysis57 (2022)283–303, arXiv:2005.12845v2, Remark1.3 on PDF p3 asks for third terms in α∈(0,1). Here only the first of the two models, the original killed isotropic stable process (not subordinated killed Brownian motion), is treated. Grzywny–Park–Song, Spectral heat content for Lévy processes, Math.Nachr.292 (2019)805–825, and Acuña Valverde, Heat Content for Stable Processes in Domains of R^d, arXiv1502.06139, credit leading fractional perimeter term. Ordinary unrestricted heat content power/log expansions are already treated by Grzywny–Lenczewska, arXiv2202.11662 Thm3–4 (Studia Math270 (2023), DOI10.4064/sm220831-26-1). Prior standard killed symmetric Dirichlet form, spectral theorem and heat kernel estimates are credited, e.g. Chen–Kim–Song, Heat kernel estimates for the Dirichlet fractional Laplacian, JEMS12 (2010)1307–1329, DOI10.4171/JEMS/231, source confirms zero-exterior fractional Laplacian is killed stable kernel. Direct conventional exact terms/source and author bibliography checks found no exact critical killed order-t² log coefficient; α<1/2 result is a direct spectral-theorem application once generator domain checked, so no claim of novel abstract method or first priority. Along with parent these close the entire α∈(0,2) third-term program on bounded C^{1,1} domains for actual killed stable model, pending cold audit. No accepted peer review.

## 1. Statement

D⊂R^d bounded nonempty open with compact uniform C^{1,1} boundary, d≥1. Normalize isotropic α-stable process by E exp(iξ·X_t)=exp(−t |ξ|^α), 0<α≤1/2. Its Lévy measure ν_α(dz)=c_{d,α}|z|^{−d−α}dz, normalized by ∫(1−cos ξ·z)ν=|ξ|^α. Let P_t^D be the killed semigroup and Q_D(t)=∫_D P_x(τ_D>t)dx. Define interior killing rate
κ_D(x)=∫_{D^c}ν_α(d(y−x)), and Per_α^ν(D)=∫_D κ_D(x)dx.

Then if 0<α<1/2,
|D|−Q_D(t)=t Per_α^ν(D)−(t²/2)∫_D κ_D(x)² dx+o(t²).

At α=1/2,
|D|−Q_D(t)=t Per_{1/2}^ν(D)−[P(D)/(2π)]t² log(1/t)+o(t² log(1/t)).
Thus the exact third term switches from a geometry-dependent square killing-rate integral to universal perimeter logarithm at the critical half exponent. These formulas and the parent exact α>1/2 formulas give a three-term asymptotic including volume for every fixed α∈(0,2), every d≥1. No simultaneous α→boundary limit or higher order remainder claimed.

## 2. Uniform local killing-rate asymptotic

Set δ(x)=dist(x,D^c). Immediate upper bound κ_D(x)≤∫_{|z|≥δ(x)}ν_α(dz)=C δ(x)^−α. For small r>0 and p∈∂D, let x=p−rν(p) be inward normal coordinate, ν exterior unit normal. Then
r^α κ_D(p−rν(p))→ k_α = ∫_{z_d≥1} c_{d,α}|z|^{−d−α}dz
uniformly in p, where coordinate d chosen as ν direction. Proof: scale y−x=r z and rotate the normal to e_d. The scaled outer complement tends to the halfspace z_d≥1 uniformly for bounded z away from that hyperplane, by C^{1,1} graphs with uniform quadratic tangent error. More explicitly on |z|≤R the signed distance is r(z_d−1)+O(r²(1+R)²), uniformly over p and directions, so membership agrees except a strip of width O_R(r) around z_d=1. The integration domain always excludes |z|<1 because δ(x)=r in collar. Integrand bounded on the resulting bounded annulus; strip error tends uniform zero. The |z|>R tail is O(R^-α), independent p,r, and then R→∞ proves the limit.

Projection of the isotropic Lévy measure to coordinate d is the normalized symmetric one-dimensional measure c_{1,α}|u|^{-1−α}du (same exponent |ξ|^α by evaluating vector exponent on that axis). Thus k_α=c_{1,α}/α, where c_{1,α}=Γ(1+α)sin(πα/2)/π by the classical stable Lévy constant or the Gaussian subordination integral in preceding companion §4. At α=1/2 this gives
c_{1,1/2}=Γ(3/2)sin(π/4)/π=1/(2√(2π)), so k_{1/2}=1/√(2π).
In particular κ∈L¹ for all α<1, and κ∈L² exactly for α<1/2, by uniform collar Jacobian J(p,r)=1+O(r), with interior away from boundary bounded. At α=1/2,
∫_{δ≥ε}κ² dx ∼ P(D) k_{1/2}² log(1/ε), ε↓0,
by uniform r κ(p−rν)²→k² and tubular integration. Similarly the integral over any collar Aε≤δ≤r0, with fixed A>0 and sufficiently small fixed r0, has same asymptotic. d1 uses counting boundary and intervals; the argument remains unchanged.

## 3. Exact spectral curvature identity despite κ not in L² at critical

Let A be the nonnegative self-adjoint generator of P_t^D=e^{−tA} on L²(D). The standard killed symmetric stable Dirichlet form, identified with zero extension of functions to R^d, is
E(u,v)=1/2∫∫(u(x)−u(y))(v(x)−v(y))ν_α(d(y−x))dx
on the closure of C_c^∞(D) for the form norm. This is the usual restricted/exterior Dirichlet fractional Laplacian, not spectral fractional power of the local Dirichlet Laplacian.

The constant 1 on D (zero extension outside) belongs to form domain for α<1. Its energy is finite since E(1,1)=∫_D κ<∞. To verify actual closure rather than mere finite ambient energy, take smooth or Lipschitz cutoff v_ε on D, zero within distance ε of boundary, one when δ≥2ε, with 0≤v_ε≤1 and |∇v_ε|≤C/ε in the collar. The difference w_ε=1_D−v_ε is bounded by1, supported in boundary layer of volume O(ε), and has ambient total variation O(1): indicator jump contributes P(D) and cutoff gradient integrated over width ε contributes O(1). Thus translation squared difference integral ≤translation L¹ difference ≤min(Cε,C|z|) using standard BV translation estimate. Integration against ν yields E(w_ε,w_ε)≤C∫_0∞ min(ε,r) r^−1−α dr=O(ε^{1−α})→0, and L² norm→0. Each v_ε compactly supported in D and Lipschitz, hence approximable by smooth compact functions in form norm using mollification and Fourier form characterization (or strong translation continuity in H^{α/2}). This proves membership.

For any bounded v in form domain, pairing with 1 gives exactly E(1,v)=∫_D κ v. Indeed only cross-boundary x,y terms survive; two symmetric contributions cancel the factor1/2, and absolute integrability follows bounded v and κ∈L¹. In particular for t>0 and any f∈L²(D), v=P_t^D f is bounded by free stable kernel domination/Cauchy–Schwarz (p_t∈L² and killed p_D≤p_t), and is in form domain by spectral calculus. Self-adjointness then gives
⟨A P_t^D 1,f⟩ = E(1,P_t^D f)=∫ κ P_t^D f = ⟨P_t^D κ,f⟩.
The last identity uses symmetric positive killed kernel and absolute integrability: κ∈L¹, P_t^D κ bounded since p_t bounded and D bounded, hence P_t^D κ∈L²; for general signed f, ∫κ P_t|f| finite by the same bound. Thus A P_t^D1=P_t^Dκ exactly in L² for each t>0 even when κ not in L² initially. No unsupported generator domain assumption at critical exponent.

If μ is the spectral measure of A for 1, then Q(t)=⟨1,P_t^D1⟩=∫e^{-tλ}μ(dλ). Form membership just proved means ∫λ μ(dλ)=E(1,1)=Per_α^ν(D), so Q'(0+)=-Per_α^ν(D) (dominated difference quotient), and Q''(t)=∫λ²e^{-tλ}μ(dλ)=||A P_{t/2}^D1||² for t>0. By the above identity and semigroup property of the symmetric kernel,
Q''(t)=||P_{t/2}^Dκ||²= ⟨κ,P_t^Dκ⟩
with the last pairing interpreted as the nonnegative double integral. Tonelli proves equality even for κ∈L¹ only, as products are nonnegative and intermediate L² finite. This is the exact curvature identity needed.

If α<1/2, κ∈L², so strong continuity P_t^Dκ→κ yields Q''(t)→||κ||². Taylor integration at zero using Q'(0+) gives the claimed order-t² formula. This is a standard spectral argument; specifically no claim of novel general semigroup theory.

## 4. Critical half exponent: upper logarithmic curvature bound

Now α=1/2, set ε=t^{1/α}=t². Decompose κ=κ_hi+κ_lo by δ≥ε and δ<ε respectively. By preceding §2,
||κ_hi||²∼ P(D)k² log(1/ε).
Hence the corresponding quadratic semigroup form U_hi(t)=⟨κ_hi,P_t^D κ_hi⟩≤||κ_hi||² by L² contraction. We show U_lo(t)=⟨κ_lo,P_t^Dκ_lo⟩=O(1). First κ_lo≤C δ^-1/2, and mass ∫κ_lo≤C√ε by collar integration. Also
sup_x P_t^D κ_lo(x) ≤ C ε^-1/2.
Indeed dominate by unrestricted free kernel p_t(x−y)≤C ε^-d(1+|x−y|/ε)^−d−α (proved in preceding above-half companion §4 by stable subordinator density or use classical stable kernel upper bound). For fixed collar level r≤ε, surface ∂D_r has uniform area growth |∂D_r∩B(x,R)|≤C R^{d−1} for all x,R>0, uniformly r small: local C^{1,1} graph finite atlas with uniform Lipschitz constants and area, large R follows total bounded area; d1 finite endpoint count. Integrate the kernel over this surface using balls/annuli radii ε,2^jε: resulting ≤C ε^-1 [1+Σ_{j≥0}2^{-j(1+α)}]≤C'ε^-1. The normal-coordinate Jacobian is uniformly bounded, equivalently use coarea formula |∇δ|=1 in collar, so integrating r^-1/2 from0 to ε gives claimed sup bound C ε^-1/2. This works even for x arbitrarily close to boundary or different boundary component, without assuming flat global geometry.

Consequently U_lo≤(∫κ_lo) sup P_tκ_lo≤C. Cross term satisfies
|⟨κ_hi,P_t^D κ_lo⟩|≤√(U_hi U_lo)=O(√log(1/ε)),
by rewriting as inner product of P_{t/2}κ_hi and P_{t/2}κ_lo, both L² as above; Tonelli/monotone approximation justifies for non-L² low part. Thus
limsup_{t↓0} Q''(t)/log(1/ε)≤P(D)k².
No unjustified L² bound on entire κ.

## 5. Critical half exponent: lower curvature bound by interior stay event

Fix η∈(0,1/2), and δ0>0 so small that throughout δ≤2δ0, uniform asymptotic gives (1−η)k δ^-1/2≤κ≤(1+η)k δ^-1/2. Choose a fixed A>1 (eventually large). For x with r=δ(x)∈[A ε,δ0], consider process started at x and event E={sup_{s≤t}|X_s−x|≤η r}; on E it remains strictly in D up through t, so contributes to killed expectation, and δ(X_t)≤(1+η)r≤2δ0. Thus κ(X_t)≥(1−η)k [(1+η)r]^-1/2. By stable scaling and maximal tail bound from Cauchy parent/above-half companion (or cutoff+Doob), for ηA≥1,
P_x(E^c)≤C t/(η r)^α ≤ C/(η A)^α, α=1/2.
This is uniform in x,t for r≥Aε. Therefore
P_t^D κ(x) ≥ [1−C(η A)^−1/2](1−η)k (1+η)^−1/2 r^-1/2.
Multiply by κ(x)≥(1−η)k r^-1/2 and integrate over collar Aε≤r≤δ0. Tubular Jacobian J(p,r)=1+O(r), so
∫_collar r^-1 dx=P(D)log(δ0/(Aε))+O_D(δ0),
hence
liminf Q''(t)/log(1/ε)≥[1−C(η A)^−1/2](1−η)²(1+η)^−1/2 P(D)k².
First send A→∞ for fixed η, then η↓0 (δ0 chosen correspondingly; it remains fixed for each t limit). This proves matching lower limit, with no killed kernel asymptotic or unverified near-boundary blowup needed.

Combining,
Q''(t) ∼ P(D)k² log(1/ε) = (2P(D)k²)log(1/t)= [P(D)/π] log(1/t).

## 6. Integrate twice and exact normalization

Since ∫λ μ finite, Q'(t)→Q'(0+) as t↓0, and Q''≥0. Monotone spectral integration or the proven logarithmic local upper bound ensures Q'' integrable at zero. Thus exactly
Q(t)=|D|−t Per_{1/2}^ν(D)+∫_0^t (t−s)Q''(s) ds.
The elementary integral ∫_0^t(t−s)log(1/s)ds = (t²/2)log(1/t)+3t²/4. Using Q''∼(P/π)log(1/s) and uniform relative accuracy below small t gives
Q(t)=|D|−t Per_{1/2}^ν(D)+[P(D)/(2π)]t²log(1/t)+o(t²log(1/t)).
This is the asserted exact third term for α=1/2. It is half the magnitude of the ordinary unrestricted heat loss correction, Grzywny–Lenczewska Thm4 α=1/2 giving ordinary loss=t Perν−(P/π)t² log(1/t)+o. The killed loss is therefore larger, consistent with Q≤H. No claim of order-t² constant after the critical log.

## Final scope

Every fixed α∈(0,2) and d≥1 on bounded uniform C^{1,1} D now has an exact third-term expansion including volume for the actual killed stable process, using this companion plus parent Cauchy and above-half theorem. The full range α<1 asked in Park Remark1.3 is addressed for this killed model; no claim for the other subordinated killed Brownian model or simultaneous α limits. Prior spectral tools, Dirichlet forms and regular heat content asymptotics credited; no external acceptance and priority provisional.
