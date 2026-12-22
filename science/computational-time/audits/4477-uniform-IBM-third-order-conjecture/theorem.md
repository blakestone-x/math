# Exact speed of the uniform infinite-bin model: Brunet–Derrida log-log conjecture and constant term

**Theorem (independently internally audited).** Consider the uniform-rank infinite-bin model choosing one of the N rightmost balls uniformly on each addition, placing its new ball one unit to the right. Let w_N be its asymptotic speed per addition. Put L=ln N, ℓ=ln L. Then

\[
 Nw_N=e-\frac{e\pi^2}{2L^2}+\frac{3e\pi^2\ell}{L^3}+\frac{e\pi^2}{L^3}\bigl[\gamma-\ln(\pi^2e)-I(1)\bigr]+o(L^{-3}),
\]

where I(1)=ln(1/(1−e^{-1}))−1+1/(e−1), and γ is the fixed log-reward constant of the positive finite derivative martingale from the unrestricted rate-one parent-stays, +1 Yule branching process, sampled on any of the fixed commensurate irrational meshes used in the proof. Precisely, its limit D satisfies E ln(1+sD)=s ln(1/s)+γs+o(s). Existence and the common value across those meshes are part of the proof.

In particular the theorem proves the conjecture stated exactly in Mallein–Ramassamy, *Two-sided infinite-bin models and analyticity for Barak–Erdős graphs*, Bernoulli 25 (2019), DOI [10.3150/18-BEJ1097](https://doi.org/10.3150/18-BEJ1097), Remark 1.5, equation (1.12):

Nw_N = e − eπ² / [2(log N + 3 log log N + o(log log N))²].

The article's author-hosted version [pp. 6–7](https://www.math.univ-paris13.fr/~mallein/publications/newspeed.pdf) identifies precisely the parent-stays continuous-time N-selection model and the conjecture. The present proof is stronger by identifying the O(1) effective-width constant. The prior leading term is credited to Bérard–Gouéré and Mallein, and the leading limit to Aldous–Pitman. Targeted Dec22 primary literature verification did not locate a later matching proof; independent internal audits are not an external priority or peer review determination.

## Proof
1. [Restricted combined unbounded Yule skeleton proof](Yule-skeleton.md). For any fixed Δ>0 with h=eΔ irrational, expected tilted law is Poisson(h)−h, difference span 1, count geometric, all joint weighted moments. The exact third-order discrete law follows by combining the separately audited [unbounded-count bounded-jump](../4476-unbounded-count-bounded-jumps-exact-speed/theorem.md) and [all-exp bounded-count nonarithmetic](../4476-all-exp-nonarithmetic-exact-speed/theorem.md) mechanisms with explicitly checked *joint* gates for this specific family. No general all-law mixed-unbounded claim.
2. [Continuous-time rank sandwich, common derivative law, and limiting overshoot constants](continuous-time-bridge.md). Exact upper grid-N and lower grid-floor(e^{-2Δ}N) comparison, with exponentially small bad-capacity cost at fixed Δ. For commensurate irrational meshes, the same unrestricted derivative limit gives identical γ; spatial Wiener–Hopf and uniform ladder moment bounds prove J_h→Uniform[0,1], c_h→1/3, C_h→2/e. Take N→∞ at each fixed Δ, then Δ↓0; the two-sided fine coefficient squeezes to the displayed constant. No unjustified uniform mesh limit.
3. [Independent cold reconstruction](cold-audit.md) passed the weighted joint family moments, safe log decomposition, MRCA/coarse/trim/rare gates, exact rank coupling and bad reset, uniform ladder limit and final coefficient. Root independently checked the model mapping, positivity of raw/moment bounds, rank coupling/reset, characteristic-function limit and coefficient algebra.

**Scope:** This is a solution of the named uniform infinite-bin case. It is not a solution for geometrically distributed ranks or the full Barak–Erdős graph small-p third-order conjecture, general continuous-time branching-selection, or arbitrary simultaneous unbounded count and displacement. All prior baseline derivations are linked through the accompanying audited proof dossiers. External independent refereeing remains outstanding.
