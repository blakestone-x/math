# Grinberg–Olver's mixed determinant factor is a staircase Schur determinant; complete geometric formula for the n-body factor

**Post-audit status (December 26, 2026):** Two independent cold mathematical/source audits passed: [prior-audit.md](prior-audit.md), [independent-audit.md](independent-audit.md). Pre-status text SHA-256 93c892aafe211f794d6a004d945c72bd2dd9697176eeefd431b85e490e74656c. Historical candidate wording below refers to the internal pre-audit version; mathematical audit completion is documented. Novelty and external review remain outstanding. See [priority review](priority-screen.md).

Candidate 26 December 2026, independent mathematical review and priority gate required. The source is D. Grinberg and P. J. Olver, *The n body matrix and its determinant*, SIAM J. Applied Algebra and Geometry 3 (2019), 67–86, DOI 10.1137/18M1175410, arXiv:1802.02900v4, https://arxiv.org/pdf/1802.02900v4. The source Theorem 4 Eq(14) proves divisibility but explicitly leaves the geometric mass-dependent factor σ unknown (physical page 6). Theorem10 Eq(43) (physical page15) likewise leaves its generalized nonsymmetric mixed factor Z_{S,T} unknown; §5 (physical page21) expressly asks direct geometric/algebraic, potentially representation-theoretic, formula for both. We give both in all dimensions, with no symmetry or nonsingularity assumption on the general matrices, by a symmetric-square determinant. The n-body specialization is an explicit determinant of mass-weighted squared subsimplex volumes. We also derive exact nullity at degenerate configurations. The original physical conjecture's precise source is W. Miller Jr, A.V. Turbiner and M.A. Escobar-Ruiz, *The quantum n-body problem in dimension d≥n−1: ground state*, J. Phys. A 51 (2018) 205201, DOI 10.1088/1751-8121/aabb10, arXiv:1709.01108, Conjecture 2 Eq(45) on physical pp20–21, https://arxiv.org/pdf/1709.01108; this conjectures the weighted-face-volume expression for F₂ after the determinant splitting. The earlier factorization and positivity results of the source and small-dimensional formulas of the Miller–Turbiner–Escobar-Ruiz paper [15] are prior, not new.

## 1. Main results

Let n≥2, d=n−1, q=n(n−1)/2, p=d(d−1)/2. For arbitrary n×n matrices S,T over any commutative ring, let C_S,C_T be the source's (n+1)×(n+1) matrices with upper left S,T, last column and row of ones, last entry zero. Let E=all two-element subsets of [n] and W=W_{S,T} with rows/columns E and entries, exactly the source Eq(42),

 W_{ij,kl}=(s_{jk}+s_{il}−s_{ik}−s_{jl})(t_{jk}+t_{il}−t_{ik}−t_{jl}).

Set D=[e₁−e_n,...,e_d−e_n] (n×d), U=D^T S D, V=D^T T D. Define c_j by the matrix pencil determinant

 det(V+t U)=∑_{j=0}^d c_j t^j,  c_j=0 outside 0≤j≤d.

**Theorem A (complete explicit mixed factor).** For all S,T, over every commutative ring,

 det W = (det C_S)(det C_T) Z,
 Z = det ( c_{d−2i+j} )_{1≤i,j≤d−1}.                         (A)

The size-zero determinant is 1. This explicitly gives the *polynomial quotient* in the source universal ring, even upon singular specializations; it is not a method of dividing two determinants that might vanish. When V is nonsingular and λ₁,...,λ_d are eigenvalues of V^{-1}U over an algebraic closure of characteristic zero,

 Z=(det V)^{d−1} ∏_{i<j}(λ_i+λ_j).                           (B)

The proof below establishes A integrally by polynomial identity, not solely in the field/nonsingular case.

For the physical n-body specialization, write α_i=1/m_i>0, points P_i in any Euclidean dimension, r_{ij}=||P_i−P_j||. Let V_k(I) be the k-dimensional Euclidean simplex volume of points P_i for a subset I of size k+1 (zero if affinely degenerate); V_0(I)=1. Define the following explicit mass-weighted volume polynomials, with empty product equal 1 and w_k=0 outside 0≤k≤d:

 w_k= Σ_{I⊆[n], |I|=k+1} (∏_{i∉I} α_i) (k!)² V_k(I)².        (C)

**Theorem B (complete geometric factor)** in precisely the source normalization Eq(14),

 σ^{(n)}(α,r)=(-1)^n 2^p det( w_{d−2i+j} )_{1≤i,j≤d−1}.        (D)

In particular w₀=e_{n−1}(α), w_d=(d!)² full simplex volume squared, and the source conjectured description by weighted subsimplex volumes holds in this direct all-n form. No division by σ, by a geometric volume or by a mass polynomial is required by D; valid also for singular configurations. The apparent volumes are polynomial squared Gram determinants, so the formula is algebraic in squared distances.

**Corollary (all degeneracy strata).** For positive masses, if the affine span of the P_i has dimension s (0≤s≤d), the actual n-body B matrix is positive semidefinite with exact nullity

 nullity B=(d−s)(d−s+1)/2.                                     (E)

A congruence description of its entire quadratic form is given below; it is not a claim that the displayed eigenvalues are the eigenvalues of B in ordinary untransformed edge coordinates.

## 2. Symmetric-square determinant proof

Work first over C. For an edge e={i,j} with i<j put u_e=e_i−e_j in C^d, with e_n interpreted as 0. Let Q_e=u_eu_e^T in the space Sym_d of symmetric d×d matrices. Its dimension is q. The q matrices Q_e form a unimodular basis relative to the standard basis consisting of E_ii and F_ij=E_ij+E_ji (i<j). Indeed Q_{in}=E_ii, Q_{ij}=E_ii+E_jj−F_ij. Ordering diagonal edges first and then the remaining edges gives a triangular coordinate change with entries ±1 on its diagonal, hence determinant ±1. The trace bilinear pairing tr(X^T Y) has Gram determinant 2^p in that standard basis (diagonal coordinates norm-square 1, off-diagonal coordinates norm-square 2); the determinant in the Q basis is also 2^p.

Because D u_e is the corresponding difference in C^n, formula (42) gives exactly W_{e,f}=(u_e^T U u_f)(u_e^T V u_f) with both minus signs cancelling. Define the linear map on Sym_d

 L(X)=U X V^T+V X U^T.

Its output is symmetric. For each e,f,

 tr(Q_e^T L(Q_f)) = 2 (u_e^T U u_f)(u_e^T V u_f)=2W_{e,f}.

Thus the matrix 2W is the trace Gram matrix multiplied by the operator matrix of L in the Q basis. Taking determinants gives

 det W=2^{p−q} det(L)=2^{-d} det(L).

This argument uses no symmetry of U or V.

When V is invertible, set A=V^{-1}U. Then L(X)=V(A X+ X A^T)V^T is the composition of M_A:X↦AX+XA^T and Cong_V:X↦VXV^T. The determinant of Cong_V on Sym_d is (det V)^{d+1}: this is immediate for diagonal V (the eigenvalues are v_i² on the diagonal basis and v_i v_j on the off-diagonal basis), and follows for all complex V by a dense set of diagonalizable matrices or triangularization and change of basis. For M_A, a similarity of A to B=P^{-1}AP corresponds to conjugating the operator on Sym_d by the invertible map X↦PXP^T. For diagonal A its eigenvalues are 2λ_i for E_ii and λ_i+λ_j for F_ij. By polynomial density (or triangularization), the same determinant formula holds for every A:

 det M_A = 2^d (det A) ∏_{i<j}(λ_i+λ_j).

Consequently det W=(det U)(det V)^d∏_{i<j}(λ_i+λ_j). The bordered determinant det C_S=−det U: subtract row n from each row i≤d and then column n from each column j≤d, leaving upper left U, zero entries in last row/column outside the lower 2×2 block, and lower block [[s_nn,1],[1,0]]. Expansion in the final row and column gives −det U without invertibility. Similarly det C_T=−det V. This proves B when det V≠0 (without requiring det U≠0) as the factor expression, and the desired quotient identity without any cancellation of a potentially zero det U.

For the polynomial formula A let δ=(d−1,d−2,...,1) be the staircase partition. Its conjugate partition is itself. The elementary-symmetric form of the Jacobi–Trudi identity gives

 det(e_{d−2i+j}(λ))_{i,j=1}^{d−1}=s_δ(λ)=∏_{i<j}(λ_i+λ_j),

where e₀=1 and e_j=0 outside 0≤j≤d. For completeness the second equality is the classical alternant expression for s_δ: its numerator has powers 2(d−i), so it is the Vandermonde determinant in λ_j²; the denominator is the Vandermonde in λ_j. Their quotient is the displayed product, extended to repeated λ by the polynomial identity. We use only classical symmetric-function identities here (e.g. I.G. Macdonald, *Symmetric Functions and Hall Polynomials*, 2nd ed., Ch.I §3). Since det(V+tU)=det V∏(1+tλ_i), each c_j=(det V)e_j(λ), including zero outside the valid indices. Multiplication of each of the d−1 rows by det V proves precisely A on det V≠0. Both the formula's RHS and det W are polynomials with integer coefficients in S,T. Equality on the dense complex open set det V≠0 (nonempty, choose T so V=I) proves their equality in Z[s_ij,t_ij]. This universal integer identity then specializes to every commutative ring, including characteristic 2, singular V and arbitrary nonsymmetric inputs. For n=1 the source determinants are both −1 and W is empty; the factor is 1 by convention, separate from A's d−1 dimension.

This is the representation-theoretic mechanism sought in §5: the linear map on a symmetric square, with its determinant splitting into diagonal and pair-sum eigenvalues, and the pair-sum product a staircase Schur polynomial of the relative pencil. In edge coordinates the factor is manifestly symmetric in S,T since interchanging them leaves W fixed and the universal integral polynomial determinant factors are nonzero. No novel claim is made for the classical congruence eigenvalue identities or staircase Schur identity in isolation.

## 3. Geometry and the elementary symmetric invariants

Let P be the Euclidean matrix of columns P_i−P_n for i≤d, G=P^T P, K=diag(α₁,...,α_d)+α_n 11^T. For the source Euclidean distance matrix R and diagonal inverse mass matrix A, the reduced matrices are U_R=−2G and V_A=K (polarization of squared distances; direct D^T A D). The determinant lemma gives det K=e_{n−1}(α)=M∏α_i, where M=∑ m_i. The Sherman–Morrison identity gives

 K^{-1}=diag(m₁,...,m_d)−(m_i m_j)_{i,j≤d}/M.

Thus Q=P K^{-1}P^T=∑_{i=1}^n m_i(P_i−P_cm)(P_i−P_cm)^T, where P_cm=∑ m_i P_i/M. The equality follows by translating P_n to 0 and expanding the centered covariance. Let λ_i≥0 be the d eigenvalues of K^{-1/2} G K^{-1/2}, including zeros. These are the nonzero eigenvalues of Q with additional zeros to length d; Sylvester's identity det(I+XY)=det(I+YX) implies equality of elementary symmetric invariants in any ambient dimension (pad zeros appropriately).

We now derive the weighted subsimplex identity rather than assume it:

 e_k(λ) = (1/M) ∑_{|I|=k+1} (∏_{i∈I} m_i)(k!)² V_k(I)².     (F)

For n points in Euclidean dimension a, let z=∑m_i P_i and S₀=∑m_i P_iP_i^T. For x≥0 form the block matrix

 H(x)=[[M,√x z^T],[√x z,I_a+x S₀]].

Schur complement of the positive scalar M gives det H(x)=M det(I_a+xQ). On the other hand this is the Gram matrix YY^T of columns [√m_i;√(xm_i)P_i] for all points i, together with a columns [0;e_j] of the standard Euclidean basis. Cauchy–Binet expands det H as the sum of squared maximal minors of Y. To get coefficient x^k select k+1 mass columns (subset I) and a−k standard columns (complement of a k-subset J of coordinates). Choices with zero mass columns give zero because top row is zero. Expanding along the standard columns, the remaining determinant is a (k+1)×(k+1) augmented coordinate matrix with first row ones and projected points in coordinate rows J, multiplied by x^{k/2}∏_{i∈I}√m_i. Its square is the squared determinant of the k projected difference vectors from any anchor in I. Summing over J gives the Gram determinant of those k differences by Cauchy–Binet, precisely (k!)² V_k(I)². Coefficient comparison proves F for 0≤k≤min(a,d). For k>a both quantities zero because the points are affinely dependent in dimension k; for k>d both vanish. This is also a proof allowing coincident points and any degeneracies. The underlying Cauchy–Binet/centered covariance identity is classical linear algebra; our use here yields the source's missing formula.

Multiplying F by det K=M∏α_i gives exactly w_k=(det K)e_k(λ), hence w₀=det K. In Theorem A specialize U=−2G,V=K: the pencil coefficient c_k=(-2)^k w_k. In every nonzero term of the (d−1)×(d−1) determinant (A), the sum of its selected coefficient indices is d(d−1)/2=p, independent of the permutation. Therefore Z_{R,A}=(-2)^p det(w_{d−2i+j}). The source identity (46) says σ^{(n)}=(-1)^{q+1}Z_{R,A}. Since q+p=d² and (-1)^{d²+1}=(-1)^n, we obtain D exactly, including its universal sign. Equivalently σ^{(n)}=(-1)^n 2^p (det K)^{d−1}∏_{i<j}(λ_i+λ_j). In the exact constants of Conjecture 2 of 1709.01108, det B=c_n(m)F₁F₂, F₁=V_d([n])² and c_n(m)=(∏_{k=1}^d 2^k(k!)²)M(∏α_i)². Thus our explicit remaining factor is F₂=det(w_{d−2i+j}) / ((∏α_i)∏_{k=1}^{d−1}(k!)²). The mass coefficients are positive constants times the polynomial, and F₂≥0 by eigenvalue product, with degree p in squared distances. This completes the geometry portion of their original Conjecture2; the determinant splitting and positivity were already Grinberg–Olver's achievement. This clarifies why the non-geometric factor has constant strict sign on nonsingular configurations, and also when it vanishes at degenerate points (it vanishes exactly when λ has at least two zero eigenvalues, i.e. s≤d−2, for d≥2; for d=1 product empty and it never vanishes).

For E, B^{(n)}=-W_{R,A}=2 W_{G,K} in reduced edge coordinates, where W_{G,K} uses entries (u_e^T G u_f)(u_e^T K u_f). For X=∑_e x_e Q_e the associated quadratic form of B equals 2 tr(X K X G), from expansion of the rank-one matrices. The invertible congruence T=K^{1/2}XK^{1/2} gives 2 tr(T² H), H=K^{-1/2} G K^{-1/2}. Diagonalize H by an orthogonal transformation. In Frobenius-orthonormal symmetric coordinates the form has coefficients 2λ_i on the diagonal basis and λ_i+λ_j on the normalized off-diagonal basis. Nonnegative λ_i give positive semidefiniteness. The zero coefficients are exactly the pairs of indices both among the d−s zeros, including diagonal, hence (d−s)(d−s+1)/2. The actual coordinate change is invertible, so rank/nullity transfer. It is not a claim of ordinary eigenvalue equality in the original Euclidean edge basis.

## 4. Relation to the later double Sylvester question and broader scope

Grinberg, *A double Sylvester determinant*, arXiv:1901.11109v3 (15 Apr 2026), https://arxiv.org/pdf/1901.11109v3, explicitly still asks in §4 Question4.1 for quotient formulas for general bordered products of minors; Example2.4 identifies the present all-ones-border k=2 result as a subcase of his Theorem2.2. Our A fully resolves the earlier explicit mixed factor problem but does **not** solve all arbitrary-minor-size cases of that later paper. A generic additional k=2, both-zero-bottom-right extension follows as follows: write each (n+1)×(n+1) A as [[S,u],[v^T,0]], with all u_i,v_i nonzero. Scale row i (i≤n) by u_i^{-1} and column j by v_j^{-1} to normalize the borders to ones, obtaining C_{S'}, S'=diag(u)^{-1}S diag(v)^{-1}. Likewise B→C_{T'}. Write P_A=∏_i u_i v_i and P_B analogously. Each row and column of double-minor matrix in k=2 is scaled by the two relevant row/column factors; each vertex participates in n−1 unordered pairs. Thus det W_original=(P_A P_B)^{n−1}det W_normalized; det A_original=P_A det C_{S'}, det B_original=P_B det C_{T'}. The universal *quotient* for k=2 is therefore

 Q=(P_A P_B)^{n−2} det(c'_{d−2i+j})

with c'_j the coefficients of the normalized reduced pencil. This is an explicit rational-expression formula with canonical polynomial cancellation, valid over a generic field. Over the universal polynomial ring the divisibility theorem of Grinberg2026 (Theorem2.2) guarantees that the rational expression equals a unique polynomial, by comparing on the nonzero-border open set. For a zero-border specialization compute that polynomial before specialization, or equivalently perturb every zero border entry by a formal parameter t and take the constant term after rational simplification. No claim of a denominator-free display analogous to A for arbitrary borders, Question4.1 for k≥3, or the one-nonzero-corner case. No claim concerning the separate general manifold geometry question of §5; the quadratic form description E is a precise algebraic clarification of degeneracy.

## 5. Verification, prior, and limits

Independent exact BigInt author tests (deterministic seed 123456, Bareiss determinants, coefficients from multilinearity over all column subsets): n=2..8, 140 arbitrary nonsymmetric integer S,T pairs including forced singular S/T, 96 nonzero determinants, every instance satisfies A. Further n=2..8, 84 integer configurations with positive integer inverse masses including affinely deficient ambient point dimensions, 60 nonzero det B, every instance satisfies formula D with weights independently calculated as sums of simplex Gram determinants. These are arithmetic checks, not a proof in lieu of Sections2–3. Exact script separately frozen.

Prior searches Dec26 2026 direct original v4 and author's bibliography (marks corrected Oct31), later v3 double Sylvester (Question4.1 still open as of Apr2026), exact arXiv ID and title, mixed factor/Schur/eigenvalues/volume queries, WRS/EvidencePress/Hexagon/TruReTuring indexed queries, and direct GitHub source ID searches of /math and lefttosolve2/open-math-agents did not return an exact earlier quotient solution. The 1901.11109 divisibility generalization explicitly credited. Important adjacent prior may be in the original paper's cited physical n-body work [15] (small-n symbolic volume formulas already acknowledged); further direct citation/source review and specialty archives still necessary before priority claim. Direct 1709.01108 Conjecture2 checked, appendix n2–4 arbitrary masses and n5–6 equal masses prior. The new candidate is the explicit all-n formula in arbitrary nonsymmetric input Eq43, representation-theoretic mechanism, and corresponding general volume identity Eq14 (plus rank defect). Do not claim novel elementary symmetric identities themselves, first historical resolution, peer review, or formal verification yet. No external communication.
