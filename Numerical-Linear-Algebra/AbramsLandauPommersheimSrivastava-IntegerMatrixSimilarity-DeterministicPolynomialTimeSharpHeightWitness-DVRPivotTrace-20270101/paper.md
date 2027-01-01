# Deterministic polynomial-time construction of the uniformly small integer conjugating matrix

This is an algorithmic extension of the immediately preceding height theorem [1]. It preserves the exact upper bound n(2n^{3/2}H)^{2n−2} and does not require a splitting-field computation, approximate eigenvalues, or an eigenvalue-separation bound.

**Theorem.** There is a deterministic algorithm of bit complexity polynomial in n and log(2+H) which, given rationally similar integer matrices A,B of order n and height at most H, returns a nonsingular integer matrix S with AS=SB and

	 ||S||_{max}≤n(2n^{3/2}H)^{2n−2}.

With no similarity promise the same algorithm determines whether they are rationally similar, and outputs such an S exactly in the affirmative case. The fact that rational similarity can already be decided in polynomial time is classical; the extra conclusion here is the sharply bounded output from a polynomial-time method, with no large denominators in an intermediate Jordan basis inversion. No improvement to the best running-time exponent for rational canonical forms is asserted.

## 1. Obtaining nested valuation-minimal minors without exhaustive search

Let f(t) be a monic irreducible factor of the common characteristic polynomial and let K=Q[t]/(f(t)), writing θ for the residue of t. Work in this field, not a splitting field. For L=A or B^T consider M(z)=(θ+z)I−L with coefficients in K. At each complex embedding θ↦λ it becomes the matrix pencil of [1, §2]. Its Smith valuations over the discrete valuation ring K[[z]] equal those after extending the coefficient field to C, as follows either from preservation of nonvanishing coefficients or the determinantal ideal characterization of the valuations. Denote these values a_1≤⋯≤a_n and their sums b_r=a_1+⋯+a_r.

We obtain valuation-minimal minors for every size r in a nested fashion. Initially the row and column sets I_0,J_0 are empty, with determinant 1. At step r let D=M_{I_r,J_r}. For each row i outside I_r and column j outside J_r consider the polynomial

	 Δ_{ij}(z)=det [[D,M_{I_r,j}],[M_{i,J_r},M_{ij}]],

where the current rows and columns are ordered in their pivot selection order and the new row and column appended last. Whenever r<n, at least one candidate is nonzero: D is nonsingular over K((z)), and the full M(z) is nonsingular over that field, so its Schur complement is nonsingular. Choose a pair of minimum finite valuation ord Δ_{ij}, breaking ties by ordinary lexicographic order of (i,j). Append its row and column to the pivot lists. This takes at most n^3 bordered determinant comparisons in total.

**Lemma.** At every step r the selected determinant has valuation b_r, and the successive pivot valuation differences are exactly a_1,…,a_n.

Proof. For r=0 the minimum valuation entries of M are the first diagonal pivot candidates. More generally the current Schur complement entries are precisely Δ_{ij}/det D, by the bordered determinant identity. Subtracting ord det D does not change the minimizer of their valuations. Thus the procedure is complete pivoting by minimum valuation on the successive Schur complements over K((z)). At the beginning all entries lie in the valuation ring K[[z]]. If the chosen pivot p has the smallest valuation k among the remaining matrix entries, every ratio of a remaining entry to p lies in K[[z]], and the usual eliminations clearing its column and row are invertible elementary operations over that ring. A remaining Schur entry is an old entry minus a product of two entries divided by p. Both terms have valuation at least k, because both old entries in the product have valuation at least k. Therefore the new Schur complement lies in the same valuation ring and its entries have valuation at least k. Inductively the elementary operations produce diagonal pivots with nondecreasing valuations. Multiplication of each pivot by its inverse unit part makes these diagonal entries powers of z. Since determinantal ideals are invariant under the invertible row and column operations and the powers are nondecreasing, their valuations must equal a_1,…,a_n. On the other hand det of the r-selected original submatrix equals the product of the first r pivots, by the successive Schur determinant ratios, and has valuation b_r. This proves the lemma.

Thus for each chain length ℓ, take the selected row and column lists at r=#{i:a_i<ℓ}. These are exactly a valuation-minimal r-minor as required by [1, §2]. Its order need not be increasing; determinant signs depend on the chosen ordering but all bordered identities and free-coordinate independence remain valid. One may sort the selected lists before constructing the vectors if desired. The tie rules and zero tests are entirely in K, and preserved by every embedding of K into C.

The valuation lists for A and B^T over every irreducible f also give a similarity check: the positive valuations are the Jordan block lengths at every root of f, by [1, §2]. Rational matrices with identical characteristic polynomials and identical Jordan block lengths at all roots are rationally similar, by uniqueness of rational canonical form, or by the Galois-summed construction below. If a characteristic polynomial or a valuation list differs, similarity is impossible.

## 2. Exact polynomial bit complexity of the determinant comparisons

We give an explicit safe way to do the arithmetic without uncontrolled power-series truncations or rational-function growth.

For any pair of equally sized row and column lists I,J, of size r≤n, define the integer univariate polynomial

	 P_{I,J}(t)=det((t I_n−L)_{I,J}) ∈ Z[t],

of degree at most r. It can be computed exactly in time polynomial in n and log(2+H) by evaluating its determinant at each integer point t=0,1,…,r and interpolating. At these points the matrices have integer entries of modulus at most H+n. Their determinants and all intermediate fraction-free determinant minors have bit size O(n log(n(H+n))) by Hadamard's bound. Standard exact rational determinant algorithms are polynomial in these sizes. The integer-point interpolation system is a Vandermonde matrix of size r+1 with entries bounded by n^n, also with bit size polynomial in n; ordinary exact rational linear algebra thus recovers its uniquely determined coefficients in polynomial bit time. No polynomial factorization is needed for this subroutine. The same method computes any required r-minor or bordered minor and does not rely on a recursive coefficient representation of its Schur complement.

The coefficient of z^k in P_{I,J}(θ+z) is

	 ∑_{i≥k} [t^i]P_{I,J}(t) · binom(i,k) θ^{i−k}.            (1)

Here the pre-reduction coefficients have bit sizes polynomial in n and log(2+H): the coefficients of P themselves are bounded by (√n(H+1))^r by Hadamard and the Cauchy estimate on |t|=1, and binomial coefficients are at most 2^n. Reduce (1) by the monic polynomial f. Its degree is ≤n and each coefficient has bit size O(n log(nH)): f is a monic integer factor of the characteristic polynomial and each of its complex roots has modulus at most nH, so elementary symmetric functions give this bound. Polynomial long division of the degree≤n integer polynomial (1) by f has at most n elimination steps; at each step the bit size grows by at most the maximum coefficient bit size of f plus O(log n), because we multiply and add polynomially many integers. Thus the reduced remainder has all coefficients of bit size polynomial in n and log(2+H). It is the exact representative of the corresponding element of K in the basis 1,θ,…,θ^{deg f−1}. It is zero if and only if all these coefficients are zero.

Compute the valuation of each candidate bordered determinant by finding its first nonzero such coefficient (or using infinity if all are zero). This implements §1 without any denominator computations in K((z)). To compute the actual vectors v_j(z) of [1, equation (3)], use the coefficients of the already selected minor and each of its column replacements, then shift by b_r; polynomial divisibility ensures the omitted lower coefficients are exactly zero. All these are the same bounded minors as before and can be computed by the determinant-polynomial subroutine. The zero comparisons never require numerical approximations of θ.

Compute the characteristic polynomials of A,B by the same interpolation method. Their coefficients have polynomial bit size. When equal, factor their common monic integer polynomial deterministically over Q using the classical polynomial-time Lenstra–Lenstra–Lovász factorization theorem [2]. There are at most n irreducible factors. No explicit algebraic number root-isolation or construction of a compositum of the corresponding fields is needed.

## 3. Selecting the chains and recovering the integer result by field traces

The bottom-vector span tests from [1, §3] are performed exactly over K. One can do them via ordinary rational linear algebra without a bound on denominators of algebraic field inverses. For each candidate list of s column vectors in K^n, form its block representation as a linear map K^s→K^n over Q, using the power basis 1,θ,…,θ^{d−1}, d=deg f. Multiplication by an element g(θ) has columns equal to the coefficients of g(θ)θ^a mod f for a=0,…,d−1. Their coefficient bit sizes are polynomial as above, since products of two degree≤n polynomials followed by monic reduction cost at most 2n elimination steps. The block matrix has at most n² rows and n² columns. Test its rational rank with fraction-free Gaussian elimination. The given list is K-linearly independent if and only if this block map is Q-linearly injective, equivalently has rank sd. All these rank tests are polynomial-time with polynomial-size exact entries and do not alter any vector coefficients. After the exact tests, retain the chains in the descending order of lengths and ascending order of free columns as in [1]. Since every embedding of K is injective and preserves rank tests, the selected chains are consistent at all conjugate roots.

Pair the selected chains for A and B^T of the same length in K^n. Form the matrix T_f over K by summing their reverse-order outer products exactly as in [1, equation (7)] for the formal root θ. Each entry is an algebraic integer. Products of two polynomial representatives reduced mod f and addition of at most n terms again have polynomial bit size by the preceding estimates. For each entry compute its field trace Tr_{K/Q} by taking the ordinary trace of its d×d rational multiplication matrix in the power basis. This equals the sum over all complex embeddings of the entry, because f is separable in characteristic zero. Explicitly the multiplication matrix becomes diagonal after evaluation at the d distinct roots of f, using the invertible Vandermonde matrix. Thus its trace is exactly the sum of the d conjugate entries, an integer, with no root approximations and no splitting field.

Finally output

	 S=∑_{f irreducible factor} Tr_{K/Q}(T_f),

where the trace is entrywise. This is exactly the sum (7) of [1], with the only possible difference being the choice of valuation-minimal minors, which is allowed by that proof and still Galois-equivariant. In particular AS=SB, S is nonsingular, and every chain coefficient in each embedding obeys the same Cauchy–Hadamard bound K_height=(2n^{3/2}H)^{n−1}. There are n outer-product summands in all, counted over all complex roots and all chain lengths, so ||S||_{max}≤nK_height². The bit-size bound on the returned entries is O(n log(nH)); intermediate representations require only polynomially many bits. All loops (irreducible factors, pivot steps, bordered minors, chain coefficient calculations and rank tests) have cardinality polynomial in n, hence the entire deterministic algorithm has polynomial bit time.

This proves the theorem, including the affirmative-case output guarantee. Similarity can also be verified directly at the end by checking AS=SB, integrality and det S≠0. No claim of optimal polynomial runtime or numerical finite-precision stability is made.

## References and scope

[1] Companion, *Sharp two-parameter height order for integer conjugating matrices*, January 1, 2027, [immutable manuscript](https://github.com/blakestone-x/math/blob/41995b8f34dce4e462422a95c8d7c24ee1792220/Numerical-Linear-Algebra/AbramsLandauPommersheimSrivastava-IntegerMatrixSimilarity-SharpUniformTwoParameterHeight-AllJordanTypes-SP71-20270101/paper.pdf), §§2–4; exact valuation-minor chain basis and outer-product height upper bound. Its existence theorem is a prerequisite here; the new argument uses nested DVR pivots, exact bounded arithmetic, and field trace rather than splitting field computations.

[2] A. K. Lenstra, H. W. Lenstra Jr., L. Lovász, *Factoring polynomials with rational coefficients*, Mathematische Annalen 261 (1982), 515–534, DOI10.1007/BF01457454. Classical deterministic polynomial-time rational factorization, explicitly imported.

Existing polynomial-time rational canonical form and similarity algorithms are not claimed new; see M. Giesbrecht and A. Storjohann, *Computing rational forms of integer matrices*, J. Symbolic Computation 34(3) (2002), 157–172, DOI10.1006/jsco.2002.0554, and Dey–Kannan–Ryder–Srivastava ITCS 2023 as credited in [1]. The present theorem targets small integral output witnesses at the uniform sharp order of [1], rather than a new polynomial-time decidability classification or an optimized running-time exponent.



Independent cold proof audits of the complete 13,302-byte mathematical draft: prior and combinatorics reviewers both HARD, specifically nested DVR complete pivot and valuation preservation, polynomial exact coefficient and field rank costs, trace equivalence and unchanged height. Immutable companion link above is the only subsequent editorial addition. Root independently reconstructed the complete argument; current and raw algorithmic prior checks found no exact height-witness counterpart in the claimed scope.
