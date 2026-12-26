# Absolute spectral-gap completion of HOT all-order fixed-rank-slack theorem

**Status:** Independent internal mathematical audits passed. External expert review and priority remain provisional. Frozen pre-publication proof SHA256: `698f199bbaa6d264143aeb2ffbccd304e72252405665fd3d1430107b10a76b1b`. 


Companion to exact11,259B SHaaa00bc582349ae0252e0cba76b6a0a20f288ede678e0be0ec18a83c40195bf2f. Candidate 26 Dec2026 requiring independent cold audit. The main theorem proves sharp Cheeger and usual spectral gap. Source Hermon–Olesker-Taylor Theorem E actually includes the absolute gap γ*=1−max_{χ≠1}|λ_χ|. The following extends the main all-order fixed proportional rank-slack conclusion to γ*, including the potentially bipartite/negative-spectrum side. It uses only the same small-ball union mechanism and should not be counted as a new independent source conjecture.

Let G finite Abelian order n≥2, d(G)≤(1−δ)k, iid uniform multiset g_j. As main, symmetric walk from ±g_j, eigenvalues λ_χ=k^-1∑cosθ_j(χ) on characters, θ_j ∈[−π,π]. Define two character statistics
 B_L^+(χ)=k^-1∑log(1+L²|θ_j|²),
 B_L^−(χ)=k^-1∑log(1+L²(π−|θ_j|)²).
Let L=A n^(1/k) with A large depending only δ. The main proof bounds the lower tail of B_L^+ uniformly over nontrivial χ. We prove identical bound for B_L^- and then conclude γ*.

For χ order m≥2, phases iid uniform m-th roots. Distances from π on unit circle are the same distribution as distance from zero if m is even (multiplication by −1 permutes roots). If m odd, they are (2r+1)π/m for integers r≥0 up to (m−1)/2, each with multiplicity at most2. Therefore
 F_−(m,L):=E[(1+L²(π−|θ|)²)^−1]
 ≤ (2/m)∑_{r=0}^{∞} [1+(π L(2r+1)/m)²]^-1  (m odd).
For decreasing summand, first term≤1 and tail≤∫_0^∞ [1+(π L(2x+1)/m)²]^-1dx≤C m/L, yielding F_−≤2/m+C/L. Also bounding each by (m/[π L(2r+1)])² and summing reciprocal odd squares gives F_−≤(C'/m)(m/L)² for odd m. Thus for BOTH m parities, with enlarged absolute constants and including F_+=(zero-centered main kernel),
 F_±(m,L)≤2/m+C/L,
 F_±(m,L)≤m^-1[1+C'(m/L)²].
Markov gives P(B_L^±≤η)≤e^(ηk) F_±^k. Pick B≥2 with log(1+C'/B²)≤δlog2/4, take η=δlog2/4. For orders m≥L/B, union over ≤n chars gives failure ≤[e^η(2B+C)/A]^k, choose A≥4e^η(2B+C). For m<L/B, at most m^d chars each order, so total ≤2^(δk/2)∑_{m≥2}m^-δk≤Cδ 2^(-δk/2) for δk≥2. Small k absorb constants. Union over both signs gives failure Oδ(e^−bδk) of simultaneous B_L^±>η for all χ≠1.

On this event, using log(1+x)≤x for x≥0 and 1−cos u≥2u²/π² for u∈[0,π], 
 1−λ_χ=k^-1∑(1−cosθ_j) ≥(2/π²) k^-1∑|θ_j|² ≥2η/(π²L²),
 1+λ_χ=k^-1∑(1−cos(π−|θ_j|)) ≥(2/π²) k^-1∑(π−|θ_j|)² ≥2η/(π²L²).
Thus γ*≥cδ n^-2/k with probability≥1−Cδ e^−bδk. The deterministic usual γ≤C n^-2/k by main pigeonhole and γ*≤γ, gives matching absolute upper. This controls bipartiteness/near −1 too, with no extra condition beyond fixed proportional generator-rank slack. It removes density-one order restriction from absolute relaxation upper order in Theorem E; no first constant-expander claim. The main Cheeger lower still uses multiscale Fourier argument (ordinary cosine gap alone insufficient). No claim nonabelian, exact constants or limiting distributions. Standard root-of-unity counting and Chernoff method prior, current result all orders fixed slack with corrected absolute comparison. 
