# Ultra-sparse near-complete meeting time: fine mean and every centered moment of order at least one

Candidate companion with independent mathematical/source reviews. Source: van Belle and Klimovsky, arXiv:2612.00436v1, equations (6.1)–(6.2), https://arxiv.org/abs/2612.00436. This extends the near-complete companion [near-complete parent proof](../Proof.md) (18190 bytes, audited). Its author confirmed that the separate all-superlog-degree second-order mean expansion does not resolve the ultra-sparse fine mean scale here. The source's main noncomplete-density regime and the preceding companion's weak near-complete phases are not claimed as new. Direct source and Diderot/WRS screens were recorded in the preceding audit. This is a separate same-program moment refinement, not a new named problem resolution.

## 1. Statement

Let q=q_n>0, n^(3/2)q→0. Write G=G(n,1−q), and t for conditional expected integer-time first meeting of independent stationary walks, with the same zero convention on disconnected/bipartite graphs as the parent companion. Set t_K=(n−1)^3/[n(n−2)]. Then

E t−t_K ∼ 6q/n²,
Var t ∼ 2q²/n +72q/n⁶.

For every fixed real r>1,

E|t−Et|^r ∼ 2^(r−1)n^(3−2r)q² +(12^r/2)n^(2−4r)q.

For r=1 the correct distinct answer is

E|t−Et| ∼ 2n q² +12q/n².

Thus the r-th absolute moment changes dominant mechanism at q of order n^(−2r−1), whereas the weak random matching phase changes at the wedge threshold n^(-3/2). Even the standardized variable converges in probability to zero despite variance one. All equivalences are relative along arbitrary positive q sequences, even superexponentially small. q=0 gives zero differences, not a ratio. No r<1 theorem is claimed.

## 2. Deterministic fourth-order sparse-defect expansion

Let B be adjacency of the deleted graph, m its edge count, W its number of unordered wedges, T its triangles, and C4 its unoriented simple 4-cycles (not necessarily induced). Put s=1/n and P=m+m³+Wm². Uniformly 1≤m≤n/4, for all large n,

t−t_K = −2W s² + [4m(m−1)−8W]s³
       + [12m²−16W−8mW+24T+8C4]s⁴ + R,
|R|≤C P s⁵.                                                     (1)

For m=0 the difference and residual are exactly zero.

We prove this from the source resolvent decomposition as recorded in the audited parent. Let d_i=n−1−r_i, where r_i is deleted degree; S_j=Σ_i d_i^j, c=S2/S1², H=S1³/S2², and IPR=n−V/(dbar²+V/n), with dbar=n−1−2ms, V=Σ_i(r_i−2ms)². Put V0=Σ r_i²=2m+2W, V=V0−4m²s. Let K denote the compressed two-walk symmetrized kernel on the offdiagonal subspace orthogonal to the stationary vector as in the parent; ||K||≤(1+max r_i)/min d_i<1/2 for n large. The offdiagonal matrix w has entries

w_ij=[c d_i d_j−(A²)_ij]/[S1√(d_i d_j)]  (i≠j), w_ii=0,

where A is adjacency of G. With δ=w^T(I−K)^−1w (matrix entries vectorized) and ρ=(c S1)^−1−c+δ/c, the exact identity is

t=IPR−2+H+δ/c²+F,   F=c^(-1)ρ²/(1−ρ).

All graphs with m≤n/4 are connected nonbipartite for large n (minimum degree >n/2). Write subscript K for complete graph values.

The IPR denominator is exactly n²−2n+1−4m+(6m+2W)/n. Its inverse is s²[1+2s+(3+4m)s²+O((1+m+W)s³)], by uniform geometric expansion (m≤n/4,W≤m²). Thus

IPR−n=−V0s²+(4m²−2V0)s³+[8m²−(3+4m)V0]s⁴+O(Ps⁵).

Also H=(n/dbar)(1+V/(n dbar²))^(-2). Expanding the factors,

n/dbar=1+s+(1+2m)s²+(1+4m)s³+(1+6m+4m²)s⁴+O((1+m)^3s⁵),
V/(n dbar²)=V0s³+(2V0−4m²)s⁴+O(((1+m)V0+m²)s⁵).

Subtract H_K to obtain
H−H_K=2ms²+(4m−2V0)s³+(6m+12m²−6V0)s⁴+O(Ps⁵).

The sum of these terms has coefficients −2W, 4m(m−1)−8W, and 12m²−12m−18W−8mW.

For the resolvent, let J_ij=2B_ij+(B²)_ij offdiagonal and zero diagonal, and D_ij=1/(S1√(d_i d_j)). Then (A²)_ij=n−2−r_i−r_j+J_ij; the numerator of w is

−J_ij+s(1+r_i)(1+r_j)+(c−s)d_i d_j.

Use c=s+V/(n²dbar²), D_K=s³(1−s)^(-2), wK=D_K s offdiagonal. Uniform relative degree bounds give |D−s³|≤Cs⁴(1+r_i+r_j), |D−D_K|≤Cs⁴(r_i+r_j+2ms), and |(c−s)d_i d_j|≤CV0s². Therefore

w=wK−s³J+E,
|E_ij|≤C[s⁴(1+r_i+r_j)J_ij+s⁴(r_i+r_j+r_i r_j)+s⁵V0].

Exactly ΣJ=4m+2W and Dscore=ΣJ²=8m+2W+24T+8C4. Indeed tr B³=6T and Σ_{i≠j}(B²)_ij²=2W+8C4. Since each entry J≤m+2, Dscore≤C(1+m)(m+W).

For completeness all squared-norm error bounds, after multiplication by n², are:
- cross term between s³J and wK: O(s⁵ΣJ);
- between s³J and E: O(s⁵[(1+m)Dscore+(1+m)²ΣJ]+s⁶V0ΣJ);
- between wK and E: O(s⁶(1+m)ΣJ+s⁵m+s⁶m²+s⁵V0), using Σ(r_i+r_j+r_i r_j)≤4nm+4m²;
- n²||E||²=O(s⁶(1+m)²Dscore+s⁵V0+s⁶V0²) by summing squares.

Each is O(Ps⁵): use ms≤1/4 and W≤m². Consequently
n²(||w||²−||wK||²)=s⁴Dscore+O(Ps⁵),
n²||w||²≤C[s⁴(1+Dscore)+Ps⁵].
The norm resolvent correction is at most C(1+m)s||w||² and hence O(Ps⁵) after multiplication by n²; complete-graph correction O(s⁵) is likewise absorbed. The factor c^(-2)−n²=O(V0s) contributes only O(Ps⁵). Therefore δ/c²−δ_K/s²=s⁴Dscore+O(Ps⁵).

Finally (cS1)^(-1)=dbar/(dbar²+V/n)=1/dbar+O(V0s⁴), and 1/dbar−1/(n−1)=2ms³+O(ms⁴). The preceding δ bound gives δ/c−δ_K/s=O(Dscore s⁵+P s⁶+V0 s⁸)=O(V0s⁴). Since c−s=O(V0s⁴),

ρ−ρK=2ms³+O(V0s⁴)=O(ms³),
ρK=s²+O(s³), ρ=O(s²).

The function f(x)=x²/(1−x) obeys f'(ρK)=2s²+O(s³), bounded f'' here; c^(-1)−n=O(V0s²). Hence F−F_K=4ms⁴+O(Ps⁵). Combining the coefficients proves (1).

## 3. Uniform sparse combinatorial moments

Set N=binom(n,2), λ=Nq=o(√n), M=m the binomial edge count. Any fixed positive real a has E M^a≤C_a(λ+λ^a); for λ≤1 this follows by integer factorial moments and for λ≥1 by a higher integer moment and Lyapunov. Also E[(M)_2^a]≤C_a λ² when λ≤1 and ≤C_a λ^(2a) when λ≥1; expand integer powers in factorial powers, observing the term M=1 vanishes, and use integer ceilings or Lyapunov in the large-λ case.

Let ℰ be the set of all wedges, |ℰ|=n binom(n−1,2). For every fixed b≥1 real,

E W^b∼EW=|ℰ|q²∼2λ²/n.

For an integer b≥2, expand factorial moment E(W)_b into distinct wedge tuples grouped by connected components of their union graph. A component with e edges has ≤e+1 vertices and contributes at most C_b n^(e+1)q^e, which is C_b n³q²(nq)^(e−2). A component containing two distinct wedges has e≥3 and hence an extra vanishing factor. Multiple components give additional vanishing factors of n³q²=o(1). Thus E(W)_b=o(EW), in particular uniformly relative even as λ→0. Ordinary moments follow and real b≥1 by squeezing.

For fixed a>0,b≥1 real, E[M^a W^b]≤C_{a,b}(1+λ^a)EW. For integer b condition each wedge tuple on its at most 2b forced edges; remaining edges stay binomial, and sum the bound. For real b use the integer ceiling. Also T≤W/3 and C4≤mW, by counting wedge and remaining edges (a harmless constant would suffice).

On M>n/4 the factorial Chernoff inequality P(M≥k)≤λ^k/k!, k=floor(n/4), bounds probability by λ exp(−cn log n), uniformly all λ>0 for large n. All quantities in (1), including actual t with its zero convention, are polynomially bounded (the source parent gives a polynomial hitting-time bound, e.g. n^6). Thus define R globally by (1); on the bad event its fixed moments are ≤λ exp(−c_r n log n). This estimate preserves arbitrary tiny λ.

## 4. Fine mean: two leading cancellation orders

Exact EW=n(n−1)(n−2)q²/2 and E(M)_2=N(N−1)q² give

−2 EW/n² +4 E(M)_2/n³−8 EW/n³
=q²(−3+9/n−6/n²).

Also 12E M²/n⁴=3q²(1−1/n)²+6q/n² (1−1/n)(1−q).
The constant q² terms cancel. The leftover O(q²/n) is o(q/n²) since nq→0. The remaining s⁴ motif means are bounded by C(1+λ) λ²/n⁵=o(λ/n⁴) as λ²/n→0. The residual mean is bounded by C[(λ+λ³)+(1+λ²)λ²/n]/n⁵ plus an exponentially small relative error, also o(λ/n⁴). Therefore μ=E(t−t_K)∼6q/n²∼12λ/n⁴.

## 5. Every real r>1

Write A=−2W/n², B=12 1_{M=1}/n⁴; these never coexist. Their r-th absolute moments are wedge term ∼2^(r−1)n^(3−2r)q² and single-deletion term 12^r λ(1−q)^(N−1)/n^(4r). The latter is asymptotic to 12^r λ/n^(4r) if λ→0; if λ is bounded away from zero the entire displayed single contribution is negligible relative the wedge by ratio O(λ^(-1)n^(1−2r)).

We show E|t−t_K−A−B|^r=o(S_r), S_r=λ²/n^(2r+1)+λ/n^(4r). Constants may depend on r. For the matching cubic term, E(M)_2^r/n^(3r) divided by wedge scale tends to zero: it is O(n^(1−r)) if λ≤1, and O((λ²/n)^(r−1)) if λ≥1. Replacing the quartic M² term by its single-edge contribution leaves only M≥2, which is bounded by a constant times (M)_2 there and is smaller than the cubic estimate. Other lower powers of n multiplying W and MW, T, C4 are negligible by the marked conditional estimate of section 3. For good-event residual, the bound is C[(λ+λ^(3r))/n^(5r)+(1+λ^(2r))EW/n^(5r)] (for λ≤1 retain λ). The first term for λ≤1 is negligible relative λ/n^(4r); for λ≥1 the ratio to wedge is O(λ^(3r−2)n^(1−3r))→0. The second term is negligible relative wedge using λ=o(√n). Bad-event residual is relatively negligible for every positive λ.

Finally μ^r=o(S_r): for λ→0 compare to single-deletion scale, ratio O(λ^(r−1)); for λ bounded below compare to wedge, ratio O(λ^(r−2)n^(1−2r))→0. These sequence-wise arguments imply uniform asymptotics along every sequence (pass to subsequences if necessary). Minkowski's inequality now yields the stated absolute moment formula; r=2 is the variance assertion.

## 6. The centered L1 endpoint

For Y=t−t_K−μ, E|Y|=2 E Y_−. On M≤n/4 and W=0, (1) gives t−t_K≥0 for large n: m=1 has positive 12s⁴ with O(s⁵) remainder; m≥2 has positive 4m(m−1)s³ dominating O((m+m³)s⁵). On M=0, Y_−=μ. If λ→0, this contributes ∼μ and all nonempty matching events contribute at most μ P(M≥1)=o(μ). If λ is bounded below, all matching events contribute at most μ=o(EW/n²) since their scale ratio is O(1/(nλ)).

On W≥1, approximate Y_− by 2W/n² using the 1-Lipschitz negative-part function. The cubic matching contribution there has expectation bounded by C(1+λ²)EW/n³=o(EW/n²), via the marked conditional estimate. Quartic terms and remainder similarly negligible: E[M³ W]≤C(1+λ³)EW, and E[M²W]≤C(1+λ²)EW; terms carry n^(-5) or n^(-4). Centering contributes μ P(W≥1)≤μ EW=o(EW/n²). The exponentially rare bad event remains negligible at scale EW/n²+μ, even if λ is tiny. Thus E Y_−∼2EW/n²+μ, giving claimed L1 result.

## 7. Standardized collapse and interpretation

W=0 with probability tending to one. Standard deviation is at least a constant times λ/n^(5/2). On W=0, Markov's inequality at this scale controls the cubic matching term by O(λ/√n)=o(1), the quartic term by O((1+λ)/n^(3/2))=o(1); residual and mean are negligible (use section 5 at r=2 and μ/SD=O(n^(-3/2))). Consequently (t−Et)/SD→0 in probability. This explains why the matching weak phase does not determine variance or higher moments: very rare adjacent deletions yield negative O(n^(-2)) excursions, while a single deletion yields positive O(n^(-4)) excursions, and the two effects compete at different scales for each r. The fine positive mean requires cancellation between the wedge and matching contributions before a further order announces the correct single-deletion scale.

No microscopic/hardware claim, no unrestricted density extension, and no additional named-conjecture count. Independent cold audits required.
