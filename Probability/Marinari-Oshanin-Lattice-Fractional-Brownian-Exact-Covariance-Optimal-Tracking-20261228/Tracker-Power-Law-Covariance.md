# The same stationary strong tracker has the correct fractional Gaussian-noise power-law covariance

Internally audited companion, 28 December 2026; two independent cold reviews and director reconstruction passed. This strengthens the exact 12420-byte stationary nearest-neighbor strong-tracking theorem, not a new construction. Marinari–Oshanin Chaos2025 DOI10.1063/5.0265735 latest arXiv2506.09921v1 source §II Eq4 and §III lines81–83 seek lattice ±1 fair coin with covariance obeying the fBm increment power law, while §V lines146–148 leave anti-persistent case open. Their exact finite-time covariance phrasing Eq3 is stronger than the asymptotic Eq4 condition. This companion proves the SAME strong tracker satisfies right Eq4 exponent and coefficient, all H≠1/2, and the exact low-frequency cancellation in the anti-persistent case. It does not assert equality of every finite-lag covariance; other renewal matching note does that for a different process. Prior Durieu–Wang 2016 already supplies subdiffusive functional scaling and correlated lattice walks; novelty not first such scaling. This is a direct all-H simultaneous quantitative tracking and covariance approximation.

## 1. Theorem

Let B_n standard bilateral fBm at integers, G_n=B_n−B_{n−1}, ρ_H(k)=E G_n G_{n+k}. Let C_n be midpoint of upper/lower 1-Lipschitz envelopes in parent, Θ independent Unif[0,2), Y_n=Q_n(C_n+Θ) nearest integer congruent n mod2, X_n=Y_n−Y_0. Then actual stationary fair increment I_n=Y_n−Y_{n−1}∈{±1} obeys, for every fixed H∈(0,1), H≠1/2,
 E I_0 I_k = ρ_H(k) + O_H(k^(2H−3) (log k)^(1/(1−H))), k→∞.       (1)
 In particular E I_0 I_k ∼ H(2H−1) k^(2H−2), including the negative sign and exact coefficient for H<1/2. For H=1/2, |E I_0 I_k|≤C exp(−c k). For H<1/2, ∑_{k∈Z} E I_0 I_k=0 absolutely convergently. The same coin therefore has exact asymptotic anticorrelation amplitude, no hidden diffusive component, all macroscopic fBm covariances and the optimal strong tracking error from parent. Not exact at each finite lag. For H=1/2 total covariance sum is 1 by asymptotic Var S_n/n as in parent, not necessarily all lags exactly zero.

## 2. Localize midpoint correction and decompose increment

Write D_n=C_n−B_n. This is an odd translation-invariant function of bilateral cumulative increments around n. For integer R≥1 define D_n^R by restricting each envelope supremum/infimum to |j−n|≤R. It depends only on the 2R Gaussian increments in [n−R+1,n+R]. As a function of those coordinates it is Lipschitz in each coordinate with constant at most 1: each B_j−B_n is a linear sum with coefficients 0,±1, max/inf preserve coordinate Lipschitz bound, and averaging preserves it. Each has mean zero by oddness under B→−B. All p moments uniformly in n,R by parent single-site Gaussian excursion bound: truncation cannot enlarge deviations of either envelope from B_n. Moreover
 P(D_n^R≠D_n) ≤2∑_{j:|j|>R} exp(−|j|^(2−2H)/2)≤C exp(−c R^(2−2H)),
 since all full envelope extrema at j=n give zero displacement before midpoint and failure of truncated equality requires a farther excursion at least |j−n|. Uniform L4 bounds and Cauchy/Holder then give ||D_n^R−D_n||₂≤C exp(−c′ R^(2−2H)).

Define sawtooth r(z)=2 floor(z/2+1/2)−z, 2-periodic, bounded by 1, mean zero on [0,2]. Rounding error E_n=r(C_n+Θ−n), and truncated E_n^R=r(B_n+D_n^R+Θ−n). They also differ only on the rare envelope-truncation event, so L² difference ≤C exp(−c′ R^(2−2H)). The notation E_n is a random error variable, not expectation. Both E_n and E_n^R have conditional mean zero given the entire fBm trajectory because Θ uniform. Thus every covariance between a rounding error (or its stationary difference) and any integrable square-integrable B-measurable term is exactly zero.

The actual increment I_n=G_n+(D_n−D_{n−1})+(E_n−E_{n−1}). All these terms are centered stationary sequences (D_n stationary from stationary increments; E_n jointly stationary by uniform phase shift as in parent). It remains to bound cross and difference covariances.

## 3. Gaussian integration by parts and interpolation: do not lose the lag derivative

Take R=ceil(C (log k)^(1/(2−2H))) for H≠1/2, C sufficiently large so all L² truncation errors are O(k^−M) for an arbitrary fixed M, e.g. M=10. Supports around 0 and k disjoint for large k. Standard fGn covariance ρ(k)=½[(k+1)^(2H)+(k−1)^(2H)−2k^(2H)] for positive k has |ρ(k+1)−ρ(k)|≤C_H k^(2H−3), by Taylor/third derivative bound. Uniform over k shifted by O(R). For Brownian case covariance identically zero at all nonzero lags.

Let f_R be the common function representing D_n^R on its Gaussian increment window. By Gaussian integration by parts,
 E[G_0 D_n^R] = ∑_{h in window relative to n} a_h Cov(G_0,G_{n+h}), 
 where a_h=E[∂_h f_R] independent of n by stationarity, |a_h|≤1. Nondifferentiability of max/min at ties is harmless: Lipschitz functions are a.e. differentiable, Gaussian vector has nondegenerate covariance, and mollification gives same identity with bounded derivatives. Thus taking lag difference, not estimating terms separately,
 |E[G_0(D_k^R−D_{k−1}^R)]| ≤ C R k^(2H−3).
 The reverse cross term E[(D_0^R−D_{−1}^R)G_k] has same bound by stationarity (negative lag derivative). Replacing truncated by full costs O(k^−M).

Let A_R(k)=E[D_0^R D_k^R]. Compare the joint Gaussian vector of both windows at lag k and lag k+1. Within-window covariance blocks identical; cross block entries differ by at most C k^(2H−3). Interpolate linearly between these two covariance matrices (positive definite convex segment). Gaussian covariance differentiation formula for φ(v,w)=f_R(v)f_R(w), with mixed derivatives ∂_i f_R(v) ∂_j f_R(w) bounded by1, gives
 |A_R(k+1)−A_R(k)|≤C R² k^(2H−3).
 Use smooth approximants; growth at most linear in finite windows ensures Gaussian integrability, bounded mixed derivatives justify differentiation and limit. Only cross-block derivatives matter because diagonal blocks are fixed. Therefore |E[(D_0^R−D_{−1}^R)(D_k^R−D_{k−1}^R)]| = |2A_R(k)−A_R(k−1)−A_R(k+1)| ≤C R² k^(2H−3). Replacing truncation again negligible via uniform L² and error bounds. This explains why raw error covariance estimates O(k^(2H−2)) would be too weak; difference structure supplies a full extra factor k^-1.

## 4. Uniform phase Fourier averaging gives rapid decorrelation

The phase covariance identity for any reals a,b is
 (1/2)∫_0² r(θ+a)r(θ+b)dθ = ∑_{j∈Z\{0}} |c_j|² exp(iπj(a−b)),
 with Fourier coefficients of bounded periodic sawtooth r, ∑|c_j|²<∞ by Parseval and c_0=0. This follows via L² Fourier partial sums (uniformly bounded translation operator), absolute convergence of the resulting products. Conditional on all fBm increments, apply with a=B_k+D_k^R−k, b=B_0+D_0^R. To average exp(iπj(B_k−B_0+D_k^R−D_0^R−k)) over B, condition only on the Gaussian increments in the two endpoint windows of radius R. Both D corrections then deterministic. The conditional long-displacement Gaussian variance satisfies
 Var(B_k−B_0 | endpoint windows) ≥ (1/2) k^(2H)                       (2)
 for sufficiently large k (details next), uniformly in the realized endpoint values since Gaussian conditional covariance deterministic. Consequently
 |E E_0^R E_k^R| ≤∑_{j≠0}|c_j|² exp(−π² j² k^(2H)/4)
 ≤C exp(−c k^(2H)).
 Replacing truncated E by true E costs O(k^−M); the same bound applies at k±1, so covariance of rounding differences is negligible. All cross with G,D vanish exactly by conditional mean-zero phase, as above.

Proof of (2): use standard fGn increment spectral density on [-π,π],
 f_H(λ)=c_H(1−cos λ)∑_{r∈Z}|λ+2πr|^(−1−2H), c_H>0.
 This yields lower bound c |λ|^(max(1−2H,0)) (for H≥1/2 bounded below uniformly, interpreting at zero a.e.). For any coefficient vector supported on L distinct integer indices, not necessarily a consecutive block, its trigonometric polynomial P(λ) satisfies |P(λ)|²≤L||a||² and normalized Parseval ∫ |P|²/(2π)=||a||². Take λ0=π/(4L); integrated mass on |λ|<λ0 at most ||a||²/4. On complement f_H≥c L^(-max(1−2H,0)), so the covariance of any L such increments has minimum eigenvalue ≥c L^(-max(1−2H,0)). Here L≤4R. Each entry of covariance vector between B_k−B_0 and a local increment at j in endpoint windows is
 ½[|j|^(2H)−|j−1|^(2H)+|k−j+1|^(2H)−|k−j|^(2H)].
 For H<1/2 its magnitude uniformly bounded because consecutive integer power differences ≤1. For H>1/2 it is ≤C k^(2H−1) for R=o(k), by mean value. Gaussian regression therefore loses at most C R^(1+max(1−2H,0)) k^(2max(0,2H−1)) from the unconditional variance k^(2H). With R polylog this is o(k^(2H)) for each fixed H∈(0,1). This proves (2) with no unverified local nondeterminism assumption.

For H=1/2 we can instead take R=floor(k/10). Independent increments make all truncated midpoint cross covariance/long-lag cross terms exactly zero, while the long displacement contains ≥k−4R independent increments not in endpoint windows, giving variance ≥k/2. Trunc error exp(−cR)=exp(−ck), and phase exp(−ck); same argument applies k±1. Thus exponential actual Brownian increment covariance bound.

## 5. Assemble and exact anticorrelation cancellation

Expanding E I_0 I_k, original G covariance remains, two G–D difference cross terms have O(R k^(2H−3)), D difference covariance O(R² k^(2H−3)), and all rounding contributions negligible. This proves (1), with R²=O((log k)^(1/(1−H))). Since ρ_H(k)∼H(2H−1) k^(2H−2) nonzero constant for H≠1/2, relative correction tends zero. For H<1/2, absolute covariance sum finite; stationary variance identity Var(X_n)/n=∑_{|k|<n}(1−|k|/n) E I_0I_k tends to the absolutely convergent sum. Uniform L² tracking from parent gives Var(X_n) ∼ n^(2H) (Cauchy cross error O(n^H), bounded error variance); thus sum exactly zero. This proves no diffusive residual in the same coin whose covariance tail, coefficient and trajectory fidelity are correct. For H=1/2 same variance argument gives sum1.

## 6. Scope and prior

Source exact operational Eq4 covariance power-law and individual trajectory claims are addressed simultaneously by this single stationary tracker in all H. Exact finite covariance from Eq3 cannot be inferred and is explicitly not claimed; separate covariance-exact renewal construction addresses that property but has pathological path scaling. Prior Durieu–Wang EJP2016 arXiv1508.01506 and Hammond–Sheffield remain mandatory scaling credit. Classical fGn spectral density formula explicitly displayed in Ginovyan–Sahakyan *Statistical inference for stationary linear models with tapered data* Statistics Surveys15 (2021) Eq2.14 https://projecteuclid.org/journals/statistics-surveys/volume-15/issue-none/Statistical-inference-for-stationary-linear-models-with-tapered-data/10.1214/21-SS134.pdf (standard older Sinai/Beran prior); Gaussian integration by parts/covariance interpolation and periodic Fourier dither averaging are classical. No novelty claim on these tools. Distinct exact-rate covariance theorem for the parity midpoint tracker plus optimal strong coupling; Direct live WRS (13,646 works/13,837 indexed PDFs), Diderot (330 papers), Luminary (802 papers) source ID and exact phrases returned no matching answer; broad fractional Brownian titles were inspected. Priority remains provisional. No physical/empirical implementation claim.