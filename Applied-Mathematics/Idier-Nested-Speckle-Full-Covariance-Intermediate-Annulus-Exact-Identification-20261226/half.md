# Sharp half-Hölder covariance stability for fixed finite diagonal-object imaging

**Status:** Independent internal mathematical audits passed. External expert review and priority remain provisional. Frozen pre-publication proof SHA256: `db994cd628106937812d93052805edbdd66a166fe0d4660f74d8c3375006f595`. Classical Ben-Tal–Teboulle weighted LS prior; covariance alone sharp, known mean can change the class. Geometry-dependent constants, not continuous uniform grids.

Internally mathematically audited companion, 2026-12-26. Primary Idier–Labouesse–Allain–Liu–Bourguignon–Sentenac, IEEE TCI 4 (2018),87–98, DOI 10.1109/TCI.2017.2771729, https://arxiv.org/pdf/1512.06260, §V.A–B Eq.15–16. Full-covariance identifiability main and sharp general positive-operator one-quarter stability companion assume nonnegative objects, spectral support nesting (in matrices, ker H⊆ker Q with Q=Γ_E^(1/2)). The general 1/4 sharpness witness allows arbitrary PSD object matrices. It does not belong to the original diagonal multiplication class. Here we prove that for **each fixed finite acquisition geometry and a diagonal nonnegative object**, a better uniform 1/2 exponent holds, sharp for covariance alone. In fact the same theorem applies to any fixed finitely generated cone of PSD object matrices. The constant is geometry-dependent, not uniform under grid refinement. The first-moment observation is ignored for this theorem; nonzero known-mean data may improve conditioning, and the matching lower bound is for covariance alone, not necessarily joint mean+covariance. No actual microscopy hardware or statistical sample claim.

Prior credit: Ben-Tal and Teboulle, “A geometric property of the least squares solution of linear equations,” Linear Algebra and its Applications 139 (1990), 165–170, DOI 10.1016/0024-3795(90)90395-S, https://www.sciencedirect.com/science/article/pii/002437959090395S, establishes the weighted least-squares convex combination of basic square subsystem solutions. The primary abstract explicitly names this result and weighted least-squares extension. Later weighted norm conditioning literature is distinct, e.g. SIAM J Matrix Anal Appl DOI10.1137/S0895479895284014 (1996) acknowledges uniform boundedness over positive diagonal weights as established. We reproduce the required classical weighted least-squares identity, including complex and singular active spans, for completeness, not as a novelty claim. The covariance stability application below follows by combining it with cross-block completion. Conventional exact source and stability searches found primary Idier et al. and variance-based successors, not this exact theorem, but priority remains provisional.

## 1. Statement

Let H be fixed finite real or complex observation matrix on input space ℋ=K^N (possibly rectangular), and Q≥0 fixed positive semidefinite N×N matrix. Assume ker H⊆ker Q. Write P=H^+H, the orthogonal projection onto ran H*, so P Q=Q P=Q. Let R_j=diag(r_{j,1},…,r_{j,N}) with all r_{j,i}≥0, for j=1,2. Define noiseless covariance Y_j=H R_j Q² R_j H*, deconvolved covariance C_j=H^+Y_j(H^+)*=P R_j Q² R_j P, and desired operator A_j=P R_j Q. Then there is a finite constant c(Q,H) such that, for all nonnegative diagonal R_j, even with unbounded entries,
    ||A_1−A_2|| ≤ c(Q,H) ||C_1−C_2||^(1/2).              (1)
All norms are operator norms. Consequently, for the finite fixed H, the corresponding estimate using raw covariance Y holds with prefactor c(Q,H)||H^+||. This is a deterministic exact finite-matrix perturbation estimate, not a statement that raw inverse noise constants are bounded over increasing grids, varying optical geometries, or the infinite-dimensional continuum.

If Q≠0, the exponent 1/2 cannot be increased, even when 0≤R_j≤I, for this fixed geometry using only covariance: take R_1=s I, R_2=0, 0<s≤1. Then A_1=s Q and C_1=s² Q² by PQ=Q; the ratio ||A_1−A_2||/||C_1−C_2||^α =s^(1−2α)||Q||^(1−2α) diverges as s↓0 for α>1/2. The same argument with raw Y holds because H Q≠0 when Q≠0 and ker H⊆ker Q. If Q=0, A=0 identically. This lower bound does not apply if a known nonzero mean adds first-order measurements capable of distinguishing the scaled objects.

## 2. Uniform factorization using weighted least squares (classical ingredient)

Put B=Q R Q, A*=Q R P for any such R. Let q_i=Qe_i, where e_i standard unit vector in input coordinates. Then
    B=Σ_i r_i q_i q_i*, A* y=Σ_i r_i q_i (Py)_i.
We claim there is a finite K_Q depending only on fixed Q such that
    A*=B T, ||T||≤K_Q                                   (2)
for every r_i≥0. No lower bound on r_i or nonzero spectrum of B.

More generally, consider any fixed finite vector list q_i in a finite-dimensional Hilbert space, scalar targets b_i, and nonnegative weights r_i. Write S=span{q_i:r_i>0}. If S={0}, B=0 and the weighted right hand side zero. Otherwise choose any orthonormal basis of S, so let X be the matrix whose rows are q_i* restricted to S for active indices r_i>0. Write b for corresponding vector of targets, W=diag(r_i) positive definite. X has full column rank m=dim S. Weighted least-squares unique solution in S is
    z=(X* W X)^−1 X* W b.
The classical determinantal identity writes it as
    z=Σ_I α_I X_I^−1 b_I,
    α_I= [ (∏_{i∈I}r_i)|det X_I|² ]/[ det(X* W X) ],   (3)
where I ranges over m-index subsets with X_I nonsingular. Cauchy–Binet gives denominator sum of numerators, hence convex combination. For a direct coordinate proof, replace column k of X* W X by X* W b; the resulting matrix equals X* W X^(k), where X^(k) is X with column k replaced by b. Cauchy–Binet expands its determinant as Σ_I (∏r_i) conjugate(det X_I) det X_I^(k), and Cramer's rule for the nonsingular square X_I gives the quotient coordinate (X_I^−1 b_I)_k. Singular I contribute zero because of conjugate(det X_I), so the formula holds over K=R or C. 

For any independent I in the fixed vector list, the map from span{q_i:i∈I} to K^I, z↦(q_i* z)_{i∈I}, is invertible, and its inverse norm is a fixed finite number independent of which orthonormal basis was chosen. Let K be the maximum of these inverse norms over all nonempty independent index subsets of the fixed list (if none, the whole vector list is zero, set K=0). In (3), each nonsingular X_I has row vectors spanning S, so its inverse norm ≤K. Since ||b_I||≤||b||, z satisfies ||z||≤K||b|| for arbitrary admissible weights and active spans. This is the relevant uniform weighted least-squares result including singular global B.

In our case b_i=(Py)_i, hence ||b||≤||y||. Take T=B^+ A*: the minimum-norm solution of B z=A* y equals the above unique vector in S (B positive definite on S and zero on S^⊥). Therefore (2) holds with K_Q=K, and this construction is linear in y for fixed R. Degenerate active subsets and q_i=0 are harmless. 

## 3. Half-Hölder estimate by a factorized square identity

This short argument works in arbitrary Hilbert spaces whenever (2) is given with a uniform common K. Put
    F_j=B_j², G_j=B_j A_j*=B_j² T_j=F_j T_j,
    ε=max(||F_1−F_2||,||G_1−G_2||).
Then exact algebra yields
    F_1(T_1−T_2)=(G_1−G_2)−(F_1−F_2)T_2,
whose norm is ≤(1+K)ε. For a unit y, set u=(T_1−T_2)y; ||u||≤2K. Since B_1 self-adjoint positive,
    ||B_1 u||²=⟨u,F_1 u⟩≤||u|| ||F_1 u||≤2K(1+K)ε.
Taking supremum over unit y,
    ||B_1(T_1−T_2)|| ≤ √(2K(1+K) ε).
The classical positive square-root estimate ||B_1−B_2||≤√||F_1−F_2||≤√ε (operator monotonicity and scalar spectral calculus) gives
    ||A_1*−A_2*||=||B_1 T_1−B_2 T_2||
      ≤ ||B_1(T_1−T_2)||+||(B_1−B_2)T_2||
      ≤ [√(2K(1+K))+K]√ε.                                (4)
No small-error condition, regularization parameter, upper norm bound on B_i, or invertibility needed; ε=0 implies exact recovery.

In the finite acquisition C=AA*, nesting PQ=QP=Q gives QCQ=B² and QC=BA*. Consequently
    ε≤max(||Q||²,||Q||) ||C_1−C_2||.
Combining (2) and (4) proves (1) with explicit c=[√(2K_Q(1+K_Q))+K_Q]√max(||Q||²,||Q||). For raw Y use C_1−C_2=H^+(Y_1−Y_2)(H^+)*, as stated. In a periodic discrete convolution with Q(s)>0 at each included speckle index, Fourier diagonalization recovers any identifiable object coefficient from an entry of A divided by fixed Q(s)/DFT factors; thus fixed-grid coefficient errors have the same exponent with geometry-dependent constants. No uniform bound is asserted near varying small spectral factors or deteriorating bases.

## 4. Finitely generated positive cone extension

Let R range in the fixed positive cone generated by finitely many PSD N×N matrices R^(1),…,R^(M): R=Σ_a r_a R^(a), r_a≥0. Each fixed R^(a) admits a fixed finite rank-one decomposition R^(a)=Σ_b u_(a,b) u_(a,b)*. Collect the finite list u_l and let weights w_l be the corresponding generator coefficients (repeated within each fixed generator). Then B=Σ_l w_l q_l q_l* with q_l=Q u_l, while A* y=Σ_l w_l q_l b_l(y), b_l(y)=u_l* P y. The b-map has norm bounded by the norm of a fixed finite analysis matrix. Apply the weighted LS lemma to the fixed q-list to obtain T=B^+ A* uniformly bounded in the nonnegative coefficients, now with K depending only on that list and fixed b-map. Equation (4) applies unchanged. This includes the diagonal cone and all other fixed finite positive dictionaries without assuming their generators commute. The exponent remains sharp for covariance alone whenever the cone contains any R0 with A0=P R0 Q≠0: scale R_1=s R0 against R_2=0. If all such A vanish, data target identically zero.

This extension explains the distinction with the general PSD cone (which is not finitely generated in matrix dimension≥2): the earlier general 1/4 sharp counterexample has a varying eigensystem and cannot be embedded into any fixed finite PSD dictionary. The proof here uses the fixed row geometry crucially, so does not assert 1/2 in the infinite-dimensional Fourier model or uniformly under arbitrary increasing finite dictionaries. Same Idier research group; not a separate named open problem.
