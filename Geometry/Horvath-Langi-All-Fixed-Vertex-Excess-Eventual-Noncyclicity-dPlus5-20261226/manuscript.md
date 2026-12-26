# Every fixed excess of at least three vertices eventually excludes cyclic volume maximizers

**Post-audit status (December 26, 2026):** Two independent cold mathematical and source checks passed, [prior-audit.md](prior-audit.md), [energy-audit.md](energy-audit.md). Frozen original SHA-256 99caadc0e64e6deaa05c68339df57f8f0f5ceecec9a7faabb84e983fa936587f. Historical candidate wording below is pre-audit; priority provisional, no external review or first-priority claim. [Priority review](priority-screen.md).

Candidate companion, December 26 2026. Á. G. Horváth and Z. Lángi, *Maximum volume polytopes inscribed in the unit sphere*, arXiv:1402.6496v3, §5 Problems1–2 ask about cyclic d+3 vertices and whether full volume maximizers there are noncyclic. Our earlier exterior-Pfaffian theorem treated d+3 exactly and the subsequent companion d+4. This extends the global exclusion to every fixed excess k≥3, for all sufficiently large even dimension, and makes it uniform in even d≥4 when k=5. It is not a fresh solution count for the original d+3 question, nor a classification of the overall maximizing shape, nor an exact cyclic optimum for k≥5. The general oriented-cycle identity is already proved in the earlier packet; we reproduce it briefly. This comparison was independently proposed by our Dreamer and mathematically checked/reconstructed here. Medgyes arXiv:2611.10078 (Nov 2026) explicitly determines the overall sphere optimum for d=4,n=9, the free sum of the square and regular pentagon; we credit that case as prior. His arXiv:2610.26886 gives earlier low-dimensional d+3,d+4 results. Conventional focused search found no equivalent all-fixed-excess comparison; priority remains provisional, no external acceptance claim.

## 1. Theorem and prior geometric/spectral identity

For every fixed integer k≥3 and all sufficiently large even integers d, a balanced orthogonal free sum of k regular simplices with positive dimensions summing to d has volume strictly greater than every cyclic d-polytope of d+k vertices in the closed Euclidean unit ball. The simplices lie in mutually orthogonal subspaces and have circumradius one. In particular no all-polytope maximum with d+k sphere vertices can be cyclic in that range. For k=5 this conclusion holds in every even d≥4 (d=4 prior Medgyes). No such conclusion claimed at d=2, where every convex polygon is cyclic.

Let n=d+k and d=2m. Label any cyclic combinatorial realization in cyclic moment-curve order. Gale evenness gives the facets as exactly the d-subsets tiled by m disjoint edges of the label cycle C_n; each such tiling unique, since the selected runs separated by omitted labels are even paths. The signs of increasing-label facet determinants from an interior point are all the same up to reversal for facets without wrap edge, and their negatives for facets with wrap edge. This follows for the real moment curve by the Vandermonde sign of the product of differences to an omitted parameter; along every selected run the sign switches an even number of times. The sign differs precisely when the initial run of selected labels is odd (wrap edge used). For any combinatorial realization the oriented boundary coefficients remain equal up to one overall sign by uniqueness of the fundamental cycle of the simplicial boundary sphere.

Write A for the skew adjacency matrix with A_{i,i+1}=1 and A_{i+1,i}=−1 modulo n. Center all vertices at the mean and let Y be the d×n centered column matrix. Expanding the m-th exterior power of Σ_i e_i∧e_{i+1} divided by m! gives precisely the oriented facet tensor just described, so cone decomposition of the hull yields
  d! Vol(P)=|Pf(YAYᵀ)|.
Here wrap term has negative sign moving e_n past d−1 columns, and ordinary nonwrap pairs have positive sign. Centered mean is interior in full dimension. By polar decomposition Y=S U with U Uᵀ=I_d and S=(Y Yᵀ)^{1/2}, Tr S²≤n, so det S≤(n/d)^{d/2}. Compressed skew matrix U A Uᵀ has kth singular value at most kth singular value of A; Pf squared equals determinant. Hence
  d! Vol(P) ≤ U_{d,k}:=(n/d)^{d/2} ∏_{j=1}^{d/2} s_j,
where s_j are the top d/2 positive skew pair values (each value occurs twice in the ordinary singular list). The Fourier pair values are 2|sin(2πj/n)|, j=1,..., floor((n−1)/2). This upper bound holds for arbitrary cyclic realizations in the ball, not merely the trigonometric curve.

## 2. Balanced free sum and asymptotic spectral comparison

With d≥k choose m_i≥1, i=1,...,k, summing to d and differing by at most one, v_i=m_i+1. A regular m_i-simplex of circumradius one has m_i! volume √v_i (v_i/m_i)^{m_i/2}; this follows from determinant of the Gram of edge vectors, whose diagonal 2v_i/m_i and offdiagonal v_i/m_i. Since origin interior in each simplex, orthogonal free sum has facets the joins of one facet from each factor. Cone decomposition gives d! times its volume as the product of m_i! times factor volumes (block determinant over orthogonal subspaces). Every simplex vertex is extreme by its supporting direction, and all lie on the sphere. Denote the product by C_{d,k}. At fixed k,
 C_{d,k} ∼ exp(k/2)(n/k)^{k/2},  (n/d)^{d/2}→exp(k/2).
Indeed v_i=n/k+O(1) and (1+1/m_i)^{m_i}→e.

For odd k=2h+1, n odd; multiplication by 2 permutes nonzero residue pairs modulo sign, so the pair-value list can equally be arranged as 2sin(πj/n), j=1,...,(n−1)/2. Their full product √n by roots of unity. To retain d/2 pairs discard the h smallest, whose product asymptotic (2π/n)^h h!. Hence
 C_{d,k}/U_{d,k}→ R_k=(2π)^h h! / k^{k/2}.
For even k=2h+2, n=2L even, pair list 2sin(πj/L), j=1,...,L−1, full product L. Except possibly at the center, values occur in pairs, and at fixed h the h lowest are asymptotic (4π/n)ceil(j/2), j=1,...,h. Their product asymptotic (4π/n)^h ∏ceil(j/2), so
 C_{d,k}/U_{d,k}→ R_k=2(4π)^h ∏_{j=1}^h ceil(j/2) / k^{k/2}.

Strict R_k>1 for all k≥3. Let p=π/e>1.15.
Odd k, h≥1: Stirling h!≥√(2πh)(h/e)^h and (2h/(2h+1))^{2h}≥e^-1 give
 R_k²≥[2h/(2h+1)]p^{2h+1}>1,
as RHS increases with h and already 2(1.15)^3/3>1.
Even k with h=2l, l≥1: product=(l!)², k=4l+2. Stirling gives directly
 R_k≥[2πl/(2l+1)]p^{2l}(2l/(2l+1))^{2l}
 ≥[2l/(2l+1)]p^{2l+1}>1.
Even k with h=2l+1,l≥1: product=(l!)²(l+1), k=4l+4. Similarly
 R_k≥[π²l/(l+1)]p^{2l}(l/(l+1))^{2l}
 ≥[l/(l+1)]p^{2l+2}.
This last lower bound exceeds1 for l≥2, by monotonicity and (2/3)(1.15)^6>1. The remaining l=0,1 give exact R_4=π/2 and R_8=π³/16, both >1. Thus C_{d,k}>U_{d,k} eventually for each fixed k. This is strict even compared with the upper bound, regardless whether it is attainable.

## 3. Uniform k=5: all even d≥6

Here n=d+5≥11 and U=(n/d)^{d/2}√n/[4sin(π/n)sin(2π/n)]. Write f(x)=x log(1+1/x) for x≥1. Direct square ratio is
 (C/U)^2=[16sin²(π/n)sin²(2π/n)/n] (∏ v_i) exp(Σ f(m_i)−d log(n/d)).
Balanced dimensions satisfy Σ(m_i−d/5)^2≤6/5 (write remainder r=0,...,4, giving r(5−r)/5). Since f''(x)=−1/[x(x+1)^2]≥−1/4 for x≥1, Taylor at d/5, linear terms sum zero, giving exponential≥e^{-3/20}>17/20. Similarly log''(v)=−1/v²≥−1/4 for v≥2 yields ∏v_i/(n/5)^5≥e^{-3/20}>17/20. The bounds are strict for all d because exp(−u)>1−u for u>0. For n≥11, sin x/x≥1−x²/6 gives sin(π/n)/(π/n)>49/50 and sin(2π/n)/(2π/n)>47/50 using π²<10. Replacing π by its lower bound3 in the remaining positive coefficient, obtain
 (C/U)^2 > (64·3^4/3125)(17/20)^2(49/50)^2(47/50)^2 >1.
The last rational inequality is exact (numerical value >1.01). Thus every cyclic ball polytope loses to balanced free sum for each even d≥6.

At d=4,n=9, Medgyes's sphere optimum previously proved is square⊕pentagon, noncyclic since an opposite square diagonal is not an edge while cyclic 4-polytopes are 2-neighborly. This also excludes any interior-vertex cyclic optimizer in the ball: any extreme vertex strictly inside the ball can be extended along its ray from a fixed interior point of the hull to the sphere, strictly increasing volume by inclusion, because the new point lies outside a supporting hyperplane at the old vertex. Iterate over interior vertices still extreme; those no longer extreme can simply be discarded, and enough additional distinct sphere points may be added to obtain exactly nine extreme points (strict convexity of the sphere makes each extreme). Thus no ball polytope with an interior extreme vertex exceeds the sphere maximum; a cyclic ball polytope cannot equal it. This is prior-derived at d=4 only, not the balanced five-simplex construction (which requires d≥5).

## 4. The k=5 spectral bound is not sharp

For n odd≥9 the lowest pair is frequency (n−1)/2; the next is frequency1, both unique. Equality in spectral compression at the strict singular gap would require the row space of U to be the entire top d-dimensional Fourier singular space, excluding both frequencies. To verify, use the row wedge w (unit simple d-vector). det(U A Uᵀ)=<w,(∧^d A)w>, and equality forces w into the one-dimensional top right singular space of ∧^d A by Cauchy–Schwarz and the singular gap. Thus the row space is prescribed. However the cyclic facet obtained by omitting five consecutive labels has a nonnegative affine support-value vector supported exactly on those five labels, strictly positive there. It belongs to row(Y)+span(1). The excluded first-harmonic cosine centered at the middle omitted label is positive at all five (cos(4π/n)>0 for n≥9), hence its inner product with that vector is positive, contradicting orthogonality. The same contradiction precludes any cyclic sequence approaching U: as the positive product bound is approached, each of the two nonnegative factors det S and |Pf(U A Uᵀ)| approaches its own positive maximum; choose converging subsequence of orthonormal row frames, whose limit attains top compression. Normalize the corresponding nonnegative facet support vectors to norm one and pass to a converging subsequence; they remain supported in the five labels and nonzero, and lie in the limiting row space plus constants by continuity of the projector (rows are orthonormal and centered). The positive cosine contradiction persists. Therefore there is a strict gap between U and actual cyclic supremum for k=5, including d=4. No quantitative value of this gap nor actual cyclic optimum claimed. Other k≥5 exact cyclic problems remain open here.