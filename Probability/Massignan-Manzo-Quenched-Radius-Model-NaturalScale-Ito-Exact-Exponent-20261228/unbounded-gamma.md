# Unbounded/gamma diffusivity extension of the complete natural-scale QRM scaling theorem

Scope extension passed two independent internal mathematical audits; priority provisional. No separate named problem count, no source-interface, empirical or hardware claim.

## Exact dependency and source

This extends the frozen functional-law theorem \`frozen manuscript\`, exact 29358 bytes SHA256 db7674eb32c6e40b86e240b7b4352f241c41173d3f2ac9253ba57515e919e2a1, which uses natural-scale Itô diffusion with iid marks D≤1 and deterministic physical lengths L=D^{(1−γ)/2}. The underlying logarithmic exponent manuscript 19154 bytes SHA256 94187f659c9ba343fb2d8256dac966295296f0e1aceeeaa8d44e242b975c2564 is independently audited. This note changes only the high-diffusivity assumption, not the probabilistic interface convention or proof architecture.

Source Massignan et al., PRL 112 (2014) 150603, https://arxiv.org/pdf/1401.6110v4, PDF index0 Eq(3) and next sentence explicitly require power near-zero density and rapid decay at large D; index3 reports gamma-distribution simulations, and Table I/Outlook list unknown QRM regime II and transition questions. Bounded-D theorem covers a subclass. The extension below includes the actual unbounded gamma mark family in its natural-scale deterministic-radius realization. It does not identify the transmission rule of the source numerical implementation. FIN and stable-renewal priors remain explicitly credited in dependency; no separate novel mechanism claim.

## Theorem

Keep the full parent model, except now D iid with values in (0,∞), finite almost surely, satisfying P(D≤u)~C u^σ as u↓0 (C,σ>0).

- If γ≥1, **no upper-tail moment assumption on D at all** is needed. All five-case functional limit conclusions where applicable, exact physical scaling and every finite annealed moment equivalent of the parent hold.
- If γ<1 and E D^{(1−γ)/2}<∞, its entire weak functional law and speed-measure normalizations hold. If additionally E D^r<∞ for every finite r>0, all finite annealed moment equivalents and polynomial-growth continuous path-functional expectation convergence also hold. In particular every gamma diffusivity with positive shape and scale satisfies the latter condition.

The case distinctions, b_R, T_R=R b_R, limiting measures, and scales for M(t), including both exact critical logarithms, are exactly those in the parent; finite mean coefficients use the actual expectations of the unbounded D marks. Uniform scaled range tails in case γ<1 become faster than any fixed polynomial, not necessarily stretched exponential under the all-moment assumption. No uniformity over varying D laws, γ, σ or moment powers claimed.

## 1. Nonexplosion and clock despite no global diffusivity bound

Patch lengths positive iid and finite a.s.; their sums diverge on each half-line because some fixed lower positive length occurs infinitely often almost surely. Consequently every bounded spatial interval intersects only finitely many patches. The speed density w=1/D is therefore locally bounded above and below by strictly positive (environment-dependent) constants, even though no global such bounds are assumed. For variance2 Brownian B, A_s=∫_0^s w(B_u)du finite for each s, continuous strictly increasing on finite horizons. Its limit is infinite almost surely: choose a fixed positive-length subinterval of home patch 0 (conditional on environment), where w positive constant; recurrence of 1D Brownian local time implies unbounded occupation of that interval almost surely. Hence its inverse a(t) exists finite for every t, and X_t=B_{a(t)} never explodes. This conclusion uses actual Brownian recurrence rather than a(t)≤t, which can fail for unbounded D.

Conditional on environment, time changing by a(t) gives a continuous local martingale with qv 2a(t); by inverse-clock derivative a'(t)=D(X_t) a.e., it is the same natural-scale weak Itô realization. On finite operational horizons A and inverse on its image have derivatives bounded between positive local constants, since the Brownian range is compact. Boundary values immaterial because Brownian occupation time of the countable patch interfaces is zero a.s., and change of clock on each compact preserves such null times. Do not use a globally square-integrable Brownian stopping time or the bound a(t)≤t for the ensuing moment claims. The full parent functional proof is via direct speed-measure convergence and spatial tail, and needs neither global bound. Local martingale formulation is enough for the model; finite annealed moments will be obtained independently below.

## 2. High-side moments and speed measure limit unchanged

Write L=D^{(1−γ)/2}, W=D^{−(γ+1)/2}. If γ≥1, L and W are bounded by 1 on D≥1 (L=1 when γ=1), so all large-value tails and moment thresholds for L,W arise only from D→0, as in the parent. This needs no condition on the upper distribution of D. In particular arbitrarily large D may make L very short but do not change the renewal-cover argument: finite patch count and mean/regular-variation LLNs remain valid. Every tail/effective trap scale in the parent proof uses only the small-D regime or positive first moments already available.

If γ<1, L increases on D≥1 and E L<∞ by hypothesis. For γ>−1, W≤1 on D≥1 and its entire large-value tail is the original small-D tail with α=2σ/(γ+1). For γ=−1, W=1 exactly. For γ<−1, W=D^{(-γ−1)/2}≤L on D≥1 and W≤1 on D≤1, so E W<∞ follows from E L<∞. Thus the parent finite-mean length cases (i)–(iii) have identical W moment thresholds and tail constants; cases (iv),(v) concern γ>1 and were covered above.

The parent speed-measure proof uses only these length and mass facts: finite length mean SLLN and maximal length/R→0, finite W mean LLN, index-one truncated LLN and max smallness, regularly varying heavy W extremes and small-mass cutoff, or stable jump intervals with L tail a<1. These hold verbatim with the actual unbounded marks. In case γ≤−1 finite mean W, no bound W≤1 is needed for LLN or for max W/R→0, since EW finite. For γ≥1 all infinite mean length cases rely only on L=D^{-power}, W=L^{p+1}, valid for large D as well. Ordinary home L₀,W₀ are finite a.s. and vanish after rescaling; no finite home-patch expectation used. Therefore μ_R converges vaguely to exactly the same μ with actual m_L,m_W constants when appropriate, and Brownian local-time coupling/inverse convergence applies unchanged from parent §3. This proves the claimed weak functional law under the stated first-moment conditions.

## 3. Uniform exact-scale moments without bounded D

The parent exact-scale moment proof is based on physical spatial range control, not Brownian operational-time moments. We check the changes.

All group delay estimates remain valid: finite mean speed/length cases use weighted Brownian Green/Kac occupation over first-half group and last-half physical length LLN, not w≥1. The α=1 critical speed mass weak LLN likewise uses only original tail. For finite mean α<1, the selected W∼b_R trap satisfies L≤1 if γ<1 (since W large requires D small for γ>−1); if γ=1, L=1 exactly. For γ>1 its physical length is o(R) as before. Thus the actual Green/PZ group delay argument is unchanged. For γ>1, the fast-crossing lemma exploits any long patch L≥h and identity D=L^{-p}, p=2/(γ−1); this is exact even when typical patches have D>1. Critical a_len=1 and infinite-mean a_len<1 groups unchanged. Conditional Brownian endpoint segments still independent by strong Markov, good-environment events independent across groups, so the parent bound on reaching Kth group endpoint by T T_R is ≤(1−c)^K for every fixed T, uniform large R.

For γ≥1, if γ=1 all lengths equal 1, so range after fewer than K groups bounded directly; if γ>1 the parent proof uses the explicit long-length tail P(L≥h), equality D=L^{-p}, and truncated expectation E min(L,h), all unchanged. Its uniform stretched-exponential scaled range bound follows without a(t)≤t. Arbitrary high diffusivities in short patches cannot evade the necessity to traverse each intervening group or long interval. This establishes all finite moment convergence with *no* upper-tail integrability condition on D for γ≥1.

For γ<1 with all positive D moments, L has every finite positive moment. This is the only new spatial-tail case: high-D patches may be both physically long and rapidly crossed, so we do not try to apply the small-D fast-crossing clock bound to them. Instead set K=ceil(u^{1/4}), q_R=ceil(A R), J=K q_R, h=R u^{1/4}, where q_R is group size in all finite mean length regimes. Probability of reaching the Kth endpoint on either side by T T_R is exponentially small in K, as just shown. Union bound over home patch and first J fresh patches each side gives, for any r>1,

   P(some such L_j≥h) ≤ (2J+1) E L^r / h^r
                     ≤ C_r R^{1−r} u^{(1−r)/4}
                     ≤ C_r u^{−(r−1)/4}

uniform large R, u≥1. No dependence of observed event on whether those patches are visited is needed; the union bound on all indexed candidate patches is simpler and sufficient.

On complement of these rare events the range on either side is bounded by 2h+Σ_{j≤J} min(L_j,h). The latter variables are independent, bounded between 0,h, and mean≤m_L. As in parent proof convexity e^{y/h}≤1+(e−1)y/h and exponential Markov yield

   P(Σ_{j≤J} min(L_j,h)>Ru−2h)
      ≤ exp[−(Ru−2h)/h + (e−1)J m_L/h]
      ≤ C exp(−c u^{3/4})

for sufficiently large u, uniformly R large, because J m_L=O(Ru^{1/4}) and h=Ru^{1/4}. Combining with many-group and long-patch events proves

   P(sup_{s≤T T_R}|X_s|/R > u)
       ≤ C e^{−c u^{1/4}} + C_r u^{−(r−1)/4}

for arbitrary fixed r>1, with constants depending on r. For any finite requested moment q choose r so (r−1)/4>q+1; then range q-th powers uniformly integrable, even uniformly bounded moments of a larger order. This does not rely on initial D moments in a Brownian bound; home patch is included directly in the spatial tail union. Applying weak functional convergence with UI proves all finite moment equivalents exactly as in parent including κ positivity and explicit logarithmic scales. There is no claim of all-moment convergence under only E L<∞ for γ<1; only the weak functional law is asserted there.

## 4. Gamma special coefficients and length convention

For D gamma with shape σ>0 and scale θ>0, near-zero tail C=1/(Γ(σ+1) θ^σ), and E D^r= θ^r Γ(σ+r)/Γ(σ) for r>−σ. Thus whenever m_L,m_W finite,

   m_L=θ^{(1−γ)/2} Γ(σ+(1−γ)/2)/Γ(σ),
   m_W=θ^{−(γ+1)/2} Γ(σ−(γ+1)/2)/Γ(σ).

The homogenized generator coefficient is

   m_L/m_W = θ Γ(σ+(1−γ)/2)/Γ(σ−(γ+1)/2),

and the EMSD equivalent is 2(m_L/m_W)t. At finite-mean-length α=1, the coefficient of t/log t is 4m_L/C from parent with these values. Heavy-mass and heavy-interval constants use the corresponding parent limiting measures with this C; no new explicit random-limit second-moment formula asserted.

The parent length normalization L=D^{(1−γ)/2} is explicit. If physical patch diameter rather than radius is taken, multiply every L by any fixed ℓ₀>0. Coupling same D environment gives w_{ℓ₀}(x)=w_1(x/ℓ₀); exact Brownian scaling yields X_{ℓ₀}(t) equal in law to ℓ₀ X_1(t/ℓ₀²). Thus a moment equivalent c t^ν(log t)^χ of order q changes its leading coefficient to ℓ₀^{q−2ν}c, with exponent/log power unchanged. This resolves the length-factor normalization without equating different interface laws.

## Conclusion and scope

The entire natural-scale functional scaling theorem and exact annealed moment asymptotics extend to the source-style gamma diffusivity family, and more broadly with no high-side assumption for γ≥1 or the explicit moment assumptions above for γ<1. The extension is the same theorem program rather than an additional conjecture count. It does not identify the source's unspecified simulation transmission law, treat arbitrary dependence of radius beyond deterministic length, or assert quenched fixed-environment or experimental validity.
