# Exact finite-round LOCC discrimination on qubit–qudit systems: a complete finite criterion and generic impossibility for n orthogonal states in 2×n

Research manuscript, January 2, 2027.

## Abstract

Xin and Duan's 2008 analysis of the local discrimination of orthogonal pure states on a qubit and qutrit left the three-state case without a complete analytic characterization. We obtain a necessary and sufficient criterion for perfect finite-round local operations and classical communication (LOCC) discrimination of **any finite orthogonal pure-state ensemble on C²⊗Cⁿ**, including all rank-degenerate effects and arbitrary local finite-dimensional instruments. The criterion reduces to convex membership in a compact real determinantal positive-semidefinite set on the qudit; at most n² first outcomes and two sequential classical messages suffice whenever finite-round perfect discrimination is possible. The criterion yields an exact semialgebraic decision problem and closedness of the set of perfectly finite-round distinguishable ensembles. More strongly, for every n≥3 and every k≥n up to 2n, almost every ordered orthonormal k-tuple on C²⊗Cⁿ admits **no** perfect finite-round LOCC discriminator. For k=n, a Zariski-open dense full-measure condition excludes even a nonzero qudit filter after which the qubit party could make a first informative orthogonality-preserving measurement. We prove this by exact cubic certificates in dimensions n=3,4,5, a cross-block invertibility identity, and a homogeneous polynomial lifting to all dimensions. The small certificates use only integer arithmetic modulo 101. This is not a claim about infinite-round LOCC or approximate discrimination with unbounded rounds.

## 1. Statement and model

Let Ψ=(ψ_1,...,ψ_k) be an ordered orthonormal k-tuple in C²_A⊗Cⁿ_B, 1≤k≤2n. A protocol uses one copy, local operations, finite-dimensional local ancillas initially in independent fixed states, and finite-round classical communication. Local instruments may have arbitrary finite outcome numbers; the proof also addresses instruments with countably many outcomes or standard measurable outcomes for which the conditional maps are well-defined. No shared extra entanglement, quantum communication or extra copies are allowed. Perfect discrimination requires the final label to be correct with probability one for every input state. We count the number of sequential messages exchanged between the two parties, not the local final measurement or an optional announcement of the answer.

We use the standard Hermitian Pauli matrices X,Y,Z and coordinates ordered by the qubit first, qudit second.

For E∈Herm(n), define the real linear map C_Ψ(E) by collecting the real and imaginary parts of

    ⟨ψ_i, (I₂⊗E)ψ_j⟩,       i<j.                                        (1)

There are p=k(k−1) real coordinates. In the same order define the real p×3 matrix M_Ψ(E) whose three columns are the real and imaginary parts of the corresponding quantities

    ⟨ψ_i, (σ_l⊗E)ψ_j⟩,       l=X,Y,Z,    i<j.                            (2)

All these expressions are linear in the real vector space Herm(n). The conventions are: pair order lexicographic, real part followed by imaginary part within each pair, column order X,Y,Z.

Theorem 1 (complete finite criterion). For every n,k, the following are equivalent.

(i) The orthonormal ensemble Ψ is perfectly distinguishable by a finite-round LOCC protocol.
(ii) There is a finite POVM (E_j)_j on the qudit with

    E_j≥0,   ∑ E_j=I_n,   C_Ψ(E_j)=0,   rank_R M_Ψ(E_j)≤2.              (3)

(iii) With the compact semialgebraic set

    K_Ψ={E∈Herm(n): E≥0, tr E=1, C_Ψ(E)=0, rank_R M_Ψ(E)≤2},             (4)

one has I_n/n∈conv(K_Ψ).

(iv) A perfect protocol exists with at most n² first effects on Bob's qudit, a single binary projective measurement on Alice's qubit conditioned on Bob's first message, and a local final discrimination measurement on Bob's side. At most two messages Bob→Alice→Bob suffice.

In particular, feasibility can be decided exactly by a finite formula over the real closed field, for rational or real-algebraic ensemble entries. The set of perfectly finite-round distinguishable normalized orthogonal ensembles is a closed semialgebraic subset of the complex Stiefel manifold (considered as a real algebraic manifold). This closedness concerns varying ensembles with **exact** finite-round discrimination, not closure of achievable error probabilities for a fixed ensemble under arbitrary-length protocols.

Theorem 2 (generic obstruction in all qudit dimensions). Fix n≥3 and n≤k≤2n. On the ordered orthonormal k-frame manifold V_k(C^{2n}), the perfectly finite-round LOCC distinguishable ensembles lie in the zero set of a nonzero real polynomial restricted to that manifold. They therefore form a closed measure-zero set with empty interior under the usual Haar-induced probability measure on the Stiefel manifold. For k=n we prove a stronger pointwise obstruction: outside that proper algebraic set,

    C_Ψ(E)=0 and rank M_Ψ(E)≤2    imply E=0                              (5)

even after complexifying the real-linear domain Herm(n). Thus there is no nonzero qudit filter capable of preparing an orthogonality-preserving branch on which a qubit projective measurement could finish discrimination. Genericity does not refer to an arbitrary ensemble of nonorthogonal states.

Together with Walgate et al.'s classical two-state theorem, Theorem 2 shows that almost every orthonormal triple in C²⊗C³ is not perfectly finite-round LOCC-distinguishable, while every orthonormal pair is. Xin–Duan's difficult triple case is here decided by a full finite criterion and a generic exact negative result. We do not assert that every orthogonal n-tuple is indistinguishable; orthogonal product ensembles supply familiar positive examples.

## 2. Reduction to the first informative qubit measurement

We give the reduction carefully because an arbitrary local instrument is not necessarily a projective measurement, and a preceding sequence may include singular qudit filters, adaptive classical choices or states eliminated on some branches.

For any two different labels that are still possible at a positive-probability node of a perfect discrimination protocol, the conditional states must remain orthogonal. Otherwise no later quantum operation, even a global measurement, can distinguish them perfectly. If a label has been eliminated its conditional vector is zero, and the same orthogonality equations hold automatically. We may refine local instruments into individual Kraus outcomes, retaining extra classical information. Refinement never destroys perfect distinguishability because future operations can ignore the refinement. For pure initial states, each refined branch therefore has conditional pure state vectors, possibly zero. Local ancillas and intermediate enlargements of local spaces are allowed.

If Alice's local accumulated map up to a node is a nonzero scalar times an isometry from her original two-dimensional input, her conditional action can be identified with the original qubit after this isometry. Call a local instrument at such a node informative if at least one of its refined outcome effects, pulled back to this original input through the accumulated isometry, is not a scalar multiple of I₂. Effects of prior noninformative instruments are scalar multiples of I₂, including zero; every nonzero preceding Alice outcome is a scalar times an isometry on the full original qubit. This latter statement follows from K*K=cI₂ with c>0, regardless of the dimension of K's output. Thus the property persists under composition until the first informative Alice instrument. There is no assumption about the actual support of a reduced conditional qubit state: the test is always made on the full original two-dimensional domain, so it also applies if Bob's preceding filter has reduced some label to a product or zero state.

Fix a nonzero branch immediately before the first informative Alice instrument. Up to a scalar Alice factor and isometry, Bob's accumulated linear operator K_B from the original qudit represents all previous Bob operations along that branch. Put E=K_B*K_B≥0. Intermediate Bob ancillas and dimensions do not change this expression. Orthogonality of the conditional state vectors before the instrument says precisely

    ⟨ψ_i,(I₂⊗E)ψ_j⟩=0   for i≠j,                                      (6)

so C_Ψ(E)=0. Choose any informative refined outcome of Alice's current instrument, with pulled-back effect F not proportional to I₂. A positive 2×2 Hermitian effect has a spectral decomposition

    F=λ_+ P+λ_-(I₂−P),    λ_+≠λ_-,

where P is a rank-one orthogonal projection; zero eigenvalues are permitted. Orthogonality after this outcome gives

    λ_+⟨ψ_i,(P⊗E)ψ_j⟩+
    λ_-⟨ψ_i,((I₂−P)⊗E)ψ_j⟩=0.

Combining with (6), each of the two terms without eigenvalue coefficients must separately vanish. The conclusion is valid even if one outcome has zero probability on all proposed labels: in that case the post-outcome vectors are zero, so the displayed equations still hold. Consequently Alice could instead perform the two-outcome projective measurement P,I₂−P on the isometrically identified original qubit, and afterwards the nonzero conditional vectors on Bob's side are orthogonal. Bob can then distinguish them locally. This is the elementary two-eigenvalue argument underlying Walgate–Hardy's theorem [1] about a qubit making the first nontrivial measurement; we explicitly reuse it after arbitrary qudit filtering.

Write the rank-one projection as P=(I₂+u·σ)/2 for a unit real Bloch vector u∈R³. Equations (6) and the projected orthogonality conditions are exactly

    C_Ψ(E)=0,             M_Ψ(E)u=0.                                   (7)

Conversely, if E≥0 satisfies C_Ψ(E)=0 and rank_R M_Ψ(E)≤2, the real kernel in R³ has a unit vector u. Bob's filter √E followed by Alice's projective measurement in that Bloch basis and Bob's local terminal discrimination succeeds on every orthogonal branch compatible with E. No inverse or full-rank assumption on E is needed.

For the necessity of a complete family (3), use the following compression of the protocol tree. Until the first informative Alice instrument, all refined Alice effects are scalar on her original qubit after transporting along the isometries. Its outcome probabilities are those scalars, independent of the label and of Bob's state conditional on the previous history. Bob may sample these outcomes as local classical randomness and simulate the classical control choices; the corresponding Alice isometries can be stored as classical descriptions and omitted as physical actions. Bob's own operations along the prefix are exactly his original conditional local instruments. Stop each branch at the node immediately before the first informative Alice instrument (if any), not merely at an informative outcome of that instrument. At a stopped node the accumulated qudit operator and the spectral argument above yield an E satisfying (7). The effect at a stopped node includes the nonnegative scalar weight from the simulated Alice outcomes. Multiplying E by that weight leaves (7) unchanged.

If a branch terminates without an informative Alice instrument, its terminal label can be correct only if at most one original hypothesis has nonzero probability on that branch. A terminal null branch on which all hypotheses have zero probability is also harmless. For every other label, (I⊗K_B)ψ_i=0 after the scalar Alice isometry is removed. Then C_Ψ(E)=0 and projected branch orthogonality holds for every Alice basis; thus (7) holds. Branches with E=0 may be omitted. If the original protocol lets Alice identify the answer without Bob's final message, retain the classical leaf label in the global branch description; it does not alter this argument.

All stopped nodes and terminal branches form an exhaustive frontier of the finite tree. Flatten the simulated Bob prefix as a single local instrument (possibly using local classical randomness and remembered histories). Its effects E_j sum to I_n by completeness of the original local instruments and the scalar probability sampling. This yields (3). It does not require Alice's first nontrivial operation to be rank one a priori, and does not assume no prior feedback messages. If no informative Alice measurement ever occurs, the entire finite protocol is just Bob's local discriminator with simulated independent scalar Alice randomness, a special case of the same frontier argument.

If arbitrary standard measurable-outcome instruments are permitted, the finite-dimensional completely positive instrument has a matrix density with respect to its scalar trace measure. One can refine the density into Kraus rays by spectral decomposition of its positive Choi matrix, with measurable selection (a spectral projection construction or finite measurable diagonalization suffices). Conditional orthogonality is necessary almost everywhere on branches where any label can occur, as the error is a nonnegative integrand and its integral is zero for each label. The same prefix construction then gives an effect-valued measure whose density, up to scalar trace, satisfies (7) almost everywhere; its normalizations lie in the compact set (4). Its normalized barycenter is I_n/n. The finite-dimensional convex hull of a compact set is compact, so this barycenter lies in the ordinary convex hull, not merely its closure. Countable outcomes are a special case. Null-outcome densities can be kept because all labels vanish there, and satisfy (7) automatically. No infinite-depth protocol is used.

Finally normalize each nonzero E_j by its trace. Condition (3) is equivalent to (iii) by taking the convex weights tr(E_j)/n. The affine space of trace-one Hermitian matrices has real dimension n²−1, so Carathéodory gives at most n² summands in the convex combination. Multiplying those summands by n times their weights gives an ordinary finite POVM of the same size with (3). Bob applies its square-root instrument and sends its index. Alice performs the corresponding binary projective measurement and sends the bit. Bob measures locally among the surviving orthogonal vectors. This proves (iv), hence all equivalences.

The polynomial feasibility formula can explicitly use n² effects E_j and n² unit vectors u_j∈R³, with

    E_j≥0, ∑ E_j=I_n, C_Ψ(E_j)=0, M_Ψ(E_j)u_j=0, |u_j|²=1.              (8)

Positive semidefiniteness is expressed by nonnegative principal minors; all the remaining real equations are polynomial in the ensemble coordinates and unknown matrices/vectors. Zero effects are allowed and have arbitrary unit u_j; they cover shorter protocols. Tarski–Seidenberg elimination gives the stated exact decision criterion for rational or real-algebraic input. More generally the set defined by (8) and projected to the input frame is semialgebraic. The set of E_j with sum identity is compact since 0≤E_j≤I, and the unit vectors form a compact set. If a sequence of perfectly distinguishable normalized orthogonal ensembles converges to another such ensemble, take a convergent subsequence of their finite witnesses in (8); continuity proves feasibility at the limit. This establishes the closedness assertion in Theorem 1. It makes no inference about a sequence of protocols whose discrimination errors tend to zero without ever being zero.

## 3. Polynomial certificates in finite dimension

We now specialize to k=n. Then p=n(n−1), the real dimension of Herm(n) is n² and the largest possible rank of C_Ψ is p, so its kernel has dimension at least n (it always includes I because Ψ is orthogonal). We construct a special witness for each n with rank exactly p and with no nonzero complexified kernel element having rank M≤2.

Fix the following ordered real basis of Herm(n):

    E_{00},...,E_{n-1,n-1},
    E_{ij}+E_{ji},  i(E_{ij}−E_{ji}) for i<j in lexicographic order.      (9)

It consists of n² independent Hermitian matrix units. For any normalized or unnormalized orthogonal frame, let C be the p×n² matrix of (1) in this basis. Let D_X,D_Y,D_Z be the p×n² matrices defining the respective columns in (2). Entries are real polynomials in the real and imaginary parts of the frame vectors. For complexification we simply allow the real coordinates in basis (9) to take complex values; this identifies the complexified domain with M_n(C). An algebraic rank test after this extension is stronger than the original real condition.

When C has full row rank p, select any invertible p×p column submatrix C_J, with complementary n columns C_F. If z∈Cⁿ are the complementary coordinate variables, then a polynomial-in-C basis map N_C(z) of the kernel has those coordinates equal to det(C_J) z, and the J coordinates

    −adj(C_J) C_F z.                                                     (10)

The map is injective and spans the kernel when det C_J≠0. This rescaled map avoids divisions for general input frames.

The matrix M(N_C(z)) of size p×3 has entries linear in z, each coefficient polynomial in the input frame. Its 3×3 minors F_s(z) are homogeneous cubics. The three-column rank condition is equivalent to simultaneous vanishing of all F_s. (For n≥3, p≥6, so there is no issue of an empty collection of triples of rows.) We call their span at degree three the cubic certificate space. If that space contains all degree-three monomials of some variables, the corresponding coordinate cubes lie in the ideal.

For n=3,4,5, the following explicit orthogonal frame columns, divided by 2, supply a base of the construction. Here i denotes the imaginary unit. The frames are written as lists of column vectors, with the first n entries giving the |0⟩ qubit component and the last n entries giving the |1⟩ qubit component.

n=3:

    ( i,−i,−1, 0, 0,−i)
    ( 0,−i, 1,−i,−1, 0)
    ( i, i, 1, 0, 0,−i)

n=4:

    (−i, i,−i, 0, 0, 0,−1, 0)
    (−1,−1, 1, 0, 0, 0, i, 0)
    ( 0, i, i,−i, 0, 1, 0, 0)
    ( 0, 0, 0,−i,−i,−1, 0,−i)

n=5:

    ( i, 0, 0, 0, 0, 0,−1, 1,−i, 0)
    ( 0,−1, 0,−1, 0, i, 0, 0, 0,−1)
    ( 0, 0,−1, 0, 1, 0,−1,−1, 0, 0)
    ( 0,−1, 0, i, 0,−i, 0, 0, 0,−i)
    (−1, 0,−i, 0,−i, 0, 0, 0,−1, 0)

Every column has exactly four nonzero unit entries, squared norm four, and their pairwise Gaussian-integer inner products vanish. These facts are checked in the accompanying exact verifier. Normalizing each by 2 multiplies all C and D rows by 1/4; scalar rank, kernel and the cubic spanning property are unchanged. Thus use of the unnormalized columns for the arithmetic is legitimate.

### 3.1. An explicit small-dimension certificate

For n=3, in basis (9) and pair order (1,2),(1,3),(2,3), the unnormalized columns give

    C = [ 0  1 -1 -1  0  1  1  0 -1
          0  0  0  0 -1 -1 -1  1  0
          1 -1  0  0  0  0  0  0 -2
          0  0  0  0  2 -2  0  0  0
          0 -1  1 -1  0  1  1  0 -1
          0  0  0  0  1  1  1  3  0 ].

The column pivot with 0-based indices (0,1,3,4,5,7) has determinant −32. Solve the linear equations with free coordinates x,y,z at columns (2,6,8). The resulting basis map is

    E_coord=(x+2z, x, x, y/2−z, −y/2, −y/2, y, 0, z)^T.

The corresponding Pauli matrix (2) is

    M(E) = [
    −x+2y−3z      −2x+y/2−z      y+2z
     y/2−3z        x−2y+3z       2y
     y             −2y           −2x
     2x+2z          0             0
    −x−y−z          y/2+z        y+2z
    −2x−y/2+z      −x−y−z        −2y
    ].

For example, taking the ten 3-row minors all containing row 0 (0-based row numbering), their ten-by-ten coefficient matrix in monomial order

    z³, yz², y²z, y³, xz², xyz, xy², x²z, x²y, x³

has determinant −90,634,715,136 by rational arithmetic (nonzero). Thus these minors span every homogeneous cubic in x,y,z. The independent accompanying integer verifier uses the reversed lexicographic variable-multiset order (x³,x²y,x²z,xy²,xyz,xz²,y³,y²z,yz²,z³) and obtains determinant residue 19 mod101 (the displayed determinant residue with the previous order is 82; the reversal has sign −1). In particular rank≤2 forces x³=y³=z³=0, even over C, and hence E=0. Neither result is based on numerical matrix rank.

### 3.2. Uniform finite-field checker for all three base frames

The exact certificate algorithm uses the displayed unnormalized Gaussian-integer columns. For each n it performs the following finite operations:

1. Verify their inner products are exactly 4 δ_{ij} in the Gaussian integers.
2. Construct C,D_X,D_Y,D_Z via (1),(2),(9) by Gaussian-integer multiplication and separate integer real/imaginary parts.
3. Reduce C modulo the prime 101 and use ordinary row reduction, leftmost available pivot in row order. The pivot column determinant is nonzero; choose a kernel basis by putting the free coordinates equal to the n independent variables and the pivot coordinates equal to the negatives of the corresponding reduced rows. Rationally this means solving with an invertible integer pivot determinant; its inverse modulo 101 exists.
4. Form M as linear forms in these variables modulo 101. Enumerate the 3-row minors in lexicographic order. Expand each via its six signed permutations and order the cubic monomials by lexicographic multisets of variable indices (i≤j≤l). Accumulate linearly independent coefficient rows until all cubic monomials are spanned. The square determinant is given below.

The exact verifier, supplied with this manuscript, uses only integer arithmetic and the above finite enumeration, including an independently reproducible modular Gaussian elimination. Its certificate results are:

| n | rank C | pivot minor det mod101 | number of cubic monomials | selected cubic coefficient det mod101 |
|---|---:|---:|---:|---:|
|3|6|69|10|19|
|4|12|37|20|9|
|5|20|80|35|75|

The pivot column indices for n=4 are (0,1,2,4,5,6,7,8,9,11,12,13) and for n=5 are (0,1,2,3,5,6,7,8,9,10,11,12,13,14,15,17,18,19,20,21). All row and column indices in these tables are 0-based. The selected cubic row triples are printed by the exact code (deterministic first-independent selection); the certificate does not depend on any floating-point computation, numerical sample, or CAS simplification. Since the relevant rational kernel denominators divide powers of the nonzero pivot determinant, the reduction mod101 is valid. The nonzero residue of the square cubic matrix proves its rational determinant nonzero. Hence each base frame has full cubic spanning over R and over C.

These certificates are finite arithmetic supporting a general theorem, not an enumeration of only small ambient dimensions: the next argument extends the conclusion algebraically to every n≥3.

## 4. Orthogonal block assembly and the no-filter polynomial for arbitrary n≥3

Every integer n≥3 is a sum of integers drawn from {3,4,5}: use blocks of size 3 and, according to the remainder, one block of size 4 or 5. Let B=Cⁿ be split into corresponding orthogonal standard coordinate subspaces B_a of dimensions n_a. In C²⊗B_a put the base orthonormal n_a-frame displayed above. The union of all frames is an orthonormal n-frame on C²⊗B. Order labels by blocks and then in their displayed order.

For a base block of size m, let A_m and B_m be the m×m matrices whose columns are the qubit-0 and qubit-1 components of its unnormalized frame vectors. Thus, in block a, the label i vector is |0⟩⊗A_{n_a}e_i+|1⟩⊗B_{n_a}e_i, up to normalization by 2.

For the orthogonality constraints C(E)=0 within blocks, the diagonal E_{aa} must belong to the corresponding base kernel. The additional cross constraints between any two different label blocks a,b take the form

    A_{n_a}* E_{ab} A_{n_b} + B_{n_a}* E_{ab} B_{n_b}=0.               (11)

This is a square complex-linear map on n_a×n_b matrices. Under column-major vectorization its matrix is

    A_{n_b}^T ⊗ A_{n_a}* + B_{n_b}^T ⊗ B_{n_a}*.                       (12)

The base certificate checks this matrix for all nine choices n_a,n_b∈{3,4,5}. To do this exactly in the Gaussian integers, use the ring homomorphism Z[i]→F_101 given by i↦10, valid because 10²≡−1 mod101. First take complex conjugates in the Gaussian integers where required by (12); then reduce the entries through this ring homomorphism. The nine determinants modulo 101, with row and column order 3,4,5, are

    [49 67  3
     56 62 24
     40 54  6].

All are nonzero, proving the complex matrices (12) are invertible.

We clarify the complexification in this block argument. On Herm(n), the zero real and imaginary parts of a pair expectation are equivalent to both ordered off-diagonal expectations vanishing: the reverse one is the conjugate of the first. The identities

    Re ⟨ψ_i,(I⊗E)ψ_j⟩ = (⟨ψ_i,(I⊗E)ψ_j⟩+⟨ψ_j,(I⊗E)ψ_i⟩)/2,
    Im ⟨ψ_i,(I⊗E)ψ_j⟩ = (⟨ψ_i,(I⊗E)ψ_j⟩−⟨ψ_j,(I⊗E)ψ_i⟩)/(2i)

hold on the real domain of Hermitian E; extending linearly to its complexification makes the right sides valid for arbitrary complex E, with the coefficients fixed by the actual frame. Thus C(E)=0 forces both ordered cross expectations zero even if the complexified E no longer satisfies E_{ba}=E_{ab}*. Equation (11) therefore holds in both directions; by (12) all off-diagonal matrix blocks vanish.

It follows that the complex kernel at the assembled frame is exactly the direct sum of the n_a-dimensional complexified base kernels, of dimension n. Hence C has full row rank n²−n=p. Choose coordinates z=(z^{(a)}) on the kernel by independent free coordinates of the base kernels. The within-label-block rows of M(E) depend only on the corresponding E_{aa} and agree with that base certificate. In these kernel coordinates their minors span all degree-three monomials in z^{(a)}. Consequently the homogeneous ideal I generated by all 3×3 minors of the full matrix M includes every cube z_i³ (indeed all cubics in any single block).

Let D=2n+1. Every monomial of total degree D in n variables has at least one exponent ≥3; otherwise its degree would be at most 2n. Thus that monomial is divisible by one of the coordinate cubes and belongs to I. Since all generators of I are homogeneous cubics, it follows that the entire space H_D of homogeneous polynomials of degree D is generated by multiplying the cubic minors by degree-(D−3) homogeneous polynomials. Explicitly, the linear map

    ⊕_{s} H_{D−3} → H_D,        (h_s)_s ↦ ∑_s h_s F_s                 (13)

is onto at the assembled frame. The coordinate-free statement of surjectivity is preserved by any invertible linear change of kernel variables. In particular it holds in the coordinates N_C(z) of (10) for any nonzero pivot determinant at the witness. Normalization of all state vectors by 2 changes only nonzero scales in these tests, not the ideal or the rank of (13) at this frame.

Now fix one such p-column pivot J for the assembled normalized witness in dimension n, and use the polynomial map (10) for arbitrary normalized orthogonal n-frames. With standard monomial bases the coefficient matrix of (13) has entries polynomial in the real and imaginary coordinates of the input frame, since the F_s are polynomial-in-frame cubic forms. At the assembled witness (13) is onto, so there exists a square minor of this coefficient matrix of size dim H_D with nonzero determinant. Fix one such minor Δ(Ψ) (the exact choice need not be enumerated in each n to establish existence). Let

    P_n(Ψ)=det C_J(Ψ) · Δ(Ψ).                                          (14)

This is a real polynomial (all test coefficients are real for Herm(n)), nonzero at the normalized assembled witness. For every frame with P_n≠0 the map N_C identifies the complex kernel of C with Cⁿ, and (13) is onto. If there were a nonzero complex z with all cubic minors F_s(z)=0, every degree-D homogeneous polynomial would then vanish at z. In particular z_i^D=0 for each coordinate, forcing z=0. This contradicts nonzero. Thus all such frames satisfy (5).

There is no requirement that coefficient matrices of the full cubic minors themselves have maximal rank for arbitrary large n. The higher-degree multiplication in (13) is the essential step allowing the blockwise certificates to glue. Its degree 2n+1 is explicit and valid in every dimension, and the polynomial minor existence is guaranteed by an actual witness; no generic transversality or dimension count is presupposed.

## 5. Full-measure genericity and extensions in ensemble size

The normalized ordered orthogonal n-frames form the complex Stiefel manifold V_n(C^{2n})=U(2n)/U(n), a connected smooth real-analytic manifold. All of its points are obtained by taking the first n columns of a unitary matrix. The polynomial P_n from (14) restricts to a real-analytic function on this connected manifold and is not identically zero since it is nonzero at our witness. The zero set of a nontrivial real-analytic function on a connected real-analytic manifold has empty interior and measure zero relative to its smooth volume measure. One standard proof uses local analytic charts, the identity theorem and induction on dimension with the first nonvanishing derivative and Fubini; equivalently apply the usual real-analytic zero-set theorem chart by chart. The Haar-induced Stiefel probability has smooth positive density, so the same measure-zero conclusion holds for Haar-random ordered orthogonal frames.

Thus outside the proper real-algebraic set P_n=0 every complexified test (5) has only the zero solution and in particular K_Ψ of (4) is empty. Theorem 1 gives impossibility of perfect finite-round LOCC distinction. This is stronger than showing that a proposed POVM cannot complete: every nonzero candidate qudit effect fails to allow a subsequent informative qubit measurement with the necessary projected orthogonality. It holds for n=3 exactly, including the historic unresolved three-state dimension of Xin–Duan.

For k>n, apply P_n to the first n columns (discarding the remaining labels). The resulting polynomial on V_k(C^{2n}) is still nonzero, because the assembled witness can be extended to an orthonormal k-frame by completing an orthonormal basis. A protocol perfectly distinguishing all k labels also perfectly distinguishes that subset of n labels. Consequently every distinguishable k-frame lies in the zero set of this pulled-back nonzero polynomial. V_k(C^{2n}) is connected and real analytic; its zero set has measure zero and empty interior by exactly the same argument. This proves Theorem 2. For k>n the stronger no-nonzero-filter statement also follows, since any E satisfying the full set of pair constraints and rank condition would satisfy the smaller subset's C,M conditions.

No result is asserted for k<n in dimensions n>3 beyond the complete exact finite decision criterion of Theorem 1. The n=2 orthogonal pure-state case is classical; we do not count it as new.

### 5.1. Exact threshold for absence of any nonzero Hermitian test matrix

The strong linear-algebraic no-filter conclusion (5) cannot hold below the range k≥n, even before complexification. This does not imply that a positive filter or a perfect LOCC protocol exists.

Lemma 1. For every orthogonal k-frame in C²⊗Cⁿ with k<n, there is a nonzero Hermitian matrix E (not necessarily positive) satisfying C_Ψ(E)=0 and M_Ψ(E)e_Z=0.

Proof. Let A,B be the n×k component matrices whose ith columns are the qudit components of ψ_i in the qubit basis |0⟩,|1⟩. Since k<n, choose nonzero x∈ker A* and y∈ker B*. The two Hermitian matrices

    E_+=xy*+yx*,         E_−= i(xy*−yx*)

cannot both vanish: their complex linear combination would imply xy*=0, contrary to x,y≠0. Choose a nonzero one. Then A*EA=0 because A*x=0 and x*A=0, and B*EB=0 because B*y=0 and y*B=0. Thus all off-diagonal expectations for I₂⊗E and Z⊗E vanish, proving the lemma. ∎

For k<n this nonzero test matrix need not be positive; in particular if ran A+ran B=Cⁿ then no nonzero positive E can satisfy both A*EA=B*EB=0. The lemma therefore gives no claim about perfect distinguishability or generic distinguishability below n. It does show that k=n is the exact onset of the generic obstruction excluding *every* nonzero Hermitian test matrix, and likewise excluding every nonzero complex test matrix. The stronger algebraic mechanism of Theorem 2 cannot be extended to a smaller ensemble size.

## 6. Scope and prior-art distinctions

Walgate and Hardy's 2002 work [1] characterizes local distinguishability when a qubit owner makes the first nontrivial measurement, including arbitrary dimension of the other party. The two-eigenvalue step in §2 is a direct adoption of this observation. Xin and Duan [2] analyzed 2⊗3 states and explicitly focused on the qutrit-first case; their §VI gives a class of three states requiring nonprojective measurements and a procedure using paired conditional orthogonal decompositions but states they cannot give an analytic characterization. We explicitly formalize arbitrary adaptive prefixes, include degenerate/null outcomes, derive the single determinantal PSD set and the bounded convex decomposition, then use the new exact cubic certificates and block assembly to establish the generic obstruction in all n≥3. The reduction itself is a natural consequence of the prior qubit-first theorem; we do not claim first discovery of the two-eigenvalue argument or deny that earlier authors had implicit feasibility procedures.

Chitambar, Duan and Hsieh's 2013/2014 work [3] establishes generic minimum-error suboptimality for three pure two-qubit ensembles (not necessarily orthogonal). Our result concerns perfect finite-round discrimination of **orthogonal** frames on a qubit and a qudit n≥3, using a different pointwise determinantal obstruction. The known two-qubit exact characterization is not claimed as new. The generic SLOCC/unambiguous-state-discrimination results in the literature do not imply this perfect finite-round obstruction: unambiguous outcomes with nonzero probability may exist, and our no-filter condition concerns an outcome after which an informative qubit projection leads to exact orthogonal conditional discrimination on the entire branch, not every form of unambiguous detection.

The recent independent no-first-ray and two-message theory for explicit triples of orthogonal maximally entangled states in equal dimensions is a different problem (both parties have d≥5, not a qubit party throughout). No statement about a general solution of the maximally entangled three-state Nathanson problem follows here.

Theorem 2 is an exact statement in the finite-round model, not a claim about closure of LOCC operations, infinite-depth protocols, asymptotic success approaching one, or a uniform minimum-error margin. The distinction matters: an approximate strategy can use increasingly weak local measurements and no exact orthogonality at intermediate steps. Nothing in the exact first-informative-operator reduction justifies collapsing those approximate strategies. The closedness in Theorem 1 only refers to the set of ensembles admitting exact finite-round discrimination.

## References

[1] J. Walgate and L. Hardy, *Nonlocality, Asymmetry, and Distinguishing Bipartite States*, Phys. Rev. Lett. 89, 147901 (2002), arXiv:quant-ph/0202034. Qubit-first nontrivial-measurement characterization. https://arxiv.org/abs/quant-ph/0202034

[2] Y. Xin and R. Duan, *Local distinguishability of orthogonal 2⊗3 pure states*, Phys. Rev. A 77, 012315 (2008), arXiv:0709.1651v2, §VI pp.8–9 and conclusion (explicit procedure and remaining analytic characterization). Actual HTML body read. https://arxiv.org/html/0709.1651v2

[3] E. Chitambar, R. Duan and M.-H. Hsieh, *When do Local Operations and Classical Communication Suffice for Two-Qubit State Discrimination?*, arXiv:1308.1737 / IEEE Trans. Info. Theory 60 (2014), 1549–1561. Generic minimum-error statement concerns three pure two-qubit ensembles; different from our orthogonal qubit–qudit generic theorem. https://arxiv.org/abs/1308.1737

[4] J. Walgate, A. Short, L. Hardy and V. Vedral, *Local distinguishability of multipartite orthogonal quantum states*, Phys. Rev. Lett. 85 (2000), 4972–4975.

[5] Standard mathematical facts: finite-dimensional Carathéodory convex hull theorem; Tarski–Seidenberg theorem over real closed fields; zero set of nontrivial real-analytic function on a connected analytic manifold has measure zero. No novelty claim for these imported classical tools.

## Exact verification and source scope

The separate Python checker uses Gaussian integer pairs and arithmetic only modulo 101 to verify the displayed three base frames, the complete row-rank and cubic-spanning certificates, and all nine cross-block determinants. It does not require NumPy, SymPy, an SDP solver, random sampling, or floating-point operations. The arithmetic output is PASS: n=3,4,5 scalar ranks 6,12,20; nonzero cubic determinants 19,9,75; cross determinants [[49,67,3],[56,62,24],[40,54,6]]. This finite exact checker is part of the proof evidence for the general symbolic lifting.

Preliminary source/current prior checks: actual Xin–Duan 0709.1651v2 §VI directly read, exact unresolved scope as above; direct current targeted generic orthogonal qubit–qutrit and all 2×n finite-round local discrimination queries show Xin–Duan, Walgate–Hardy, Chitambar–Duan–Hsieh two-qubit minimum-error and adjacent results only. Fresh live raw dataset verified WRS14,045/AIRR5,340 at 05:19 UTC broad Xin/Duan and qubit–qutrit LOCC/generic discrimination aliases returned zero. Fresh independent live prior scan at 06:00 UTC found WRS14,045 and AIRR5,353; broad exact aliases Xin–Duan, qubit–qudit/qutrit discrimination, generic LOCC and finite-round LOCC returned only WRS-P000231 tetrahedral separable discrimination and no matching AIRR records. Current direct prior scan found adjacent two-qubit minimum-error, asymptotic and locally irreducible triple results, not the present exact orthogonal-ensemble criterion or generic polynomial obstruction. Director's fresh full canonical own tree e959c5... showed no matching aliases. Prior specialist independently cold-reconstructed the 36,681B core and the final §5.1 Hermitian limitation (38,175B), and independently replayed all exact certificates PASS. Discovery specialist independently cold-reconstructed the entire 38,175B integrated version, including arbitrary scalar-isometry prefixes, Gram/cubic certificates and genericity. Both reported no mathematical gap. No peer review or external communication.


Independent director reconstruction of the full stated scope passed January 2, 2027; canonical repository gate e959c5eba2f4885c2d358b7b4e8542a799e583b1 checked before publication.
