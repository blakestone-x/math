# A finite criterion for all complex Hermitian infinitely divisible Macdonald-permanental count laws

Internally audited mathematical manuscript. Source Suvrit Sra, *The Macdonald (q,t)-permanent II: Probability laws and their regions of validity*, Hexagon 2610.00730v1, https://hexagonmath.org/2610.00730v1, PDF https://hexagonmath.org/pdf/2610.00730v1, §5.3 Theorem 5.4, §6 Problem 6.2, printed p.19 (PDF index18). The latter asks to characterize complex Hermitian PSD K with all closed-walk coefficients Γ_m(K) nonnegative by a finite test. Direct latest version observed v1. Source theorem already proves equivalence to infinite divisibility and all positive β powers of the count PGF, independently of q,t; Corollary 5.5 already settles real symmetric kernels by switching to entrywise nonnegative. The new candidate supplies the missing finite complex criterion via classical heap positivity, with elementary self-contained proof by deletion.

## 1. Statements (all finite dimensions)

For K any complex n×n matrix, put D_x=diag(x_1,...,x_n), and define the formal series at zero

 L_K(x) = −log det(I−D_x K) = Σ_{m≠0} Γ_m(K) x^m.

Equivalently Γ_m=1/|m| times coefficient of x^m in tr((D_x K)^|m|), by the usual formal trace-log identity. For nonempty S⊆[n] let

 c_S(K) = Σ_{σ a single cyclic permutation of S} ∏_{i∈S} K_{i,σ(i)}.

For singleton S={i}, c_S=K_ii; for a pair, c_S=K_ij K_ji. For Hermitian K all c_S are real by reversal of permutations. For every S, c_S=Γ_{1_S} exactly: each directed cycle occurs in the trace in |S| starting positions, and a squarefree monomial visits every vertex exactly once.

**Theorem A.** For arbitrary complex K, all Γ_m(K) are real and nonnegative if and only if the finite set c_S(K), one for each nonempty subset S⊆[n], are real and nonnegative. Thus for Hermitian PSD K with ||K||<1, source Problem 6.2 has the exact finite criterion c_S(K)≥0 for every nonempty S, and only |S|≥3 need testing, since one- and two-point values are already nonnegative. This is a finite intrinsic polynomial test of degree at most n, valid with zeros, singularity, reducibility, and arbitrary phases. It is not a claim of polynomial time in n, and does not constrain individual complex cycle products to be positive.

**Theorem B (independent generalization).** Let P(x) be an arbitrary (not necessarily determinantal) complex multiaffine polynomial in n variables with P(0)=1. Then every nonconstant coefficient of −log P is real nonnegative iff its squarefree coefficients are real nonnegative. In fact each coefficient of −log P is a universal polynomial in the finitely many squarefree coefficients with nonnegative rational coefficients. This is a prior-derived application of the classical logarithmic heap lemma; no claim to have discovered the heap lemma itself.

## 2. Determinant and polymer identity

Write x_S=∏_{i∈S} x_i. In det(I−D_xK), choose in expansion a subset of rows using −D_xK, all other rows selecting the identity. The associated permutation fixes outside the subset, and decomposes uniquely into disjoint cycles on the subset. A cycle of size r contributes factor (−1)^r from the selected rows times its permutation sign (−1)^(r−1), hence total minus sign per cycle. Group cycles with the same vertex set: the polynomial is exactly

 det(I−D_xK) = Σ_{F pairwise disjoint nonempty subsets of [n]} ∏_{S∈F}(−c_S x_S).

The sum includes the empty family, contributing 1. A subset of size one is a valid loop; a size-two cycle is a transposition, counted once, not twice. Distinct subsets may touch (then excluded from a family), but cannot coexist unless disjoint.

There is an equivalent universal identity for any multiaffine P with constant 1. Let c_S=[x_S](−log P). Work in quotient ring C[x]/(x_1²,...,x_n²). The formal exp and log reduce there to finite sums because the augmentation ideal is nilpotent. Thus P equals exp(−Σ_{S≠∅} c_S x_S) in this ring. Terms with intersecting subsets vanish; for pairwise disjoint subsets the factorial of their number cancels the orderings from the exponential. The resulting right-hand side is itself multiaffine; since P is multiaffine, the equality in the quotient implies ordinary polynomial equality. Therefore every multiaffine P has precisely the polymer formula above with its squarefree log coefficients. This is an exact inversion and does not assume signs.

## 3. Elementary positivity of the log (no convergence or graph-theoretic assumptions)

Use indeterminates z_S for each nonempty subset and define for every T⊆[n]

 P_T(z)=Σ_{F pairwise disjoint nonempty subsets of T} ∏_{S∈F}(−z_S).

Thus P_empty=1. For v∈T, partition the families according whether their unique member containing v exists:

 P_T = P_{T−v} − Σ_{v∈S⊆T} z_S P_{T−S}.

All ratios below are formal power series at zero with denominator constant 1. We prove by induction on |T| that for every v∈T the ratio R_{T,v}=P_{T−v}/P_T has nonnegative integer coefficients, and −log P_T has nonnegative rational coefficients. Base empty trivial. Dividing the displayed recurrence by P_{T−v},

 R_{T,v} = [1−B_{T,v}]^{-1}, 
 B_{T,v}=Σ_{v∈S⊆T} z_S [P_{T−S}/P_{T−v}].

The ratio P_{T−S}/P_{T−v} is a product of deletion ratios R_{U,u} for U⊆T−v, obtained by removing the elements of S−{v} one at a time from T−v. Each factor has nonnegative integer coefficients by induction, with constant term 1. For singleton S, this ratio is 1. Consequently B is coefficientwise nonnegative with zero constant term. Its geometric series gives R_{T,v}=Σ_{j≥0}B^j with nonnegative integer coefficients. Also

 −log P_T = −log P_{T−v} + Σ_{j≥1} B_{T,v}^j/j,

which has nonnegative rational coefficients by the same induction. Formal series operations are valid since each B has positive minimum degree. This is exactly the negative-activity independence polynomial positivity for the intersection graph of the subsets, a special case of classical Cartier–Foata/Viennot heaps and hard-core Mayer coefficient signs.

Finally substitute z_S=c_S x_S. Each substituted monomial has positive degree, so this is a well-defined formal homomorphism; every coefficient of a fixed x^m is a finite sum of nonnegative rational multiples of products of the c_S. Thus nonnegative c_S imply all coefficients real nonnegative. Converse is immediate by taking squarefree monomials. This proves both theorems, for any complex matrix or multiaffine P, without analytic limits. It also proves the stronger coefficient polynomial assertion.

## 4. Source law and computational form

The source assumes K Hermitian PSD with norm strictly below one; then analyticity holds on a polydisk of radius R>1, by norm bound on D_xK. Trace-log coefficients are real. The exact q,t source weights w_k=(1−t^k)/(1−q^k)>0 for 0≤q,t<1 multiply each Γ_m by w_|m|. Theorem5.4 in source proves PGF infinite divisibility iff all Γ_m≥0, and identifies compound-Poisson rate ν_β(m)=β w_|m| Γ_m for every β>0. Our finite test is equivalent to precisely these conditions, and uses no new limiting hypotheses. The rates sum finitely from analytic Cauchy coefficient bounds on smaller radius >1 and uniform w_k bounds. Hence no issue with formal sufficiency versus actual probability law. The matrix is the count kernel K, not a covariance inverse or an arbitrary continuous multivariate gamma law; source explicitly distinguishes these. No answer to source q-Gindikin Conjecture 6.1 claimed.

Exact finite computational test for rational complex or real-algebraic entries: enumerate c_S via anchored Held–Karp dynamic programming. For each minimum vertex i of S, compute path weight H_i(U,j)=Σ weights of all directed paths starting i, ending j, exactly visiting nonempty U containing i and j. Base H_i({i},i)=1; no other H_i(U,i) for non-singleton; recurrence H_i(U,j)=Σ_{k∈U−j} H_i(U−j,k)K_kj for j≠i. Only vertices ≥i need used. For |S|≥2, c_S=Σ_{j∈S−i} H_i(S,j)K_ji; singleton directly. Sum over roots and subsets yields at most O(n^3 2^n) arithmetic operations and O(n^2 2^n) scalar storage (loose bounds). For fixed rational-complex input, common denominators and products of at most n entries give polynomial bit sizes in input per path count, since log(n!)=O(n log n), and real comparisons are exact. For real-algebraic input only exact computability asserted, not this bit bound. Alternatively c_S=[x_S]−log P by finite set-partition transforms on principal minors. Every negative test yields explicit occupation-vector counterexample with all entries 0 or1. The maximum size n is necessary uniformly: a chordless n-cycle Hermitian graph with all edge weights ρ>0 except one −ρ, positive diagonal D>2ρ, then positive definite by diagonal dominance. Every proper test has no cycle of length ≥3, so c_S≥0, but c_[n]=−2ρ^n for n≥3, scaling to norm<1 preserves signs. Thus one cannot generally discard the full-dimensional test.

## 5. Genuine complex phase behavior

A 3×3 Hermitian K with diagonal d>2ρ, all off-diagonal magnitudes ρ, and gauge-invariant triangle flux θ satisfies all tests iff cos θ≥0: c_123=2ρ³ cos θ. Taking 0<|θ|<π/2 yields a PSD infinitely divisible count kernel not diagonally unitary similar to entrywise nonnegative, because cycle product is not real positive. Scale by a sufficiently small positive constant for ||K||<1. This explains why the source's real sign-switching criterion does not extend literally.

Even requiring the real part of each individual simple cycle product ≥0 is unnecessarily strong. On four vertices, assign K_1j=ρ for j>1, K_23=K_24=K_34=ρ e^{iπ/3}, Hermitian lower triangle; diagonal d>3ρ. All triangles have cosine 1/2. The three unoriented Hamilton cycles (1234),(1243),(1324) have fluxes 2π/3,0,0, respectively, up to overall orientation. Their real parts sum 3ρ⁴/2, giving c_[4]=3ρ⁴>0 despite a negative individual real part. All squarefree tests are positive. Again scaling ensures norm<1. So the finite tests genuinely require aggregation of cycle products by vertex set, not positivity of each walk or each phase.

## 6. Priority and limitation

Primary exact source and proof read through public Hexagon PDF. Direct current live repository blakestone-x/math exact 2610.00730, Macdonald permanent, Suvrit Sra all zero file results. Direct WRS live catalogue 13,749 records: exact 2610.00730 zero, Macdonald permanent zero, permanental six unrelated results (fixed-rank dominance, minors, Hua, geodesic covariances). Direct Diderot 330 submissions Macdonald permanent and permanental both zero. Conventional searches using closed-walk sums, complex Hermitian permanental infinite divisibility, finite cycle sum criterion, source title/author retrieved the original, real matrix classical prior, and unrelated papers but no exact complex finite criterion. Priority provisional; two independent internal mathematical/source audits passed, no claim first globally.

Mandatory known ingredients: Griffiths–Milne 1987 classical multivariate negative-binomial and Eisenbaum–Maunoury, *Existence conditions of permanental and multivariate negative binomial distributions*, 2017/2018, §3 Theorems3.1–3.2, real semi-elementary cycle positivity and real symmetric switching criterion; cited by source itself. Actual logarithmic heap positivity predates this work: Cartier–Foata 1969, Viennot 1985/1989 heap logarithmic lemma, Krattenthaler exposition https://www.mat.univie.ac.at/~kratt/artikel/heaps.html and Scott–Sokal 2005 repulsive lattice gas/independence polynomial alternating Mayer coefficients. These are not novel. The finite test is the application of their positivity to the determinant after grouping cycles by support, and the universal multiaffine formulation is directly prior-derived. No claim on real criterion or classical machinery. The source problem remains the complex coefficient criterion, not the continuous matrix Laplace problem.