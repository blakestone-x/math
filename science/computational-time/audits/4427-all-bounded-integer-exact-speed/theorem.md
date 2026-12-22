# Exact third-order stationary speed for all bounded centered integer branching-selection laws

December 22, 2026. This removes the strong-aperiodicity restriction from the complete two-sided bounded lattice theorem. All new periodic compatible-time kernel, actual stationary/local/trim and adaptive/absolute M/D changes were independently internally reconstructed and audited. No external peer review or proof assistant certification is claimed.

## Statement and normalization

Fix β>1 and a random nonempty family of at most M children at bounded integer increments δ, sampled independently and identically for each parent and generation. Siblings may be arbitrarily dependent. Let
\[
 p_j=\mathbb E\sum_{c:\delta_c=j}\beta^{\delta_c},
 \qquad \sum_jp_j=1,\quad \sum_j jp_j=0,\quad
 \sigma^2=\sum_j j^2p_j>0 .
\]
Use a primitive spatial coordinate (gcd of supported jumps is one; otherwise divide increments by the gcd and replace β by the corresponding power). Define
\[
 D=\gcd\{|j-k|:p_jp_k>0\}\ge1,\qquad
 L=\log_\beta N,\quad l=\log_\beta L,\quad
 \kappa_0=\pi^2/2,\quad K=\kappa_0\sigma^2,\quad \mu_3=\sum_j j^3p_j.
\]
From the all-tied configuration retain the N rightmost children each generation, including multiplicities; v_N is physical front speed, physical position (ln β)X for integer position X. Shape-independent speed follows by translated rank sandwich. Write b_0=1−β⁻¹, b_D=1−β⁻ᴰ. Let J be the strict ascending ladder height of the centered tilted step law; O is its equilibrium overshoot with probability P(J>j)/E J on j≥0. Put c=E O, C=E β⁻ᴼ. Let γ be the continuous period-one logarithmic derivative-martingale reward of the actual unselected family law,
\[
 \mathbb E\ln(1+s\mathcal D)=s\log_\beta(1/s)+s\gamma(\log_\beta(1/s))+o(s),
 \qquad \mathcal D=\lim_n\sum_{|u|=n}(-X_u)\beta^{X_u}.
\]
Its existence, strict positivity and uniform fixed-law power-rate remainder follow from the unchanged [general microscopic proof](../4421-general-two-sided-exact-speed/microscopic-terminal.md), whose resolvent requires only primitive spatial gcd, not the difference gcd. Denote γbar=∫₀¹γ(u)du.

**Theorem.** With
\[
 C_{*,D}=\frac{D\kappa_0}{b_D b_0 C},\qquad
 g_{*,D}=\frac{D}{\beta^D-1}-\frac12-\frac1{\ln\beta}-c+\frac{\mu_3}{3\sigma^2},
\]
\[
 \boxed{v_N=-K/L^2+6Kl/L^3+
 \frac{2K}{L^3}[\bar\gamma-\log_\beta(4C_{*,D})-g_{*,D}]+o(L^{-3}).}
\]
Equivalently the speed-defined effective width is L+3l+γbar−logβ(4C_{*,D})−g_{*,D}+o(1), not the expected particle span. This covers every fixed bounded centered integer law, up to primitive spatial rescaling, including time-periodic laws. D=1 gives the general strongly aperiodic theorem; D=2 centered ±1 reduces to the earlier parity theorem. Unbounded families/displacements, nonlattice centered laws or differences not contained in an integer lattice, and uniformity as parameters degenerate are not asserted.

## Proof synthesis

D=1 is the [strongly aperiodic proof](../4421-general-two-sided-exact-speed/strong-aperiodicity-corollary.md). For D>1 all increments have a deterministic residue r₀ modulo D, coprime to D. From all ties every reachable cloud is supported on a single advancing residue and relative depths are multiples of D. The finite-shape recurrence and coarse speed proof restrict to that invariant sector.

1. **Compatible heat.** Exact points on a compatible time-space lattice have local-limit multiplier D, because the D unit-modulus Fourier peaks are coherent; incompatible points have zero probability. Bounded-increment exponential tilt preserves the support and the modulus peaks. The KMT killed point lemma uses its final free sprint on states with automatic compatible residual time. Near-wall renewal entrance therefore has coefficient D V_wall(j); summed compatible band probabilities have no extra D. All-time Green, survival, opposite-end upper bounds remain true with fixed-model constants. Short-block point returns choose the nearest compatible point within D−1, so the actual rank-cap/high-mass/reciprocal proof persists with bounded offsets. Detailed kernel and compatible return proof in [periodic stationary proof](stationary-local-trim.md) §§1–4 and [adaptive proof](adaptive-harmonic-transfer.md) §1.

2. **Stationarity, macro and phase.** Actual label bracket and stopped conditional variance force deterministic Brownian sine profile (π/2)sin(πx), macroscopic raw ratio exp(−Kb), and reciprocal w/L² tight. Continuous heat tests sum over the entire compatible grid, canceling the point multiplier. Broad projection bootstrap, inverse log moments, KMT quantitative profile and stopping-tail estimates are unchanged (only upper heat, Green, continuous tests used). Observe times T multiple D nearest bL²; front displacement is then a multiple of D, so Θ=logβ(w/L²) mod D evolves by logβ raw ratio. Stationarity and all b give Haar length D; quantitative Fourier times rounded to multiples D give arbitrary inverse-polylog interval/BV rate. Integer mass frame c₀=floor(logβ(W/(NL²))) has ξ=W/(Nβ^{c₀}L²)∈[1,β), occupied residue s=F−c₀ mod D; Haar mod D gives independent uniform s and logβ ξ phase.

3. **Periodic local wave and actual no escape.** The clipped reverse-walk count map u↦min(βˣ,Pu) is invariant in each local limiting law with ξ fixed and residue rotating r₀. Finite expected loss and positive ramp convolution bound the mean growth linearly. Let d_D(x)=E|Tᴰu(x)−u(x)|; it is subharmonic. Compare free n and n+D steps at n=x: their total variation is O(n⁻½) by binomial pair mixtures and integer combinations of supported step differences equal to each net D-step displacement. Summable mean loss gives d_D=o(x); bounded-interval optional stopping forces zero. Combine the D phases on their occupied residue into U(x)=u_s(x) for x≡s; it satisfies the scalar fixed clipped equation globally. Left saturation and right polynomial recurrence give a common affine asymptote (only unit root 1, spatial gcd one). Compare β⁻¹U(x+1) and U by subharmonic positive part, zero on left and sublinear on right, forcing full cross-residue monotonicity. The established general fixed-wave classification applies: U=β^m u_B(x−m), with u_B=βˣ below zero and b(x)+B V(x) above; B∈[b₀C,βb₀C). The zero cycle is allowed at this stage.

   In the sampled residue, the count tail has total ξL²/b_D (instead of full all-integer ξL²/b₀). Its macroscopic tail measure is ρ_sine/b_D. Along observations of multiples D, the lower entrance kernel D V(j) gives the upper slope bound D κ₀/b_D after x→∞. A clipped-safe small-time heat subsolution from a sampled bulk band gives the matching lower slope and excludes the zero cycle. Thus S/ξ=Dκ₀/b_D, m=floor(logβ(C_{*,D}ξ)), f=frac and B=b₀Cβ^f, with independent uniform residue and f. Off Haar seam, strict loss at every saturated site and the next sampled unsaturated site identify the actual cutoff (phase-dependent min).

4. **Sampled trim.** Write ℓ=Pu_B−u_B for combined min-zero wave. Ramp curvature gives Σℓ=Bσ²/2 and Σxℓ=−(C+Bc)σ²/2+Bμ₃/6. In the next residue e the sampled point total and moment are
\[
 T_e=b_D\sum_{x\equiv e}\ell(x),\quad
 M_e=b_D\sum_{x\equiv e}x\ell(x)+D\beta^{-D}\sum_{x\equiv e}\ell(x).
\]
The expression follows by subtracting the next tail at x+D. Average uniform e using β^m B/ξ=Dκ₀/b_D and then f uniform on [0,1]; raw mean at scale L² is K/2, signed mean (K/2)g_{*,D}. Individual phase raw trim need not tend to a constant, so the proof uses integrated-window uniform integrability (conditional heat/Freedman, stationary averaging) and joint projected-discard distance UI. The moving sine derivative transfers the averaged signed moment, not merely a weak limit, yielding L³ E Q=2K g_{*,D}+o(1). Detailed proof in [periodic stationary proof](stationary-local-trim.md) §§5–9.

5. **All-time terminal versus compatible-time rare intensity.** Unselected all-time occupation U_h=Σ_nβ^hP(M_n≥h) tends D_* geometrically; A_h=U_h−β⁻¹U_{h+1} is normalized exact-tip occupation tending A_*=(1−β⁻¹)D_* and strong packet law μ. Fixed-time compatible threshold occupation is instead U_h^comp=Σ_{j≥0}β^{-jD}A_{h+jD}→A_*/b_D. Its overshoot is in multiples D, with zero mass b_D. At a first seam crossing H+o, the residual time is compatible exactly when the residual level r_gap−o has that time residue, and the raw crossing×success multiplier cancels o. Periodic point flux contributes D times Brownian; summed compatible residual times produce A_*/b_D; exact-height subtraction multiplies b_D. Thus actual exact-tip intensity is D A_* K exp(−Kb)/2 at scale Wβ^{-k}/L². Quantitative Haar over a phase interval of length D divides the grid integral by D, giving the same continuum intensity c_*=A_* K/(2lnβ) as in the aperiodic proof. Full mark coupling, narrow genuine labels, wide lower ancestry, independent other-root background, and absolute normalized test transfer in [adaptive proof](adaptive-harmonic-transfer.md). Unrestricted entropy and renewal harmonic telescope sum over all integer heights across all times, hence their mesh remains 1, not D. The same γ enters; the renewal intercept c cancels in harmonic continuum replacement.

6. **Actual absolute M,D and final cancellation.** In the exact modified real projection, θ=π/(L+αl), α>2, q=μ₃ θ²/(6σ²)+O(θ⁴), lnρ=−K/L²+2Kαl/L³+o(L⁻³). Keeping original raw W and new center h=logβ(C_{*,D}W/(NL²)), stationary identity v_N=lnρ−E D_α+E M_α−E Q_α holds. The compatible intensity, ordinary profile, joint marked angular estimates and weighted complement bounds give, with the same finite marked log-square ℋ,
\[
\begin{aligned}
 L^3\mathbb E M_\alpha&=2K[l-\log_\beta l-\log_\beta(4(\alpha-2))]
 -2c_*\mathcal H/\ln\beta+o(1),\\
 L^3\mathbb E D_\alpha&=2K[(\alpha-2)l-\log_\beta l-\log_\beta(\alpha-2)-\bar\gamma+\log_\beta C_{*,D}]
 -2c_*\mathcal H/\ln\beta+o(1),\\
 L^3\mathbb E Q_\alpha&=2K g_{*,D}+o(1).
\end{aligned}
\]
The ℋ, log-log-log and arbitrary pad terms cancel, giving the asserted exact physical speed.

## Detailed dependencies and review

- [Actual periodic stationary, compatible kernels, local D-cycle and signed trim](stationary-local-trim.md), independently cold audited in full.
- [Actual compatible adaptive, harmonic and absolute M/D transfer](adaptive-harmonic-transfer.md), independently cold audited twice, including explicit strong weighted mixture shift safeguards.
- [Complete general two-sided bounded proof](../4421-general-two-sided-exact-speed/theorem.md), its full proof stack, and [strongly aperiodic scope extension](../4421-general-two-sided-exact-speed/strong-aperiodicity-corollary.md).
- Primary Mallein [leading slowdown](https://arxiv.org/abs/1503.03762), [terminal estimates](https://arxiv.org/abs/1605.08292) Theorem 4.1/Lemma 4.2; Komlos–Major–Tusnady strong approximation [1976](https://www.renyi.hu/~tusnady/gtpapers/gt44b.pdf). All cited model hypotheses checked; no nonlattice assumption needed for these input results.

No external refereeing or claim about arbitrary real jumps.
