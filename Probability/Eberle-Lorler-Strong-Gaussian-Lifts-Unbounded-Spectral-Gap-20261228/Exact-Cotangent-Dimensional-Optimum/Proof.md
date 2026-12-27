# Exact optimal dimension-dependent rate ratio for real Gaussian second-order lifts

Internally audited companion to the [parent counterexample](../Proof.md). Replaces its O(n) ceiling by the exact optimal value, attained already for a fixed scalar base. Same named source program, not another count. Also characterizes the extremal lifted drift up to real orthogonal similarity and time scaling; no practical mixing-speed claim.

## 1. Exact result

Let a stable real n-dimensional OU diffusion have nonsingular invariant Gaussian law, with linear projection to a nontrivial Gaussian base and strong second-order lift in the exact Eberle–Lörler Definition1(ii) sense (n≥2). Then

    gap(Lhat) / sqrt(2 gap(L)) ≤ cot(π/(2n)).                    (1)

For every n≥2 equality is attained by the parent rank-one-noise lift of the SAME fixed scalar L=(1/2)(∂²−x∂), whose lifted gap is cot(π/(2n)). Thus the supremum over all such real Gaussian lifts is exactly this value, not just linear order. The supremal delayed/averaged contractivity rates (allow arbitrary finite delays/windows) give the same value; exact gap may not be a valid rate with finite delay in a Jordan case, so supremum, not maximum for strict exponential bounds.

Moreover if equality holds in (1), after whitening the invariant law the real lifted drift is necessarily orthogonally similar to g(S−I)(I+S)^−1 for g=gap(Lhat)>0 and forward shift S as in parent. In particular the noise covariance has rank one. For scalar base the attaining projection line is unique up to sign under this similarity. This is not a classification of all higher-dimensional projected subspaces attaining equality.

Source: Eberle–Lörler arXiv2402.05041v3 p15 Remark12(ii) lines1256–1265 asks rate-only inverse gap bound; exact fixed-base counterexample from parent proves dimension-independent answer negative while Theorem11 nonasymptotic lower stays true. Parent credits same-author Brigati–Lörler–Wang arXiv2412.10890 Example4.2 n=3 and Eberle–Lörler Example14 n=2, plus classical OU Hermite propagator. The present contribution is sharp dimensional ceiling and extremal drift for arbitrary REAL Gaussian strong linear-projection lifts. No claim for nonlinear, non-Gaussian, or weak nonstandard form extensions.

## 2. Classical exact skew-symmetric norm input, with self-contained derivation

For real skew-symmetric n×n K whose entries satisfy |K_ij|≤a, we have

    ||K||_2 ≤ a c_n,    c_n=cot(π/(2n)),                        (2)

and for a>0, equality forces |K_ij|=a for every i≠j (indeed switching-equivalent transitive skew tournament). This bound and equality for sign matrices are classical prior, not new here. Direct Grzesik–Král’–Lovász–Volec, *Cycles of a given length in tournaments*, arXiv2008.06577 latest PDF Lemma12 p17, lines1016–1027, already gives the exact maximal spectral radius over ALL real entries in [−1,1]. Direct Deng–Li–Shader–So, *On the Maximum Skew Spectral Radius and Minimum Skew Energy of Tournaments*, Linear Multilinear Algebra 66 (2018), DOI10.1080/03081087.2017.1357676, author PDF https://cfc.nankai.edu.cn/_upload/article/files/09/3a/890a6a5c4660ae2350ac183d2dfa/cb663bb2-4ff4-476f-8047-50514a7780a5.pdf Theorem2.3 p3 exact cotangent spectrum, Lemma2.4 p4 top Rayleigh vectors, §3 maximal tournament switching. Credit both. We give a short phase-order proof also yielding the entrywise equality condition.

Let J_n have +1 above diagonal, −1 below, zero diagonal. Eigenvalue equation J_n z=λz, subtract adjacent rows: λ(z_{j+1}−z_j)=−z_j−z_{j+1}. Since J_n is real skew and λ purely imaginary, λ+1≠0, and z_j=r^(j−1)z_1, r=(λ−1)/(λ+1). A nonzero eigenvector has z_1≠0. First row λ z_1=Σ_{j>1}z_j gives r^n=−1 (r≠1, use geometric sum). Conversely every nth root of −1 defines λ=(1+r)/(1−r) and a nonzero eigenvector, since the first row and all adjacent differences hold. Hence eigenvalues are i cot((2k+1)π/(2n)) for k=0,...,n−1, all distinct. Normality gives norm c_n, with extreme ±i c_n eigenvectors geometric with phases step ±π/n.

For any complex unit z, choose signs on individual nonzero z_j so their arguments are in [0,π), allowing zeros arbitrary, then permute in increasing phase. Transform K simultaneously by same real signed permutation, preserving |entries| bound and Rayleigh value. Now every Im(conjugate z_i z_j)≥0 for i<j. Consequently

    |−i z* K z| = |2Σ_{i<j} K_ij Im(conjugate z_i z_j)|
                ≤ 2a Σ_{i<j} Im(conjugate z_i z_j)
                = a |−i z* J_n z| ≤ a c_n.

Taking maximal Rayleigh of Hermitian −iK gives (2). If equality and a>0, transformed z must be an extreme Rayleigh eigenvector of −iJ_n, so it has no zeros and all phases distinct modulo π (geometric progression above). All pairwise imaginary magnitudes are then strictly positive. Equality in the sum inequality forces |K_ij|=a for every i≠j, all with compatible sign after chosen phase ordering. This is sufficient equality information below; no new skew-matrix extremal claim.

## 3. Sharp inverse-skew estimate via real Schur form

For arbitrary real invertible accretive B (B+B^T≥0) with g=min Re spec(B)>0, its inverse T0=B^-1 is accretive since

    T0+T0^T=B^-T (B+B^T) B^-1.

Each eigenvalue λ=a+ib of T0 is reciprocal of an eigenvalue of B, hence

    a/|λ|² ≥ g,    i.e. a≥g(a²+b²),
    0<a≤1/g,   |λ|≤1/g.                                     (3)

Put T0 into real orthogonal Schur form T, block-upper triangular with 1×1 real blocks and 2×2 real blocks for complex conjugate eigenvalues. We may impose equal diagonal entries a within each 2×2 block using an independent orthogonal rotation on that coordinate plane: diagonal difference is continuous in rotation angle and changes sign when the two basis vectors swap (π/2 rotation), so it vanishes for some angle. Block-upper structure unaffected. Since trace is 2a and eigenvalues a±ib with b≠0, off-diagonal product equals −b²<0; write the block as [[a,u],[-v,a]] with uv=b² (u,v same sign, may both negative).

Write H=(T+T^T)/2≥0 and K=(T−T^T)/2. Every H diagonal is an a from (3), so ≤1/g. Across different diagonal Schur blocks, lower entry is zero, thus skew entry magnitude equals |H_ij|≤√(H_ii H_jj)≤1/g by 2×2 principal minor. Within a 2×2 block, H's offdiag is (u−v)/2, so PSD gives |u−v|/2≤a. Its skew entry obeys

    |K_ij|²=(u+v)²/4=(u−v)²/4+uv ≤a²+b²≤1/g².

Thus ALL skew entries ≤1/g in the REAL orthogonal Schur basis. By (2), orthogonal invariance of norm yields

    ||(B^-1−B^-T)/2|| ≤ c_n/g.                                (4)

This does not assert a bound for arbitrary complex matrix skew-Hermitian parts with diagonal imaginary entries. Real structure essential to this exact form.

If w≠0 and (B+B^T)w=0, set v=B w. Then v^T T0 v=v^T w=w^T B w=0, so the PSD symmetric part of T0 annihilates v. Consequently w=T0 v=skew(T0)v. Equation (4) gives the sharp constrained lower bound

    ||B w|| ≥ (g/c_n)||w||,   w∈ker(B+B^T).                  (5)

Equivalently ||B^T w||≥(g/c_n)||w|| because on the kernel B^T w=−Bw.

Equality in (4) when n≥2 forces all K off-diagonal entries in real Schur basis to have modulus1/g, by (2). If there is a complex 2×2 block, its internal equality forces |λ|=1/g, then (3) forces a≥1/g, hence a=1/g,b=0, contradiction to nonreal eigenvalues. Thus all Schur blocks are 1×1. Every i has a j≠i; |H_ij|=1/g and H_ii,H_jj≤1/g force all diagonal a_i=1/g. Every pair of vectors in a Gram factorization of H attains Cauchy–Schwarz equality, so H rank one, H=(1/g) dd^T with each d_i=±1. Conjugate T by diagonal sign matrix with entries d_i. It becomes upper triangular with diag1/g, all upper entries2/g (since T_ij=2H_ij for i<j), all lower zero. This is exactly g^-1(I+S^T)(I−S^T)^−1. Its inverse B is g(I−S^T)(I+S^T)^−1. Reversing coordinate order sends S^T to S. Hence equality in (4) implies the claimed unique drift, and equality in (5) for any nonzero w implies equality in (4). Converse attained by parent.

## 4. Transfer to strong OU lifts and equality

Whiten stationary Gaussian coordinates and projected base as in parent. Then SDE drift A stable, Q=−(A+A^T) noise covariance≥0, base projection U with UU^T=I_m, m≥1. Exact first lift identity on linear functions gives UAU^T=0, hence Q U^T=0 by PSD. Exact second identity on arbitrary base form functions and strong domain equality identifies Gaussian collapse form (1/2)∫ ∇f^T UAA^T U^T ∇f dγ_m and its spectral gap δ²/2, where δ=min_{||a||=1}||A^T U^T a||>0. Parent proves via Hermite chaoses. Drift spectral rate g=min Re spec(−A)>0 equals full OU gap, and equals supremum of delayed/averaged exponential rates by finite-dimensional propagator norm and first-chaos eigenvalue bounds.

Take B=−A, w=U^T a, which has norm||a|| and lies in ker Q. Equation (5) bounds every ||A^T U^T a||≥(g/c_n)||a||. Thus δ≥g/c_n and (1) follows. For equality choose minimizing unit a, available finite dimension; equality in (5) then forces the extremal drift of §3. Parent exact scalar construction attains this after time scale c_n, with n-dimensional rank-one noise, and has no hidden base change.

For scalar projection, in the normalized extremal Schur coordinates T0=g^-1(I+S^T)(I−S^T)^−1, symmetric part rank one all-ones/g and skew J_n/g. Equality requires v=Bw in the top singular space of J_n and orthogonal to all-ones. Over reals that space has dimension two (real and imaginary parts of eigenvector geometric e^{ijπ/n}); its sum functional not identically zero (geometric sum 2/(1−e^{iπ/n})≠0). Thus intersection is a one-dimensional real line. Since B invertible, allowable scalar w is unique up to normalization sign. The parent sine-vector construction furnishes it explicitly in reversed coordinates. No higher-dimensional subspace classification asserted.

## 5. Prior/novelty boundary

Exact skew radius extremizers and spectrum are existing tournament matrix theory, cited precisely in §2; no new claim there. Standard real Schur, PSD minors, inverse congruence, Gaussian OU spectra are classical. Distinct proposed theorem is the real accretive inverse-skew bound expressed in terms of spectral half-plane g, its exact constrained-kernel equality and application to sharp finite-dimensional second-order lift gap including drift rigidity. Current indexed searches Eberle/Lörler + cotangent/optimal lift dimension, accretive inverse skew norm and source/prior registries locate original/follow-up and classical skew theorem but no exact lift-bound prior. Provisional; two independent internal cold audits passed. 