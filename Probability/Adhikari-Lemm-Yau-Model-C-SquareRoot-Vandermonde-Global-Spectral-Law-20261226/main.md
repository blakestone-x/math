# Deterministic square-root Vandermonde matrices: the exact global spectral law and infinite sixth moment via the affine-lattice point process

**Review status:** Independent internal mathematical audits passed. Original frozen source SHA256 `32f8340db737593a41e1fdad10b922aebf3c006761484747889c0214596becc1`. No external peer review or settled priority.

Independently internally audited theorem, 26 December 2026. A. Adhikari, M. Lemm and H.-T. Yau, *Global eigenvalue distribution of matrices defined by the skew-shift*, arXiv:1903.11514, https://arxiv.org/pdf/1903.11514, §7.1 Table1 p35 and p36. They define their fully deterministic Model C with phase j√i and explicitly leave identifying the limiting distribution of Models B and C open, mentioning the empirical bimodal shape and very large moments. We answer the full global limit for Model C (and all fixed positive rectangular aspect ratios), not Model A's local spacing or Model B's separate quadratic arithmetic. The new ingredient is transfer of known square-root local point-process convergence to a global Gram-spectrum limit, using an averaged block decomposition and uniform Hilbert–Schmidt tail control. This also gives an explicit, quantitatively approximable lattice-integral characterization of the measure, proves it is not semicircular and has unbounded support, and explains the observed fourth moment about3 vs the limiting measure's fourth moment2. No proof of a bimodal density, absolute continuity or formula for density modes is claimed. No new result about fractional-part pair correlations themselves: credit Elkies–McMullen and El-Baz–Marklof–Vinogradov in full.

Direct primary source checked; author+model+Vandermonde and square-root affine-lattice spectral queries found original source, unrelated Vandermonde, and prior point-process results, not an exact equivalent spectral theorem. Live internal repository source ID1903.11514 and author search zero per director. Current external priority provisional, not settled. Major nearby prior: N. Elkies and C. McMullen, *Gaps in sqrt(n) mod 1 and ergodic theory*, Duke Math. J.123 (2004),95–139, DOI10.1215/S0012-7094-04-12314-0, author's exact PDF https://legacy-www.math.harvard.edu/~ctm/papers/home/text/papers/sqrts/sqrts.pdf, Theorem1.2, §3 esp p40–41; D. El-Baz, J. Marklof and I. Vinogradov, *The two-point correlation function of the fractional parts of sqrt(n) is Poisson*, Proc. Amer. Math. Soc.143 (2015),2815–2828, arXiv1306.6543, https://arxiv.org/pdf/1306.6543, Theorems1–3 and Eq1.7–1.8. They already prove all local-statistics inputs needed. Marklof arXiv2406.09107 (Enseign. Math.2026) further develops related two-dimensional point processes (not required for proof); no claim those point processes are new. Classical Hoffman–Wielandt and convex pinching inequalities credited. Random Vandermonde spectral literature (e.g. Ryan–Debbah, IEEE Trans. Inform. Theory55 (2009),3115–3147, arXiv0802.3570) concerns random iid phases and is conceptually related but the actual square-root local process here is non-Poisson. No first broad Vandermonde spectral transfer theorem claim.

## 1. Exact model and limiting measure

Write e(t)=exp(2πit). Let M,N→∞, M/N→ρ∈(0,∞), and form X_{ij}=N^(-1/2)e(j√i), 1≤i≤M,1≤j≤N. Put G=XX*, H=[[0,X],[X*,0]], exactly the source Eq1.3 and Table1 Model C when M=N.

Let Λ be a Haar random affine unimodular lattice in R² (space ASL₂(R)/ASL₂(Z) in Elkies–McMullen's convention). Define the simple random local point process on R
  Π={w_1/(2w_2): (w_1,w_2)∈Λ, 0<w_2<1}.
It is locally finite a.s., since bounded intervals give bounded triangle regions; a.s. no collisions or points at any prescribed interval endpoints. This is the exact local limit of the square-root fractional parts excluding perfect squares, by the cited primary theorems; the formula is directly given in Elkies–McMullen §3 p40 (PDF p42), using their notation c_i=w_1/(2w_2) in the strip. It is crucial to use this local phase process, **not** the arrival-time process for rational pigeonhole intervals of arXiv2104.02569. For bounded interval I, expected count=|I|, second factorial intensity over R² is Lebesgue product measure, via EMV Eq1.7–1.8 and polarization. The third moment of count in any nondegenerate interval is infinite (explicitly stated after these equations; see also below).

For L>0 set K_L=Π([0,L)), and list its points t_1,…,t_{K_L}. Form positive semidefinite local sinc Gram matrix
  B_{ρ,L}=[sinc_ρ(t_i−t_j)]_{i,j≤K_L},
  sinc_ρ(t)=sin(π t/ρ)/(π t/ρ), sinc_ρ(0)=1.
Its positivity follows by Fourier representation sinc_ρ(t)=ρ∫_{−1/(2ρ)}^{1/(2ρ)}e(ut)du; empty matrix allowed. Define probability measure ν_{ρ,L} on [0,∞) by
  ∫ f dν_{ρ,L}=(1/L) E Tr f(B_{ρ,L})                         (1)
for bounded Borel f, with trace0 if K_L=0. Its total mass is1 because E K_L=L. Thus this is a count-size-weighted expected spectral measure, **not** the expected ESD individually normalized by random K_L. This distinction is essential.

**Theorem.** There exists unique probability ν_ρ with finite second moment, and for L≥2,
  W₂(ν_{ρ,L},ν_ρ)≤C_ρ sqrt((1+log L)/L).                  (2)
Here W₂ is conventional quadratic Wasserstein distance. The empirical probability spectral measure of G converges weakly to ν_ρ. If delete perfect-square rows first, the resulting Gram spectral measure converges in W₂ to ν_ρ. The exact first and second moments and infinite third moment of the limiting law are
  ∫x dν_ρ=1,  ∫x² dν_ρ=1+ρ,  ∫x³ dν_ρ=∞.                  (3)
The original untrimmed Gram finite second spectral moments instead tend to 2+ρ. For M=N, the original source H ESD converges weakly (also W₂) to the law of ±√Y with independent equiprobable signs, Y∼ν_1. In particular this exact Model C limiting law has second moment1, fourth moment2, infinite sixth moment and unbounded support, unlike Wigner semicircle; the original finite H fourth moment converges to **3**, explaining the numerical entry in Table1.

More generally the full H ESD has limiting probability
  η_ρ=(2ρ/(1+ρ)) S(ν_ρ)+((1−ρ)/(1+ρ)) δ_0,                 (4)
where S is the symmetric signed-square-root pushforward. For ρ>1 this formula is a signed-expression representation of a genuine probability: ν_ρ has zero atom at least 1−1/ρ by rectangular Gram rank, so the displayed resulting mass at zero is nonnegative. Formula (4) follows from nonzero singular values paired ± and dimensions, not an assumption on exact full rank. The source's moment normalization for rectangular matrices is 1/(2N) rather than probability; here define probability ESD with dimension normalization M+N, so square case matches exactly.

The law is given by explicit expectation over known five-dimensional affine lattice distribution and a limit with a certified approximation scale in (2). No moment-determinacy assumption is used; indeed high moments diverge and there is escape of fourth moment in source's untrimmed H.

## 2. Primary inputs and exact normalization

Let n=M−floor√M, and α_i={√i} for positive nonsquare i≤M; label them j=1,…,n in arbitrary order. They are distinct (difference of two irrational square roots cannot be a nonzero integer, since squaring then gives rationality). EMV Theorem1 states
  (1/n)Σ_{i≠j} Σ_{k∈Z} f(n(α_i−α_j+k))→∫_R f(s)ds          (5)
for compactly supported continuous f; exactly n=M−floor√M, not column count N. Their Theorem2 gives joint convergence of counts in finite intervals I=n(phase−U) with U uniform circle and integer lifts; the joint limit is Π as above. Their Theorem3 ensures convergence of count moments of any positive power<3, in particular second; no uniform assumption at power3. Theorem2 and intensity imply convergence in distribution of point measures restricted to any fixed bounded interval with endpoint atoms absent: can either invoke the usual point-process convergence criterion (joint count finite-dimensional convergence on intervals generating the topology, locally tight by bounded expected count) or approximate positions by counts in subdivisions. We will give the latter detail when needed below. The affine-lattice map to w1/(2w2) uses 0<w2<1, so the set preimage of I has planar area ∫_0^1 2w2 |I|dw2=|I|. This confirms unit intensity and avoids incorrect factor conventions from other auxiliary bounding triangles.

The primary EMV explicitly states infinite third and higher count moments just after Eq1.8. Independent geometric check of infinite third: choose a small open disk inside the triangle {(w1,w2):0<w2<1,w1/(2w2)∈I}. Haar unimodular lattice cusp has short primitive vector length r with radial density comparable to r dr and direction in any fixed small angular cone (standard Iwasawa coordinates in cusp). Conditional on such lattice, uniform translation puts one line of lattice points through the disk with probability ≥c r: fundamental rectangle/sheared strip has perpendicular line spacing 1/r, and disk has fixed positive thickness. Along that line, points spacing r, so event yields at least c'/r disk points. Integrate contribution ≥c∫_0^{r0}(r^-3)(r)(r dr)=∞. This check is not needed as an independent nondivergence theorem, and we rely on the source exact count divergence.

## 3. Trimmed Gram and a uniform pair-shell bound

Let A=X restricted to nonsquare rows, and G_n=A A*, an n×n positive matrix, diagonal1. Entries
  (G_n)_{ij}=(1/N)Σ_{k=1}^N e(k(α_i−α_j)).
For circular distance δ=||α_i−α_j||_T∈[0,1/2], geometric series and sin πδ≥2δ give
  |(G_n)_{ij}|≤min(1,1/(2Nδ)).                              (6)
When α_i≠α_j this is finite; diagonal exactly1. Since n/N→ρ, constant ≤C_ρ/(1+s) for s=nδ≥0 after enlarging C_ρ.

We require a uniform bound on scaled pair counts at every location, not just (5) on fixed compact sets. Partition the unit circle into n equal bins of width1/n and let c_a be occupancies (modulo n). Then
  Σ_a c_a² = n + Σ_a c_a(c_a−1) ≤ n + #{ordered distinct pairs:nδ≤1} ≤ C n
for all large n by (5) applied to a nonnegative compact continuous test≥1 on [−1,1]. For each integer j≥0, all pairs with nδ∈[j,j+1) are in bins whose offset is one of finitely many (at most six) shifts around ±j, ±j±1. Each shift contributes at most Σ_a c_a c_{a+h}≤Σ_a c_a² by Cauchy–Schwarz and cyclic indexing. Hence uniformly for j≥0,
  (1/n)#{ordered distinct pairs:j≤nδ<j+1}≤C.                (7)
For j beyond maximum scale n/2 there are none. No assumption on higher correlations is needed. This is the key tail control.

## 4. Pinching into microscopic blocks: quantitative W₂ coupling

Fix L≥2; let k_n=floor(n/L), for large n at least2, and ℓ_n=n/k_n→L. Partition circle into k_n equal arcs of width1/k_n, with origin U uniform over circle independent of everything (the original matrix is deterministic). Define D_{n,L,U} from G_n by keeping entries only if rows are in same arc, otherwise zero. It is block diagonal with principal positive submatrices, hence PSD, trace n. Let µ_n be ESD of G_n, let µ_{n,L,U} be ESD of D, and define averaged measure ν_{n,L}=E_U µ_{n,L,U}. Both are probability measures with finite second moment.

For each pair at circular distance δ the exact probability they lie in different arcs under uniform offset is min(1,k_n δ): if δ<1/k_n the short interval between them contains at most one random boundary with that probability; otherwise no same arc possible (k_n≥2, except null endpoint ties). By Hoffman–Wielandt for Hermitian matrices, pairing eigenvalues in increasing order,
  W₂²(µ_n,µ_{n,L,U}) ≤ ||G_n−D_{n,L,U}||_HS²/n.
Average the empirical matching coupling over U; its first marginal is fixed µ_n and second is ν_{n,L}. Thus
  W₂²(µ_n,ν_{n,L})≤(1/n)Σ_{i≠j}|(G_n)_{ij}|² min(1,nδ/ℓ_n).
Use (6),(7) and sum over unit shells in s=nδ:
  ≤ C_ρ Σ_{j≥0} (1+j)^(−2) min(1,(j+1)/ℓ_n)
  ≤ C'_ρ (1+log ℓ_n)/ℓ_n.
Indeed sum up to ℓ gives harmonic/ℓ, rest O(1/ℓ). Therefore
  limsup_{n→∞} W₂(µ_n,ν_{n,L})≤C_ρ sqrt((1+log L)/L).       (8)
All constants independent of L as n→∞ for each fixed L. This estimate controls the nonlocal kernel tail without incorrectly requiring independence between distinct local blocks.

## 5. Limit of averaged microscopic block spectra

For any bounded continuous f, by partition rotation and uniform offset, all block origins uniformly distributed, so
  ∫f dν_{n,L}=(k_n/n) E_R Tr f(G_n restricted to arc [R,R+1/k_n)).
Here R uniform in circle, and unwrap arc into real coordinate interval. Let t_i=n(α_i−R mod1) in [0,ℓ_n); local point configuration converges in law to Π∩[0,L) by §2. The varying interval endpoint is harmless: for any ε>0 eventually ℓ_n∈[L−ε,L+ε]; probability of any point in symmetric difference ≤2ε by expected counts (exact for empirical phase set under uniform origin, and for Π), then ε↓0. Also count squared is uniformly integrable: K_{n,L}≤K_n([0,L+1]), whose second moment converges to finite limit by source Thm3, and weak convergence plus matching second moments yields UI of square. Alternatively use the stronger 2+ε moment with any ε∈(0,1) from same theorem.

Inside the unwrapped block, α_i are replaced by real differences R+t_i/n, allowed since adding integers does not change e(kα). The geometric-sum phase e((N+1)(t_i−t_j)/(2n)) can be removed by conjugating the block by a diagonal unitary. The remaining real kernel is
  h_{N,n}(s)= sin(π N s/n)/(N sin(π s/n)), h(0)=1.
It converges uniformly on every fixed bounded s interval to sinc_ρ(s), as N/n→1/ρ; at zero use continuous quotients or Riemann sums. For each bounded count, sorted positions and this kernel give eigenvalues continuously by standard matrix perturbation. To see position convergence from joint counts only: subdivide [0,L) into small deterministic mesh intervals, replace every point by midpoint of its interval. Bounded counts ensure uniformly small matrix entry error by uniform continuity of sinc, and counts on mesh intervals converge jointly. Send mesh small; $Pi$ has no endpoint atoms and local total count tight. This is exactly the continuous functional convergence needed, without assuming convergence of labelled point order.
 
For bounded continuous f, summand trace magnitude≤K_{n,L}||f||∞; UI lets compact count restriction be removed. For f(x)=x², since each Gram block PSD trace K and eigenvalues nonnegative, Tr B²≤K², so same argument applies using square UI. Similarly first moment. It follows
  ν_{n,L} converges weakly to ν_{ρ,L}, and its second moments converge,
hence ν_{n,L}→ν_{ρ,L} in W₂ (standard characterization of Wasserstein convergence).
 
Now (8) gives for fixed L,L′:
  W₂(ν_{ρ,L},ν_{ρ,L′})≤C_ρ(sqrt((1+log L)/L)+sqrt((1+log L′)/L′))
by triangle via µ_n and limits. Thus as L→∞ these probability measures are Cauchy in the complete W₂ space, with unique limit ν_ρ. Send L′→∞ for (2), then combine (8),(2) to show W₂(µ_n,ν_ρ)→0. This proves global convergence of trimmed Gram for all sequences M/N→ρ.

## 6. Exact moments and failure of semicircle

First moment of ν_{ρ,L} is exactly1 (trace K, E K=L), thus ν_ρ same. EMV Eq1.7–1.8 give pair intensity Lebesgue on ordered distinct pairs of local Π, so
  ∫x² dν_{ρ,L}(x)
  = 1+(1/L)∫_0^L∫_0^L sinc_ρ(u−v)^2 du dv
  = 1+∫_{−L}^L (1−|s|/L)sinc_ρ(s)^2 ds.
As L→∞ the integral→ρ by Plancherel (Fourier of ρ 1_{[−1/(2ρ),1/(2ρ)]}) or standard sinc-square integral. Since W₂ convergence preserves first two moments, gives (3)'s first two values. Note ν_ρ is independent of any square-row outlier.

To show third moment infinite rigorously, fix a **short** L_0∈(0,min(ρ/2,1/2)). Our block approximation argument §5 holds for every fixed positive L, not just L≥2 used for the asymptotic error estimate. All differences inside such block have |s|≤L_0, so sinc_ρ(s)≥c=2/π>0. If K=K_{L_0}, then all-ones Rayleigh quotient gives λ_max(B_{ρ,L_0})≥c K when K≥1. The local count third moment diverges by exact primary EMV, hence ∫x³ dν_{ρ,L_0}=∞.

For each cutoff R>0 define convex nonnegative globally Lipschitz function on [0,∞):
  f_R(x)=x³ for 0≤x≤R,
  f_R(x)=R³+3R²(x−R) for x≥R.
It is convex (derivative increasing then constant), increasing pointwise in R and tends to x³. Pinching inequality gives Tr f_R(G_n)≥Tr f_R(D_{n,L_0,U}) for every U: D is average of diagonal sign unitary conjugations of G (one ± sign per block), and spectral trace of convex scalar f is a convex function of Hermitian matrices (equivalently block-diagonal eigenvalues majorized by full matrix's). Taking average and normalized traces yields ∫f_R dµ_n≥∫f_R dν_{n,L_0}. Because both sides converge in W₂ to respective µ and local laws, and f_R Lipschitz, send n→∞: ∫f_R dν_ρ≥∫f_R dν_{ρ,L_0}. Then monotone convergence R→∞ shows ∫x³ dν_ρ=∞. This rules out bounded spectral support and semicircle, does not establish bimodality or smooth density. It is stronger than merely showing finite moments of source matrices diverge, since divergence is in the limiting probability measure itself.

## 7. Restoring square rows; exact fourth moment discrepancy

There are q=floor√M square rows, all identical with phase zero. G_n is the principal submatrix of full G deleting them. Standard Cauchy interlacing gives sup CDF difference of the empirical measures ≤2q/M→0 (normalization difference included). Therefore full G ESD has same weak limit ν_ρ, but high moments need not converge to those of ν_ρ.

We compute normalized squared Gram moment directly. The q×q square-row block has every entry1, so contributes q²/M→1 to Tr G²/M. The nonsquare block contributes (n/M)∫x²dµ_n→1+ρ by proved W₂ convergence. It remains to show cross-square terms vanish. For each nonsquare i=k²+l, 1≤l≤2k and 1≤i≤M (possibly last block truncated), α_i=√i−k. The circular distance δ_i to0 satisfies
  α_i=l/(√i+k)≥l/(2k+2),
  1−α_i=(2k+1−l)/(k+1+√i)≥(2k+1−l)/(2k+2).
Hence δ_i≥min(l,2k+1−l)/(2k+2), so Σ_{l=1}^{2k} δ_i^(−2)≤C(k+1)². Sum k≤√M to get Σ_{nonsquare i} δ_i^(−2)≤C M^(3/2). By geometric kernel bound (6), a given square row contributes cross squared absolute entries ≤C M^(3/2)/N². All square rows and both orientations divided by M contribute ≤(2q/M) C M^(3/2)/N²=O(M/N²)=o(1) at comparable M,N. Therefore full G normalized second moment→(1+ρ)+1=2+ρ as asserted.

For H, nonzero singular values √eigenvalues G appear with ± signs and dimensions give (4) exactly at finite n with ratio M/N, hence limit by bounded continuous pushforward. In square case H ESD second moment Tr H²/(2N)=Tr G/N=1; limiting law's second moment1 gives W₂ convergence. Fourth moment finite-matrix limit is Tr G²/N=3, while weak-limit fourth moment=∫x²dν_1=2. Sixth moment of limiting law infinite (therefore by Portmanteau finite-matrix sixth moments diverge as well). The square cluster alone also gives λ_max(G)≥q, since principal square block has eigenvalue q; its removal has negligible rank but a nonnegligible fourth moment. This is why naive moment fitting on original finite Model C matrices gives misleading limiting statistics. No explicit density shape asserted.

## 8. Scope and reusable method

The result solves existence and provides explicit quantitative approximation of the full global limiting spectral measure of original deterministic Model C in §7.1. It does not equate Model C with the iid random Vandermonde law, nor prove source Model A or deterministic quadratic Model B (the latter needs all local count distributions for √2 n², not presently supplied by this argument). The local point-process theorem used for √n is prior, exact and non-Poisson notwithstanding pair correlations; the proof does not misuse Poisson pair statistics as full process convergence. The same block transfer argument applies to arbitrary deterministic phase arrays with convergent unit-intensity translated microscopic point process and suitably UI count squares plus bounded local pair counts (or second moments derived from the count conditions), but we make no claim about all such arrays having the same limiting measure. Quantitative error (2) concerns approximating the exact limit by finite L lattice integrals, not an effective N→∞ arithmetic equidistribution rate. Source authors' empirical bimodality remains unproved if interpreted as an exact density with two maxima; the global full distribution itself is exactly characterized without needing its density. Priority remains provisional; independent mathematical and source audits before any release.
