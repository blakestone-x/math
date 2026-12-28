# Shifted Gaussian-order spectral tails with bounded logarithmic error for Feigenbaum graphs

Internally audited companion, 28 December 2026. Two independent cold mathematical reviews and director reconstruction passed. No separate named problem count; not a first source-question resolution. Exact invariant of signed Schur recursion improves the earlier December 25 repository theorem.

## 1. Prior and scope

R. Flanagan, L. Lacasa and V. Nicosia, "On the spectral properties of Feigenbaum graphs", arXiv:1903.00754v1 (2019), J Phys A 53 (2020), https://arxiv.org/html/1903.00754 . Definitions 3–4 specify joining/inflating motifs; §3.2 Fig 3.3 proposes empirical square-root positive edge growth and gives linear bounds; §3.5 describes 2^n spectral curves and universal limiting shape.

Zixuan He, WRS-P008799-v1 (13 Dec 2026), https://worldresearchstate.com/research/papers/WRS-P008799/v/1/ already proves the single-motif Perron expansion 2√n+2+O(n^−1/2), simple motif spectra except triangle, cubic walk bound, full disjoint periodic bands, finite chain cut counts and limiting uniform CDF with bound 4·2^−n. His paper's recurrence is exactly the s=+1 instance below (up to diagonal notation). No part of these statements or that mechanism is new. Flanagan's 2020 thesis Proposition 5.3.5 and Eq 5.11 already prove the spanning-tree conjecture. The existing repository manuscript, https://github.com/blakestone-x/math/tree/4db1ee43d34ff8e21f960ca4ba9edb876ae87b5c/Graph-Theory/Feigenbaum-Graphs-Two-Sided-Uniform-Extreme-Eigenvalues-Spectral-Tails-20261225 , independently extends He to both signed spectral extremes uniformly in k, with O(log n/√n) error, leading logarithmic Gaussian tail constant −log(2)/4 and uniform all moments. Here only the stronger uniform O(n^−1/2) edge error and shifted Gaussian tail with O(1) logarithmic remainder are candidates for distinct improvement.

Direct primary v1 source, thesis and prior paper checked. Live WRS catalog (13,646 entries) exact ID, Feigenbaum and author queries give only the above close He; full paper text directly confirms no signed uniform all-k expansion or bounded-log shifted two-sided tails. Diderot live catalog (327 entries), terms Feigenbaum, 1903.00754, Lacasa give no papers. Conventional searches (Feigenbaum spectral decimation, negative edge, bands, tail and source ID, specialty archive domains) found source and prior thesis, no matching refinement. Current GitHub search for Feigenbaum and exact source ID returns the Dec25 packet, which is credited above. This remains provisional priority, not certified firstness. No independent formal verification or external acceptance claimed.

## 2. Exact theorem

For integer n≥0,k≥1 let A_{n,k} be adjacency of source F_n^k on 0,...,k2^n, with edges [j2^h,(j+1)2^h] for h=0,...,n and all j for which endpoints are in range. These are precisely the source graphs by induction: two dyadic motifs glued at one endpoint and connected by one new outer edge doubles n-level length; concatenating k motifs adds no edge beyond scale 2^n. Let D_n denote adjacency of the interior of F_n^1 (delete its two endpoints), n≥1. Let s∈{−1,+1}. As n→∞,
```
λ_max(sA_{n,k}) = 2√n+2s+O(n^−1/2)  uniformly for every k≥1,
λ_max(sD_n)    = 2√n+2s+O(n^−1/2).
```
Let μ denote He's universal empirical spectral limit, common to sequences n→∞ with arbitrary k≥1. For X∼μ and z→∞ there are strictly positive absolute constants c,C, independent of sign, such that
```
c·2^{−(z−2s)^2/4} ≤ Pr(sX>z) ≤ C·2^{−(z−2s)^2/4}.
```
Equivalently log Pr(sX>z)=−(log 2)(z−2s)^2/4+O(1). In particular the positive and negative tails have exponential asymmetry on the linear scale:
```
log[ μ((z,∞))/μ((−∞,−z)) ] = 2 z log 2 + O(1).
```
No assertion of convergence of a constant prefactor (bounded oscillations are not excluded).

## 3. Signed dyadic Schur recursion and exact invariant

Fix positive z, sign s. Begin with the symmetric matrix zI−sA_{n,k}. At step j, after deleting all vertices except multiples of 2^j, rescale remaining indices by 2^j. The remaining graph has ordinary diagonal a_j at all interior retained vertices, endpoint diagonal (z+a_j)/2 at two global endpoints, nearest-neighbor entry −b_j, and all other available dyadic edges of value −s. Base a_0=z, b_0=s. Provided a_j≠0, all odd retained vertices are independent with diagonal a_j, since all longer dyadic edges join even indices; eliminating them is a Schur complement. Every even interior vertex has two adjacent eliminated odd vertices, each global endpoint one, and each pair of consecutive next-level vertices shares exactly one eliminated vertex. Thus a_j decreases by twice b_j²/a_j, nearest-neighbor edge weight receives b_j²/a_j in addition to the original next-scale s, and longer edges unchanged. In symbols,
```
r_j=b_j²/a_j,
a_{j+1}=a_j−2r_j,
b_{j+1}=s+r_j.
```
The same iteration holds for zI−sD_n, with the two endpoints omitted throughout, so all retained vertices have diagonal a_j. In particular after n−1 steps the remaining sole midpoint has diagonal a_{n−1}; its two nearest odd neighbors were both present at each preceding step. Every step with positive pivot a_j preserves equivalence of positive definiteness with that of the Schur remainder (block Gaussian elimination by congruence).

The key identity is exact for both signs:
```
(a_{j+1}−2s)^2−4 b_{j+1}²
 = (a_j−2s−2r_j)^2−4(s+r_j)^2
 = (a_j−2s)^2−4a_j r_j−4
 = (a_j−2s)^2−4b_j²−4.
```
Hence, by telescoping,
```
(a_j−2s)^2−4 b_j²=(z−2s)^2−4j−4.    (I)
```
There is no accumulated logarithmic drift. Identity (I) holds wherever preceding pivots are nonzero; our estimates below need only the positive-pivot regime.

## 4. Uniform edge inequalities with explicit constants

For all sufficiently large n (say n≥100), set z_+=2s+√(4n+200), z_−=2s+√(4n−200). Both are positive, and z_+>8. We prove
```
z_− ≤ λ_max(sD_n) ≤ λ_max(sA_{n,k}) < z_+
```
for every k. Thus bounds apply to both D_n and F_n^k with absolute constants. The middle inequality is principal-submatrix interlacing. No claim for excluded small n is needed.

Upper bound. If preceding pivots exceed 8 and |b_0|=1, then inductively |b_j|≤2 through the next step because 0≤r_j≤4/8=1/2 and |s+r_j|≤3/2. Suppose there is a first j≤n with a_j≤8. Since a_0=z_+>8, j≥1; the preceding pivot exceeds 8 and its decrement is at most 1. Thus 7<a_j≤8, |b_j|≤2. The left side of (I) is at most (8+2)^2=100. Its right side at z=z_+ is 4(n−j)+196≥196, a contradiction. Consequently all pivots through a_n exceed 8, with |b_j|≤2. The final remainder is a tridiagonal matrix on the k+1 junctions: interior diagonal a_n, endpoint diagonal (z_++a_n)/2, nearest off-diagonal −b_n. It is positive definite by strict diagonal dominance of a real symmetric matrix with positive diagonals. Every preceding pivot is positive, hence z_+I−sA_{n,k} is positive definite. This proves strict upper inequality.

Lower bound. Suppose z_−I−sD_n were positive definite. Schur elimination implies all its pivots a_0,...,a_{n−1} are positive. They are nonincreasing since r_j≥0. Throughout the initial stages with a_j>8, |b|≤2 as above. For a_j≤8 and j<n−1, positivity of a_{j+1}=a_j−2r_j implies r_j<a_j/2≤4, so |b_{j+1}|≤5. The monotonicity of positive pivots guarantees the bounds cover all j up to n−1, including the first threshold transition. Therefore |b_{n−1}|≤5 and the LHS of (I) at j=n−1 is at least −100. Its RHS at z=z_− is (4n−200)−4(n−1)−4=−200. Contradiction. Thus the matrix fails positive definiteness and the largest signed eigenvalue is at least z_−.

Taking square-root differences yields the stated expansion uniformly. For n≥100, √(4n±200)=2√n+O(n^−1/2), with absolute constants directly from the conjugate factor. In the original unsigned notation λ_min(A_{n,k})=−2√n+2+O(n^−1/2). The positive k=1 portion was already He's stronger error term; this is an all-k and both-sign enhancement of the Dec25 repository remainder only.

## 5. Bounded-log tails

Use the previously proved CDF convergence as an input, rather than claim a new limiting distribution theorem. It implies convergence of signed tail counts at each fixed threshold, since μ is continuous (He). Alternatively the same dyadic deletion estimates give convergence without any rate change.

For m≥p, F_m^k loses its vertices at multiples of 2^p (there are J+1 of them, J=k2^{m−p}) upon taking the principal submatrix; the remaining graph is exactly a disjoint union of J copies of D_p. Indeed every edge of scale ≥p has both deleted endpoints; any shorter dyadic edge lies wholly inside one cell, except that some endpoints were deleted. Each cell has 2^p−1 vertices and the original total is N=k2^m+1. For each sign s, interlacing bounds the number of eigenvalues >z between that of this submatrix and that number plus J+1.

Put Y=(z−2s)^2/4 for large z>0, p_−=floor(Y−50), p_+=ceil(Y+50)+1. Both exceed 100 eventually; all threshold square roots positive and z−2s>0. The upper inequality of §4 implies no eigenvalue of sD_{p_−} exceeds z, because 4p_−+200≤4Y. Thus all-chain signed tail mass in m-stage empirical law is at most (k2^{m−p_−}+1)/(k2^m+1), tending to 2^{-p_−} as m→∞ regardless of k. The lower inequality of §4 implies at least one eigenvalue of sD_{p_+} strictly exceeds z because 4p_+−200>4Y. Hence signed empirical tail at least k2^{m−p_+}/(k2^m+1), tending to 2^{-p_+}. Passing to μ gives
```
2^{-p_+} ≤ Pr(sX>z) ≤ 2^{-p_−}.
```
Since Y+51≤p_+<Y+52 and Y−51<p_−≤Y−50, one can take c=2^{−52}, C=2^{51} for all sufficiently large z, for both signs. This proves the bounded-log shifted Gaussian tails and the ratio statement. The constants are intentionally loose, and the argument establishes no exact asymptotic multiplicative limit.

## 6. Status

All original source questions handled by He or original Flanagan thesis remain prior; no new named solution. The present exact scalar invariant and positivity argument improve the repository's signed all-k edge error and derive a new bounded-log tail expansion that its leading-log theorem did not give. No finite-chain atom or exact oscillatory prefactor claim. Two independent nonauthor mathematical audits passed. External priority remains provisional.
