# Exact physical stationary speed of the independent holding model

December 22, 2026. Synthesis of independently audited actual component theorems. Fixed β>1, λ∈(0,1), per-parent singleton 0 child with probability 1−λ, otherwise fixed bounded nonempty symmetric ±1 active family with means EB=1/(2β), ED=β/2. Physical positions (lnβ)X. Set L=log_βN, l=log_βL, κ=π²/2, K=λκ. Let \(\bar\gamma\) be the original active integer-coordinate derivative log-reward phase-average coefficient, i.e. \(\E\ln(1+s\mathscr D)=s\log_\beta(1/s)+s\gamma(\log_\beta(1/s))+O(s²(1+\log_\beta(1/s))²)\).
Define
\[
 C_{\rm lazy}=\frac{\kappa\beta²}{(\beta-1)²},\qquad
 g_{\rm lazy}=\frac1{\beta-1}-\frac12-\frac1{\ln\beta}.
\]
Then
\[
 \boxed{v_{\lambda,N}=-K/L²+6K l/L³+
     2K[\bar\gamma-\log_\beta(4C_{\rm lazy})-g_{\rm lazy}]/L³+o(L^{-3}).}
\]
The active reward coefficient is unchanged by holding: couple active tree with independent geometric event times at each vertex; the fixed upper-killed chronological harmonic martingale is conditional expectation of active-tree harmonic limit given revealed marks and waits, which exhaust the active tree. Thus killed limits coincide, and full derivative limits coincide a.s. by upper contact bound and full additive mass tending zero. This argument is exact for independent singleton holding, not for arbitrary three-level family.

## Actual stationary identity and constants

For fixed α>2 set θ=π/(L+αl), h(W)=log_β(C_lazy W/(NL²)), G=normalized actual sine, S=WG. Expected one-parent sine mark equals \(\rho \sin\) with \(\rho=1-\lambda+\lambda\cos\theta\). Indeed exact sine mark is \(Y\sin\cos\theta+Z\cos\sin\theta+I_{\rm hold}(1-\cos\theta)\sin\), \(EY=1,EZ=0,EI_{\rm hold}=1-\lambda\). Actual positive ratios have deterministic compact bounds; \(G\ge c l/L\). Define candidate fixed-old-frame ratio U_proj; \(D_\alpha=\ln\rho-E(\ln U_{\rm proj}|\mathrm{cloud})\); M candidate old-to-own-frame log motion; Q candidate-own to selected-own trim log ratio. Stationary shape gives exact
 \(v_{\lambda,N}=\ln\rho-ED_\alpha+EM_\alpha-EQ_\alpha\):
 logs of G and Wrel telescope in expectation, bounded at fixed N; \(\ln W=(\ln\beta)F+\ln Wrel\), no absolute-position stationarity required. The chain has a common reset atom by steering one top bright lineage and dark-only others; bounded front increments identify stationary speed.

Unselected all-time terminal occupation D_* and packet law μ, entropy \(H(P)=E[t\ln(t/A)|P]\), \(c_*=(1-\beta^{-1})KD_* /(2\ln\beta)\), \(c_*EH=K/2\), \(A,t\) old/fresh packet raw mass, \(\mathcal H=E[t(\ln(t/A))²]\) finite. No parity fold (high spectral edge damped), exact tip factor \(1-\beta^{-1}\), Haar span-one mesh. The actual components have been proved:
\[
\begin{aligned}
 L³EM_\alpha&=2K[l-\log_\beta l-\log_\beta(4(\alpha-2))]-(2c_*/\ln\beta)\mathcal H+o(1),\\
 L³ED_\alpha&=2K[(\alpha-2)l-\log_\beta l-\log_\beta(\alpha-2)-\bar\gamma+\log_\beta C_{\rm lazy}]
               -(2c_*/\ln\beta)\mathcal H+o(1),\\
 L³EQ_\alpha&=2K g_{\rm lazy}+o(1).
\end{aligned}
\]
First two cancel marked log-square and \(\log_\beta l\); \(\ln\rho=-K/L²+2K\alpha l/L³+o(L^{-3})\) removes α. The absolute trim constant is from fixed local wave (not two-cycle): Haar f in [0,1], clipped affine tail point slope \(B_{\min}\beta^f\) where \(B_{\min}=(1-\beta^{-1})²\), matched absolute slope \(\kappa \xi\); centroid \(g(f)=1/(\beta-1)-\beta\beta^{-f}/(\beta-1)-f\). Scaled raw trim weight constant K/2, centroid mean g_lazy, derivative multiplier 4. Actual absolute trim first moment UI proved, so not merely weak wave limit.

## Noncommuting arithmetic transition

From previously proved nonlazy ±1 theorem with \(C_{\rm active}=\pi²\beta²/[(\beta-1)²(\beta+1)]\) and \(g_{\rm active}=(\beta²+1)/(\beta²-1)-1/2-1/\ln\beta\), compare *normalized* physical speeds:
\[
 \lim_{N\to\infty}L³(v_{\lambda,N}/\lambda-v_{1,N})
 =2\kappa\left[\frac{\beta}{\beta+1}-\log_\beta\frac{\beta+1}{2}\right]>0.
\]
This shift is independent of the active family and of every fixed λ∈(0,1). Multiply bracket by lnβ; it is exactly \(p\ln(2p)+(1-p)\ln(2(1-p))\), \(p=\beta/(\beta+1)>1/2\), positive Bernoulli relative entropy. Thus width constants for the aperiodic and parity models differ even as fixed λ tends to 1. This is an iterated limit statement, not uniform near λ=1 and not a claim about crossover λ_N→1. Effective width constants differ by same bracket when width uses \(\sqrt{\lambda\kappa/(-v_{\lambda,N})}\).

## Continuity at finite population and order of limits

At each fixed (N), the speed is locally Lipschitz continuous in (lambda) on any interval ([lambda_0,1]), (lambda_0>0). Indeed the common deterministic reset path described in the regeneration proof can be chosen with active events only, in a fixed finite number of generations dependent on (N). Its probability has a uniform positive lower bound on this interval. Couple the two laws by the same independent hold uniforms and active families; over one step their transition laws differ in total variation by at most (N|lambda-lambda'|). Over the uniform reset block, the transition difference is at most the block length times this bound, and contraction of the block kernel in total variation yields the same Lipschitz bound for the stationary laws, up to the inverse reset probability. Bounded front increments then give the speed continuity. Thus the nonzero difference of asymptotic constants is genuinely an order-of-limits phenomenon. No uniform convergence rate in (lambda) is asserted.

## Proof dependencies and audits
- [stationary-profile-and-wave.md](stationary-profile-and-wave.md): actual local fixed-wave slope and phase, strong raw logmass tail, leading split and stationary shape.
- [quantitative-profile-phase.md](quantitative-profile-phase.md): quantitative profile, Haar, span-one flux, independent internal audit passed.
- [log-projection-weighted-tail.md](log-projection-weighted-tail.md): actual held mark correction, broad/narrow Stieltjes absorption, inverse-log UI, weighted anchors, independent internal audits passed.
- [terminal-strong-adaptive-kernel.md](terminal-strong-adaptive-kernel.md): quantitative adaptive rare packet and background, all-time occupation, span-one mesh.
- [harmonic-finitepart-reference.md](harmonic-finitepart-reference.md): derivative equality, exact harmonic finite part and conditional log-square, independent internal audit passed.
- [actual-M-D-transfer.md](actual-M-D-transfer.md): all-start central lower and sensitive maximum upper, weighted tail removal, normalized bin actual M/D transfer, independent internal audit passed.
- [absolute-trim.md](absolute-trim.md): actual trim joint position-inverse UI and centroid, independent proof audits passed.
No external peer review or priority claim; no general nonlattice, nonzero-drift, unbounded-family result, or uniform λ assertion.


**Literature and scope.** The bounded-family leading speed and the logarithmic correction are related to Mallein (arXiv:1503.03762; arXiv:1605.08292) and Bérard–Gouéré (arXiv:0811.2782); see the corresponding source gates in the supporting proofs and [the nonheld theorem](../4398-all-symmetric-two-level-fine-speed/theorem.md). Targeted literature search on December 22 found no matching complete aperiodic-versus-parity constant theorem. This is a candidate contribution pending external review, not a claim of priority.