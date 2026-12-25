# Both restricted invertible and special-linear intertwining theories are in deterministic polynomial time

Private candidate v2, edge-case clarification and simpler equivalent sign test, December 25, 2026. Requires independent mathematical and prior-art audit. Exact questions from Markus Bläser, Sagnik Dutta and Samuel Okyay, The Complexity of Bisimilarity and Model Checking in Finitary Diagrams (ICALP 2026), arXiv:2606.16744, DOI10.4230/LIPIcs.ICALP.2026.166, §9. They give an RP algorithm for arbitrary affine-linear constraints on invertible matrices and prove the corresponding generalized determinant-one problem existential-real complete, leaving the two restricted intertwining variants open. We give deterministic polynomial-time algorithms for both restricted questions. The ordinary invertible result is a direct application of an older deterministic simultaneous-similarity theorem of Chistov–Ivanyos–Karpinski (ISSAC 1997); no new module-isomorphism primitive is claimed. The determinant-one result follows by computing the image of the determinant characters of a finite-dimensional rational endomorphism algebra after real scalar extension. It does not extend to arbitrary affine-linear constraints, whose feasible invertible locus need not be a torsor for this endomorphism algebra.

## 1. Statements and exact input model

Let the input be rational matrices in equations of the form
    
    A_e X_i = X_j B_e,
    
where each unknown X_i is square of prescribed size n_i, each A_e,B_e is a rational n_j-by-n_i matrix of matching size, and every X_i must be invertible over the reals (ETIM), respectively have determinant exactly 1 over the reals (ETSLM). Any finite number of equations, repeated pairs, and i=j are allowed. We use the conventional explicitly listed rational matrix input and binary rational bit complexity. Variables of size zero have empty determinant 1: for arbitrary prescribed targets reject if any such target is not 1, and otherwise remove these variables and their vacuous equations. Any remaining positive-dimensional variable not appearing in a nonvacuous constraint can be removed, assigning identity in ETIM or diag(delta_i,1,...,1) for determinant target delta_i (identity for delta_i=1). For remaining variables the total dimension is polynomially bounded by the explicit input length. This is the restricted source theory, not genETIM or genETSLM after lifting to arbitrary linear equalities in entries.

**Theorem 1.** ETIM_R belongs to deterministic P. Moreover, if a real invertible solution exists, an invertible rational solution of polynomial bit length can be computed deterministically in polynomial time.

**Theorem 2.** ETSLM_R belongs to deterministic P. More generally, given any nonzero rational targets delta_i, it can be decided in deterministic polynomial time whether there is a tuple of real intertwiners with det X_i=delta_i for every i. The decision algorithm need not output a rational solution: determinant restrictions can require algebraic irrational scalings. No polynomial-size explicit representation of every real solution is asserted.

Thus the hardness question of the restricted special-linear theory has conditional negative answer unless P=existential-real (in particular unless P=NP), while the generalized affine-constraint determinant-one hardness theorem remains exactly as in BDO. The algorithms do not settle the derandomization of general symbolic determinant identity testing, or the arbitrary affine genETIM model.

## 2. Rational simultaneous similarity answers ordinary ETIM

Let N=sum_i n_i and view X as a block diagonal N-by-N matrix with blocks X_i. For every vertex i let E_i be projection on the i-th block. For each equation e=(i,j), form two N-by-N matrices A'_e and B'_e with single possibly nonzero block respectively A_e and B_e at row block j, column block i, and every other block zero. Then the original intertwining equations and block-diagonal constraints are exactly

    A'_e X = X B'_e  for every e,
    E_i X = X E_i    for every i.

Indeed commuting with all E_i is equivalent to block diagonality, and after that the only potentially nonzero block in each first equation is A_eX_i=X_j B_e. X as whole is invertible iff all blocks are invertible. The combined input size is polynomial in original length. These are simultaneous similarity equations in two given families of rational N-by-N matrices (equivalently X B'_e X^{-1}=A'_e and X E_i X^{-1}=E_i).

All equations before the invertibility condition are rational homogeneous linear equations in entries of X. Their rational solution space W_Q has a rational basis via Gaussian elimination; their real solution space W_R is its scalar extension. W_Q is dense in W_R. If an invertible real matrix lies in W_R, the determinant is nonzero in a relative open neighborhood there, so a rational invertible matrix lies in W_Q. The converse is obvious. This argument uses no finite-field claim and no extra affine constants.

Invoke Chistov–Ivanyos–Karpinski, Polynomial time algorithms for modules over finite dimensional algebras (ISSAC 1997; full-text author version https://theory.cs.uni-bonn.de/marek/publications/85169-cs.pdf), Theorem 2 on p.6, which gives deterministic polynomial-time simultaneous conjugacy and returns a conjugating unit for a finite-dimensional algebra over an algebraic number field or finite field. Here the algebra is the full matrix algebra M_N(Q); its standard matrix-unit structure constants have polynomial encoding size, and the field is the fixed number field Q. Their application to matrix families is stated already in the abstract and the proof of Theorem 2 in §2.3 explicitly computes an intertwining unit. The cited theorem concerns ordinary bit polynomial time over number fields; its proof bounds vector coefficients using integer samples of polynomial magnitude and rational linear algebra. Consequently we apply it to obtain a rational invertible block diagonal X_0, or certify none exists. The rational output length is polynomial because it is an output of this polynomial-time algorithm. This directly establishes Theorem 1, answers the deterministic restricted ETIM question, and supplies the starting point for the second theorem.

## 3. A torsor and its determinant characters

Assume X_0 exists, and let x_i^0 be its individual blocks. Define the rational endomorphism algebra

    D = {Y=(Y_1,...,Y_k), Y_i in M_{n_i}(Q):
           B_e Y_i = Y_j B_e for every e=(i,j)}.

It is a finite-dimensional associative unital Q-algebra under componentwise multiplication: both the linear constraints and their multiplicative closure are immediate by composing the intertwining relations. It has dimension at most sum n_i² and a faithful action on the direct sum of the rational coordinate spaces V_i=Q^{n_i}, with each V_i itself a D-module. The solutions over R before invertibility are X_0Y with Y in D_R=D⊗_Q R, since A_e x_i^0=x_j^0 B_e and multiplying by x_j^0^{-1} and x_i^0 as appropriate yields these exact endomorphism relations. Base extension is exact because the equations defining D are rational linear.

If all blocks of Y are invertible, their componentwise inverse lies in D_R by the same intertwining identity. Hence these tuples are exactly the algebra units D_R^×. The special-linear condition (or arbitrary determinant targets) becomes

    det(Y|V_i⊗R) = q_i := delta_i / det(x_i^0)  (all rational, nonzero).

We now compute the image of this determinant character map from D_R^× to (R^×)^k and test whether q lies in it.

Let J be the Jacobson radical of D, which is nilpotent because D is finite dimensional. The semisimple quotient
  
    S = D/J = S_1 × ... × S_r

is a product of rational simple algebras by Artin–Wedderburn. The center K_a of S_a is a number field, and S_a is central simple over K_a. Put f_a=[K_a:Q], d_a=deg_{K_a}(S_a), so dim_{K_a}(S_a)=d_a². No algorithm to split S_a over its center or find its division algebra over Q is needed below.

For each module V_i consider the J-adic filtration V_i ⊇ JV_i ⊇ J²V_i ⊇ ... ⊇ 0. The associated graded space Gr(V_i)=⊕_ell J^ell V_i / J^{ell+1} V_i is naturally a semisimple S-module: J annihilates each quotient, and S semisimple means all its finite-dimensional modules are semisimple. Let e_a be the central idempotent of S selecting S_a, and define the nonnegative integer

    w_ia = dim_Q(e_a Gr(V_i)).

Choose any lift E_a of e_a into D. Its trace as an endomorphism of V_i equals its trace on the associated graded module (the matrix is block triangular in bases adapted to the invariant filtration); this equals w_ia since e_a acts on its component as identity and on others as zero. Thus w_ia can be computed directly by traces of arbitrary rational lifts, without constructing idempotent lifts or the filtration. Also sum_a w_ia=n_i.

The extension J_R is the radical of D_R: it remains nilpotent, while the semisimple quotient S_R remains semisimple, as the center fields are separable over Q and central simple algebras remain central simple over every field extension. Any nilpotent ideal lies in the Jacobson radical; quotient semisimplicity gives the opposite inclusion. Every unit of S_R lifts to a unit of D_R: lifting it and its inverse gives products equal to identity modulo J_R, and elements 1+j with j nilpotent have inverses via a finite geometric series. Both left and right inverses follow. In a basis adapted to the J_R-adic filtration, each Y's determinant on V_i⊗R is the product of determinants of its actions on graded pieces, so for a unit it depends only on its quotient class in S_R^×. Conversely every quotient unit gives these determinants via any lift. The determinant-image problem reduces exactly to S_R^× acting on Gr(V_i)⊗R.

## 4. Exact image, including sign versus magnitude

At each of the f_a complex embeddings of K_a, S_a⊗ C contributes a copy of M_{d_a}(C). More precisely, tensoring over Q with C first decomposes the center into the product of C indexed by embeddings, and every central simple algebra over C is split. The dimensions of the components of e_a Gr(V_i) after this scalar extension are equal: it is a K_a-vector space of dimension w_ia/f_a, so each embedded component has that same complex dimension. In particular each multiplicity of the natural simple module C^{d_a} is the common nonnegative integer

    m_ia = w_ia/(f_a d_a).

This establishes integrality without requiring irreducible decomposition over Q.

Over R the possible components are:
* for each complex-conjugate pair of embeddings, M_{d_a}(C) viewed as a real algebra, with natural simple module of real dimension 2d_a and multiplicity m_ia;
* for each real embedding tau, either M_{d_a}(R) (called split), with natural real dimension d_a and multiplicity m_ia, or M_{d_a/2}(H) (quaternion case, possible only when d_a is even), with natural real dimension 2d_a and multiplicity m_ia/2.

These statements follow from the classification of finite-dimensional central simple real algebras, and dimensions of their unique simple modules. For a real embedding the real component of e_a Gr(V_i) has dimension w_ia/f_a; for a complex pair it has twice that, as seen directly by tensoring the K_a-vector space. In the quaternion case the multiplicity is necessarily an integer, so m_ia is then even for every i. Nothing here requires knowing an explicit Wedderburn isomorphism.

The natural-module determinant of any unit in M_d(R) is an arbitrary nonzero real. On the corresponding i-th module the determinant is its m_ia-th power. In M_d(C) the real determinant of the natural-module action is |det_C|²>0; its exponent on i is m_ia. For M_h(H) the real determinant of the natural action on H^h is positive: Gaussian row operations over H express an invertible quaternion matrix as a product of elementary triangular operations, swaps of two quaternion coordinates (swap blocks of size 4, sign positive), and nonzero quaternion scalings (left multiplication of H, determinant |q|⁴ positive). Every one of these real determinants is positive. The component's natural real determinant is raised to multiplicity m_ia/2 on i. All these absolute logarithm vectors are scalar multiples of the vector w_a=(w_ia)_i.

Define the integer matrix W of entries w_ia. It follows first that for any real quotient unit its log absolute determinant vector lies in col_R(W). Conversely any vector in this real column span is achievable by positive central scalars independently on rational factors: if b=(b_a)_a is real, choose quotient unit whose a-th real scalar extension is exp(b_a) times the identity throughout S_a⊗R. On i its absolute determinant is exp(sum_a w_ia b_a), with sign positive. Thus

    attainable log absolute determinants = col_R(W) exactly.

For sign, define a rational factor a to be eligible if at least one of its real embeddings is split (M_{d_a}(R)). Such an embedding allows a natural-module reflection diag(-1,1,...,1), with determinant -1 and absolute determinant 1. Acting there and as identity on all other components yields sign vector with entries (-1)^{m_ia}. If several real embeddings are split within the same rational factor, their sign vectors are the same, because m_ia is independent of embedding. Non-real or quaternion components give only positive signs; split components contribute their natural real determinant sign to power m_ia. Consequently all sign patterns, encoded as bits 0 for + and 1 for -, form precisely the F_2 column span of columns (m_ia mod 2)_i for eligible factors a. Moreover every sign vector in that span can be attained by a quotient unit with all absolute determinants one, independently of the positive scalar construction. This proves the combined exact image criterion:

    q attainable iff
       (log|q_i|)_i in col_R(W),
       (1_{q_i<0})_i in span_{F_2}{(m_ia mod 2)_i : a eligible}.

This also handles vanishing multiplicities and product constraints of redundant module summands. No assumption of algebraic independence of logarithms is used.

**Simpler equivalent sign test.** It is unnecessary to recognize which real embeddings split for the decision algorithm. If a rational factor has a quaternion real embedding, the formula above shows every m_ia is even, and its entire F_2 column is zero. Consequently any nonzero F_2 column belonging to a factor whose center has at least one real embedding necessarily has every real embedding split. Factors with no real embeddings never supply a sign; zero F_2 columns do not change a column span. Thus one can equivalently include every column (m_ia mod 2)_i whose field K_a has at least one real embedding. Exact rational univariate real-root isolation of F_a suffices, and §6's more detailed trace-signature method is optional if the actual split/different real component types are desired. This simplification does not identify split status from a zero sign column, nor does it assert quaternion splitting itself is determined from w.

## 5. Rational computation of the quotient, center, weights

Here and below all complexity bounds are in explicit input bit lengths, not only arithmetic-operation counts. Rational Gaussian elimination, determinant, polynomial arithmetic and polynomial factorization over Q use deterministic algorithms polynomial in matrix sizes and rational coefficient bit lengths.

### 5.1 Structure constants and radical.

Compute a rational basis of D as the nullspace of its linear equations. Componentwise matrix multiplication of basis tuples followed by expression in this rational basis gives the rational structure constants. Basis entries and constants have polynomial bit length by rational linear algebra and polynomial-sized matrix products. Also compute the coordinate vector for its identity. All sizes are polynomial in input.

Compute J by the exact regular trace form:
    
    B(X,Y) = Tr_Q(L_X L_Y) = Tr_Q(L_{XY}),

where L_X is left multiplication by X on the rational regular module D. Its matrix in the basis of D is computable from structure constants, and its nullspace is J. To justify the last assertion, complexify. The nilpotent J_C equals the radical by separability as above. Its products lie in the nilpotent ideal and therefore their left multiplication has zero trace, so J_C lies in the nullspace. Conversely filter the regular module D_C by powers of its radical. Each quotient is a module of the semisimple algebra D_C/J_C, which is a product of complex matrix algebras. On each simple factor, the trace of product XY on the graded module is a positive integer multiplicity times the usual matrix trace pairing; each simple factor appears with positive multiplicity already in the graded piece D_C/J_C (regular representation of the quotient). The weighted sum of matrix trace pairings is nondegenerate on that product over characteristic zero. Thus the trace form kernel is exactly J_C, and restriction back to the rational basis gives J. This avoids relying on a division algebra recognition algorithm.

Take a rational complement/basis of the quotient S, compute the quotient structure constants by rational projection, and compute its center Z(S) by solving the rational linear commutator equations with all basis elements. It is a commutative semisimple rational algebra, dimension q=Σ f_a. It is nonzero unless the initial problem is entirely empty, treated separately. All steps consist of polynomial-sized rational linear systems and bounded-depth matrix algebra computations with polynomial bit lengths; quotient structure constants are ratios of determinants of polynomial-sized rational systems.

### 5.2 Deterministic primitive element and central idempotents.

Write z_1,...,z_q for a computed rational basis of the center Z(S). We describe deterministic construction of a primitive element z generating it over Q, including its bit bound. There are q complex embeddings of Z(S) into C (one per component field embedding); their evaluations distinguish its elements, since Z(S)⊗C≅C^q. The number of distinct embedding evaluations of a candidate t equals the degree of its rational minimal polynomial (the algebra generated by t is split after extending to C, with dimension this number). This degree can be determined exactly by finding the first linear dependence among 1,t,t²,...,t^q in the rational center basis.

Begin t=0. At step j choose an integer lambda in 0,...,q(q-1)/2 that maximizes the degree of the minimal polynomial of t+lambda z_j. Two embeddings which differ in the ordered pair of evaluations on (t,z_j) can collide on t+lambda z_j for at most one lambda, unless they have both evaluations equal (then they collide for all lambda). There are at most q(q-1)/2 pairs, so there exists a tested integer which avoids every avoidable collision. The maximum degree thus equals the number of classes of the common refinement of the two evaluation partitions, and every maximizer achieves this refinement (a strictly coarser partition would have fewer classes). After all basis elements the refinement separates every embedding. Then degree(t)=q, and Z(S)=Q[t].

Each choice adds lambda z_j once, with bounded integer coefficient, so intermediate t has polynomial bit length. For each candidate its powers through q have polynomial bit length from repeated multiplication by fixed t using the polynomial-size multiplication matrix L_t; denominators may be cleared once, after which powers have numerator bit growth O(q) times the matrix coefficient bit size plus O(q log q). Linear rank and minimal polynomial computations then have polynomial bit complexity. There are O(q^3) candidates overall. The polynomial of t is squarefree, and deterministic factorization over Q produces distinct irreducible factors of total degree q (classical LLL rational polynomial factorization). Their fields K_a are explicit as Q[t]/(F_a). By the Chinese remainder identity compute polynomial expressions in t for the central idempotents e_a, using extended Euclidean algorithms over Q. Polynomial coefficient bit bounds follow from standard rational polynomial gcd/Bezout algorithms or linear algebra on the coefficient equations, and evaluation in t uses only polynomial powers.

Thus we obtain all rational simple central components S_a=e_a S by rational linear algebra in the quotient, each with explicit K_a, f_a, and rational basis. The central simple degree d_a is exact integer sqrt(dim_Q S_a/f_a). To compute weights w_ia choose any rational preimage E_a of e_a under the quotient projection; its trace on original coordinate V_i was proved to be the required graded integer dimension. The m_ia values then follow by exact integer division by f_a d_a. No real-number approximations and no decomposition of V_i into irreducible modules are needed.

## 6. Certifying eligibility by trace-form signatures

For the algorithm the simpler test at the end of §4 already suffices: isolate real roots of F_a and include the corresponding column whenever one exists. For completeness one can also determine the actual split real embeddings of S_a. The following optional computation avoids finding a splitting isomorphism or deciding rational splitting by number-theoretic oracles.

Construct a K_a-basis for S_a using its rational basis: greedily add vectors not in the K_a-span of those already selected, testing this by rational rank after multiplying each selected vector by 1,t_a,...,t_a^{f_a-1}. Here t_a is the center generator on factor a. Each addition increases rational rank by f_a. This produces a K_a-basis of d_a² elements; express products in the K_a-basis via rational linear equations on the full Q-basis of these multiples. Coefficients lie in the explicit K_a representation as polynomials in t_a of degree <f_a. This computation has polynomial bit length by polynomial powers, products and rational elimination.

On S_a form the symmetric K_a-bilinear trace form
    
    T_a(x,y)=Tr_{K_a}(L_x L_y),

where L is left multiplication on the K_a-vector space S_a. For each real embedding tau of K_a, the specialization tau(T_a) is precisely the ordinary real regular trace form on the corresponding central simple real algebra, by base change. It is nondegenerate in both possible cases. Its signature difference (positive eigenvalue count minus negative count) identifies which case:
    
    M_d(R):       signature difference  +d;
    M_{d/2}(H):  signature difference  -d.

To verify the formula, for M_d(R), regular left multiplication by z acts independently on d columns, so its trace is d tr(z). The positive d diagonal basis vectors E_ii pair only with themselves; each off-diagonal pair E_ij,E_ji supplies a hyperbolic plane (one positive, one negative). This gives difference d.

For M_h(H), d=2h, left multiplication by z on h quaternion columns has real trace 4h Re tr_H(z), with positive prefactor. On each diagonal entry the form Re(x y), x,y in H, has signature (1,3), because in the basis 1,i,j,k the diagonal is (1,-1,-1,-1). Each unordered pair of distinct off-diagonal positions is two quaternion spaces paired with each other by a nondegenerate symmetric bilinear form and has zero diagonal blocks, hence equal positive and negative counts (signature (4,4)). Thus the difference is -2h=-d. These exact formulas prove the eligibility test by sign of signature difference. If K_a has no real embedding, it is ineligible automatically.

For polynomial bit complexity, enumerate real roots of the rational irreducible polynomial F_a by exact real-root isolation (Sturm sequences or equivalent deterministic polynomial-time univariate algorithms). An embedding is represented by an isolating interval and its irreducible polynomial. Arithmetic in its abstract K_a is exact rational polynomial arithmetic modulo F_a. The sign of any element under this embedding can be decided by exact univariate algebraic sign determination in polynomial time in the degree and coefficient bits (e.g. isolate roots of the polynomial representative and use certified separation or signed Sturm remainders; zero is exact algebraic equality in K_a).

Compute the inertia of the symmetric matrix T_a at each embedding by symmetric congruence elimination: when a nonzero diagonal entry exists use it as a 1-by-1 pivot; otherwise an off-diagonal nonzero entry gives the invertible 2-by-2 block with zero diagonals, whose two eigenvalue signs are opposite. If no nonzero entry remains, the remaining block is zero. Apply Schur complement at each pivot and record signs. The trace form is nondegenerate, but the algorithm also works with zero remainders. All arithmetic is in K_a and signs are exact at the chosen embedding. For a bit bound one may form each successive Schur complement entry as the bordered determinant divided by determinant of the principal pivot block (after the permutations already made), rather than recursively expand fractions; equivalently use fraction-free elimination. These determinants are polynomial-sized matrices with entries in K_a of polynomial coefficient length. Their coefficient sizes and inverse sizes are polynomial: clearing rational denominators and using the multiplication matrices of the fixed degree-f_a basis bounds coefficients of products by polynomial-degree products and determinant minors by factorial sums; inverses are computed from the f_a-by-f_a rational multiplication matrix with rational adjugate bounds. In particular each expression is a ratio of two bounded-degree determinants of the original input trace form, with degree at most the size of that form. Computing them via rational/algebraic fraction-free determinant or polynomial interpolation is polynomial time; no repeated uncontrolled denominator blow-up. This establishes a deterministic polynomial bit algorithm for every inertia. Number of embeddings, form size, and all basis computations are polynomial in original dimensions.

Mark a eligible exactly if a real embedding gives difference +d_a. The only possibilities are the two proven signatures by the structure theorem; no numerical eigenvalue approximation or unproved arithmetic decision procedure enters.

## 7. Exact logarithm membership and rational target tests

Use either the equivalent real-root-only column test of §4 or the full optional trace-signature method of §6. The sign condition is then simply linear algebra over F_2. For the magnitude condition, compute a rational basis of the left kernel of W and clear denominators in each vector, giving integer vectors v=(v_i)_i with polynomial bit length. The usual exact rational row reduction or minor bounds give these vectors. Then log|q| belongs to col_R(W) iff

    sum_i v_i log|q_i| = 0

for every basis vector, or equivalently

    ∏_i |q_i|^{v_i} = 1

as a positive rational power product. It is important that exponents v_i written in binary may be exponentially large in magnitude; directly expanding powers would not justify polynomial time.

Here is a deterministic gcd-based exact equality test, needing no integer factorization. Express each |q_i| as positive numerator divided by positive denominator, and form a list of integer base factors a>=2 with signed integer exponents, omitting units and combining identical bases by adding exponents. Discard factors of exponent zero. If distinct bases a,b have common divisor d=gcd(a,b)>1, replace their product a^r b^s by
    
    d^{r+s} (a/d)^r (b/d)^s,

omitting bases 1, merging identical bases and canceling zero exponents again. This preserves the rational value. The sum of logarithms base 2 of the **unweighted bases** before a split decreases by log2 d>=1 after replacing a,b, and further merges or deletions only decrease this measure. The initial measure is at most the total bit length of all rational numerators and denominators (polynomial), so at most polynomially many splits occur. The bases never grow, their list size is bounded by the same measure, and exponents can grow by only a factor of at most 2 per addition (or polynomially many additions), hence their bit lengths remain polynomial. At termination all distinct bases are pairwise coprime. A rational product of powers of pairwise coprime integers >1 equals 1 iff every surviving exponent is zero, by unique prime factorization (used only in correctness proof, not computed). This yields exact polynomial-time power-product equality even with negative binary exponents. Apply it to each of the polynomially many left-kernel vectors. No comparison or approximation of transcendental logarithms is performed; logarithms entered only the mathematical image description.

If both the sign and magnitude tests succeed, construct conceptually a real central scalar quotient unit for the log vector and a reflection quotient unit for the sign vector, independently as in §4. Their product has the target determinants q; its unit lift in D_R and multiplication by X_0 give a real solution of all restricted intertwining equations with det X_i=delta_i. This proves sufficiency even if that real solution isn't rational. If either test fails, the exact image argument proves nonexistence. If initial simultaneous similarity fails, no possible solution in either determinant model by invertibility premise. Every algorithmic step is deterministic and polynomial in explicit rational input length, completing Theorem 2.

## 8. Guards, examples, and limitations

* One variable with no nontrivial restrictions can be removed; arbitrary nonzero target rational det achieved e.g. diagonal with target and remaining ones. More generally if D=full matrix algebra, its sole factor Q is split and m_ia=1 for natural module, giving all determinant signs and magnitudes.
* D=Q acting on a rational module of dimension n by scalar multiplication has f=d=1, weight n, sign exponent n. Thus attainable determinant signs are only positive for an even-dimensional scalar module, as expected; magnitudes are arbitrary positives.
* D=Q(sqrt2) on itself: f=2,d=1,w=2,m=1; real tensor extension R×R has two split real embeddings. The sign vector of the two choices is the same and any sign is possible, not merely the square sign from w. D=Q(i) on itself: f=2,d=1,w=2,m=1 but no real embeddings; only positive determinant. A sign test using w mod2 or ignoring embeddings would both be incorrect.
* A quaternion rational algebra with real division completion has f=1,d=2; its regular module w=4,m=2, non-split and hence no negative determinant. Positive magnitude direction still available by positive scalar.
* If two coordinate modules have weights (2,3) from a scalar simple factor, target magnitudes must satisfy |q_1|^3=|q_2|², and sign parity distinguishes the dimensions. This illustrates why the multiplicative left-kernel check is required across multiple vertices instead of separately testing each determinant.
* The source genETSLM allows arbitrary affine-linear constraints across entries. Its solution space may not be an endomorphism-algebra torsor, and the theorem above does not extend to it. Likewise determinant targets must be rational (as is standard in the explicit input); no algebraic or arbitrary real target computational model claim without separate work. The decision targets real solutions, not rational determinant-one matrices; rational solution of ordinary ETIM alone is guaranteed.

## 9. Source and cited prior

Exact primary BDO text: https://drops.dagstuhl.de/storage/00lipics/lipics-vol374-icalp2026/html/LIPIcs.ICALP.2026.166/LIPIcs.ICALP.2026.166.html , authors Markus Bläser, Sagnik Dutta, Samuel Okyay, DOI10.4230/LIPIcs.ICALP.2026.166, full version arXiv:2606.16744. Definition §2.5 and Eq.(2) exactly have matrices A,B of matching dimensions and unknown invertible square X individually. §4 Theorem12 gives RP for arbitrary affine-linear constraints on invertible matrices, §8 Corollary33 proves genETSLM_R existential-real complete. In §9 lines 693–695 of the direct HTML source the authors explicitly ask deterministic restricted ETIM and whether restricted ETSLM is existential-real hard. Our two theorems address those precise variants under rational explicit input. The first is a direct application of old module-similarity theory, not a new underlying algorithm; the second uses the additional determinant-image calculation.

Chistov, Ivanyos, Karpinski, Polynomial time algorithms for modules over finite dimensional algebras, ISSAC 1997; direct full text https://theory.cs.uni-bonn.de/marek/publications/85169-cs.pdf Theorem2 p.6 and proof §2.3, Corollary3. The published work provides deterministic polynomial-time simultaneous conjugacy and module isomorphism including rational fields. Modern related algorithms include the deterministic arithmetic-model module-isomorphism algorithm of Brooksbank–Luks, Testing isomorphism of modules, https://ix.cs.uoregon.edu/~luks/ModIso.pdf ; we specifically use the prior number-field bit-complexity theorem above. No new first ordinary simultaneous-similarity algorithm is claimed.

Classical Artin–Wedderburn semisimplicity, nilpotence of the finite-dimensional radical, base-change of central simple algebras over characteristic zero, classification of real division algebras and determinant basic facts are standard. The rational primitive-element and trace-signature computations have been provided explicitly to avoid assuming polynomial-time rational division-algebra splitting. Rational polynomial factorization uses classical Lenstra–Lenstra–Lovász polynomial-time factorization over Q and real algebraic signs use standard exact univariate methods.

Direct WRS title/summary search for exact source title and DOI10.4230/LIPIcs.ICALP.2026.166 returned zero works, as did 'special linear matrices existential theory'. Direct full-text queries 'existential theory special linear matrices' and 'determinant preserving quiver isomorphism' returned zero pages among 94,357 pages/12,635 PDF versions. Indexed primary-source queries on restricted ETSLM, determinant-preserving quiver isomorphism and ETIM returned BDO, older ordinary simultaneous-similarity work (explicitly credited), but no matching special-linear criterion. This is provisional priority, not a novelty certificate. Supplementary direct WRS exact source arXiv:2606.16744 search also returned zero; independent gate on broader determinant-image algorithms found no matching theorem. Internal GitHub blakestone-x/math queries 'Blaser Dutta Okyay' and '2606.16744' each returned zero results. No human peer review or Lean proof claimed.
