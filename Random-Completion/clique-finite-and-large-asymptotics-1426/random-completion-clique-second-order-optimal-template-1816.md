# Second-order clique template asymptotics, with O(1) optimizer error
December 22. Root analytic strengthening of earlier 1410/1426 canonical full answer to Zhao–Wang–Zhou arXiv:2612.25514v1 Problem 6.3 and independent 1753 rate recovery. The earlier full solution receives priority within this project; this note improves the quantitative asymptotic to a second-order expansion and O(1) localization of ALL maximizing integers. Independent audit requested.

Fix p∈(0,1), q=1−p, B=binom(r,2), λ=B/s. Define f(λ)=e^{−qλ}−e^{−λ}, g(λ)=(2/3)λ²(e^{−λ}−q³e^{−qλ}), λ*=−log(q)/p. For fixed p and any choice s_r maximizing ψ_{r,s}(p) over integer s≥r−1:
 max_s ψ=f(λ*)+g(λ*)/r+O_p(r^−2);
 λ_r=B/s_r=λ*+D/r+O_p(r^−2);
 s_r=B/λ*−B D/(r λ*²)+O_p(1),
where D=−g'(λ*)/f''(λ*)=(2/(3p))[2λ*(1−q²)−λ*²(1−q³)]. In particular O(1) absolute remainder for optimizing s and explicit coefficient of r. No claim exact integer rounding or uniformity as p→0/1.

## Analytic generating expansion with two derivatives
For t∈[−1,0] write P_r(λ;t)=E[(1+t)^M] when s=B/λ is an integer, where M=number of equal-box pairs. Expand over subsets of pair-collision events: any graph on [r] with nontrivial component sizes h and isolated vertices irrelevant contributes t^{#edges} s^{−Σ(h−1)} because equality along a connected component forces one common box. This formula extends P_r to every positive real λ as a polynomial in λ. Let C_h(t) be the sum t^{e(H)} over connected simple labelled graphs on h vertices. Decomposing into components gives
 P_r = Σ_{(n_h)_{h≥2},v≤r} (r)_v ∏_{h≥2} [(C_h(t)/(h!))(λ/B)^{h−1}]^{n_h}/n_h!,
 v=Σ h n_h.
Exact C_2=t; C_3=3t²+t³.

Bound |C_h(t)|≤h^{h−2}|t|^{h−1}≤h^{h−2}: order the edges of K_h strictly; map every connected H to its unique minimum spanning tree T under that order. The collection with MST T is exactly the interval T⊆H⊆T∪E_T, E_T=non-tree edges exceeding the largest edge on their T-path (standard cycle exchange proves both directions). Sum in each interval is t^{h−1}(1+t)^{|E_T|}, modulus≤|t|^{h−1}. Cayley's labelled tree count gives the claimed bound (or any exponential-times h! tree bound suffices). This is elementary connected-graph tree partition, not asserted as novel; related to Penrose tree graph bound.

Fix λ∈[a,b]⊂(0,∞). Absolute weights dominated using (r)_v≤r^v by w_h=r^h h^{h−2}(b/B)^{h−1}/h!. Since h!≥(h/e)^h, ∑_{h≥2} w_h=O_{a,b}(1), w_3=O(1/r), and ∑_{h≥4} w_h=O(1/r²) from the geometric ratio er b/B=O(1/r). Thus terms containing at least one component h≥4 have total absolute sum O(r^-2) by the exponential product bound; likewise ≥2 triple components. Same error bound after up to two derivatives in λ: monomial exponent E=Σ(h−1)n_h yields derivative factors ≤a^{-j} E^j, j≤2. Absorb via E^j≤C_j exp(E), replace w_h by e^{h−1}w_h, and the same geometric/aggregate bounds hold. All estimates uniform on [a,b] for t∈[-1,0]; finite polynomial extended values, not probability for noninteger s.

Remaining terms are matchings and one triple with arbitrary matchings. For j disjoint pairs, exactly
 (tλ)^j/j! × A_{r,j}, A_{r,j}=(r)_{2j}/[r(r−1)]^j,
where A=0 if 2j>r. For j≤r^{1/8}, expand log A=−2j(j−1)/r+O(j³/r²) (subtract j log(1−1/r) from the sum of 2j logs); exponentiation gives A=1−2j(j−1)/r+O((j³+j⁴)/r²). For larger j the factorial tail with bounded tλ, even multiplied by any fixed powers of j and up to two derivative factors, is o(r^-2); 0≤A≤1. Therefore the matching sum is e^{tλ}[1−2(tλ)²/r]+O(r^-2), with two derivative error bounds. Exactly one triple contribution is
 (r)_3 C_3(t)(λ/B)^2/6 × Σ_j (r−3)_{2j}/[r(r−1)]^j ×(tλ)^j/j!.
The ratio is 1+O((1+j²)/r) for j≤r^{1/8}, bounded by 1 otherwise, so series=e^{tλ}+O(1/r), again derivatives. Prefactor=(2/3)λ² C_3(t)/r+O(r^-2), derivative bounds. Combining cancellation of t² terms:
 P_r(λ;t)=e^{tλ}[1+(2/3)t³λ²/r]+O_{a,b}(r^-2)
with errors and first two λ derivatives uniformly O(r^-2). At t=−1 this agrees with exact birthday no-collision product log expansion.

Put t=p−1=−q and t=−1, subtract, yielding ψ=f+g/r+O(r^-2) with two λ derivatives. For actual integers s this is true score, and interpolation provides smooth derivatives for comparison.

## Optimizer
Earlier compactness proof applies: λ=B/s variance bound ≤λ by pairwise-independent collision indicators, so scores vanish if λ→0 or ∞, whereas nearest integer B/λ* positive limit. Every optimizer λ_r lies in compact positive interval and tends to unique λ* of f; for r large it is interior to allowed s≥r−1. The neighboring λ grid values on both sides have spacing O(r^-2). Since maximizer on grid and derivatives of interpolation uniformly bounded through second order, mean value theorem between λ_r and adjacent values yields |ψ'(λ_r)|≤O(r^-2). Hence f'(λ_r)+g'(λ_r)/r=O(r^-2); f''(λ*)=−pq e^{−qλ*}<0, so first |λ_r−λ*|=O(1/r), then Taylor λ_r−λ*=−g'(λ*)/(r f''(λ*))+O(r^-2). At λ*, e^{−λ*}=q e^{-qλ*}, giving D formula. Substitute into s=B/λ and value expansion. All maximizing integers obey bounds, no assumption of unique phase transitions.

## Provenance
Earlier internal problem 6.3 solution 1410/1426 covers sharp uniform finite correction, exact uniform leading constant and first fixed-p asymptotic. Independent 1753 rederives with weaker O(r^{3/2}) location; this note establishes explicit second-order coefficient and O(1) location. Prior-art search for exact new second-order coefficient of Zhao–Wang–Zhou clique random completion target pending as of 18:16.  or external outreach by author.
