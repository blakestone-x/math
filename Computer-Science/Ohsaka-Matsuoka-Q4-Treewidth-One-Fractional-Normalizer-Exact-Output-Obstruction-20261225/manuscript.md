# Doubly exponential algebraic degree of fractional determinant-power normalizers on treewidth-one kernels

Candidate research manuscript, December 25, 2026. Mathematical and prior-art audits pending.

## 1. Statement and computational scope

Let A be a rational real symmetric positive definite matrix of order N, and for fixed positive rational p set

Z_p(A)=sum_{S⊆[N]} det(A_{S,S})^p,

with the positive real power and the empty determinant equal to 1. For p a nonnegative integer, this is a rational number. For noninteger positive rational p it is in general a real algebraic number of very large degree.

Ohsaka and Matsuoka, *Computational complexity of normalizing constants for the product of determinantal point processes*, Theoretical Computer Science 997 (2024), 114513, arXiv:2111.14148, §9 Q4, explicitly ask whether exact fixed-parameter tractability in the matrix treewidth extends to fractional p. Our result shows an unconditional obstruction for the usual explicit algebraic-number output models, including quite compressed versions, even at treewidth one. It is not a claim that every conceivable exact semantic representation must be large, or a hardness theorem for polynomial-bit approximation on treewidth one.

**Theorem.** Fix coprime positive integers a,b with b≥2 and p=a/b. There is an explicit sequence of positive definite integer matrices A_n of order n+1, with off-diagonal support graph a star (treewidth one), binary-encoded input length O(n²), and

log [Q(Z_p(A_n)):Q] = (1+o(1)) (log b) 2^n/(n log 2).

Here and below log denotes the natural logarithm. In particular the algebraic degree is doubly exponential in n. More precisely, put

P_n={q prime: q≤2^n and q∤2b}, r_n=|P_n|,

and F_b=Q(ζ_b, {q^(1/b): q prime, q|2b}), where ζ_b is a primitive b-th root of unity and the displayed prime radicals are positive real roots. Then

F_b(Z_p(A_n))=F_b({q^(1/b):q∈P_n}),    (1)

[F_b(Z_p(A_n)):F_b]=b^{r_n},    (2)

b^{r_n}≤[Q(Z_p(A_n)):Q]≤[F_b:Q] b^{r_n}.    (3)

The field F_b has fixed finite degree depending only on b. If b is even, Z_p(A_n) has at least 2^{r_n} distinct real conjugates. In the special case b=2 there is the sharper exact degree [Q(Z_p(A_n)):Q]=2^{π(2^n)} for n≥2, where π(x) counts primes up to x.

**Output-size corollary.** No polynomial-time algorithm on treewidth-one inputs, hence no fixed-parameter tractable algorithm parameterized solely by treewidth, can output the exact normalizer for every input in any of the following explicitly specified models:

* its minimal polynomial over Q, or any nonzero rational polynomial annihilating it, with coefficients listed densely;
* a sparse polynomial with each exponent given explicitly in binary (even if the polynomial is not required to be irreducible);
* an ordinary division-free arithmetic circuit with rational constants and a single variable, using binary +,−,× gates to encode a nonzero annihilating polynomial; also an arithmetic circuit with divisions encoding a nonzero annihilating rational function defined at the target;
* a nested radical circuit from rational constants and inputs using rational field operations and individual k-th root operations, with each root order k≥2 given explicitly in binary and counted in the output length. In particular the conclusion holds for bounded-order radical circuits and expressions.

For even b an annihilating polynomial needs doubly exponentially many nonzero terms, not only doubly exponential degree and exponentially many bits in the highest exponent. These unconditional lower bounds depend on the output model and do not prove the nonexistence of compact programs using arbitrary loops, implicit root-order encodings, summation over exponentially many sets, or a numerical FPT algorithm. The separate companion on Q1 proves precision hardness on unrestricted SPD matrices; that reduction does not have treewidth one and is not a proof of precision hardness here.

## 2. A star kernel with all integer residual radicands

Index by {c,0,1,...,n−1}. Let

A_cc=2^n,

A_ii=2^i for 0≤i<n,

A_ci=A_ic=2^i,

A_ij=0 for distinct leaves i,j.

The support graph on off-diagonal nonzero entries is a star. Its treewidth is exactly 1 for n≥1; use bags {c,i} attached in a path or tree. Its diagonal leaf block is positive definite. The full Schur complement of that block is

2^n−sum_{i=0}^{n−1}(2^i)^2/2^i=2^n−(2^n−1)=1>0.

Hence A_n is SPD and all principal minors are positive integers. Every nonzero entry has O(n) bits, and more precisely the total bit length over the O(n) nonzero entries is O(n²); including the O(n²) zero entries leaves O(n²) total. No succinct graph or matrix encoding is necessary.

For S⊆{0,...,n−1}, define I(S)=sum_{i∈S} i and m(S)=sum_{i∈S}2^i. The principal minor on S without c is 2^{I(S)}, and including c it is

det A_{S∪{c},S∪{c}}=2^{I(S)}(2^n−m(S)).    (4)

This follows from Schur complementation of the selected diagonal leaf block, and also holds when S is empty. As S ranges, m(S) takes every integer exactly once in [0,2^n−1]. In particular 2^n−m(S) takes every integer exactly once in [1,2^n]. The normalizer therefore has the explicit sum

Z_p(A_n)=sum_S (2^{I(S)})^{a/b}+sum_S [2^{I(S)}(2^n−m(S))]^{a/b}.    (5)

All summands are positive real. Every prime ≤2^n occurs as a residual factor in (4), isolated from all other such primes except possible powers of 2. This will force the entire independent radical field to be generated by this single sum.

## 3. A field basis valid for composite denominator

List the primes in P_n as q_1,...,q_r, where r=r_n, and let F=F_b. For j=0,...,r define

E_0=F, E_j=E_{j−1}(q_j^(1/b)), E=E_r.

We prove [E_j:E_{j−1}]=b without assuming b is prime.

The following standard algebraic-number facts suffice. In a number field extension generated by an integral root of monic irreducible f(X), the relative field discriminant divides the polynomial discriminant ideal. In particular no finite prime ideal at which that polynomial discriminant is a unit can ramify. The discriminant of X^b−q has prime divisors only among those dividing bq, since its resultant with bX^{b−1} is, up to sign, b^b q^{b−1}. A cyclotomic field Q(ζ_b) is unramified at rational primes not dividing b; this also follows from being a factor of the splitting field obtained by adjoining a b-th root of unity, since the reduction of X^b−1 is separable modulo every prime not dividing b, or from the standard cyclotomic discriminant formula. Thus F is unramified at every rational prime not dividing 2b. To see the last assertion iteratively, adjoin each q^(1/b) for q|2b. Even if X^b−q is reducible over the current field, its monic integral minimal-polynomial factor has discriminant a unit at primes not dividing bq, because the whole polynomial reduction has distinct roots there. The relative field-discriminant criterion then gives no additional ramification outside 2b. Multiplicativity of ramification indices in towers preserves this assertion.

Suppose E_{j−1} has been constructed. It is unramified at rational primes not dividing 2b q_1...q_{j−1}, by the same discriminant argument for each already adjoined radical. In particular q_j is unramified, since q_j is distinct and coprime to 2b. Fix a prime ideal mathfrak p in E_{j−1} above q_j and the associated integer-normalized discrete valuation. Then v_mathfrak p(q_j)=1. The monic polynomial X^b−q_j is Eisenstein at this valuation: every nonleading coefficient is in the maximal ideal, and its constant coefficient has valuation exactly 1. Eisenstein's criterion over the corresponding discrete valuation ring shows that it is irreducible over E_{j−1}. This proves degree b for each step, including composite b.

Since F contains ζ_b, E is the splitting field over F of the polynomials X^b−q_j. They are separable in characteristic zero, so E/F is Galois. Each automorphism fixes F and sends each q_j^(1/b) to ζ_b^{k_j}q_j^(1/b) for some k_j mod b. This gives an injective map from Gal(E/F) into (Z/bZ)^r, and the tower gives equality of their finite orders b^r. Therefore every independent choice of these exponents occurs, and the field monomials

M_e=product_{j=1}^r q_j^(e_j/b), e∈{0,...,b−1}^r,    (6)

form an F-basis of E (by the tower power basis). No unproven general Kummer independence assumption or prime-denominator simplification is required.

## 4. The sum generates the whole field

Each positive radical term in (5) factors multiplicatively into positive prime powers. Absorb all primes dividing 2b into the base coefficients in F; absorb the integral parts of the powers of other primes into rational integers. All primes outside 2b appearing in a term are ≤2^n. Thus expansion in the basis (6) gives

Z_p(A_n)=sum_e c_e M_e, with c_e∈F.

Crucially, every coefficient is a finite sum of positive real numbers (or the empty sum 0), despite F itself containing complex roots of unity. The positive real power convention in (5) and the choice of positive prime roots in (6) ensure this property. So there is no cancellation among terms yielding the same basis exponent vector.

For every j, choose the unique S whose binary subset sum m(S) equals 2^n−q_j. The corresponding second term in (5) is

[2^{I(S)} q_j]^(a/b).

Its basis exponent vector is zero off coordinate j and a mod b on coordinate j; the remaining factor is positive and belongs to F. Since a and b are coprime, e_j=a mod b is an element of {1,...,b−1} relatively prime to b. The coefficient of this basis monomial is therefore nonzero, regardless of what other terms share its vector.

Let an automorphism σ of E/F, represented by k=(k_1,...,k_r), fix Z_p(A_n). It sends M_e to ζ_b^{sum e_j k_j} M_e. By uniqueness of the F-basis expansion, each nonzero c_e satisfies ζ_b^{sum e_j k_j}=1. Apply this to every single-coordinate nonzero monomial just found: ζ_b^{a k_j}=1 and gcd(a,b)=1 imply k_j=0 mod b for all j. The stabilizer of Z_p(A_n) in Gal(E/F) is therefore trivial. By the fixed field theorem, F(Z_p(A_n))=E. This proves (1) and (2). As E contains Q(Z_p(A_n)), the upper bound of (3) is immediate. For the lower bound, base extension cannot increase the degree of an algebraic number, so [F(Z):F]≤[Q(Z):Q].

For even b, all 2^r automorphisms with multipliers 1 or −1 on the prime radicals are present. The coefficients c_e are positive real when nonzero, so every corresponding conjugate of the sum is real. They are distinct by the trivial stabilizer. These are Q-conjugates as well, since the automorphisms fix Q. This proves the real-conjugate lower bound.

For b=2 one can omit F and adjoin the positive square roots of every prime ≤2^n directly over Q; the same unramified-Eisenstein induction for the first prime 2 and each subsequent odd prime gives full elementary abelian degree 2^{π(2^n)} (the polynomial for the first prime 2 is Eisenstein over Q). Each odd prime contributes either the single-coordinate exponent of that prime alone or that prime together with 2, depending on I(S) mod 2. The singleton leaf S={1} not containing c contributes (2)^p with odd numerator a and hence a nonzero single-coordinate monomial for 2 itself. For n≥2 this leaf exists. Thus any stabilizing automorphism fixes sqrt(2), then fixes each prime radical by its exhibited support. The resulting exact degree is 2^{π(2^n)}. This special case is not needed for the general result.

Finally r_n=π(2^n)−O_b(1), and the prime number theorem yields π(2^n)~2^n/(n log 2). Taking logs in (3) proves the asserted growth. Even Chebyshev prime-count bounds would suffice for the indicated output superpolynomiality, so the lower bound is not reliant on a quantitative PNT error term.

## 5. Consequences for exact representation

Write D_n=[Q(Z_p(A_n)):Q] and z=Z_p(A_n). Every nonzero rational polynomial vanishing at z has its minimal polynomial as a divisor, hence degree at least D_n. A dense coefficient list therefore has at least D_n+1 entries; a sparse list specifying the exponent of every nonzero monomial explicitly in binary must at least specify one exponent ≥D_n and hence use ≥floor(log_2 D_n)+1 bits. Both bounds exceed every polynomial in the O(n²) matrix input length, even though the latter is only exponential rather than doubly exponential in n. For even b, every such polynomial has ≥2^r distinct real roots. A nonzero real polynomial with m nonzero monomials has at most m−1 strictly positive roots counted with multiplicity by Descartes' rule of signs, and at most m−1 strictly negative roots after substituting −X. There is at most one distinct zero root. Thus 2m−1≥2^r and m≥(2^r+1)/2, the stronger sparse-list obstruction.

For a division-free arithmetic circuit of s ordinary binary operations using input variable X and arbitrary rational constants, the degree of the output polynomial is at most 2^s by induction: input degrees at most one, addition and subtraction take maximum, multiplication adds degrees. Thus representing an annihilator requires s≥log_2 D_n, exponentially large in n. If divisions are permitted and the output is a nonzero rational function defined and zero at z, propagate a (not necessarily reduced) numerator and denominator at every gate. Their degrees can each at most double the current common degree bound: addition and subtraction use cross-products, multiplication uses products, division swaps numerator/denominator of the divisor. The reduced numerator is nonzero and has degree no greater than the unreduced degree bound; it vanishes at z and is an annihilating polynomial. Therefore the same lower bound holds. This argument concerns ordinary arithmetic operations, not succinct quantified polynomial descriptions.

For a nested radical circuit with rational constants, each field operation leaves the field generated by already computed values unchanged. Adjoining the output of a kth-root operation extends that field by degree at most k since the output satisfies X^k−u for a previous field element u. The actual chosen root branch does not affect the bound. If the circuit uses root orders k_1,...,k_s, the field generated by every value has degree at most product_i k_i over Q. Thus

log_2 D_n ≤ sum_i log_2 k_i.

The right side is at most the total binary bit length of all explicit root orders in the output. It is therefore exponentially large in n. This also gives an exponential number of root operations if all root orders are bounded by a fixed constant. One may represent a rational-power operation by a rational exponent with explicit denominator; the same bound uses that denominator, since its integral numerator is a field-power operation. This does not rule out arithmetic programs with data-dependent enormous implicit root orders whose encoding is not charged, or with additional high-level operations.

All indicated models therefore cannot have polynomial-time, or treewidth-parameterized fixed-parameter-time, exact-output algorithms on these concrete inputs: treewidth always equals one and output length is superpolynomial. The result is unconditional and does not invoke FP versus #P. It is an obstruction caused by representation, not by difficulty of approximating the real value. An unevaluated sum over exponentially many subsets can be specified in a few lines (as (5) itself demonstrates), and polynomial-bit approximation might still admit an efficient bounded-treewidth algorithm. No blanket impossibility claim is made for such semantic encodings or for real-RAM operations outside the specified classes.

## 6. References and priority scope

- N. Ohsaka and T. Matsuoka, *Computational complexity of normalizing constants for the product of determinantal point processes*, Theoretical Computer Science 997 (2024), 114513, arXiv:2111.14148, https://arxiv.org/html/2111.14148, §9 Q4 and §8.1. Q4 asks for exact FPT parameterized by treewidth at fractional p. Source §8.1 gives approximation at fractional p>1; no exact algebraic-output representation specified. Our output-model obstruction is a qualified negative answer, not a claim of model-independent intractability or high-precision hardness at treewidth one.
- R. Sharifi, *Algebraic Number Theory* course notes, Chapters 2,3,6, https://www.math.ucla.edu/~sharifi/notes/algnum-ch02.html, https://www.math.ucla.edu/~sharifi/notes/algnum-ch03.html, https://www.math.ucla.edu/~sharifi/notes/algnum-ch06.html. Standard ramification/relative discriminant facts, cyclotomic fields and Eisenstein's valuation criterion. No originality claim about these classical tools or radical-field independence.
- Prime number theorem; Galois correspondence; Descartes' rule of signs, all classical.

Indexed search on December 25, 2026 for "determinantal point" "algebraic degree" exponent normalizing constant treewidth, fractional normalizing constant treewidth Ohsaka algebraic degree output, and Ohsaka Matsuoka Question Q4 fractional treewidth exact found the original source and generic summaries, not a matching star-kernel representation theorem. General sums-of-radicals degree and linear independence are classical adjacent facts. The distinct contribution is the small explicit SPD treewidth-one realization of a single normalizer generating exponentially many independent prime radical factors, and its output-size consequences. Direct WRS priority gate is pending at time of this freeze; no claim of established novelty or external review.
