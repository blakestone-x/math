# Exact cyclic volume and uniqueness with d+4 vertices in all even dimensions; noncyclic global maximum for d≥4

**Status:** Independent internal mathematical audits passed. External expert review and priority remain provisional. Frozen pre-publication proof SHA256: `ebbc1069a45eeea5ae05eb53ec1dca57527d05dda2ceb45f65d277689af57563`. No complete global noncyclic shape classification.


Candidate distinct companion, 26 December 2026, to the audited Horváth–Lángi d+3 cyclic exterior-cycle/Fourier theorem exact14877B SHA b4a52d20aa79fb1f5ba358f794325f9e79524660d9f16a6f932f81bcd1659bb0. Same research theme as arXiv1402.6496 but **not** another resolution of its named d+3 Problems1/2. Medgyes arXiv2610.26886v1 Thm5.1/Cor5.2 already proves d=4,n=8 global maximum 2/3 at regular cross-polytope, with cyclic and other non-cross upper13/20: credited and not claimed new. The present sharp cyclic bound, equality rigidity and all-even extension are distinct candidate contributions. Focused primary conventional searches cyclic d+4 maximum volume and exact author/title retrieved HL, Medgyes, classical inscribed trigonometric cyclic shape, not matching exact all-even result. Live repository source and exact author/title gate zero immediately before derivation. Priority provisional.

## Theorems

Let d=2m≥2, n=d+4=2L (L=m+2). Every d-dimensional cyclic polytope P with n vertices in the closed unit ball satisfies

 d! Vol(P) ≤ (n/d)^(d/2) * n/[4 sin(2π/n)].                 (A)

Equality if and only if its vertices, up to orthogonal transformation and relabeling, are the full-circle consecutive-frequency Fourier points

 p_i= sqrt(2/d)(cos θ_i,sin θ_i,…,cos(mθ_i),sin(mθ_i)),
 θ_i=2π i/n, i=0,…,n−1.                                     (B)

For every even d≥4, a balanced orthogonal free sum of four regular unit-circumradius simplices strictly exceeds (A). Consequently no globally maximal volume d-polytope with d+4 vertices in the unit ball is cyclic, for every even d≥4. This does **not** classify global maximizing shapes for d≥6, nor extend the stochastic free-sum volume law beyond globally classified shapes.

## 1. Exterior-cycle bound and tied singular spaces

Use the exact exterior-cycle identity proved in the independent d+3 manuscript, whose proof applies to every even d<n: for a cyclic combinatorial labeling, let X be matrix of vertices, Y=X−mean, and A the skew directed-cycle adjacency (A_{i,i+1}=1 mod n, reverse −1). Then d!Vol=|Pf(YAYᵀ)|. Recall why it applies: simplicial cyclic facets consist precisely of m disjoint cyclic adjacent pairs, unique matching for each d-subset; orientation sign in increasing facet order is positive except a wrap pair, up to global sign. This follows from real moment-curve polynomial sign alternation and invariance of the oriented fundamental simplex boundary cycle under a labeled simplicial isomorphism. Wedge power of the directed-cycle bivector is exactly this coherently oriented facet tensor. Interior mean cones give the identity. Thus arbitrary realization, not only the ordinary moment curve or its specific coordinates, is covered.

Write Y=S U with S=(YYᵀ)^{1/2} positive definite, U Uᵀ=I_d. By trace bound Tr YYᵀ=Σ||x_i||²−n||mean||²≤n and AM–GM of eigenvalues, det S≤(n/d)^{d/2}, equality iff all vertex norms1, mean0 and YYᵀ=(n/d)I. Singular value compression, or direct exterior operator norm, gives |Pf(UAUᵀ)| ≤ product of largest d singular values of A to power1/2. For n=2L, real orthogonal Fourier decomposition has null frequencies 0,L and positive-frequency planes E_j, j=1,…,L−1, each singular value s_j=2sin(πj/L)>0 repeated twice. Smallest positive value s=2sin(π/L) occurs exactly j=1,L−1. Their combined real four-dimensional space K=E_1⊕E_{L−1} has A²=−s²I. The other positive spaces H=⊕_{j=2}^{L−2}E_j have dimension d−2 (empty when L=3) and all singular values strictly larger. Thus the product of top m plane factors equals

 (∏_{j=1}^{L−1}2sin(πj/L))/(2sin(π/L)) = L/[2sin(π/L)] = n/[4sin(2π/n)].

The product in numerator equals L by factoring (z^L−1)/(z−1) at z=1 and taking absolute values of nontrivial roots. This proves (A).

To analyze equality, let E be row span U, w its unit simple d-vector formed by wedging orthonormal rows. Then det(UAUᵀ)=<w,(∧^d A)w>. The latter operator has norm the top-d singular-value product; since equality holds, Cauchy–Schwarz forces both (i) w lies in the top right singular subspace, and (ii) ∧^d A w is proportional to w. By singular decomposition, this top subspace is (∧^{d−2}H)∧(∧²K): every maximal product must include all strictly larger H directions and exactly two K directions. This description also holds H=0. Since w is simple and nonzero, E contains H and lies within H⊕K: indeed w∧h=0 for all h∈H implies h∈E; and w∈∧^d(H⊕K) implies E⊂H⊕K (for example take contractions against all (d−1)-vectors to recover E, which remain in H⊕K). Hence E=H⊕J with J a real 2-plane in K. Condition (ii) says A(E)=E because ∧^d A w is nonzero; since A preserves H and K, J is A-invariant.

## 2. Constant diagonal excludes mixing, combinatorial facets exclude the wrong pure plane

Complex Fourier unit vectors z_j(i)=n^{-1/2} exp(2π i j i/n) for j∈{1,L−1} are orthonormal eigenvectors of A with the same eigenvalue +is (or both −is under opposite shift convention). The complexification of J has one-dimensional +is and −is eigenspaces because J is a real 2-plane on which A²=−s²I and A is skew. Thus J is real span of Re z, Im z with z=α z_1+β z_{L−1}, |α|²+|β|²=1. These real vectors are mutually orthogonal and of norm 1/√2: zᵀ z=0 because all sums of two selected positive frequencies lie strictly between 0 and n, with vanishing geometric sums. The diagonal of projection onto J is therefore

 (P_J)_{ii}=2|z(i)|² = (2/n)[1+2 Re(α conjugate(β) exp(2π i (2−L)i/n))].

The projection P_H has constant diagonal (d−2)/n. Equality in the determinant trace bound gives Y=√(n/d)U, all columns unit, so P_E=UᵀU has constant diagonal d/n, requiring Re(α conjugate(β) exp(2π i(2−L)i/n))=0 for every i. Taking i=0 forces the real part of αconjugateβ zero, and i=1 forces imaginary part zero since 2−L is neither 0 nor ±L modulo n for L≥3. Thus αβ=0, leaving J=E_1 or E_{L−1} only.

Suppose J=E_{L−1}, so E=E_2⊕…⊕E_{L−1}. It is orthogonal to the first-frequency plane E_1, as is the constant vector. In the cyclic combinatorial labeling, the d vertices with indices not in {0,1,2,3} must be a facet: the sole selected run is length d even, so it decomposes into adjacent pairs. Hence there exists an affine functional ℓ vanishing on all these d vertices and strictly positive on the four omitted vertices (supporting facet simplicial). Its value vector f=(ℓ(x_i)) is in E⊕span(1), because rows of X differ from Y by constants. On the other hand g_i=cos(θ_i−3π/n) is a vector of E_1, orthogonal to all f. For i=0,1,2,3, the four angles relative to midpoint lie within [−3π/n,3π/n]⊂[−π/2,π/2], since n≥6. Thus g≥0 on the four omitted labels and strictly positive at least on i=1,2. Since f vanishes elsewhere, <f,g>>0, contradiction. This also handles n=6 (d=2) without assumptions about distinctness of the alternative candidate.

Therefore J=E_1 and E is exactly the consecutive frequencies1..m. Equality tight frame forces Y=√(n/d) times any orthonormal real basis of E, which is (B) up to left orthogonal transformation. Conversely (B) is a genuine cyclic realization for all n>d: an affine function of the curve is a trigonometric polynomial of degree≤m and has at most2m distinct roots unless identically zero (multiply Laurent polynomial by z^m). Any prescribed d angles are zeros of the product sin((θ−θ_i)/2), a degree-m periodic real trigonometric polynomial with simple sign-changing roots. Hence supporting hyperplanes of d labels precisely the cyclic even-run facets, and every vertex extreme by a first-harmonic functional. The centered unit frame (B) has row covariance n/d by Fourier orthogonality, spans the maximal A-invariant singular space H⊕E_1 and attains the Pfaffian bound. This completes all equality cases.

## 3. Strictly larger noncyclic competitor in every even d≥4

Choose four balanced positive integers m_1,…,m_4 summing d, differing by at most1. Let k_i=m_i+1 and F=d! times the free-sum volume of four regular centered unit-circumradius simplices in orthogonal spans; exact formula F=∏ sqrt(k_i)(k_i/m_i)^(m_i/2) follows by coning all facets omitting one vertex per block, as in the independent free-sum manuscript. Let C be right-hand side of (A). Then

 F²/C² = [16 sin²(2π/n)/n²] (∏ k_i) exp(Σ f(m_i)−d log(n/d)),
 f(x)=x log(1+1/x).

With μ=d/4≥1, 4 f(μ)=d log(n/d), and f''(x)=−1/[x(x+1)²]≥−1/4 for x≥1. The balanced quadruple deviations δ_i=m_i−μ are all zero if d≡0 mod4, or two +1/2 and two −1/2 if d≡2 mod4, hence Σδ_i²≤1. Taylor lower gives Σ f(m_i)−4 f(μ)≥−1/8, and exponential≥7/8. Similarly balanced k_i have product relative to (n/4)^4 at least (1−4/n²)^2≥(15/16)^2 for n≥8. Since 0<2π/n≤π/4, sin(2π/n)/(2π/n)≥1−(2π/n)²/6>1−10/96=43/48. Therefore

 F²/C² > (9/4)*(15/16)^2*(43/48)^2*(7/8) >1

using 3<π<sqrt10, and final inequality follows integer multiplication: numerator 9*225*1849*7=26,209,575 > denominator 4*256*2304*8=18,874,368. The displayed lower product is approximately1.389, hence strict uniformly. The competitor lies in unit sphere and has n distinct vertices and full dimension (every unit sphere point is extreme by its own tangent hyperplane). Consequently maximal volume globally is strictly larger than cyclic maximum, without any need to identify actual maximizing combinatorial types. Unlike d+3, no general classification of the remaining noncyclic family is assumed.

## 4. Scope and prior

Medgyes arXiv2610.26886v1 already gives d4,n8 unrestricted global cross-polytope optimum2/3 and non-cross upper13/20. Here d4,n8 exact cyclic volume C/24 = (2)^2*8/(4 sin π/4)/24=√2/3≈0.471405, and sharp uniqueness, stronger than prior nonspecific upper bound for cyclic type. Higher all-even cyclic theorem and noncyclic exclusion are candidate extensions. For d2 n6 regular hexagon maximizes all polygons; no noncyclic exclusion. No statement about odd-dimensional cyclic volumes, local Property Z, global d≥6 classification, or external priority. Source theorem uses same cycle/Pfaffian mechanism as d+3 but genuinely different tied singular plane classification and combinatorial obstruction; no extra named conjecture count.
