# Cauchy spectral heat content: exact third coefficient, universal exit-and-return correction, and unit-ball sign counterexample

**Review status:** Internally audited mathematics; original frozen source SHA256 `bf99d3026b8f9c7618dae22d2dd8f61e42d799a447270b3cef468c53827fcba7`. No external peer review or settled priority.

Internally audited theorem, December 26, 2026. Source Luis Acuña Valverde, On the heat content for the Poisson kernel over the unit ball in the Euclidean space, Bull. Lond. Math. Soc.52 (2020), DOI10.1112/blms.12384, arXiv:1706.09477 https://arxiv.org/pdf/1706.09477. Its conclusion PDF p9, lines1070–1089, conjectures for the killed isotropic Cauchy process on the unit ball B that Q_B(t)=|B|−C_d^1(B)t log(1/t)−C_d^2(B)t+o(t), with both constants positive. This is a spectral heat content conjecture distinct from its earlier displayed Eq(1.10) for the ordinary unrestricted heat content H. Park–Song, Spectral heat content for α-stable processes in C^{1,1} open sets, Electron. J. Probab.27 (2022), DOI10.1214/22-EJP752, arXiv:2007.02815, establishes leading Cauchy perimeter times t log(1/t)/π, not the order-t coefficient. Park, Higher order terms of the spectral heat content for killed subordinate and subordinate killed Brownian motions related to symmetric α-stable processes in R, Potential Anal.57 (2022)283–303, arXiv:2005.12845, Theorem1.1 includes third term on bounded 1D interval, credited. Acuña Valverde, On the heat content for the Poisson heat kernel over convex bodies, JMAA494 (2021)124655, DOI10.1016/j.jmaa.2020.124655, proves third term for ordinary H over convex bodies, credited. We give an exact relationship transferring the regular coefficient to killed coefficient in every dimension by a new finite-mean path-functional cancellation argument and evaluate all ball constants, including failure of the literal positivity claim in dimensions ≥17. Ordinary H expansion for general smooth domains is included for self-containment, not claimed first. Classical Spitzer identity and stable distribution machinery are credited. Direct repository exact ID1706.09477 returned zero; exact source/author plus Cauchy spectral third term high-dimensional searches, including author Park research bibliography, and indexed TrueTuring/aiXiv/WRS/GEWU returned above prior and no matching all-d result. Priority provisional; no accepted erratum or external review.

## 1. Statement

Let D⊂R^d be bounded open with uniform C^{1,1} boundary (compact smooth boundary suffices), d≥1; |D| volume, P(D) surface area (number of endpoints in d1), ν exterior normal. Let X be isotropic Cauchy process with characteristic exponent |ξ|, i.e. density p_t(z)=c_d t/(t²+|z|²)^{(d+1)/2}, c_d=Γ((d+1)/2)/π^{(d+1)/2}. Use the same normalization as source Eq(1.1). Define ordinary H_D(t)=∫_D P_x(X_t∈D)dx and killed spectral Q_D(t)=∫_D P_x(τ_D>t)dx with τ_D first exit.

Let F_D(r)=∫_{S^{d−1}}[|D|−|D∩(D−rθ)|]dθ, unnormalized spherical area (for d1 counting the two signs). Let a_D=κ_{d−1}P(D), κ_k=unit k-ball volume, κ_0=1. Write ψ=Γ'/Γ and γ_E Euler constant. Then
H_D(t)=|D|−P(D)t log(1/t)/π−B_D t+o(t),
Q_D(t)=|D|−P(D)t log(1/t)/π−[B_D+P(D)/π]t+o(t),
where the finite explicit geometry functional is
B_D= c_d ∫_0^∞ [F_D(r)−a_D r 1_{r<1}]/r² dr − [P(D)/(2π)] [ψ((d+1)/2)+γ_E].
In particular,
lim_{t↓0}(H_D(t)−Q_D(t))/t=P(D)/π.

For the unit ball B⊂R^d,
B_B+P(B)/π = (P(B)/π)[2+log2−ψ((d+1)/2)−γ_E].
This coefficient is strictly positive exactly when d≤16, and strictly negative exactly when d≥17. Thus the claimed expansion exists with explicit constants, but its assertion of a positive order-t coefficient is false in every dimension ≥17, including d17 itself. The t log term remains positive and dominates, so there is no contradiction with positive heat loss. No higher-order remainder beyond o(t), no non-Cauchy all-order claim, no hardware or empirical validation.

## 2. Deterministic path-volume first variation and endpoint residual domination

The following geometry holds for any bounded càdlàg path z_s, 0≤s≤1, z_0=0. Put M=sup_s|z_s|, K_t(z)={x∈D:x+t z_s∈D for every s∈[0,1]}, E_t(z)=D∩(D−t z_1). Then for every fixed path,
lim_{t↓0} (|D|−|K_t(z)|)/t = ∫_∂D sup_s ν(p)·z_s dS_p,
lim_{t↓0} (|D|−|E_t(z)|)/t = ∫_∂D (ν(p)·z_1)_+ dS_p.

Proof: If M=0 all zero. For t small tM lies inside a fixed tubular collar on which signed distance ρ (negative inside) is C^{1,1}, has gradient ν on boundary, and interior normal coordinates x=p−uν(p), 0<u<collar width, have volume element (1+O(u))du dS uniformly (valid a.e. for C^{1,1}; the usual positive reach tubular formula). Any x farther than tM from complement cannot be lost. Set u=t a, 0≤a≤M. Uniformly for all s,
ρ(p−t aν+t z_s)=t(ν·z_s−a)+O(t² M²)
by the Lipschitz gradient on the collar. Thus if a lies below sup_s ν·z_s by more than C tM², there is some actual s with strictly positive signed distance, and x is lost. If a lies above the supremum by more than that error, all signed distances negative and x retained. Threshold is inside [0,M] because path includes zero; endpoint-only requires max(0,ν·z_1). Squeezing integrals in a with the collar Jacobian proves both limits, even if the supremum is only approached at a left limit. Measurability can be handled by using path closure for strict inequalities; in probabilistic use actual killed first-exit event is measurable and all volume statements are sandwiched by measurable tube regions. No convexity of D needed.

Crucially the difference of the two volumes has much better domination than M. Define
R(z)=sup_s min(|z_s|,|z_s−z_1|).
Then for all t>0,
0≤|E_t(z)|−|K_t(z)|≤C_D t R(z).
Indeed any x∈E_t(z) lost from K_t has at some time x+t z_s outside D (if loss is approached only on boundary the same weak distance inequality holds). Either |z_s|≤R or |z_s−z_1|≤R. In the first case dist(x,D^c)≤tR, in the second dist(x+t z_1,D^c)≤tR. Both x and x+t z_1 lie inside D. The two possible sets are an inner boundary layer of width tR and a translate thereof. Their volume is ≤2C tR at small widths by the collar formula, and ≤2|D|≤(2|D|/r_0)tR for widths≥fixed collar r_0. This establishes the bound uniformly in the endpoint displacement, even when arbitrarily large. For fixed path, subtracting the above limits gives
lim_{t↓0} (|E_t|−|K_t|)/t = ∫_∂D [sup_s ν·z_s−(ν·z_1)_+]dS.
The nonnegative scalar integrand is itself ≤R(z): for every s either ν·z_s≤|z_s|≤R or ν·z_s≤ν·z_1+R.

## 3. Two-displacement tail cancellation and killed/ordinary difference

Let X^{(α)} be isotropic symmetric stable with exponent |ξ|^α and α∈[1,3/2]. Its Lévy density c_{d,α}|z|^{-d−α} has bounded constants uniformly on this compact α range. For u≥1,
P(sup_{0≤s≤1}|X_s^{(α)}|>u)≤C_d u^{−α}.
To see this uniformly, split jumps at u/2: probability any larger jump ≤∫_{|z|>u/2}ν(dz)=O(u^−α); truncated symmetric compensated process is a square-integrable martingale with E|M_1|²=∫_{|z|≤u/2}|z|²ν(dz)=O(u^{2−α}); Doob L² maximal inequality gives the same tail. Uniformity follows α bounded away from0,2. The Cauchy process itself is α=1.

For R=R(X^{(α)}), a second large displacement is necessary. If R>u, choose s with |X_s|>u and |X_s−X_1|>u. Then τ=inf{v≥0: |X_v|>u/2}≤s≤1, and after τ there is a time v≤1 with |X_v−X_τ|>u/2, since otherwise both X_s and X_1 would be within u/2 of X_τ, contradicting their separation. Strong Markov at τ (the first open-threshold hitting time is a stopping time under the usual right-continuous filtration; one can use closed threshold ≥u/2 likewise) and the preceding tail bound give
P(R>u) ≤ P(τ≤1) P(sup_{v≤1}|X_v|>u/2) ≤ C'_d u^{−2α}.
The estimate also holds on threshold boundary by enlarging constants or replacing u/2 by u/3, and τ≤s remains true. It shows E R finite, uniformly integrable for α∈[1,3/2]. This is the main cancellation: E sup|X| may diverge at α=1, but the part of the trajectory not explained by either endpoint has integrable size.

By Cauchy process scaling, (X_{ts})_{s∈[0,1]} equal in distribution to (t X_s) (as càdlàg path law). Fubini therefore gives H_D(t)=E|E_t(X)| and Q_D(t)=E|K_t(X)|. For the latter, τ_D>t is equivalent to every actual sampled path position up through t lying inside D, almost surely: an attained exit by t plainly violates it, and if the infimum of outside times is finite, right continuity and closed complement imply first exit is attained. In the sole possible case of exit time t as a limit from above, right continuity gives the same conclusion. Thus the path-volume representation is exact. Apply deterministic limits and dominated convergence with C_D R to obtain
lim_{t↓0} (H_D−Q_D)/t
 = ∫_∂D E[sup_{0≤s≤1} ν·X_s−(ν·X_1)_+]dS
 = P(D) c_*,
where c_* is the scalar symmetric normalized Cauchy supremum-minus-positive-endpoint expectation. It is finite by R domination and rotational invariance. This is a universal local coefficient even for nonconvex domains. We now evaluate it exactly.

## 4. Exact constant via stable approximation and Spitzer identity

In dimension one, write Y^{(α)} for symmetric stable exponent |ξ|^α, M^{(α)}=sup_{s≤1}Y_s^{(α)}, and c(α)=E[M^{(α)}−(Y_1^{(α)})_+]. For α>1 both positive-term expectations finite by the tail bound above (for fixed α). Classical Spitzer combinatorial expectation identity for iid increments on an n-step grid gives E max_{k≤n}Y_{k/n}=Σ_{k=1}^n E(Y_{k/n})_+/k. Along dyadic meshes the maxima increase to the supremum of the càdlàg path (right continuity and endpoint included), and stable self similarity gives
E M^{(α)}= E(Y_1^{(α)})_+ lim_{n→∞} n^{-1/α} Σ_{k=1}^n k^{1/α−1}
= α E(Y_1^{(α)})_+.
The sum limit α follows by the elementary Riemann integral of x^{1/α−1} on (0,1], integrable at zero; or integral comparison. This identity is classical Spitzer, not new. Citation: F. Spitzer, A combinatorial lemma and its application to probability theory, Trans. AMS82 (1956)323–339.

The positive first moment equals Γ(1−1/α)/π. Indeed use |x|=(2/π)∫_0∞(1−cos(ux))/u² du, Tonelli, symmetry, and characteristic function exp(−u^α). Integration by parts:
E(Y_1)_+=(1/π)∫_0∞(1−exp(−u^α))/u² du
=(α/π)∫_0∞ u^{α−2} exp(−u^α)du
=Γ(1−1/α)/π.
The boundary terms vanish because α>1 at u0 and 1/u at infinity. Thus c(α)=(α−1)Γ(1−1/α)/π.

As α↓1, Y^{(α)} converges in Skorokhod J1 on [0,1] to normalized Cauchy process; this is the standard Lévy process convergence theorem from continuous convergence of characteristic exponents, or can be verified here: finite-dimensional distributions follow by independent increments, tightness from compact containment by the maximal tail and Aldous increments estimate P(sup_{v≤δ}|Y^{(α)}_v|>ε)≤C δ ε^{−α} for sufficiently small δ by stable scaling and uniform tail. At the deterministic endpoint t=1 no fixed jump of a Lévy process, so identification valid. Supremum and endpoint are continuous under J1 (sup invariant under onto time changes, endpoint fixed), hence the nonnegative differences converge in distribution. They are ≤R and UI by uniform u^-2α tail, so expectations converge. Since Γ(x)~1/x at zero and 1−1/α=(α−1)/α, c_* = lim_{α↓1}c(α)=1/π. This avoids illicit subtraction of two infinite Cauchy expectations and derives the finite constant independently of special supremum densities. Combined with §3 proves claimed universal correction.

## 5. Ordinary regular coefficient and all-domain explicit expansion

The deterministic endpoint geometry of §2 applied to z_1=θ gives more than pointwise: with M=1 the remainder is O(r²) uniformly θ, so
F_D(r)=a_D r+O_D(r²)
as r↓0. Here ∫_{S^{d−1}}(ν·θ)_+dθ=κ_{d−1}, an elementary projection-area integral (d1 count signs gives1). Also F_D(r)≤|S^{d−1}| |D| for all r. By the explicit kernel and change to polar coordinates,
(|D|−H_D(t))/t=c_d∫_0∞ r^{d−1} F_D(r)/(t²+r²)^{(d+1)/2}dr.
Subtract the linear part a_D r 1_{r<1}. The residual integrand tends pointwise to [F_D(r)−a_D r 1_{r<1}]/r² and is dominated in absolute value by its absolute value, integrable by the O(r²) small-radius remainder and bounded large-radius F_D. The removed term equals a_D times
I_d(t)=∫_0^1 r^d/(t²+r²)^{(d+1)/2}dr
=∫_0^{1/t} u^d/(1+u²)^{(d+1)/2}du
= (1/2)∫_0^{1/(1+t²)} v^{(d−1)/2}/(1−v) dv.
Let a=(d+1)/2. Splitting v^{a−1}=1+(v^{a−1}−1) gives
I_d(t)=log(1/t)−(ψ(a)+γ_E)/2+o(1)
using standard digamma integral ψ(a)+γ_E=∫_0^1(1−v^{a−1})/(1−v)dv. Since c_d a_D=P(D)/π by Gamma volume identity, formula for B_D follows. Then Q expansion follows by subtraction of the proven universal t correction. This proves full expansion with explicit finite geometry term on all nonempty smooth bounded D, no convexity needed. The choice of radius1 cutoff is a fixed reference scale; changing it gives cancelling constants.

## 6. Unit ball: explicit coefficient and exact sign threshold

For B unit ball, fix θ, decompose x=y+sθ with y∈θ^⊥, |y|<1, chord length ℓ(y)=2 sqrt(1−|y|²). The intersection loses min(r,ℓ(y)) of each chord under translation rθ. Thus F_B(r)=|S^{d−1}|∫_{B^{d−1}} min(r,ℓ(y))dy and a_B=|S^{d−1}| κ_{d−1}=κ_{d−1} P(B). For each ℓ>0,
∫_0∞ [min(r,ℓ)−r 1_{r<1}]/r² dr=1+log ℓ,
by splitting at ℓ and1 (both possible cases). The integral of the absolute value over r is bounded by1+|log ℓ|; this is integrable in y up to |y|=1, so signed Fubini justified. For d=1 interpret 0-dimensional ball as one point chord length2. For d≥2 the squared radius U=|y|² of uniform y in B^{d−1} has density b u^{b−1} on (0,1), b=(d−1)/2. Hence E log(1−U)=ψ(1)−ψ(1+b)=−γ_E−ψ((d+1)/2) by differentiating beta integral (log integrable). Therefore mean log ℓ=log2−(ψ((d+1)/2)+γ_E)/2, which also holds for d1 since ψ(1)=−γ_E.

Insert into B_D:
B_B=(P(B)/π)[1+log2−ψ((d+1)/2)−γ_E],
and the spectral order-t coefficient is B_B+P(B)/π, as claimed. Digamma ψ is strictly increasing on (0,∞) from its integral or derivative. For d17, a=9 and ψ(9)+γ_E=H_8=761/280>27/10, whereas 2+log2<27/10 (exp(7/10)>1+7/10+(7/10)^2/2+(7/10)^3/6>2). Thus all d≥17 have strictly negative spectral coefficient. At d16, a=17/2 and ψ(17/2)+γ_E=2Σ_{k=1}^8(2k−1)^−1−2log2 by recurrence and ψ(1/2)=−γ_E−2log2. The odd reciprocal sum is exactly91072/45045. Since log2=2atanh(1/3)>2(1/3+1/81)=56/81, we have
2Σ odd reciprocals =182144/45045 < 110/27 = 2+3×56/81 < 2+3log2,
the rational inequality by cross multiplication (110×45045−27×182144=37062>0). It follows ψ(17/2)+γ_E<2+log2, so all d≤16 have strictly positive coefficient. Thus no zero coefficient in integer dimensions, and exact sign switch occurs between 16 and17.

This answers the source's substantial spectral third-term question and refutes its all-d positive-coefficient formulation, while recovering credited lower-dimensional and ordinary heat content cases. No claim regarding other stable exponents' higher terms, no external acceptance or priority certainty.
