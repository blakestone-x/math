# Exact fine speed for finite-type irrational affine-lattice boundary branching-selection

Dec22 final synthesis after independent internal cold PASS of all five component proofs (microscopic, strong packet, moving heat, actual local/phase/trim, adaptive/harmonic/M,D); root independent review/publication separate. This is a fixed-law theorem, not a uniform rational mesh limit.

## Statement (units and assumptions)

Fix β>1. A particle at dimensionless coordinate X gives a random finite nonempty family of children at X+δ, iid across particles and times, arbitrary sibling dependence. Number of children ≤M fixed and jumps lie in a finite bounded subset of a+ℤ, where the gcd of integer step differences equals1. Assume a is irrational and there exist fixed constants c_a>0 and finite τ>0 such that
 ||k a|| ≥ c_a |k|^-τ for every nonzero integer k,
where ||·|| is distance to nearest integer. Define tilted probabilities pδ=EΣ_child β^δ 1_{jump δ}. Assume Σpδ=1, Σδpδ=0, σ²=Σδ²pδ>0; μ3=Σδ³pδ. At every generation retain N rightmost children (ties irrelevant to positional multiset). Start all N particles tied. Let v_N be asymptotic speed in physical coordinates (lnβ)X (natural-log speed, not speed in X units). Let L=log_βN, l=log_βL, κ0=π²/2,K=κ0σ².

For unrestricted one-root branching walk in centered X coordinates, define derivative limit 𝒟=lim_n Σ_{|u|=n} (−X_u)β^{X_u}, finite positive a.s. Its microscopic log reward has a constant (no log-phase function)
 E ln(1+s𝒟)=s log_β(1/s)+s γ+O(s(1+ln(1/s))^-η)
for some η>0 depending on law, as s↓0. Define upward strict ladder height J for forward tilted walk Q, m_J=EJ>0, equilibrium residual overshoot O with density P(J>y)/m_J on y≥0 (bounded support); c_w=EO, C=Eβ^-O=(1−Eβ^-J)/(lnβ m_J). Let b0=1−β^-1. Define
 C_*=κ0/(b0 lnβ C),
 g_*=1/(β−1)−1/lnβ−c_w+μ3/(3σ²).
Then
 v_N=−K/L²+6K l/L³ + (2K/L³)[γ−log_β(4 C_*)−g_*]+o(L^-3).
Equivalently sqrt(K/(-v_N))=L+3l+γ−log_β(4C_*)−g_*+o(1).
All constants fixed-law. No uniformity as a approaches a rational, Diophantine constant worsens, β→1, or support/count grows.

The formula also applies to a finite original integer-displacement law with nonzero boundary drift after centering, whenever centered irrational shift has this finite type. Explicitly, let ψ(t)=ln EΣ_child exp(t j) for original integer jumps j of difference span one, and take t>0 such that ψ(t)=t ψ'(t), μ=ψ'(t) irrational with ||k μ||≥c|k|^-τ. Center jumps δ=j−μ and set β=e^t. Then EΣ β^δ=1, tilted mean δ zero, σ²=ψ''(t)>0, μ3=ψ'''(t). Selection commutes with deterministic centering by μ per generation. If original speed in j units is V_N, then V_N=μ+v_N/t; physical centered v_N given above. The theorem does not assert existence of such a positive finite t for arbitrary original laws, requires bounded nonempty families and finite support.

## Component proof and exact assembly

1. [microscopic.md](microscopic.md): two positive strict ladder atoms with finite-type irrational ratio give polynomial Fourier gap for ladder transform; smoothed contour renewal interval discrepancy/overshoot CDF rate. Killed-bin Green + exponential forcing Poisson optional stop, uniformly BV boundary test, gives polynomial convergence derivative Laplace remainder and real threshold occupation U_h=β^h Σ_n P(M_n≥h)→D_*. Weighted exact-tip local interval measure intensity D_* lnβ dh. No density or false overshoot TV.

2. [strong-packet.md](strong-packet.md): polynomial seam mixture convergence. Establish uniform power tails BEFORE comparing overshoots, using seam depth B^ε and mixed lower thresholds. Nested same-tree/time coupling handles nearby thresholds and singular/atomic overshoot laws. Threshold overshoot Exp(rate lnβ) independent recentered tip μ; weighted marked interval intensity D_* lnβ dh μ; first weighted gap tail power, log moments. Exact additive entropy D_* EH=1.

3. [moving-heat.md](moving-heat.md): moving-compatible grids x+ta+ℤ; free point LLT factor1 and compatible KMT-reserved killed point estimate, exact near-wall renewal harmonic coefficient V(d), compatible short-block polynomial/near-wall band lower, upper seam λ(o)=Σ_{δ>o}pδ Vdual(δ−o), nonnegative BV, aggregate ∫λ=σ²/2.

4. [actual-local-phase-trim.md](actual-local-phase-trim.md): true selected macro profile and raw ratio, reciprocal mass and strong tail, actual projector inverse/ordinary rates. Quantitative phase via one-step rotation divisor ||ka|| and E|ln T_raw|=O(1/L), no long-time resonance. Actual local sampled tail has Σu=L²/b0 and common L¹ right slope κ0/b0 established before fixedness via compatible entrance. Couple independent conditional-phase local states, subharmonic distance + common L¹ slope forces deterministic phase field. Combine scalar U(x)=u_s(x) at s=x mod1; compare a.e. fixed equation to explicit continuous shifted u_c=b+B_c V, B_c=lnβ C, whose expected renewal jumps cancel, by smoothed unit-interval distance with same slope; equality forces actual translation m=logβ C_*. Sampled residue Haar, strict true cutoff; continuous loss moments and one-spacing point tail telescoping +1/(β−1) give averaged raw K/2 and signed g_*. Integrated and joint inverse-distance UI imply actual moving trim L³ EQ→2K g_*.

5. [adaptive-harmonic-M-D.md](adaptive-harmonic-M-D.md): actual fixed-time threshold mark sum over q≥0 shifted exact-tip intervals with weights β^-q yields threshold factor 1/b0, subtract compatible next height k+1 gives exact-tip factor b0 cancellation; all-time weighted density D_*lnβ times BM flux K/2. Haar phase mesh length1, u Jacobian 1/lnβ cancels, actual adaptive continuum density c_*=D_*K/2. Larger seam powers r=l^B handle polynomial microscopic/packet error; strong true labels/other-root and actual weighted complements same. Polynomial renewal harmonic correction handled by variance-sensitive interpolation covariance, |J^V−j_{k+c_w}|≤C k^{1−η}A/(x+kA)^2, so central x-weighted error O(r^-η ln r) before interval-testing even at atoms. Continuous all-time harmonic telescope (no sawtooth) starts H+c and affine depth shift −c cancels. Exact actual limits for each fixed α>2:
 L³ EM=2K[l−logβ l−logβ(4(α−2))]−2c_*ℋ/lnβ+o(1),
 L³ ED=2K[(α−2)l−logβ l−logβ(α−2)−γ+logβ C_*]−2c_*ℋ/lnβ+o(1),
 ℋ=E[t(ln(t/A))²] finite.
All-time additive entropy c_* EH=K/2.

Modified real sine eigenprojection q=μ3 θ²/(6σ²)+Oθ⁴, θ=π/(L+αl), real ρ, lnρ=−K/L²+2Kαl/L³+o(L^-3). Exact stationary log identity v_N=lnρ−ED+EM−EQ. Subtract D from M: log-square ℋ and logβ l cancel, leaving 2K[(3−α)l+γ−logβ(4C_*)]. Add eigenvalue 2Kα l and subtract Q=2K g_* to obtain displayed theorem. No phase-average γ; field phase only for sampled trim/adaptive bins.

## Scope / prior dependency

Primary terminal estimates Mallein arXiv:1605.08292 Theorem4.1 and Lemma4.2; boundary speed Mallein arXiv:1503.03762; bounded-family coarse effective-width 4285 theorem already verified; KMT strong approximation bounded iid, prior exact general integer and continuum projector algebra. These are explicit internal dependencies, not an assertion of external peer review or exhaustive literature priority. No claim arbitrary irrational (Liouville) shifts, general finite incommensurate support beyond affine lattice, unbounded families or jumps, extinction, or uniform Diophantine parameter limits. The finite-type quantitative lower bound is precisely what provides polynomial renewal interval/packet rates and arbitrary inverse-polylog selected phase rates. No rational approximation used. Independent internal component audits passed and synthesis was reviewed. External refereeing remains outstanding.