# The price of fixed communication delays for symmetric positive definite iterations: sharp dimension law

Primary source: C. Ortiz Marrero and S. J. Young, §6 "Price of Asynchrony", in S. G. Aksoy et al., *Seven open problems in applied combinatorics*, J. Combin. 14(4) (2023), 559–601, DOI10.4310/JOC.2023.v14.n4.a8, arXiv:2303.11464v1, https://arxiv.org/pdf/2303.11464 , Open Problem6.1 (preprint printed p.32). The source asks whether the uniform-delay bound depends only on the synchronous spectral radius for arbitrary real matrices, with experiments including Gaussian symmetric and Wishart matrices. Both proposed unrestricted bounds are already refuted by the Lean-checked two-scalar-block example in TrureTuring, *Both proposed spectral-radius bounds for asynchronous iteration are false*, https://www.trureturing.org/research/aksoy-et-al-2023-asynchronous-iteration-spectral-radius-refutation/ . Credit this exact antecedent, no claim of first negative answer to unrestricted Q6.1. Classical asynchronous iteration stability/contraction conditions (Chazan–Miranker, 1969, DOI10.1016/0024-3795(69)90028-7, and subsequent varying-schedule work) concern modulus comparison and are also antecedents. We determine sharp fixed-delay behavior in the symmetric positive semidefinite/symmetric positive definite sector, including exact maximum at one remote delay and a sharp dimension-power coefficient at two or more possible remote delays. No result on typical random Wishart/GOE instances is claimed.

## 1. Setup and statement

Fix real numbers 0≤a<b<1. For a positive integer n, let M be any real symmetric n×n matrix with a I≤M≤b I in the Loewner order. In particular when a>0 this is a positive definite contraction with uniform condition number bound b/a. Partition its coordinates into ℓ nonempty blocks, and choose fixed integer delays δ_ij∈{1,...,k} for distinct blocks i,j and δ_ii=0. This is exactly the positive inter-node delay convention of the source. Symmetric delays are optional unless specified; in particular the lower examples have δ_ij=δ_ji. Using a separate time index t, the recurrence is
    x_i(t+1)=Σ_j M_ij x_j(t−δ_ji).
Its companion matrix on history x(t),...,x(t−k) is denoted M(δ). Extra histories have no effect on nonzero eigenvalues, so one can also use actual maximum delay.

Theorem A (one possible positive remote delay). Let k=1 and fix ℓ≥1 and any block sizes summing to n. Define
    d_ℓ=a+(b−a)/ℓ,
    q_ℓ=(d_ℓ+sqrt(d_ℓ²+4(b−d_ℓ)))/2.
Then every admissible M satisfies ρ(M(δ))≤q_ℓ<1, and equality is attainable for every choice of block sizes by a real symmetric M in the stated spectral interval with ρ(M)=b. For ℓ=1 the formula is q_1=b and there are no remote edges; all extra histories merely give zero eigenvalues. In particular for a=0 the least dimension-free bound is sqrt(b), approached as ℓ→∞; for a>0 the sharp uniform bound is the positive root of z²−a z−(b−a)=0.

Theorem B (two or more possible positive remote delays). For every k≥2 set R_n(a,b,k) to the maximum of ρ(M(δ)) over all block partitions of n coordinates, all indicated fixed delays, and all real symmetric M with aI≤M≤bI. Then
    lim_(n→∞) R_n(a,b,k)/n^(1/4)=sqrt(b−a)/2.
The same limit holds if we require ρ(M)=b. The proof uses the closed interval [a,b]; if a>0 every such M is already strictly positive definite. The same limit also holds if the partition is required to be into scalar blocks and the delays required symmetric. Thus any nondegenerate spectral interval [a,b] with even a>0 gives arbitrarily unstable delayed matrices of fixed norm b with only two possible remote delays. The limit is sharp also over all dimensions (not only a Hadamard subsequence). There is no dimension-independent bound for this class, even with arbitrary prescribed finite condition number b/a>1.

We do not assert these bounds when a negative eigenvalue of M is allowed, or when distinct blocks may also have zero-delay communication. If a=b, M=bI and the delayed radius is b for every partition and delay choice, a separate trivial degenerate case.

## 2. The exact characteristic equation

For d=0,...,k, let M_d have block entry M_ij if δ_ji=d and zero otherwise. The diagonal block projection is M_0=D, and Σ_d M_d=M. For a nonzero complex z, z is an eigenvalue of the history companion if and only if there is a nonzero v∈C^n with
    z v=Σ_(d=0)^k z^(−d) M_d v.                 (1)
Indeed the lower shift rows of the companion force successive history coordinates to be z^−1 times their predecessor, so the eigenvector must be (v,z^−1 v,...,z^−k v), with v nonzero. Its first row is precisely (1). Conversely (1) gives such an eigenvector. All spectral radius bounds below can ignore the zero eigenvalue if present.

## 3. Proof of Theorem A

With every remote delay equal to one, (1) becomes
    (z² I−zD−(M−D))v=0.
Normalize v to unit Euclidean norm and put m=v* M v and d=v* D v (conjugate transpose in the complex space). These are real numbers in [a,b] since each principal diagonal block of M has spectrum in [a,b]. Hence
    z²=d z+(m−d).                                (2)
The block structure gives the stronger inequalities
    m−a≤ℓ(d−a),    b−m≤ℓ(b−d).                  (3)
To see the first, let B=(M−aI)^(1/2), and split v into its ℓ vectors v_i supported on the blocks. Then m−a=||Σ_i Bv_i||²≤ℓ Σ_i ||Bv_i||²=ℓ(d−a), by Cauchy–Schwarz. Apply the same argument to (bI−M)^(1/2) for the second. This works for arbitrary complex v and arbitrary block sizes.

If z is nonreal, the two scalar roots of (2) are conjugates, so
    |z|²=d−m.
By the second inequality in (3),
    d−m≤(1−1/ℓ)(b−m)≤(1−1/ℓ)(b−a)=b−d_ℓ.
The positive root q_ℓ of q²=d_ℓ q+b−d_ℓ satisfies q_ℓ²≥b−d_ℓ, hence |z|≤q_ℓ.

If z is real, first show |z|<1. If z≥1, (2) gives z²=m+d(z−1)≤b+b(z−1)=b z, impossible. If z≤−1 then z²=m+d(z−1)≤b since d≥0, also impossible. Thus with r=|z|<1, equation (2) implies
    r²≤m−d(1−r).
The first inequality (3) yields d≥a+(m−a)/ℓ. Since 1−(1−r)/ℓ≥0, the right-hand side is bounded by its value at m=b after substituting this lower bound:
    r²≤b−[a+(b−a)/ℓ](1−r)=d_ℓ r+b−d_ℓ.
For r≥0 this quadratic inequality gives r≤q_ℓ. The polynomial r²−d_ℓr−(b−d_ℓ) is positive at r=1 (value 1−b>0) and its nonnegative root is q_ℓ<1. This also covers zero roots and ℓ=1.

For exact attainment take any real unit vector u with squared mass ||u_i||²=1/ℓ in each block (possible since nonempty). Set M=aI+(b−a)uu^T. Then M u=b u and D u=d_ℓ u, because the ith diagonal block is aI_i+(b−a)u_i u_i^T. Consequently the positive root q_ℓ satisfies (1) with v=u; the upper bound shows equality. For a=0 the q_ℓ tend to sqrt(b); for a>0 they tend to the claimed positive root since d_ℓ→a. They are bounded above by that limit: for 0<r<1, the defining right side b−d_ℓ(1−r) decreases with d_ℓ≥a, so q_ℓ≤q_infty. This proves the full assertion.

## 4. Upper bound in Theorem B

Put c=(a+b)/2 and h=(b−a)/2>0. The real symmetric B=M−cI has operator norm at most h, hence Frobenius norm at most h sqrt(n). Let O=M−D denote the off-diagonal-block part of M. This is B minus its diagonal block projection D_B. Thus
    ||O||_F≤h sqrt(n),    ||O||≤||B||+||D_B||≤2h;
the block compression D_B has norm≤h, and dropping entries cannot increase the Frobenius norm.

The delay-one matrix M_1 is a mask of O, retaining precisely the blocks with delay one. There is a scalar entrywise sign matrix S with entries ±1 (constant on each block) such that
    M_1=(O+S⊙O)/2.
Indeed use +1 on delay-one blocks and −1 elsewhere; values in zero diagonal blocks do not matter. The entrywise product S⊙O has the same Frobenius norm as O. Therefore
    ||M_1||≤h+(h/2)sqrt(n).                       (4)
The remaining matrices have disjoint entry support, each entry inherited from O. For any complex z with r=|z|≥1, each entry of Σ_(d≥2) z^−d M_d has modulus at most r^−2 times the absolute value of the corresponding entry of O, and so
    ||Σ_(d≥2) z^−d M_d||≤h sqrt(n)/r²             (5)
by the Frobenius bound. This uses fixed delays but no symmetry assumption on them or on M_d. In (1), ||D||≤b. Taking norms, then multiplying by r, gives for every nonzero eigenvalue of modulus r≥1,
    r≤b+[h+(h/2)sqrt(n)]/r+h sqrt(n)/r²,
    r²≤b r+h+(h/2)sqrt(n)+h sqrt(n)/r.             (6)
In particular r=O(n^(1/4)) uniformly in partitions and delays: using r≥1 gives r²≤b r+h+(3h/2)sqrt(n), and the positive quadratic root bounds r. If r/n^(1/4) has a subsequence bounded below by any fixed η>0, then r→∞ on that subsequence and dividing (6) by sqrt(n) gives
    limsup r²/sqrt(n)≤h/2.
Subsequences with normalized modulus tending to zero trivially satisfy the same bound, and all r<1 give zero asymptotic normalization. Taking the worst admissible radii yields limsup R_n/n^(1/4)≤sqrt(h/2)=sqrt(b−a)/2. For fixed n and k there are only finitely many partitions and delay arrays, while the M spectral interval is compact and the history companion has continuous spectral radius, so the stated maximum exists.

## 5. All-dimensional sharp lower bound with symmetric Hadamard masks

A symmetric Hadamard matrix of order N is a symmetric real matrix H_N with entries ±1 and H_N²=N I. We need such orders N approaching each n from above with N/n→1, not an assumed all-orders Hadamard conjecture. The two explicit symmetric orders 2 and 12 suffice under tensor products.

Order 2 is H_2=[[1,1],[1,−1]]. For order 12, construct a symmetric conference matrix C of order 6 indexed by ∞ and F_5. Let C_∞∞=0, C_∞x=C_x∞=1 for x∈F_5, and C_xy=χ(x−y), where χ is the quadratic character of F_5 with χ(0)=0. Since χ(−1)=1, C is symmetric. Its squared diagonal entries are 5; the ∞,x off-diagonal entries of C² vanish because Σχ=0. For x≠y finite the corresponding entry is 1+Σ_(z∈F_5)χ(x−z)χ(z−y)=0: under an affine change sending x,y to 0,1 the character factors are unchanged in product because the scaling is squared, and the three nonzero terms at z=2,3,4 sum −1 (−1,+1,−1). Hence C²=5I. The block matrix
    H_12 = [[C+I, C−I],[C−I, −C−I]]
is symmetric with entries ±1 and square 12I; the off-diagonal block in its square vanishes because C+I commutes with C−I, and its diagonal block is (C+I)²+(C−I)²=2(C²+I).

Thus symmetric Hadamard matrices exist of every order N=2^p 12^q for nonnegative integers p,q by tensor products. The irrational number log(12)/log(2) has dense rotation orbit modulo one (standard elementary irrational-rotation density). For any ε>0 there is a finite set of nonnegative integers q whose residues q log(12) mod log(2) form an ε-net in the oriented circle of circumference log(2), in the sense that every residue has one of these residues weakly ahead of it by at most ε. This follows by density and compactness, or by choosing a finite mesh with errors smaller than ε/3. For sufficiently large n, choose one of these q and an integer p≥0 such that
    0≤p log(2)+q log(12)−log n≤ε,
by selecting the appropriate period; nonnegativity of p holds once log n exceeds the finite maximum of q log(12) plus a period. Therefore the least available integer order N≥n satisfies N/n→1 as n→∞. We use this only as an elementary dense-order construction; no novelty claimed for Hadamard tensor products or conference matrices.

For each n choose such an N=N(n) and a symmetric H_N. Let H' be its principal n×n submatrix. Then ||H'||≤sqrt(N) by compression. Set
    M=cI+(h/sqrt(N)) H',  c=(a+b)/2, h=(b−a)/2.
So M is real symmetric with aI≤M≤bI. Its synchronous spectral radius is exactly b for all sufficiently large n (one could already get the lower bound without equality): H_N has eigenvalues ±sqrt(N), and both multiplicities are ≥(N−sqrt(N))/2, since |trace H_N|≤N bounds their difference by sqrt(N). The n-dimensional coordinate subspace intersects each eigenspace nontrivially for all sufficiently large n because n/N→1. Such an intersection vector is an eigenvector of the compression H' with the same eigenvalue. Therefore M attains both endpoints a,b and is strictly positive definite whenever a>0.

Take scalar blocks and choose symmetric delays δ_ji=1 when M_ij>0 and δ_ji=2 when M_ij<0 for i≠j; no off-diagonal entry vanishes because h>0. Let D=diag M and M_+, M_- be its off-diagonal positive and negative masks (their sum is O). These correspond to M_1,M_2. Evaluating (1) at a real negative z=−r (r>0), the equation is exactly
    r v=A(r) v,   A(r)=−D+M_+/r−M_-/r².           (7)
This is a real symmetric matrix with nonnegative off-diagonal entries. Its largest eigenvalue λ_max(A(r)) is continuous in r>0. Let P denote the number of ordered pairs i≠j with H'_{ij}=+1. Since the off-diagonal signs are ±1,
    2P−n(n−1)=1^T H'1−trace H'.
The operator norm bound gives |1^T H'1|≤n sqrt(N), and the trace bound is n. Hence
    P/n≥(n−1−sqrt(N)−1)/2 = n/2−O(sqrt(N)).
Since N/n→1, the Rayleigh quotient of A(r) on the unit vector 1/sqrt(n), dropping the nonnegative contribution from −M_-/r², gives
    λ_max(A(r))≥−b + h P/(n sqrt(N) r)
                    ≥−b + ((h/2+o(1))sqrt(n))/r. (8)
Fix 0<ε<1 and put r_n=(1−ε)sqrt(h/2) n^(1/4). By (8),
    λ_max(A(r_n))−r_n
      ≥ ((1−ε)^−1−(1−ε)+o(1)) sqrt(h/2)n^(1/4)−b>0
for sufficiently large n. As r→∞, A(r)→−D and λ_max(A(r))−r→−∞. The intermediate value theorem thus provides t_n≥r_n with λ_max(A(t_n))=t_n. Taking a corresponding nonzero eigenvector in (7) and using the exact history eigenvector criterion (1) proves that −t_n is a genuine delayed companion eigenvalue. Therefore R_n≥t_n≥(1−ε)sqrt(h/2)n^(1/4) for all sufficiently large n. Send ε↓0 and combine with (6); this proves the full limit with sharp coefficient sqrt(b−a)/2. Since these examples use reciprocal fixed delays taking only 1 or 2 and scalar blocks, they prove the stronger restricted lower claim. The upper bound already applied to them, so their restricted worst-case limits are also exact.

## 6. Scope and preliminary priority

Direct actual primary arXiv2303.11464v1 §6 pp31–32 and its experiments p33 onward checked. In the notation [k] the source allows positive inter-node delays and zero diagonal, exactly as here (the Trure formalization also uses positive delays). Trure exact current unrestricted counterexample with M=(1/2)I+(5/4)N where N=[[1,1],[-1,-1]] and fixed remote delay1 is nonnormal; both unrestricted claims already false. Our work is specifically the stable symmetric positive semidefinite sector and its exact k1 and k≥2 extremal behavior. The positive lower family is highly structured and is not a statement about random GOE or Wishart ensembles, which only motivate the source. Classical Chazan–Miranker varying-schedule work also requires care; it is not this fixed all-block update/delay criterion.

Targeted current/historical searches of Ortiz Marrero–Young Price of Asynchrony, symmetric PSD fixed delay spectral radius, Hadamard delays and sharp dimension-growth surfaced Trure general negative and classical modulus/varying-schedule conditions, not this sharp SPD result. Raw WRS14,045/AIRR5,021 exact source ID and asynchrony/Ortiz Marrero strings zero. Own source2303.11464 has a distinct coordinated Kay–Bennink Section2 lane; exact asynchrony/Ortiz Marrero and asynchronous-iteration searches return no matching packet. Preliminary scope only pending independent priority review. No outreach or upload.
