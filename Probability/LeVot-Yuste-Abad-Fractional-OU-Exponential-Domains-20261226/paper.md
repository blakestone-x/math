# Exponential growth and contraction in the fractional Ornstein–Uhlenbeck process: pathwise expansion and random contraction logarithmic rates, random normalization and exact all-moment asymptotics

Mathematical companion, December 26, 2026; two independent internal cold mathematical audits passed. Priority remains provisional. This is the same source program as the power-law manuscript, not a separate named problem.

Source F. Le Vot, S. B. Yuste, E. Abad, "Standard and fractional Ornstein-Uhlenbeck process on a growing domain", Phys. Rev. E 100, 012142 (2019), DOI10.1103/PhysRevE.100.012142; version of record author PDF https://fisteor.cms.unex.es/wp-content/uploads/sites/11/2023/03/santos-14.pdf, arXiv https://arxiv.org/pdf/1904.12814 (preprint title includes initial "The"). Published §IV C and D (physical pp12–13), arXiv §IV C and D (pp24–29); known signed mean and second moments for exponential scale factors, propagator numerically computed. The preceding power-law companion establishes the exact canonical coupled CTRW fractional OU representation and potential-bridge method. Its source header and subsection references use the corresponding published numbering (arXiv Eq49 = published Eq50). Reference to its mathematical content: exact16281 B SHA6bb557213e3858023b604258deadc73cffd4be35371c066c79146dc1b7466727. Coupled CTRW time changes and inverse stable laws are prior, as credited there. Current repo exact ID at freezing zero; conventional source+exponential+undershoot/logarithmic limiting law searches return source but no identical result. Priority remains provisional.

## 1. Exact model and theorem

Let 0<α<1, D>0, β>0, x0 real, S standard α-stable subordinator, E_t=inf{s:S_s>t}, B independent Brownian motion. For H≠0, a(t)=e^{Ht},
    X_s=e^{-βs}(x0+sqrt(2D)∫_0^s e^{βr−H S_{r-}}dB_r),
    Y_t=e^{Ht}X_{E_t}.
This is the identical source weak fractional Fokker–Planck equation in the comoving frame
    ∂_t P_t = D e^{-2Ht} ∂xx D_t^{1−α}P_t + β ∂x(x D_t^{1−α}P_t),
as proved for general positive locally bounded scale factor in the power-law manuscript via predictable crossing compensation and Itô. The result is for jump-time force, not other fractional OU models.

(A) Expansion H>0. On the original probability space, almost surely
    e^{β E_t−Ht}Y_t → Q∞ := x0+sqrt(2D)∫_0^∞ e^{βr−H S_{r-}}dB_r.
The random variable Q∞ is finite and conditionally Gaussian given S with strictly positive finite variance. It is nonzero almost surely. In particular
    log|Y_t|/t → H almost surely;
    (log|Y_t|−Ht)/t^α ⇒ −β E_1.
For every p>0,
    E|Y_t|^p ~ e^{pHt} t^{-α} [Γ(1−α)]^{-1}∫_0^∞ E|X_s|^p ds,
where the last integral is finite and strictly positive. No finite-moment assertion about Q∞ is made.

(B) Contraction H=−h<0. With U~Beta(α,1−α),
    (S_{E_t-}/t, log|Y_t|/t) ⇒ (U,−h(1−U)).
In particular Y_t→0 in probability; the typical logarithmic contraction rate is nondegenerate, despite the power decay of every fixed absolute moment. Define the centered Gaussian mixture G_h by its conditional variance given an independent stable subordinator S:
    V_h=2D∫_0^∞ e^{-2βℓ−2h S_ℓ}dℓ,  G_h=√V_h N,
where N standard normal independent. For every p>0,
    E|Y_t|^p ~ t^{α−1} (ph)^{α−1} E|G_h|^p /Γ(α).
All constants independent of x0. More strongly, as Radon measures on R\{0},
    t^{1−α} Law(Y_t) → μ_h vaguely,
    ∫ f dμ_h = [Γ(α)Γ(1−α)]^{-1} ∫_0^∞ v^{-α} E f(e^{-hv}G_h) dv
for every continuous compactly supported f vanishing near zero. This rare-event measure is finite on compact subsets away from zero and identifies the population responsible for nonvanishing-order excursions and all moment prefactors. For any ε>0 it also yields the exact equivalent of P(|Y_t|>ε) by analogous dominated convergence (not requiring compact support for this indicator, since the mixture has no atoms at ±ε).

(C) Static H=0 is the γ=0 case of the prior companion: convergence to N(0,D/β) with all positive absolute moments. All statements exclude α=1; classical Brownian OU has a different exponential-growth threshold.

## 2. Expansion pathwise and logarithmic law

S_r/r→∞ almost surely: the iid nonnegative unit increments have infinite mean (differentiate the Laplace transform e^{-λ^α} at zero), so applying the ordinary strong law to every truncated increment sequence and then monotonicity between integers proves divergence. Same for left limits by sandwiching preceding integer. Hence the random integral ∫_0^∞ e^{2βr−2H S_{r-}}dr is finite almost surely, strictly positive. Conditional on S the Brownian stochastic integral converges almost surely and in conditional L² by the usual bounded-quadratic-variation martingale convergence theorem. Integrating the conditional conclusion over S proves the first claim. E_t→∞ almost surely, since S is finite at every finite time; also E_t/t→0 almost surely by S_r/r→∞, noting S_{E_t-}≤t and using the left-limit ratio. The conditional normal distribution of Q∞ has no atom at zero. Thus eventually the random normalized variable is separated from zero, giving
    log|Y_t|=Ht−β E_t + log|Q∞|+o(1) almost surely.
This proves the first log law; E_t/t^α has exactly the law of E_1 by stable scaling, so Slutsky gives the second without any independence claim about the residual log term. In particular |Y_t|→∞ almost surely for all H>0, much stronger than divergent variance alone.

## 3. Expansion moments

Use h_p(y)dy=E∫_0^∞|X_s|^p 1_{S_s∈dy}ds, u(y)=y^{α−1}/Γ(α), and the compensation identity from the power-law manuscript:
    E|Y_t|^p=e^{pHt}/Γ(1−α) ∫_0^t (t−y)^{−α}h_p(y)dy.    (1)
For H>0 the conditional variance is bounded by D/β and conditional mean by |x0|. Therefore h_p≤C u locally.

Precisely the unit-lag variance decomposition and Gaussian moment argument of Section3 of the power-law manuscript gives
    E_B|X_s|^p ≤ C∑_{k≥0}e^{-c k} e^{-pH S_(s−k−1)_+}.
The stable density estimate p_r(y)≤C r y^{-1−α} is justified in that manuscript. Integrate each term with terminal S_s=y: s≤k+1 contributes at most C(k+1)^2 y^{-1−α}; s>k+1 gives the convolution of u(z)e^{-pHz} with p_{k+1}(y−z). On z≤y/2 use the density estimate times the finite integral ∫_0∞u(z)e^{-pHz}dz; on z>y/2 bound u(z)e^{-pHz} by C y^{α−1}e^{-pHy/2} and integrate remaining density ≤1. Summing exponentially weighted k gives
    h_p(y)≤ C [y^{-1−α}+y^{α−1} e^{-pHy/2}], y≥1.  (2)
Hence h_p integrable globally. In (1), on y≤t/2 dominated convergence after multiplying the convolution by t^α gives ∫h_p. On y>t/2 estimate (2) gives error O(t^{-α}+t^α e^{-pHt/4})→0 after this multiplication. Positivity follows from positive conditional variance. Tonelli identifies ∫h_p as stated. This is an ordinary-moment result separate from the almost-sure random normalization; neither implies moments of Q∞.

## 4. Typical exponential contraction logarithmic law

For H=−h<0, scale the stable path to t=1, write E=E_1 and U=S_{E-}∈(0,1) almost surely. Conditional physical variance in the resulting one-time coupling is
    W_t=2D∫_0^{t^α E} e^{-2βℓ} exp[−2ht(1−S_{E−ℓ/t^α})]dℓ.
For all lags S_{E−ℓ/t^α}≤U, so W_t≤(D/β)e^{-2ht(1−U)}. For any fixed 0<δ<E, integrate only over δ t^α/2≤ℓ≤δ t^α:
    W_t≥D δ t^α e^{-2βδ t^α} exp[−2ht(1−S_{E−δ})].
Divide the logs by 2t. As α<1, let t→∞ and then δ↓0 (pathwise), obtaining log W_t/(2t)→−h(1−U). The conditional mean is x0 e^{-ht−βt^α E}; if x0≠0 its logarithm divided by t tends −h, strictly less than −h(1−U). Therefore mean divided by √W_t tends 0, also true if x0=0. Use a shared independent standard Gaussian N so that conditional Y_t has the law of mean+√W_t N. Since N≠0 almost surely, log absolute of the second factor divided by t tends zero almost surely in this auxiliary one-time coupling. This proves the stated joint weak law on the original marginals by stable scaling. In particular log|Y_t|/t converges in law to a strictly negative variable (there is no atom at 0), hence convergence Y_t→0 in probability; no original-path a.s. contraction rate is claimed.

## 5. Contracting terminal bridge: backwards local stationary stable increments

Let Q_y be the potential probability bridge conditional on S_s=y, terminal time density p_s(y)/u(y), followed by the ordinary stable bridge. This is the same kernel as the power-law proof. For fixed L>0 and on s>L, let R_ℓ=S_s−S_{(s−ℓ)-} for 0<ℓ≤L (choose càdlàg reversal; time endpoint jumps vanish a.s. at fixed conditioned s). The law of the reversed increments path (R_ℓ)_0≤ℓ≤L under the potential measure disintegrated at y, restricted to s>L, is the law of ordinary (S_ℓ)_0≤ℓ≤L multiplied by
    w_y = 1_{S_L<y} u(y−S_L)/u(y).   (3)
Proof: for deterministic s>L and any finite lag partition, independent stationary increments on [s−L,s] in reverse order have the ordinary stable path finite-dimensional distribution, independent of S_{s−L}; terminal y constrains S_{s−L}=y−S_L. Integrating its density over s−L>0 gives u(y−S_L). Monotone class extends to bounded path tests. This argument establishes a subprobability kernel, not a claim that conditional bridge increments are exactly independent at finite y.

Its mass deficit is Q_y(s≤L)=∫_0^L p_s(y)ds/u(y)≤C L² y^{-2α}, tending zero. On the ordinary path space, w_y→1 almost surely as y→∞ since S_L finite and u has real power exponent. Nonnegative weights with ∫w_y→1 and a.s. limit1 converge in L¹: dominated convergence on min(w_y,1), then ∫|w_y−1|=∫w_y+1−2∫min(w_y,1). Thus (3) gives total-variation convergence to the unconditioned stable law on every finite local lag interval.

Under Q_y the random variable e^{-hy}X_s has conditional mean x0 exp(−hy−βs), tending zero uniformly, and variance
    V_{y,s}=2D∫_0^s e^{-2βℓ-2h(S_s−S_{s−ℓ})}dℓ.
The integrand uses monotone increments and is ≤2D e^{-2βℓ}. On s>L, the truncated integral over [0,L] converges in law to 2D∫_0^L e^{-2βℓ−2h S_ℓ}dℓ by (3), a bounded measurable path functional. The event s≤L has vanishing probability. Removing the truncation costs deterministically at most (D/β)e^{-2βL}; sending L→∞ proves the mixture limit. All conditional variances ≤D/β and mean bounded by |x0|, giving uniform moments of every finite order. Therefore for p>0,
    e^{-phy} h_p(y)/u(y) → E|G_h|^p
as y→∞ in the constructed density version, and this quotient is uniformly bounded at all y>0. The moment constant lies strictly between zero and infinity by positive V_h. This calculation differs from the forward scaled bridge in the power-law proof: a *fixed unscaled operational lag* is now relevant, and it retains a random stable increment environment.

## 6. Exact contraction moments and rare-event measure

In (1) set v=t−y with H=−h. For p>0,
    t^{1−α} E|Y_t|^p
    = [Γ(1−α)]^{-1}∫_0^t v^{-α}e^{-phv} t^{1−α}u(t−v)
       [e^{-ph(t−v)}h_p(t−v)/u(t−v)]dv.
On v≤t/2 the factors after v^{-α}e^{-phv} are uniformly bounded, and converge pointwise to E|G_h|^p/Γ(α). The kernel is integrable on (0,∞). On v>t/2 the contribution is at most C t^{1−α} (t/2)^{-α} e^{-ph t/2} ∫_0^{t/2}u(y)dy=O(t^{1−α} e^{-ph t/2}), vanishing. Evaluation of the limiting kernel integral gives Γ(1−α)(ph)^{α−1}, proving the theorem.

For f continuous compactly supported away from zero, or f=1_{|x|>ε}, apply crossing compensation conditional on terminal bridge Q_(t−v) to obtain
    t^{1−α} E f(Y_t)
    = [Γ(1−α)]^{-1}∫_0^t v^{-α} t^{1−α}u(t−v)
       E_(Q_(t−v)) f(e^{-hv} e^{-h(t−v)}X_s) dv.
For any p>0, |f(x)|≤C_f|x|^p, giving the same dominating bounds as above. For fixed v, convergence of the bridge expectation follows from weak convergence in Section5; for the indicator, the limiting Gaussian mixture has no atom at either threshold because variance strictly positive. Thus dominated convergence gives the asserted rare-event measure and exact tail equivalents. Positivity of the tail limit follows from positive conditional Gaussian tail for every v. The same domination shows this measure is locally finite away from zero. It need not be finite at zero; no full finite-measure convergence is asserted.

## 7. Comparison with the prior source

For expansion, p=2, direct Itô isometry gives
    ∫ E X_s² ds = x0²/(2β)+(D/β)(2H)^{-α}.
Thus E Y_t² ~ e^{2Ht}t^{-α}[x0²+2D(2H)^{-α}]/[2β Γ(1−α)].
This is precisely the prior conclusion from published Eqs58–60 (arXiv52–54). The immediately following printed Eq61 (arXiv55) appears to have a literal transcription discrepancy: its Mittag-Leffler argument is positive and omits the factor 2, whereas multiplying Eq60 by the scale factor squared retains argument −2(t/t_r)^α. The result here is derived from Eq58 and the actual stochastic model, not an accepted erratum. No novelty claim for the second-order asymptotic itself.

For contraction, E G_h² = 2D∫_0∞ exp(−[2β+(2h)^α]ℓ)dℓ = 2D/[2β+(2h)^α]. The general p formula at p=2 becomes
    E Y_t² ~ D t^{α−1}/[Γ(α)(β(2h)^{1−α}+h)],
exactly published Eq64 (arXiv58). Again credited. The known signed first moment Eq56 (arXiv50) is not claimed new. The new distinction is that every positive absolute moment decays with the same power exponent α−1 while typical absolute position contracts on a random exponential scale; all-moment prefactors and the nonzero-position rare-event measure are explicit stable-functional expressions. For expansion, the typical deterministic exponential rate has a random inverse-stable subleading logarithmic fluctuation; every moment instead grows at e^{pHt}t^{-α}, controlled by the entire early operational history.
