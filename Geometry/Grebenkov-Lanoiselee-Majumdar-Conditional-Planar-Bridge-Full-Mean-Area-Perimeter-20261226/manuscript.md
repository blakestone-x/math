# Exact triangle identity and full constant-order mean area expansion for isotropic conditional random-walk bridges

**Post-audit status (December 26, 2026):** The mathematical proof passed two independent cold checks, [probability-audit.md](probability-audit.md) and [prior-audit.md](prior-audit.md). Frozen pre-status manuscript SHA-256 f16b6e5fe4f343f476aa3ef36e214f190226036ff1c97e226f70ebe5c591a661; candidate wording below describes its pre-audit state. The completed internal mathematical checks and the prior literature limitations are documented; no external peer review or absolute priority claim. See [priority review](priority-screen.md).

Candidate, 26 December 2026. D. S. Grebenkov, Y. Lanoiselée and S. N. Majumdar (GLM), *Mean perimeter and mean area of the convex hull over planar random walks*, J. Stat. Mech. (2017) 103203, arXiv:1706.08052, https://arxiv.org/pdf/1706.08052, conclusion PDF p20, explicitly asks to extend their finite-size asymptotics to planar discrete-time random bridges constrained to return after n jumps. Their earlier Eq(24) for unconditioned isotropic walks is a different model. We give an exact finite-n radial triangle identity and all the analogues of their perimeter/area terms through constant order for conditional bridges of any bounded isotropic jump density with finite fourth moment. This excludes the difference bridge unless the law is Gaussian (the two Gaussian bridge definitions then agree), and is not a claim for arbitrary anisotropy, unbounded density or infinite variance.

Prior: exact Gaussian discrete bridge intrinsic volumes were already given by Kabluchko–Zaporozhets, arXiv:1404.6113, Theorem1.12 and formulas (20),(22),(24), crediting Gao; https://arxiv.org/pdf/1404.6113. Their finite formula and Brownian bridge mean values are not new here. General exchangeable face functionals from Vysotsky–Zaporozhets, arXiv:1506.07827, Theorem4 p9 and the Corollary2 lifting argument p11, https://arxiv.org/pdf/1506.07827, are used explicitly. GLM's gamma normalization Eq12, Gaussian gamma Eq25 and the 2017 unconditioned area/perimeter expansions are prior. The exact bridge radial cancellation and finite-size coefficients below are the candidate additions. Direct source/bridge/perimeter/area searches located these references, not a matching full non-Gaussian conditional-bridge expansion; live repository source and exact companion checks to be repeated before freeze. Priority provisional, no first-proof assertion.

## 1. Statements

Let Z_1,Z_2,... be iid planar isotropic random vectors with bounded probability density p and E||Z_1||⁴<∞. Their coordinate variance is 0<σ²<∞, standardized coordinate kurtosis K=E(Z_1^{(1)})⁴/σ⁴. Denote S_j=Σ_{i≤j} Z_i, p_j its planar density, and φ(t)=E exp(it Z_1^{(1)}). Use GLM's dimensionless parameter

γ=(1/(π√2)) ∫_0^∞ log[(1−φ(√2 u/σ))/u²] du/u².

For all sufficiently large n we have p_n(0)>0. Take the actual conditional bridge law given S_n=0, defined equivalently as the limit conditioning on ||S_n||≤ε as ε↓0. Let A_n,L_n be the area and perimeter of conv(S_0,...,S_n) under this law, respectively. Then

E_bridge A_n = σ² π[n/3 + √(π/2) γ√n + γ² − (K−3)/9] + o(1),               (1)

E_bridge L_n = σ π√(π/2)√n + 2πσγ + o(1).                                   (2)

For Gaussian input γ=ζ(1/2)/√(2π), K=3, so (1) specializes to σ²[π n/3+(π ζ(1/2)/2)√n+ζ(1/2)²/2]+o(1), (2) to σπ√(π/2)√n+σ√(2π)ζ(1/2)+o(1). The leading Brownian bridge coefficients are prior; the correction of kurtosis in (1) differs from the unconditioned Eq24 (where constant is σ²π[γ²+K/12]).

An exact radial reduction for the area is

E_bridge A_n = n/[12π² p_n(0)] Σ_{i+j+k=n, i,j,k≥1} P(R_i,R'_j,R''_k form a triangle)/(ijk),        (3)

where R_i=||S_i|| and primes indicate independent *unconditioned* copies. The strict triangle inequalities are meant; all radial laws here have densities. This identity holds for every n≥3 with p_n(0)>0, not just asymptotically. It is not the area of a polygon built from the unconditioned radii themselves; the factor p_n(0) and the triple-size weights retain the bridge normalization.

## 2. Exact bridge identities

For convenience first scale σ=1 and restore spatial scaling at the end. Let g_j be the centered planar Gaussian density of covariance j I, and G_j the corresponding independent Rayleigh radius. Under conditioning S_n=0 the full prefix increments up to n−1 have density ∏_{l<n} p(z_l) p(−Σ_{l<n}z_l)/p_n(0), absolutely continuous in 2(n−1) coordinates. This also follows as the small ball limit by Lebesgue differentiation of p at almost every prefix sum, bounded domination and continuity of p_n for n≥2 (convolution of two L² functions, then further L¹ convolutions). The conditional prefix increments are exchangeable. In particular they are in the general positions required by the Vysotsky–Zaporozhets combinatorial theorem, since the exceptional varieties for planar affine dependence of any distinct partial sums or linear dependence of the requisite difference vectors are Lebesgue null.

Using Theorem4 for the n−1 prefix, weight g equal to edge length in dimension2 gives

E_bridge L_n=2 Σ_{i=1}^{n−1} E_bridge ||S_i||/i.

For area, lift the prefix increments independently in a third coordinate with independent continuous normal increments (not conditioned in the added coordinate); this is exchangeable, has (G) in dimension3, and its polytope is full-dimensional for n≥4. The two-covering of the planar hull by projected boundary facets is the Corollary2 argument: the sum of projected triangle areas equals twice the planar area, except for the zero measure of projection boundaries. Apply Theorem4 to projected facet area; use actual disjoint block sums of the same conditioned bridge, not independent conditioned walks. It gives

E_bridge A_n=(1/2) Σ_{i+j≤n−1} E_bridge |det(S_i,S_{i+j}−S_i)|/(ij).

For n=3 this is just the single nonzero triangle and the same formula; n=2 area zero. The conditional two-block density when i+j=n−k is p_i(x)p_j(y)p_k(−x−y)/p_n(0). Thus numerator of determinant expectation before division by p_n(0) equals

∫_{R²×R²}|det(x,y)| p_i(x)p_j(y)p_k(−x−y) dxdy.

All planar densities radial. Put r=||x||, s=||y||, θ relative angle and t=||x+y||; determinant magnitude rs|sinθ|. On each half-circle the change of angle satisfies |dt/dθ|=rs|sinθ|/t, hence determinant cancels the angular Jacobian. Full integral becomes

4π ∫_{r,s>0, |r−s|≤t≤r+s} r s t p_i(r)p_j(s)p_k(t) dr ds dt
= (1/(2π²)) P(R_i,R'_j,R''_k form triangle).

Here the notation p_i(r) is the radial planar density value, actual radius density 2πr p_i(r). The sign of z=−x−y causes no change by isotropy. Thus this determinant numerator symmetric in i,j,k; averaging 1/(ij),1/(jk),1/(ki) gives n/(3ijk). This proves (3) including constants. For perimeter density conditioning and analogous symmetry in two blocks yield the exact formula

E_bridge L_n = n/p_n(0) Σ_{i+j=n; i,j≥1} [∫ ||x||p_i(x)p_j(x)dx]/(ij).                      (4)

For Gaussian input, the triangle probability has closed form π√(ijk)/(i+j+k)^(3/2): under conditioning their three vector sums total0, the coordinate-pair covariance matrix of the first two blocks is [[i−i²/m,−ij/m],[-ij/m,j−j²/m]], det=ijk/m, m=i+j+k. The expectation of the absolute determinant of two independent standard 2D normal vectors is one (product mean radii sqrt(π/2)² times 2/π). Thus normalized Gaussian determinant expectation is sqrt(ijk/m). Multiply by g_m(0)=1/(2π m) and then 2π² from radial cancellation to obtain the triangle probability. This reasoning holds for any positive real Gaussian variances i,j,k, important for differentiation below. Formula (3) for Gaussian gives E_bridge A_n^G=√n/6 Σ_{i+j+k=n}(ijk)^−1/2, consistent with credited prior.

## 3. Uniform weighted finite-fourth-moment Edgeworth estimates

We give the needed estimates directly rather than assume a high-order smooth Edgeworth theorem. Let p_j and g_j be planar densities in σ=1 normalization. Set a_4=(K−3)/24 and define the explicit signed planar correction

E_j(x) = ((K−3)j/6) [∂_v² g_v(x)]_{v=j},                                  (5)

with g_v the Gaussian N(0,v I) density. Write Δ_j(dx)=(p_j−g_j)dx and Δhat_j(dx)=(p_j−g_j−E_j)dx. The following estimates hold as j→∞:

sup |p_j−g_j|=O(j^-2),    sup |p_j−g_j−E_j|=o(j^-2),
∫||x||^q |p_j−g_j|dx=O(j^(q/2−1)),
∫||x||^q |p_j−g_j−E_j|dx=o(j^(q/2−1)),  0≤q<3.             (6)

In particular p_j≤C/j globally (also small j since p bounded and convolution preserves that bound), and

p_n(0)=1/(2πn)[1+(K−3)/(3n)+o(n^-1)].                         (7)

Proof. Write ψ(t) for the standardized planar characteristic function. It is real, rotation invariant, tends to 0 at infinity by Riemann–Lebesgue, and has |ψ(t)|<1 off zero because p is a density; hence sup_{||t||≥δ}|ψ(t)|=r_δ<1. Also ψ∈L² because p∈L¹∩L∞ and Plancherel. Finite fourth moments give C⁴ differentiability. Rotational symmetry and coordinate kurtosis yield Taylor expansion of log ψ near zero,

log ψ(t)=−||t||²/2+a_4 ||t||⁴+o(||t||⁴),

with differentiated remainders o(||t||^(4−|α|)) for each multi-index |α|≤4 (Taylor of the corresponding derivatives, C⁴ at zero; log positive near zero). In particular all O-bounds of these orders hold near zero and log ψ(t)≤−c||t||².

Put b_j(t)=j log ψ(t/√j), b(t)=−||t||²/2 on ||t||≤δ√j. For |α|≤4 the derivatives of j(b_j−b) are bounded by C||t||^(4−|α|) and converge pointwise to derivatives of a_4||t||⁴. Derivatives of b_j and b up to four have polynomial growth bounds uniform in j on this region, since j≥1 and the differentiated error estimates just given. Use
j(e^{b_j}−e^b)=j(b_j−b)∫_0^1 e^{(1−u)b+u b_j}du.
Differentiating up to order4 gives domination by a fixed polynomial in ||t|| times e^(−c'||t||²); the derivative limits are those of a_4||t||⁴e^b. Thus on this expanding near-zero region, dominated convergence gives j-scaled Fourier remainder tending to zero in L¹ for order0 and in L² for all derivatives up to4. On the complement ||t||≥δ√j, differentiate ψ(t/√j)^j directly by the product rule; derivative |α|≤4 is bounded by C j^4 |ψ(t/√j)|^(j−4) using bounded derivatives (harmless finite small j excluded). Changing variables t=√j s and using ψ∈L² and r_δ<1 shows exponentially small L² tail for every such derivative; for order0 L¹ use |ψ|^j≤r_δ^(j−2)|ψ|². Gaussian/Edgeworth tails are also exponentially small. This proves the asserted Fourier convergence over all R².

The density of S_j/√j is ~p_j(x)=j p_j(√j x), Gaussian analogue g_1. Inverting gives uniform difference ~p_j−g_1−(a_4/j) Δ² g_1=o(j^-1) by Fourier L¹. Plancherel with derivatives up to 4 shows ||(1+||x||²)^2[~p_j−g_1−(a_4/j)Δ²g_1]||_2=o(j^-1), where expansion of polynomial weight uses monomials degree≤4. Cauchy–Schwarz gives all corresponding weighted L¹ norms with weight ||x||^q, 0≤q<3, since ∫_{R²}||x||^{2q}/(1+||x||²)^4 dx finite precisely on that upper range. Explicit correction has all moments in absolute value and bounded density. The Gaussian identity Δ²g_v=4∂_v²g_v and scaling yield (5) and (6). At zero Δ²g_1(0)=8g_1(0), hence (7). This proof only uses finite fourth moment and bounded density; no density differentiability or high moment assumption.

In subsequent radial notation Δ_j and Δhat_j also denote the signed laws of the radii induced by these planar signed measures, and E_j likewise. Set

δ_i=E R_i−E G_i=∫r Δ_i(dr),   D=Σ_{i≥1} δ_i/i.

This converges absolutely by (6) with q=1. For the Gaussian comparison standard GLM γ_G=ζ(1/2)/√(2π). Isotropy gives E||S_i||=(π/2)E|S_i^{(1)}|, so

D=π(γ−γ_G).                                                   (8)

For self-contained verification use absolute moment identity E|X|=(2/π)∫_0∞(1−E cos(tX)) dt/t², sum the differences weighted by 1/i with z^i, z↑1, obtaining
Σ z^i δ_i/i = ∫_0∞ log[(1−zφ(t))/(1−z e^-t²/2)] dt/t².
Near zero log ratio is O(t²) uniformly z≥1/2 using matching variance and quartic bounds; away from zero both numerator and denominator bounded above/below by positive constants, tails integrable t^-2. Dominated convergence and absolute summability identify the integral limit with π(γ−γ_G) by source normalization. Coordinate absolute-moment Tonelli for each series valid for z<1; the difference gives the stated ratio. This also verifies scaling of D.

## 4. Elementary Gaussian sum expansions

Write ζ=ζ(1/2), ζ_3=ζ(3/2). Let a_0=0, a_j=j^-1/2 for j≥1, b_j=√π 4^-j binom(2j,j), r_j=a_j−b_j. Then b(z)=√π(1−z)^−1/2, r_j=(1/8)j^-3/2+O(j^-5/2) by Stirling, Σ r_j=ζ by comparing Σ_{j≤n} j^-1/2=2√n+ζ+o(1) and Σ_{j=0}^n b_j=√π(2n+1)4^-n binom(2n,n)=2√n+O(n^-1/2). The generalized Euler constant ζ here also follows by elementary integral comparison/Euler–Maclaurin. Convolution of two sequences O((j+1)^−3/2) stays of that order by splitting the sum at n/2. If v_j is of that order and summable then (b*v)_n~n^-1/2 Σ v (meaning equality up to o(n^-1/2), even if sum zero), by dominated convergence on j≤n/2 and bound O(n^-1) on j>n/2.

It follows

C_2(m):=Σ_{j+k=m}(jk)^−1/2 = π+2ζ m^-1/2+o(m^-1/2),                     (9)

C_3(n):=Σ_{i+j+k=n}(ijk)^−1/2 = 2π√n+3πζ+3ζ² n^-1/2+o(n^-1/2).          (10)

Indeed b² has coefficient π, cross 2 b*r gives second term in (9). For (10), b³ coef=2π√n+(3π/4)n^-1/2+O(n^-3/2) by gamma ratio/Stirling; 3 b²*r coef=3πΣ_{j≤n}r_j=3πζ−(3π/4)n^-1/2+o(n^-1/2), canceling the previous correction. Then 3 b*r² coef ~3ζ² n^-1/2; r³ negligible.

We also need

C_*(n):=Σ_{i+j+k=n} i^-3/2 (jk)^−1/2
=π ζ_3+2(ζ ζ_3−π)n^-1/2+o(n^-1/2).                         (11)

Use (9) in Σ_i i^-3/2 C_2(n-i). Constant first term loses tail 2π/√n, next term 2ζ ζ_3/√n by dominated convergence on i≤n/2 and O(n^-1) on i>n/2 (since sum over n-i of inverse square roots); the same argument for the o term, after splitting small n-i, gives o(n^-1/2). All sums restrict positive indices throughout.

## 5. Perimeter correction via two-block identity

Define P_i=p_i, G_i=g_i. Expand product in (4) as Gaussian term plus two single deviations plus double deviation. Using σ=1:

n² Σ_{i+j=n} [∫ ||x||(P_i−G_i)(x)G_j(x) dx]/(ij) → D/(2π).

For i≤n/2, j~n, n G_j(x)→1/(2π) pointwise for each fixed i,x as n→∞. By (6) the n²-scaled term is dominated by C i^-3/2 (since G_j≤C/j, weighted difference O(i^-1/2)), allowing dominated convergence to δ_i/(2π i). For i>n/2, use sup difference C/i² and Gaussian E radius C√j. Summing scaled magnitudes ≤C n² Σ i^-3 j^-1/2=O(n^-1/2). Double deviation negligible: one index i≥n/2, use sup difference C/i² and weighted difference O(j^-1/2) to bound n²-scaled sum by C n² n^-3 Σ j^-3/2=O(n^-1). The prefactor n/p_n(0)=2π n²(1+O(n^-1)) by (7); its relative correction multiplies Gaussian perimeter of order √n so vanishes. Therefore E L_bridge−E L_Gbridge→2D.

Gaussian perimeter is 2√(π/2) Σ_{i=1}^{n-1} i^-1/2 √(1-i/n). Write √(1-x)=1+[√(1-x)−1]. The difference function [√(1-x)−1]/√x extends continuously at0 and has finite total variation on [0,1] (integrable derivative near endpoints). Riemann sum error O(1/n) multiplied by √n vanishes. The main sum thus equals √n∫_0^1 x^-1/2(1−x)^1/2 dx+ζ+o(1)=π√n/2+ζ+o(1). Consequently E L_Gbridge=π√(π/2)√n+√(2π)ζ+o(1). Inserting (8) gives (2) after scaling.

## 6. Full area correction

Let T_n denote the triple sum of triangle probabilities weighted by 1/(ijk) in (3). Use the symmetric multilinear triangle kernel on three independent radii. Expand actual radial distributions as Gaussian plus Δ_j. Then

T_n=T_n^G+3T_n^{(1)}+3T_n^{(2)}+T_n^{(3)},                 (12)

where T_n^{(l)} uses l fixed signed deviation factors and 3−l Gaussian factors (symmetry gives the binomial multiplicity). Gaussian T_n^G=π n^-3/2 C_3(n), by §2.

### Two and three deviation terms

We prove

T_n^{(2)}=2D² n^-2+o(n^-2),    T_n^{(3)}=o(n^-2).           (13)

If Gaussian block k≥n/3, conditional on two signed radii r,s its triangle-compatible radial probability is
∫_{|r−s|}^{r+s} t/k e^-t²/(2k) dt ≤2rs/k,
and k times this converges to 2rs for fixed r,s. Thus n² times the indexed term with deviations i,j is bounded by C i^-3/2 j^-3/2 by (6), and converges for fixed i,j to 2δ_iδ_j/(ij). Dominated convergence over i,j gives 2D². On remaining partitions at least one signed block, say i, has i≥n/3. For its signed radial density use sup planar difference C/i², integrating 2π r over interval |s−t|..s+t whose integral is 4π st. Thus signed contribution magnitude ≤C i^-2 (∫s|Δ_j|)(E G_k)≤C i^-2 j^-1/2 k^1/2. After division by ijk, sum ≤ C Σ_{i≥n/3} i^-3 Σ_{j+k=n−i} j^-3/2 k^-1/2 =O(n^-5/2), since inner convolution ≤C(n-i)^-1/2. If all factors signed, similar large i bound gives ≤C Σ_{i≥n/3} i^-3 Σ_{j+k=n−i} j^-3/2 k^-3/2=O(n^-3) (inner summable). This proves (13).

### One deviation term: exact linearization and Edgeworth separation

We will show

T_n^{(1)}=√(2π)π D n^-3/2 + 2√(2π) ζ D n^-2+o(n^-2).      (14)

For fixed radius r and Gaussian radii G_j,G_k, write

P_{jk}(r)=P(|G_j−G_k|<r<G_j+G_k)
=E[e^{−(G_j−r)²/(2k)}−e^{−(G_j+r)²/(2k)}].

This follows by integrating the Rayleigh k density over |G_j−r|..G_j+r. Its derivative at r=0 equals 2∫ f_j(s) f_k(s) ds, with Rayleigh densities f_j,f_k. A direct Gaussian integral gives ∫ f_j f_k=√(π/2)√(jk)/(j+k)^(3/2). We establish a uniform bound on the cubic error. Assume k≥j by symmetry. For g(s)=e^-s²/(2k), the third r derivative of g(s−r)−g(s+r) is −g'''(s−r)−g'''(s+r), which vanishes at s=0 by oddness and has derivative in s bounded by C/k² using the supremum of g''''. Its magnitude at s≥0 is ≤C s/k², uniformly in r. Taylor about r=0, with the second derivative zero by oddness, thus gives
|P_{jk}(r)−2r∫ f_j f_k|≤ C r³ √j/k².
Also P_{jk}(r)≤2r E G_j/k≤C r√j/k by the Rayleigh interval bound, and the linear term obeys that bound too. Therefore for m=j+k,

L_m(r):=Σ_{j+k=m} P_{jk}(r)/(jk)
=√(2π) r m^-3/2 C_2(m) + error bounded by C min(r³ m^-5/2, r m^-3/2).     (15)

Indeed summing j≤m/2: cubic weighted bound ∑ j^-1/2 k^-3=O(m^-5/2), and linear bound ∑ j^-1/2 k^-2=O(m^-3/2). These estimates include both ordering choices and endpoint j=1. Interpolate the min in (15) to bound by C r^q m^(-(q+2)/2) for any 1≤q≤3.

Write Δ_i=E_i+Δhat_i with explicit Edgeworth signed radial measure (5). Define D_E=Σ_i i^-1∫ r E_i(dr), D_R=Σ_i i^-1∫ r Δhat_i(dr), so D=D_E+D_R. Both converge absolutely. We separately evaluate the contribution of each.

For the residual Δhat_i with i≤n/2, apply (15) with a fixed 2<q<3. By (6), ∫r^q|Δhat_i|=o(i^(q/2−1)); hence after summing i≤n/2 with divisor i, the total nonlinear error is
O(n^(-(q+2)/2)) Σ_{i≤n/2} o(i^(q/2−2))=o(n^-2)
since q>2. For i>n/2, sup signed planar density o(i^-2) and Gaussian radial triangle interval integration give total weighted contribution
o(1) Σ_{i>n/2} i^-3 Σ_{j+k=n-i}(jk)^−1/2=o(n^-2)
as the inner sums bounded. It remains to evaluate linear term from (15) on i≤n/2. Let d_i=(∫r Δhat_i(dr))/i=o(i^-3/2). Then by (9),

Σ_{i≤n/2} d_i (n-i)^-3/2 C_2(n-i)
=π D_R n^-3/2 +2ζ D_R n^-2+o(n^-2).

In detail tail Σ_{i>n/2}|d_i|=o(n^-1/2), while
|(n-i)^-3/2−n^-3/2|≤C i n^-5/2 and Σ_{i≤n/2} i|d_i|=o(√n). The second term uses dominated convergence in Σ d_i (1−i/n)^-2 over i≤n/2; (9) remainder uniform as n-i≥n/2. Multiplying by √(2π) proves (14) with D_R.

The explicit Edgeworth contribution is computed exactly rather than estimated at endpoints, to avoid divergent bulk expansions. By (5) and the Gaussian triangle-probability formula of §2 for arbitrary variances,

∫ P_{jk}(r) E_i(dr)=((K−3)i/6) ∂_i² [π√(ijk)/(i+j+k)^(3/2)],

where differentiation treats i as a real variance, keeps j,k fixed, and is legitimate under the bounded probability kernel (Gaussian derivatives dominated on compact positive variance intervals). Divide by ijk and sum over integer i+j+k=n. The derivative gives the exact sum

π(K−3)/6 [−(1/4)n^-3/2 C_*(n) −(3/2)n^-5/2 C_3(n)
                       +(15/4)n^-7/2 (n/3) C_3(n)],          (16)

because the last sum ∑ i^(1/2)(jk)^-1/2=(n/3) C_3 by symmetry. Insert (10)–(11): the leading coefficient is −π²(K−3) ζ_3/24, the n^-2 coefficient is −π(K−3) ζ ζ_3/12. The π/2 from the subleading C_* term cancels −3π+(5π/2) from the other two terms. On the other hand differentiating the Gaussian mean radius √(π i/2) twice in its variance gives
∫r E_i(dr)=−(K−3)√(π/2)/(24√i), hence D_E=−(K−3)√(π/2) ζ_3/24.
These two coefficients are exactly √(2π)π D_E and 2√(2π)ζD_E, respectively. Combining with residual evaluation establishes (14).

### Final constants

By (10),(12)–(14),

T_n=2π² n^-1 + [3π² ζ+3√(2π) π D]n^-3/2
       +[3π ζ²+6√(2π) ζ D+6D²]n^-2+o(n^-2).

From (7), bridge area prefactor n/(12π² p_n(0)) = n²/(6π)[1−(K−3)/(3n)+o(n^-1)]. Multiply to give leading π n/3; sqrt(n) coefficient πζ/2+√(2π)D/2 = π√(π/2)γ by (8) and γ_G=ζ/√(2π); constant coefficient

ζ²/2+√(2π) ζ D/π + D²/π − π(K−3)/9
= πγ²−π(K−3)/9.

This is exactly (1) for σ=1. Scaling the entire walk by σ multiplies perimeter by σ and area by σ², preserving dimensionless K,γ and conditional bridge law under transformed radius conditioning. General normalization follows.

## 7. Scope

Exact finite radial triangle identity and full bridge mean perimeter/area expansions through the same orders asked in the original GLM unconditioned work, all bounded isotropic planar densities with finite fourth moment and conditional return to zero. Prior determinant and Gaussian discrete formulas credited. The Edgeworth separation uses only finite fourth moment, not a Schwartz density; it is an explicit constant-order calculation without an unjustified subleading Tauberian step. No difference-bridge law for nonGaussian increments, singular jump law, anisotropic expansion, infinite-variance, or variance/shape fluctuation theorem claimed. No settled priority, outside acceptance or external release.