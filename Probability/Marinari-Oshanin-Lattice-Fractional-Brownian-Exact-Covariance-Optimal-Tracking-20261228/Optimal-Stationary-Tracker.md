# All Hurst indices: one stationary fair nearest-neighbor walk optimally tracking a given fractional Brownian trajectory

Internally audited theorem, 28 December 2026; two independent cold reviews and director reconstruction passed. Companion to the exact stationary covariance/renewal matching theorem. Source Marinari–Oshanin, Chaos2025 DOI10.1063/5.0265735, arXiv2506.09921v1 https://arxiv.org/html/2506.09921v1, abstract and lines33–51,81–83,146–148 seek exact or reliable lattice analogue, including individual-trajectory fidelity, and leave subdiffusion open. Prior Durieu–Wang EJP2016 arXiv1508.01506 directly provides subdiffusive ±1 random walks that scale in law to fBm, and Hammond–Sheffield 2013 gives superdiffusive analogues. Our theorem is the stronger *strong coupling to a prescribed fBm* with an explicit single strictly stationary fair nearest-neighbor coin, sharp smallest possible sample-path sup error at every integer horizon, not merely a functional limit. It works for all H∈(0,1), including anti-persistent and persistent. Exact finite-lag covariance is a distinct property and not claimed for this tracker. Companion gives it separately.

## 1. Construction and sharp theorem

Let B=(B_j)_{j∈Z} be standard two-sided fractional Brownian motion sampled at integer times, H∈(0,1), B_0=0. Define finite envelopes
 L_n=max over j∈Z (B_j−|j−n|), U_n=min over j∈Z (B_j+|j−n|), C_n=(L_n+U_n)/2.
 Max/min finite and attained a.s. since B_j/|j|→0 as |j|→∞ (Gaussian tails and BC). Both envelopes are 1-Lipschitz in n, as pointwise sup/inf of functions with Lipschitz constant1; U_n≤ B_n≤L_n. The midpoint is 1-Lipschitz.

Let Θ be independent Unif[0,2) and Q_n(x)=n+2 floor((x−n)/2+1/2), nearest integer congruent to n mod2 (specified rounding on ties). Set
 Y_n=Q_n(C_n+Θ), X_n=Y_n−Y_0, n∈Z.
 If |x_{n+1}−x_n|≤1, then (x_{n+1}−(n+1))−(x_n−n)∈[−2,0], hence the corresponding floors differ by 0 or −1. Thus Y_{n+1}−Y_n∈{−1,+1} exactly, with no zero steps. Also X_0=0. This is an infinite single walk, not a different choice for each horizon.

The increment sequence is strictly stationary and fair. To verify stationarity for any integer shift m, B'_j=B_{m+j}−B_m has the same two-sided fBm law and its midpoint envelope is C'_j=C_{m+j}−B_m. With Θ'= (Θ+B_m−m) mod2, conditional on the entire B field the phase Θ' is uniform; hence independent of B'. The identity
 Q_{m+j}(C_{m+j}+Θ)=m+2K+Q_j(C'_j+Θ')
 with integer K independent of j follows directly from rounding formula. Subtracting values cancels m+2K and establishes equality in law of all shifted increments. Under B→−B the envelopes exchange with sign, C→−C, and Θ→−Θ mod2 preserves uniform phase. Rounding is odd except on null ties (independent continuous phase). All X increments hence have symmetric distributions, so fair. No ergodicity or independence assertion is needed for this tracker (companion exact-covariance coin is ergodic).

Define A_H=(1−H)2^(1/(2−2H)) H^(H/(1−H)) and L_N=(log N)^(1/(2−2H)). Then
 max_{0≤n≤N}|X_n−B_n| / L_N → A_H/2 a.s.                   (1)
 This constant is pathwise optimal among all nearest-neighbor integer walks started at zero, even if they are allowed to depend on the entire trajectory and horizon. More precisely, minimum over every such finite walk length N has same limit. Thus one fixed stationary-increment process is simultaneously asymptotically optimal for all growing horizons.

Moreover for every p>0,
 sup_{n∈Z} E|X_n−B_n|^p <∞,
 E[max_{0≤n≤N}|X_n−B_n|^p] = O(L_N^p),
 and (1) holds in every L^p by uniform integrability (indeed higher moments bounded on scale). As a consequence, the linearly interpolated N^-H X_floor(Nt) converges in distribution on C[0,A] to fBm for every finite A, by direct strong coupling and target self-similarity. Its macroscopic position covariance agrees asymptotically with fBm: for integer 0≤m,n≤AN normalized by N^-2H, difference ≤C_A N^-H+C N^-2H by uniform L² error and Cauchy–Schwarz. Individual paths match their specified Gaussian targets up to the optimal logarithmic (unscaled) sup error. Exact all-lag finite covariance for X not asserted.

This construction is noncausal, uses the two-sided trajectory as in source's path-generation methods. A simple causal tracker started 0 and taking step ±1 toward B_n at each n also gives same order, with asymptotic almost-sure upper error constant A_H rather than A_H/2; no sharp causal constant claimed (§4).

## 2. Exact pathwise extremal ingredient

Define
 D_N=max_{0≤i,j≤N}(|B_i−B_j|−|i−j|),
 ~D_N=max_{0≤i≤N, j∈Z}(|B_i−B_j|−|i−j|).
 Then almost surely D_N/L_N→A_H and ~D_N/L_N→A_H. This is a discrete restricted version of classical reflected-fBm storage maximum asymptotics (credit below); provide elementary full proof for all H to verify exact constants and applicability to the tracker.

Write γ=2−2H. For fixed i, stationary increments and Gaussian tails imply
 P(sup_{j∈Z}(|B_i−B_j|−|i−j|)>x)≤4∑_{k≥1} exp(−(x+k)²/(2k^(2H))).
 Optimize continuous k: k=H x/(1−H), minimum exponent θ_H x^γ, θ_H=[2H^(2H)(1−H)^(2−2H)]^-1. Therefore A_H=θ_H^(-1/γ). For explicit useful sum bound, for every η∈(0,1) split k≤M x and larger with M a sufficiently large constant; first sum ≤(Mx+1)e^(−θ_H x^γ), second since exponent≥k^γ/2 gives ≤C exp(−(Mx)^γ/4) for x large (absorbing polynomial tail into 1/4). Consequently sum ≤C_η exp(−(1−η)θ_H x^γ), x≥1; a fixed weaker constant works all x≥1. Union bound over 0≤i≤N gives P(~D_N>x)≤C_η(N+1)e^(−(1−η)θ_H x^γ). Taking x=(A_H+ε)L_N, choose η small for exponent >1 times log N. Along dyadic N=2^r the probabilities summable; both maximum and L_N monotone and consecutive dyadic logarithm ratios tend1. Thus limsup ≤A_H a.s. (and same bound yields uniform all-p moments ≤C_p L_N^p by tail integration). This treats j arbitrarily far outside observation window, not just the finite horizon.

For lower bound choose continuous c>0 maximizing √2 c^H−c, c_*=(√2 H)^(1/(1−H)), maximum precisely A_H. Let k_N=floor(c_* L_N)≥1. Take disjoint grid intervals of length k_N separated by (log N)^2 k_N gaps: block starts r d_N k_N, d_N=ceil((log N)^2), with each ending ≤N. Count M_N∼N/(d_N k_N), log M_N/log N→1. Normalized increments G_r=(B_{start+k_N}−B_start)/k_N^H are unit Gaussians. For H≤1/2 disjoint intervals have nonpositive covariance. For H>1/2 their covariance at distance s (in units k_N) is ½[(s+1)^(2H)+(s−1)^(2H)−2s^(2H)], positive and ≤C_H s^(2H−2) by second derivative bound. Thus all offdiagonal covariances ≤ρ_N for some ρ_N≥0 tending zero (take ρ_N=0 for H≤1/2). Use Slepian inequality to compare lower tail of max G_r to equicorrelated Gaussians Z_r=√ρ_N Z_0+√(1−ρ_N) Z'_r with independent standard normals Z_0,Z'_r. For any fixed small ε>0,
 P(max G_r≤(1−ε)√(2 log M_N)) ≤ exp(−c M_N^a) + M_N^(−c ε²/ρ_N)
 for sufficiently large N, where last term omitted if ρ_N=0. Indeed discard common-factor event Z_0<−ε√(2log M_N)/(4√ρ_N), whose probability is ≤ M_N^(−ε²/(16ρ_N)); on its complement the independent threshold is at most (1−ε/2)√(2log M_N) for ρ_N small. Independent max lower tail bounded exp(−M_N P(Z>threshold)) ≤exp(−c M_N^a) by Gaussian lower tail. This comparison has correct direction: increasing nonnegative offdiagonal correlations increases probability all coordinates below common level. Both probabilities summable along dyadic N since ρ_N→0 and log M_N~log N. Therefore eventually along dyadics max increments ≥(1−ε) k_N^H √(2log M_N). Subtract k_N and divide by L_N; limit lower ≥(1−ε)√2 c_*^H−c_*. Let ε↓0 (countably) and interpolate monotonic D_N, L_N across dyadic N. This proves liminf ≥A_H for D_N and hence ~D_N. Together establishes exact limits all H including Brownian case A_{1/2}=1/2.

## 3. Proof of sharp tracking and moments

Voltage-free mathematical statement: for any two finite real numbers U_n≤B_n≤L_n, midpoint error |C_n−B_n|≤(1/2) max(L_n−B_n,B_n−U_n). By definitions this is ≤½ sup_j (|B_i−B_j|−|i−j|) at i=n. Rounding error ≤1; subtracting Y_0 subtracts Θ plus a fixed finite random initial error. Hence
 max_{0≤n≤N}|X_n−B_n|≤½ ~D_N +2+|C_0−B_0| .
 Lower bound for any nearest-neighbor path W with W_0=0, regardless of dependence on B, follows from |W_i−W_j|≤|i−j|:
 |B_i−B_j|−|i−j|≤|B_i−W_i|+|B_j−W_j|≤2 max_{0≤n≤N}|B_n−W_n|.
 Thus D_N/2 is universal lower bound. The two exact maximum limits prove (1) and sharp optimality even with arbitrary horizon lookahead. Same fixed-i Gaussian sum as §2 gives all moments uniformly for |C_i−B_i| and hence |X_i−B_i| using the initial finite error. Maximal all-p moments from ~D_N bound give uniform integrability on L_N scale by choosing higher moment. Functional coupling and covariance consequences as in theorem; continuous interpolation is harmless since fBm self-similarity implies its own integer-mesh interpolation converges in law to continuous fBm at macroscopic scale, and the deterministic path difference at knots is o(N^H) a.s. for tracker.

## 4. Causal implementation as separately scoped construction

For b_n=B_n, define greedy W_0=0, W_n=W_{n−1}+sign(b_n−W_{n−1}), with fair independent tie breaks. For fixed n, let last j≤n with error e_j=b_j−W_j≤1 when e_n>1. At each subsequent index k the error >1 forces a +1 step, so e_n≤1+b_n−b_j−(n−j). Similarly the last j with e_j≥−1 for e_n<−1. Such j exists since e_0=0. Hence
 |e_n|≤1+max_{0≤j≤n} (|b_n−b_j|−(n−j)).
 This causal tracker is fair by reflection symmetry and satisfies uniform error moments, FCLT, macroscopic covariance, and limsup error/L_N≤A_H a.s., i.e. within factor two of sharp noncausal constant. Its increments need not be strictly stationary. Not the same process as the noncausal optimum or exact-covariance renewal coin. No actual implementation/performance claim.

## 5. Prior and precise contribution

Source Marinari–Oshanin 2025 explicit subdiffusive analogue problem and individual-trajectory tests; prior Durieu–Wang EJP2016 arXiv1508.01506 DOI10.1214/16-EJP4492 exact ±1 random walks scaling to fBm H<1/2, Hammond–Sheffield (superdiffusive) explicit related models, must credit: we do not solve first existence of ordinary lattice functional limit. The new theorem is a direct stationary fair nearest-neighbor strong coupling to any given two-sided fBm with sharp smallest possible sup approximation constant, all H. Exact finite-lag covariance distinct; companion constructs it without fBm limit, and no claim one construction combines both.

Classical McShane–Whitney Lipschitz envelopes/extensions and simple parity rounding are established mathematical tools. Queue extreme asymptotics prior mandatory: Zeevi–Glynn, *On the maximum workload of a queue fed by fractional Brownian motion*, Ann Appl Probab 2000, direct author page https://web.stanford.edu/~glynn/papers/2000/ZeeviG00.html gives maximum γ(log t)^(1/(2−2H)) for H>1/2. Dębicki and Kosiński, *An Erdős–Révész type law of the iterated logarithm for reflected fractional Brownian motion*, Extremes 20 (2017) DOI10.1007/s10687-017-0296-2, arXiv1612.09229 https://arxiv.org/abs/1612.09229, treats all H∈(0,1) stationary fBm storage extremes with stronger integral tests/iterated logarithm than used here. Also classical maximum distribution of fBm storage process in all H. Therefore not first logarithmic workload maximum or extreme exponent; our elementary proof is an exact integer pair version enabling the novel strong-coupling and optimal lattice approximation transfer. Slepian Gaussian comparison classical prior.

Current repo exact source ID2506.09921 no hits. Direct original article and Durieu–Wang journal PDF/check, conventional searches exact nearest-neighbor fBm pathwise tracking, Lipschitz approximation and fBm storage extremes identified known storage maximum theory but no exact stationary parity lattice coupling with sharp pathwise optimal rate. Combined specialty archive indexed searches by exact source ID and keywords no hit; Direct live WRS (13,646 works/13,837 indexed PDFs), Diderot (330 papers), Luminary (802 papers) source ID and exact phrases returned no matching answer; broad fractional Brownian titles were inspected. Priority remains provisional. Mathematical pathwise construction only, no empirical or algorithm runtime claim.
The [covariance companion](Tracker-Power-Law-Covariance.md) proves the correct asymptotic fGn coefficient for this same tracker, while finite-lag covariance equality remains separate.
