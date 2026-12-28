# Bipartite outer k-planar graph density: rigorous boundary correction for path-power MaxCut and a strictly smaller asymptotic upper constant

Private candidate, not a full sharp extremal answer. Primary: Maximilian Pfister, *On the maximum number of edges of outer k-planar graphs*, arXiv:2505.24490v1 (30 May 2025), https://arxiv.org/html/2505.24490v1 . Section 4 Problems 1–3 ask consecutive path/cycle power MaxCut upper bounds. Lemma12 proves cycle-power upper (5r/8+76)n using the Dirichlet-kernel spectrum (the displayed p^k substitution is a typo; the true summands are cos(kθ)). Section5.5 explicitly notes that the direct approach fails for bipartite graphs because the available cut estimate omits boundary conditions; Section6 lines437–440 requests a stricter bipartite density bound by improving Lemma12 and/or directly tackling Problem1 including boundaries. Their general asymptotic bound (√2+o(1))√k n applies to bipartite but does not distinguish them; the cited alternating/consecutive lower construction is (1/√2+o(1))√k n, with no matching sharp constant known from this source.

We give a nontrivial negative boundary correction −r(r+1)/4 to the path-power maximum-cut upper estimate, which holds uniformly in the length of the interval. It yields a strictly stronger bipartite density bound
```
 m ≤ [(1+a)√k+O(1)] n,  a=−min_{x≥0} sin(x)/x.
```
Here a≈0.217234, and the leading constant 1+a≈1.217234 is strictly below the prior general √2≈1.414214. For context, the minimum sinc occurs in its first negative lobe, x≈4.493409. The proof relies only on its exact variational definition and the elementary bound a<1/4, not numerical approximations. No matching lower bound or full sharp constant is claimed. All n and k including fixed k are covered by an explicit additive constant below.

## 1. Notation, direct source and exact boundary proposition

For r≥1 and N>2r integer, C_N^r is the simple power of the cycle: unordered edges connect every pair with cyclic distance≤r, and total edges rN. For an integer L≥r+1, P_L^r is the simple power of a path, with edges between i,j∈{0,...,L−1} satisfying 0<|i−j|≤r. It has rL−r(r+1)/2 edges. Write mc for number of edges in a maximum two-color cut (each undirected edge counted once). Thus Pfister's Problem1 binary XOR sum counts twice mc(P_L^r). We avoid cyclic multiple-counting by N>2r; smaller cycle sizes treated as complete graphs where needed.

**Boundary proposition.** Suppose for fixed r a number q_r is a uniform cycle bound mc(C_N^r)≤q_r N for every integer N>2r (or even just all sufficiently large multiples of any given L). Then
```
 mc(P_L^r) ≤ q_r L − r(r+1)/4       (L≥r+1).
```
This is exact, no asymptotic error in the quadratic boundary term.

Proof. Take any binary coloring c of L path vertices, with F cut edges. Repeat it in B≥3 successive equal blocks around the cycle of length N=BL, independently complementing each block with fair probability. Inside each block, path-power edges are exactly the same rL−r(r+1)/2 edges, because cross-cycle distances through other blocks are at least N−(L−1)>r. Each block's internal cut is F regardless of complement. All other cycle-power edges connect different blocks. Their total number is
```
rBL − B[rL−r(r+1)/2] = B r(r+1)/2.
```
Every such edge has probability 1/2 to be cut, even though these cut events are dependent; linearity of expectation is sufficient. Therefore the expected complete-cycle cut equals B F+B r(r+1)/4 and is bounded by q_r BL. Divide by B, then maximize F. No parity assumptions on L, r, B or coloring. The cycle contains no diametrically duplicated edge since BL>2r. End boundary correction holds with the same q_r as cycle estimate. It also works with arbitrary fixed nonnegative offset weights: replace r(r+1)/4 by half Σ_{j=1}^r j w_j and q_r by weighted per-vertex bound, using total weight counts. No new general MaxCut inequality priority claimed.

This independent random complementation is the substantive missing step in the original paper's §5.5. It beats the naive embedding and diameter-equal copy use by preserving exactly all internal cuts and accounting expected boundary edges.

## 2. Uniform sharp spectral coefficient for the cycle estimate

Let
```
 a=−min_{x≥0} sinc(x), sinc(0)=1, sinc(x)=sin(x)/x otherwise;
 c=(1+a)/2.
```
Since sinc(3π/2)=−2/(3π), a≥2/(3π)>0. Also a<1/4: for x∈[0,π] sinc nonnegative; for x∈[π,4] |sin x|≤x−π < x/4 (because 4<4π/3); for x≥4, |sin x|/x≤1/x≤1/4 with strict inequality at x=4. Since sinc→0 and continuous, negative minimum attained at finite x, strict bound follows. A rough numerical check locates it ≈−.217234, but all proof constants use exact a. In particular c<5/8.

The claimed uniform cycle bound is
```
mc(C_N^r) ≤ (c r+5) N    for all r≥1, N>2r.       (S)
```
For any spin vector z∈{−1,1}^N, cut=¼ z^T L z≤¼ λ_max(L)N, the standard Mohar–Poljak spectral MaxCut estimate already used by Pfister Lemma13. The adjacency eigenvalues, by Fourier diagonalization, are λ(θ)=2Σ_{j=1}^r cos(jθ)=D_r(θ)−1 at θ=2πh/N. Symmetry reduce 0≤θ≤π. Then
```
 D_r(θ)=sin((r+1/2)θ)/sin(θ/2)
       =(2r+1)sinc((r+1/2)θ) (θ/2)/sin(θ/2),
```
with value at 0 by continuity. (Pfister's text substitution of a power of cos in place of cos(kθ) is not literally valid; the correct sum is directly Fourier.)

For r≥10 and θ≥10/r, use sin(θ/2)≥θ/π to obtain D_r(θ)≥−π/θ≥−πr/10≥−2ar, since a≥2/(3π) and π/10<4/(3π). For θ≤10/r, put u=θ/2≤5/r≤1/2. The elementary sin u≥u−u³/6 and (1−u²/6)^{-1}≤1+u²/5 give u/sin u≤1+5/r². Therefore
```
D_r(θ)≥−a(2r+1)(1+5/r²) ≥−2ar−3
```
for r≥10 and a<1. Hence λ(θ)≥−2ar−4. For 1≤r<10, trivial λ≥−2r≥−2ar−20. Uniformly λ_min≥−2ar−20, so λ_max(L)=2r−λ_min≤2(1+a)r+20. Divide by four to obtain (S). The coefficient c is the exact asymptotic limit of the spectral relaxation bound as r→∞ allowing all large N: choose θ_j→x_*/(r+1/2) arbitrarily closely as N→∞, where sinc(x_*)=−a, then λ/(2r)→−a. No claim that actual maximum-cut ratio attains c (it may be strictly lower). The leading coefficient refinement of the source's 5/8+O(1/r) is an elementary sharpened use of standard Dirichlet-kernel prior, not a new spectral method.

Combining S with the boundary proposition gives the uniform interval result
```
mc(P_L^r) ≤ (c r+5)L − r(r+1)/4,    L≥r+1.    (P)
```
For L≤r+1, P_L^r complete and exact maxcut floor(L²/4) may also be used. Formula (P) is not asserted sharp for all L,r.

## 3. Bipartite outer k-planar bound

Consider a simple straight-line graph on n≥1 strictly convex points, bipartite with any coloring, each edge crossed properly by at most k other edges (k≥0 integer). The cyclic arrangement of vertices determines crossings independently of exact coordinates. Let 
```
 r=ceil(2√k)+10,  q=c r+5,  t=q+3=c r+8.
```
We prove m≤t n for every such graph.

Suppose false and choose vertex-minimum counterexample G (fixed k,r). Define a chord's cyclic step to be the minimum number of polygon boundary edges in either arc between endpoints (boundary step1). Call long any edge of cyclic step≥r. If none, all edges lie in C_n^r with bipartite cut selected. When n>2r, (S) gives m≤q n<t n, contradiction. When n≤2r, bipartite simplicity gives m≤n²/4≤(r/2)n<q n, contradiction again. Thus a long edge D exists. Choose D whose cyclic step is shortest among all long edges. Choose its shorter arc, with ℓ≥r−1 interior vertices. The two induced interval subgraphs G1,G2 on its two closed arcs have sizes n1=ℓ+2 and n2=n−ℓ respectively. Both contain D and share no other edge, with n2<n. All graph edges not in G1 or G2 cross D: precisely those with one endpoint strictly inside each arc. No edge incident to D's endpoints crosses it properly. Therefore, writing m_i=|E(G_i)| and C_D crossings of D,
```
m = m_1 + m_2 − 1 + C_D.
```
By minimality, m_2≤t(n−ℓ); G2 retains strictly convex subdrawing and crossing bounds.

For G1, any edge other than D has along-arc endpoint distance strictly smaller than ℓ+1 (the extreme endpoints define the unique D), hence its cyclic step is strictly smaller than D's. By minimal choice of D it is not long, so it has cyclic step <r. Moreover its along-arc distance equals cyclic step because whole arc length ℓ+1≤n/2, even in the antipodal equality case. Thus G1−D is a subgraph of the path power P_{ℓ+2}^r, retaining the given coloring. Formula (P) applies as ℓ+2≥r+1. Hence
```
m_1−1 ≤ q(ℓ+2) − r(r+1)/4.
```
Combining yields
```
C_D = m−m_2−(m_1−1)
    > tℓ − q(ℓ+2)+r(r+1)/4
    = 3ℓ−2q+r(r+1)/4.
```
Because ℓ≥r−1, q=c r+5, c<5/8, r≥10, we have
```
3ℓ−2q ≥ (3−2c)r−13 > 7r/4−13 ≥ 4.5.
```
Also r(r+1)/4>k by chosen r. Accordingly C_D>k, contradiction. This proves m≤(c r+8)n, and r≤2√k+11 yields
```
m ≤ [(1+a)√k+11c+8] n ≤ [(1+a)√k+15] n.
```
Explicit all-k additive constant 15 suffices since c<5/8, 11c+8<14.875. As k→∞, leading coefficient 1+a<1.25<√2. This is a genuine stricter bipartite upper result of the kind directly requested in §6; it does not resolve full sharp general or bipartite optimum, and no k-planar graph edge-decomposition claim. Lower bound approximately0.707√k n remains a gap. The proof uses direct split method of Pfister Theorem10, now with a rigorous boundary correction and exact chord indexing; original method credited.

## 4. Priority scope

Direct original arXiv HTML current v1, Section4 Problems1–3, Section5.5 and Section6 verified. Internal blakestone-x/math GitHub exact queries 2505.24490 and Pfister outer k-planar returned zero. Conventional search found Poljak–Turzík 1992 *Max-cut in circulant graphs* DOI10.1016/0012-365X(92)90690-H studies cycle plus single jump, not consecutive powers. 2024 *Canonical cuts of path powers*, Contributions to Discrete Mathematics https://cdm.ucalgary.ca/article/view/72392 exact path-power partial k≤5 and finite-length/canonical cut study; no broad present boundary correction located in abstract/search. Full paper comparison needed before priority claim. Standard spectral estimate and Dirichlet kernel known; no novelty asserted there. WRS/Diderot direct archive review requested from Prior lane (current gate pending). This note is a proposed meaningful quantitative improvement, not a first resolution of a full original extremal problem. Independent mathematical and source-priority audits required before publication.