# Fractional Ornstein–Uhlenbeck evolution on power-law growing domains: exact Beta–Gaussian long-time law and all-moment phase diagram

Mathematical manuscript, December 26, 2026. Two independent internal cold mathematical and source audits passed. Priority remains provisional; no external peer review.

## Source and scope

F. Le Vot, S. B. Yuste and E. Abad, "Standard and fractional Ornstein-Uhlenbeck process on a growing domain", Phys. Rev. E 100, 012142 (2019), DOI 10.1103/PhysRevE.100.012142, https://arxiv.org/pdf/1904.12814. The actual target is the subdiffusive model of §IV (preprint Eq. (15), published Eq. (16), with the harmonic specialization), and the missing analytic propagator in §IV D (arXiv physical page 29). The published author PDF is https://fisteor.cms.unex.es/wp-content/uploads/sites/11/2023/03/santos-14.pdf. The paper derives the signed first and second moments, including the three second-order asymptotics preprint Eq. (49) (published Eq. (50)), but does not obtain the full long-time physical distribution. Its discussion immediately after preprint Eq. (49) (published Eq. (50)) associates a sufficiently slow growth with a stationary state, and fast growth with diverging variance. The result below makes an important distinction: for every finite power-law growth exponent, even when variance grows without bound, the physical one-time laws converge to a proper nondegenerate probability distribution. This is a statement about convergence in distribution, not an invariant law of a time-homogeneous process.

We study the exact time-dependent coefficients of the source limiting FFPE, with force acting at jump times, not physical-time continuous force, and deterministic initial physical coordinate x0. Subdiffusive exponent 0<α<1, D=Dα>0, β=κ/ξα=1/t_r^α>0. The normal case α=1 is not included. The stochastic representation employs an operational OU process with *coupled* time-dependent noise; it is not the static OU process independently time changed.

Primary prior for such coupled representations: B. I. Henry, T. A. M. Langlands and P. Straka, "Fractional Fokker–Planck equations for subdiffusion with space- and time-dependent forces", https://arxiv.org/abs/1004.4053; P. Straka and B. I. Henry, "Lagging and leading coupled continuous time random walks, renewal times and their joint limits", https://arxiv.org/abs/1005.2369. Inverse stable subordinator and undershoot laws are classical. The contribution here is deriving the growing-domain physical limit, its exact heavy tail, and moments of every positive real order, rather than a new general time-change construction or the already-known source second-moment asymptotics. Before work and again at freezing, exact 1904.12814 search on the user's live math repository returned no files. Conventional and specialist title/arXiv+undershoot+limiting propagator searches located the original and related coupled CTRW literature but no exact matching limit; this is provisional priority screening, not proof of novelty.

## Theorem

Let a(t)=(1+t/t0)^γ, t0>0, γ real. Let S be standard α-stable subordinator, E_t=inf{s:S_s>t}, B independent standard Brownian motion. Define X on operational time by
    X_s = x0 exp(-βs) + sqrt(2D) ∫_0^s exp(-β(s-r)) a(S_{r-})^{-1} dB_r,
and physical position Y_t=a(t) X_{E_t}.

This is the canonical coupled inverse-stable realization of the source FFPE. Let U have Beta(α,1−α) law and Z independent N(0,D/β). Then
    (S_{E_t-}/t, Y_t) ⇒ (U,U^{-γ} Z).
In particular the limit is a proper nondegenerate distribution for every γ. For γ>0 its symmetric absolute tail satisfies
    P(|U^{-γ}Z|>R) ~ E|Z|^{α/γ}/[α B(α,1−α)] R^{-α/γ}.
Write m_p=E|Z|^p, p>0. Then:
* If pγ<α, E|Y_t|^p → m_p B(α−pγ,1−α)/B(α,1−α).
* If pγ=α, E|Y_t|^p ~ m_p log(t)/[Γ(α)Γ(1−α)].
* If pγ>α, E|Y_t|^p ~ a(t)^p t^{-α} C_p, where
    C_p=Γ(1−α)^{-1} ∫_0^∞ E|X_s|^p ds ∈ (0,∞).
No limitation to integral p, x0=0, or γ below the variance transition. The finite constant in the supercritical regime generally retains early-time and initial-condition information.

## 1. Matching the source FFPE exactly

Define the joint occupation measure Q(dy,dx)=E∫_0^∞ δ_(S_s,X_s)(dy,dx) ds. Its y-marginal is u(y)dy with u(y)=y^{α−1}/Γ(α): its Laplace transform is ∫_0^∞exp(−s λ^α)ds=λ^{−α}. The stable Lévy tail is ν((v,∞))=v^{−α}/Γ(1−α).

Stable paths are strictly increasing, driftless, and cross a deterministic positive t by a jump almost surely. For completeness the expected number of jumps straddling t strictly is ∫_0^t u(y)ν((t−y,∞))dy=1 by the Beta identity; the count is at most one. At this jump X is continuous. Compensation with the predictable pre-jump variables therefore gives the exact measure identity, for every bounded measurable spatial test,
    P_t(dx)=Law(X_{E_t})(dx)=1/Γ(1−α) ∫_0^t (t−y)^{−α} Q(dy,dx).
Interpret this as time fractional integration of the locally finite measure, so D_t^{1−α}P=Q in distributions (the Riemann–Liouville derivative is d/dt I^α; I^α I^{1−α}=I^1).

For f smooth compactly supported, conditional on the entire S path, the Brownian integral has deterministic bounded coefficient on the interval through E_t (use the predictable left limit). E_t is independent of B and E E_t=t^α/Γ(1+α), obtained by integrating the potential marginal up to t. Itô's formula and Fubini give
    ⟨f,P_t⟩−f(x0)= ∫_0^t ∫ [−βx f'(x)+D a(y)^{−2} f''(x)] Q(dy,dx).
Indeed the times before E_t are precisely those with S_s≤t, up to a null set of operational times. Thus
    ∂_t P_t = (D/a(t)^2) ∂xx D_t^{1−α}P_t + β ∂x(x D_t^{1−α}P_t),
with P_0=δ_x0, the source fractional OU equation. The physical coordinate conversion is Y_t=a(t) X_{E_t}; its probability measure is the properly normalized dilation. The order of the scalar time factor and fractional derivative is crucial.

This constructs the exact canonical stochastic law for the limiting equation. No uniqueness of every unrestricted distributional solution of this PDE is asserted. The stochastic law also agrees with the source moment equations: for polynomial f the preceding argument is justified by uniform conditional Gaussian moment bounds on bounded physical-time intervals, and each integer-order moment solves the scalar fractional Volterra recurrence from lower moments with prescribed initial value. For locally bounded moments the recurrence has unique solution by usual Volterra iteration (apply I^α to the corresponding Riemann–Liouville equation, or solve the linear recurrence by Laplace transform after restricting to a finite interval). The distributions at fixed t have Gaussian-type tails since a is bounded above and bounded away from zero on [0,t], so their moments determine them. The conclusion is about the source continuum limiting FFPE, not every microscopic waiting-time/jump-law model at finite step scale.

## 2. Beta undershoot and weak limit

The preceding compensation calculation also identifies the pre-crossing value:
    P(S_{E_t-}∈dy)=u(y)(t−y)^{−α}dy/Γ(1−α),   0<y<t.
Hence U_t=S_{E_t-}/t has exactly the indicated Beta law for every t.

Stable scaling permits all *one-time marginal calculations* on one common S path: the rescaled operational path S_(t^α r)/t has the law of S_r, with crossing time distributed as t^α E_1. On this path put E=E_1, U=S_{E-}, 0<U<1, E>0. Conditional on S, Y_t is Gaussian with mean a(t)x0 e^{−β t^α E} and variance
    V_t = 2D ∫_0^{t^α E} e^{−2βℓ} [a(t)/a(t S_{E−ℓ/t^α})]^2 dℓ.
At each positive fixed lag ℓ, S_{E−ℓ/t^α}→U. The ratio tends U^{−γ}. The mean tends zero.

For γ≤0 all ratios are at most one. Dominated convergence on [0,∞), extending by zero past the endpoint, yields V_t→(D/β)U^{−2γ}. For γ>0, on ℓ≤(t^α E)/2 the ratio is eventually bounded by a finite pathwise constant, since S_{E/2}>0. On the rest the integral is at most (D/β) a(t)^2 exp(−β t^α E), which tends zero pathwise. Dominated convergence on the first part gives the same limit. This proves joint weak convergence with U via conditional characteristic functions or a shared independent N(0,1). The shared scaling argument is not a claim of almost-sure convergence of Y_t on the original physical trajectory.

For γ>0, the Beta cdf F satisfies F(z)~z^α/[α B(α,1−α)] as z↓0 and F(z)≤C z^α for 0≤z≤1. Conditional on |Z|, the absolute-tail probability is F(min(1,(|Z|/R)^{1/γ})). Multiplication by R^{α/γ} and dominated convergence, dominated by C|Z|^{α/γ}, proves the tail coefficient in the theorem. All limiting moments below the tail threshold are the stated independent Beta–Gaussian moments. For γ≤0, the original physical conditional variance is at most D/β and mean bounded by |x0|. Thus uniform integrability at every finite p establishes the subcritical claim directly.

## 3. Stable potential bridge and its integrable envelope

We treat γ>0 from now on. Define h_p(y)dy=E∫_0^∞ |X_s|^p 1_{S_s∈dy}ds. This is finite locally and h_p≤C_p' u near zero, since growing a≥1, so conditional variance and mean of X_s are uniformly bounded.

We will prove both
    h_q(y) ≤ C [ y^{α−1−qγ} + y^{−1−α}(1+∫_0^{y/2} u(z)a(z)^{−q}dz) ], y≥1,   (A)
and
    h_p(y) ~ m_p u(y)a(y)^{−p}, if pγ≤α.   (B)
These estimates are the main refinement over weak convergence: rare small undershoots govern the high moments, and a simple dominated-convergence argument on the Beta limit would be invalid there.

A standard stable density estimate used below is p_s(y)≤Cα s y^{−1−α} for all s,y>0. One verification: the stable density admits the branch-cut inverse Laplace formula
    p_s(y)=π^{-1}∫_0^∞ e^{−yr−s r^α cos(πα)} sin(s r^α sin(πα)) dr.
This follows from the principal-branch Bromwich inversion by deforming along the negative real axis: the small circle contributes zero, near the imaginary directions the factor exp(−s Re z^α) decays exponentially in |z|^α, and farther left exp(y Re z) dominates exp(s|z|^α). For y≥s^{1/α}, scale r=v/y and bound the sine by (s/y^α)v^α sin(πα) and the exponential by exp(−v+v^α); the latter is integrable against v^α. For y<s^{1/α}, Fourier inversion using characteristic modulus exp(−s |ξ|^α cos(πα/2)) bounds the density by Cα s^{−1/α}≤Cα s y^{−1−α}. The estimate is classical stable density theory, not a new part of this work.

Conditional variance at operational time s is 2D∫_0^s e^{−2βℓ}a(S_{s−ℓ})^{−2}dℓ (left vs right value irrelevant for this Lebesgue integral). Split lags into [k,k+1] and use monotonicity of the scale factor. With a(0)=1, this variance is at most C∑_{k≥0} e^{−2βk} a(S_(s−k−1)_+)^{−2}. For general q>0, weighted Jensen when q/2≥1 and subadditivity when q/2<1, together with the elementary shifted Gaussian moment inequality, give
    E_B |X_s|^q ≤ C_q ∑_{k≥0} e^{−c_q k} a(S_(s−k−1)_+)^{−q}.
The decaying mean term is absorbed by terms k≥s, choosing c_q≤qβ. Here conditional expectation E_B is given the full S path, and positive constants may depend on the fixed parameters.

For the contribution of the k-th term to h_q, split s≤k+1 and s>k+1. The first is bounded by C(k+1)^2 y^{−1−α} via the density estimate. By independent increments and integration over s−k−1 in the second, it is
    ∫_0^y u(z) a(z)^{−q} p_{k+1}(y−z) dz.
On z>y/2, the first factors are bounded by C y^{α−1−qγ}; integration of the remaining density is at most one. On z≤y/2, the density is at most C(k+1)y^{−1−α}. Summation with exp(−c_q k) proves (A) for a.e. y, with a universal choice of versions. The integral in (A) is O(y^{α−qγ}) when qγ<α; O(log y) at equality; O(1) when qγ>α. In particular, if qγ<2α, then
    sup_{y≥1} [a(y)^q h_q(y)/u(y)] < ∞
as an essential supremum.

For (B), disintegrate the potential measure of (s,(S_r)_{r≤s}) at S_s=y. Its probability kernel Q_y at y>0 has terminal-time density p_s(y)/u(y), then the ordinary stable bridge to y at time s. Brownian motion remains independent in this disintegration. Stable scaling gives Q_y exactly from Q_1 by multiplying time by y^α and positions by y. To be precise the bridge can be constructed by the Markov density formula for finite partitions; its restriction strictly before s is absolutely continuous with respect to the unconditioned subordinator. Hence it is strictly increasing there. At its terminal time its left limit equals the endpoint almost surely: conditional on terminal y=1, for fixed s with positive density, the mass of residual S_s−S_r>ε is bounded by
    [sup_z p_r(z)/p_s(1)] P(S_{s−r}>ε),
which tends to zero as r↑s, using uniformly bounded density for r≥s/2. Monotonicity yields the claimed left limit almost surely. Thus the bridge local-memory calculation is exactly that of Section 2, with t replaced by y and terminal U=1, terminal time s sampled from p_s(1)/u(1). It proves under Q_y
    a(y) X_s ⇒ Z.
The essential uniform q moment bound just proved provides uniform integrability for any pγ≤α: choose q>p so qγ<2α. Therefore E_(Q_y)|a(y)X_s|^p→m_p, or (B), in the density version just constructed. This argument uses no independence between the operational terminal time and the terminal stable bridge.

## 4. Moment phase diagram

For nonnegative unbounded test |x|^p, compensation by monotone convergence gives the exact integral
    E|Y_t|^p = a(t)^p/Γ(1−α) ∫_0^t (t−y)^{−α} h_p(y)dy.  (C)
If pγ<α and γ>0, use (A),(B): h_p(y)~m_p t0^{pγ} y^{α−1−pγ}/Γ(α), bounded by C y^{α−1−pγ} for y≥1. The contribution y≤1 after multiplication by a(t)^p is O(t^{pγ−α})→0. On the remainder change y=t v and dominate by C v^{α−1−pγ}(1−v)^{−α}, integrable. The limiting coefficient is m_p B(α−pγ,1−α)/[Γ(α)Γ(1−α)], as required.

If pγ=α, h_p(y)~m_p t0^α/[Γ(α)y]. Divide the convolution integral by t^{−α}log t. The contribution y≤1 is negligible; for 1≤y≤δt the kernel divided by t^{−α} lies between 1 and (1−δ)^{−α}, and the integral of h_p divided by log t tends its asymptotic coefficient. For δt<y<t the bound C/y gives Oδ(t^{−α}). Sending δ↓0 proves the stated log coefficient after multiplication by a(t)^p~t^α/t0^α.

If pγ>α, (A) shows h_p integrable at infinity; local integrability was already proved. On y≤t/2 dominated convergence yields
    t^α ∫_0^{t/2}(t−y)^{−α}h_p(y)dy → ∫_0^∞ h_p(y)dy.
On t/2<y<t, (A) bounds the error after multiplication by t^α by O(t^{α−pγ}+t^{−α})→0. Finally ∫h_p=∫ E|X_s|^p ds by Tonelli, positive because D>0 and every finite positive operational time has strictly positive conditional variance. This gives exact (C) in the third regime.

## 5. Comparison with the prior source and interpretation

For p=2 and x0=0, m_2=D/β. The subcritical Gamma ratio is Γ(α−2γ)/[Γ(α)Γ(1−2γ)]. The critical coefficient is D sin(πα)/(βπ). For 2γ>α, direct conditional Itô isometry and Tonelli give
    ∫_0^∞ E X_s^2 ds = x0²/(2β)+(D/β)∫_0^∞ u(y)a(y)^{−2}dy
    = x0²/(2β)+(D/β)t0^α Γ(2γ−α)/Γ(2γ).
Hence at x0=0 the supercritical coefficient is (D/β) Γ(2γ−α)/[Γ(2γ)Γ(1−α)] times (t/t0)^{2γ−α}. These are precisely prior preprint Eq. (49) (published Eq. (50)), with β=1/t_r^α. No novelty claim for p=2 at x0=0. The signed first moment x0 a(t) E_α(−β t^α), also derived in the source preprint Eq. (43) (published Eq. (44)), remains valid even when the limit's first absolute moment is infinite. The cancellation in a symmetric limiting distribution is not uniform integrability.

The law itself is the new target: despite variance divergence in preprint Eq. (49) (published Eq. (50)), all finite power-growth exponents retain a tight probability distribution at typical physical scales. The limit changes continuously with γ and has exact Gaussian-mixture form, polynomial tails for growth, and uniformly bounded Gaussian conditional variance for contraction. In particular no power-law growth makes |Y_t| tend to infinity in probability, even when its absolute moments diverge. This does not contradict the source's moment formulas, and is not claimed as an accepted published correction.

No statement is made about exponential scale factors, about continuous-force-during-waiting variants, or about pathwise stationary convergence.
