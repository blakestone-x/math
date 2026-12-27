# Exact norm classification for Hayajneh–Hayajneh–Kittaneh logarithmic Conjecture 2

Two independent cold mathematical and source audits passed on the exact frozen proof. Primary M. Hayajneh, S. Hayajneh, F. Kittaneh, On some classical trace inequalities and a new Hilbert–Schmidt norm inequality, Mathematical Inequalities & Applications 21 (2018) 1175–1183, DOI10.7153/mia-2018-21-81, direct https://files.ele-math.com/articles/mia-21-81.pdf printed p1177 Conjecture 2. It asks whether
  N(A^t B + B A^{1−t} log A) ≤ N(A^t (log A) B + B A^{1−t})        (C2)
for every t∈[1/2,1], every positive definite A with spectrum in [e^-1,1] ∪ [e,∞), every Hermitian B, and every unitarily invariant norm. Source Theorem 3 p1180 already proves Frobenius case. This is distinct from Conjecture 1 on mixed powers, already refuted by trureturing in the trace norm; that proof does not address logarithmic C2. The other trureturing Freewan–Hayajneh 2024 Conjecture 2 concerns weighted geometric means (different source DOI10.7153/mia-2024-27-15). Direct searches of exact DOI with Conjecture2, authors with logarithmic norm and counterexample, and specialty archive terms found no exact competing answer; prior provisional, no first priority certification or external acceptance. Same paper program as previous mixed-power classification, no separate named count unless director chooses source tracking.

## Theorem

Fix n≥2. A unitarily invariant matrix norm N on M_n(C) satisfies (C2) for every t∈[1/2,1] and all allowed A,B if and only if N is a positive scalar multiple of the Frobenius norm. Necessity holds even if A is restricted to the two eigenvalues e^-1 and 1 (one occurrence of e^-1, all others 1), B is real symmetric, and t is restricted to any right neighborhood of 1/2. More strongly, for any non-Frobenius UI norm and any δ>0 there is a strict reverse inequality at some t∈(1/2,min(1,1/2+δ)). In particular every Schatten p≠2, 1≤p≤∞, violates the conjecture. This theorem does not assert classification for every separately fixed t>1/2; t=1/2 yields equality for all norms since the two matrices are adjoints, with Hermitian B.

## Necessity

Write N(X)=φ(σ(X)) for the symmetric gauge φ, a Euclidean-Lipschitz norm on R^n, differentiable a.e. by Rademacher. Singular-value order arbitrary because φ is permutation invariant. Fix arbitrary positive X>w>0, arbitrary v∈R, and t>1/2. Use the same two-dimensional coordinate block
  A=diag(e^-1,1),   B=[[X/(y−x), v],[v,w]],
where x=e^-t, y=e^{-(1−t)}, hence y−x>0. Notice that B has finite real entries for each fixed t>1/2, with no source norm bound. As t decreases to 1/2 its first diagonal grows; this is permitted as universal quantified B, not a counterexample at exactly t=1/2 with a divergent matrix. Spectral constraint on A exact. The matrices in (C2) have these blocks:
  L_t(w)=[[-X,xv],[(1−y)v,w]],
  R_t(w)=[[X,(1−x)v],[yv,w]] .
This follows by logA=diag(−1,0): diagonal first left coefficient x−y cancels denominator to −X, right y−x to X; remaining diagonal w appears once on each. On extra coordinates choose A=1 and B diagonal with arbitrary positive spectator values, so both matrices there are identical spectators. For every t>1/2 (C2) asserts N(L_t⊕spectators)≤N(R_t⊕spectators).

Let t↓1/2 through any comparison range where that universal claim is assumed. Then x,y→r=e^-1/2∈(0,1), so both full matrix lists converge in norm, with selected blocks
  L(w)=[[-X,rv],[(1−r)v,w]],
  R(w)=[[X,(1−r)v],[rv,w]].
Therefore N(L(w)⊕spectators)≤N(R(w)⊕spectators), and the same holds with w replaced by −w. But taking transposes and multiplying rows and columns by independent signs interchanges the two block forms under this change. Explicitly D1=diag(−1,1), D2=diag(1,−1) give L(−w)=D1 R(w)^T D2 and R(−w)=D1 L(w)^T D2. Spectator coordinates unchanged using identity on them. All operations preserve singular values (transpose of real matrix and orthogonal left/right multipliers). Consequently the two inequalities force equality for all X>w>0 and all v and positive spectators.

To convert this equality into a norm classification, fix a differentiability point z of φ in the open positive orthant with pairwise distinct coordinates, arbitrary pair i,j ordered so X=z_i>w=z_j. Set remaining spectator values exactly z_l. The baseline at v=0 on the block has positive distinct singular values X,w. For small v put u=v²≥0 and c=r(1−r)>0. Both matrices have the same squared Frobenius sum of the block singular values,
  S(u)=X²+w²+[r²+(1−r)²]u.
Their determinants are −Xw−cu and Xw−cu respectively. For small u, the singular squares are positive, distinct and analytic in u near zero, as the roots of
  μ²−S(u) μ + D(u)=0,
with D_L(u)=(Xw+cu)² and D_R(u)=(Xw−cu)². At u=0 the roots X²,w² differ. Differentiate at zero: the difference of derivative sum is zero and difference of derivative products is D'_L−D'_R=4Xwc. If Δ denotes L−R, then
  Δ μ_i' = −4Xwc/(X²−w²),    Δ μ_j'=+4Xwc/(X²−w²).
Thus the difference of derivatives of ordinary positive singular values is
  Δ σ_i'=−2Xwc/[X(X²−w²)],
  Δ σ_j'=+2Xwc/[w(X²−w²)].
Spectators fixed. Distinctness ensures singular coordinates can be labelled by baseline z values for small u; φ is invariant to reordering. Differentiate the established equality in φ at u=0+ where φ differentiable at z. The result is
  φ_i(z)/X=φ_j(z)/w .
Since every pair arbitrary, ∇φ(z) is radial at every differentiability point with distinct positive coordinates. Those points have full Lebesgue measure. Euler identity from degree-one homogeneity yields ∇φ(z)=φ(z)z/||z||₂². The locally Lipschitz ratio φ(z)/||z||₂ has gradient zero a.e. on connected open positive orthant. It is constant there: weak gradient equals a.e. gradient by local Lipschitz absolute continuity on coordinate lines and Fubini, and mollification on compact interior balls gives constant smooth approximations; continuity then gives local constancy and connectedness global constancy. Continuity extends φ=c_0||·||₂ to nonnegative coordinate boundary, sign symmetry extends to all R^n, and c_0>0 since φ norm. Singular-value representation proves desired necessity.

Contraposition is strict and finite: for non-Frobenius φ some full-measure differentiability point and coordinate pair violates radial gradient identity, so for some sufficiently small fixed positive u the limiting norms at w or −w are strictly reversed. Continuity in t then gives a strict reversal for actual finite t sufficiently close to 1/2, with allowed A and finite B as specified. It does not rely on using singular or infinite entries in a witness. Same argument works in any right-neighborhood.

## Source sufficiency (prior)

Source Theorem3 already proves Frobenius norm case. To verify directly without external dependence, diagonalize A with eigenvalues a_i>0, ℓ_i=log a_i. For Hermitian B with |B_ij|² symmetric, the difference of right and left squared Frobenius norms in (C2) equals
  Σ_i (a_i^{2t}−a_i^{2(1−t)})(ℓ_i²−1) Σ_j |B_ij|²
  + Σ_i,j |B_ij|² (a_i^t a_j^{1−t}−a_j^t a_i^{1−t})(ℓ_i−ℓ_j).
First term nonnegative: if a_i∈[e^-1,1], then both factors nonpositive for t≥1/2, and if a_i≥e both nonnegative. Second term nonnegative termwise since a_i^t a_j^{1−t}−a_j^t a_i^{1−t} = a_i^{1−t} a_j^{1−t}(a_i^{2t−1}−a_j^{2t−1}), of same sign as log difference. This exact identity follows from expanding |a_i^t ℓ_i+a_j^{1−t}|²−|a_i^t+a_j^{1−t}ℓ_j|², grouping square terms by label and symmetrizing cross terms. Thus inequality all t on source domain. No novelty claim for this established direction.

## Explicit Schatten mechanism

For positive X>w, v≠0 small, the limiting L,R blocks have equal σ_i²+σ_j², but L's determinant magnitude larger than R's and hence its larger singular value strictly smaller (both nonzero); L's singular pair is more balanced. For 1≤p<2, sum of p-power singular values is strictly larger for the more balanced pair by strict concavity of x^(p/2) at fixed sum of singular squares; thus choose w>0 and t sufficiently close to 1/2 gives strict reverse inequality. For p>2, strict convexity of x^(p/2) means the less balanced R pair has larger Schatten p; change w to −w to swap limiting norms as above, yielding strict reverse for actual t close to 1/2. For p=∞, same sign reversal yields strict failure for largest singular value. Choose for example X=2,w=1,v=1/2, then u small enough (already determinant Xw−cu>0 since c≤1/4 and u=1/4); the roots distinct and positive since perturbation small or directly S>2|det|. For each p choose t sufficiently close to 1/2; not a uniform t independent of p near 2. In higher dimensions pad with zero spectator B to preserve the reverse inequality for Schatten norms (all A spectators equal 1), or use general gauge argument.

## Scope

Complete universal norm-family classification for source C2; distinguishes known Frobenius theorem and prior disproof of DIFFERENT C1. No fixed t>1/2 classification, no first-priority certification, no external peer review or formal verification. All examples are exact asymptotic existence with finite parameters and real symmetric B; A spectrum within printed interval including endpoints. No publications or external contact made.