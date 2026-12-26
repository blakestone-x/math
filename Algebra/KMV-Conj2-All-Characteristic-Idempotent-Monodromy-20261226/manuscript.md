# Generic idempotent monodromy of evolution algebras in every characteristic, and two different finite-field laws

## Abstract

For a generic perfect n-dimensional evolution algebra in characteristic other than two, the geometric and arithmetic permutation groups on its 2^n−1 nonzero idempotents are the full symmetric group. The argument is direct: an irreducible ordered-pair incidence variety gives double transitivity, and one triangular specialization gives precisely one simply ramified pair. In characteristic two the group is instead GL_n(F_2), acting on its nonzero vectors. We prove that the fixed-dimension finite-field distribution approaches the symmetric-group law uniformly through odd prime powers, with error O_n(q^(-1/2)), but in characteristic two the GL_n(F_2) fixed-vector law is exact for every q=2^r. This answers the characteristic-zero assertion of Kaygorodov, Martín González, and Viruel's Conjecture 2 (2026), already a consequence of Esterov's characteristic-zero sparse monodromy theorem, and supplies a direct all-odd-characteristic proof and corrected finite-field distribution. The literal all-prime-powers distribution was independently refuted earlier by the trureturing project using the characteristic-two obstruction credited to Liu; we do not claim that refutation as new.

## 1. Source, model, and prior attribution

Ivan Kaygorodov, Cándido Martín González, and Antonio Viruel, *Evolution algebras: a survey of results and a list of open problems*, arXiv:2610.22248v1, submitted 15 October 2026, DOI 10.48550/arXiv.2610.22248, Section 2.3, Conjecture 2, printed page 27. Primary source: https://arxiv.org/html/2610.22248v1 (only v1 listed on abstract page when checked 26 December 2026 UTC). It conjectures the group S_(2^n−1) over the rational function field of the independent structure constants and the associated fixed-point probability law for finite fields as q tends to infinity. The authors give dimension two and numerical evidence in dimensions two and three, and identify double transitivity and a transposition degeneration as a possible approach. Their Remark 23 specifies uniform invertible structure matrices in one fixed natural basis, not uniform isomorphism classes.

Our notation uses column vectors. In a natural basis (e_i), products between distinct basis vectors vanish. Define A by column i equal to the coordinate vector of e_i^2, so the algebra is perfect iff A is invertible. An idempotent vector x satisfies A x^[2]=x, where x^[d] denotes coordinatewise d-th powers. Put B=A^(-1); the idempotent equations become

    x_i^2 = sum_j B_ij x_j,   i=1,...,n.                              (1)

If the source uses rows for basis squares, A is its transpose. Transposition and inversion are birational changes of coordinates and bijections on GL_n(F_q), so both the generic and finite-field questions are unchanged.

Prior results. Alexander Esterov, *Galois theory for general systems of polynomial equations*, Compositio Math. 155 (2019) 229–245, DOI 10.1112/S0010437X18007868, arXiv:1801.08260v3, Theorem 1.5, proves the full symmetric monodromy of complex square systems with reduced irreducible lattice supports. It already implies the characteristic-zero assertion here: each i-th support is {2e_i,e_1,...,e_n}, using standard coordinate vectors of the exponent lattice. Each support affinely spans R^n (the e_j span the sum-coordinate-one hyperplane and 2e_i lies outside it), so irreducibility in Esterov's Definition 1.3 holds. The differences 2e_i−e_i=e_i and e_j−e_i generate Z^n, giving reducedness. Generic coefficients of x_i^2 can be divided out row by row, leaving precisely (1); the full parameter space with nonzero leading coefficients is a product of a torus with the normalized matrix coefficients, and the roots are independent of the torus coordinates. As proved below, generic nonzero solutions all have nonzero coordinates: for each coordinate hyperplane, the incidence of x≠0 and Bx=x^[2] has dimension at most (n−1)+n(n−1)=n^2−1. Thus Esterov's torus roots comprise all 2^n−1 generic nonzero idempotents. His theorem concerns characteristic zero and does not by itself give every odd characteristic. We give an elementary specialized proof valid even in small odd characteristic, without using this prior general theorem.

The all-q distribution clause was previously refuted by the trureturing formalization, direct result page https://www.trureturing.org/research/kmv-conjecture-2-finite-field-distribution/ and detailed repository https://the-omega-institute.github.io/trureturing-mdbook/Blueprint/D5/S3/QuadraticForms/EvolutionAlgebras/FiniteFieldDistributionRefutation.html, November 2026. It explicitly credits the characteristic-two vector-space observation to Dylan Z. Liu, *Counting perfect evolution algebras over finite fields*, DOI 10.5281/zenodo.23607776, Theorem 1.6(c), Remark 7.3. Liu's PDF was not directly accessible in our public literature lookup; theorem details are drawn from the exact prior formalization and citation dossier, and we do not assert that the law below is absent from Liu's full paper. The characteristic-two vector-space observation and the all-q refutation are prior, not new results of this manuscript.

Classical tools used below: the Gröbner basis criterion for pairwise coprime leading monomials; finite étale cover and Galois action correspondence; Hensel's lemma; the uniform bounded-degree Lang–Weil estimates. For the latter, see A. Cafure, G. Matera, *Improved explicit estimates on the number of solutions of equations over a finite field*, Finite Fields Appl. 12 (2006), 155–185, arXiv:math/0405302. The elementary characteristic-two proof is a special case of the classical Lang theorem for general linear groups, also derived here directly.

## 2. The uniform finite étale parameter open

Work over any algebraically closed field k. Let n≥1, R=k[b_ij:1≤i,j≤n] and M=2^n−1. In R[x_1,...,x_n], the monic polynomials x_i^2−sum_j b_ij x_j, with degree-compatible monomial order in the x variables, have pairwise coprime leading monomials x_i^2. The standard product criterion for monic Gröbner bases over a polynomial coefficient ring, or the usual division argument using the monic leading terms, therefore gives a free R-module of rank 2^n for their quotient C, with basis squarefree monomials. For clarity, each S-polynomial reduces to zero by replacing x_i^2 and x_j^2 by the respective linear forms; reduction lowers total x-degree and the two substituted linear forms commute, so the leading-term criterion holds. Specialization to any matrix preserves this basis and rank. In particular the scheme of idempotents has length exactly 2^n, including zero, for every B, whether or not each point is distinct.

Let J=det(2 diag(x_i)−B) in C. The determinant D(B) of multiplication by J on the free R-module C is a polynomial in the b_ij whose degree depends only on n, with integer coefficients if constructed over Z initially. At B=I all 2^n solutions have coordinates zero or one; their Jacobian determinants are products of ±1, also nonzero in characteristic two. Hence D(I)=±1 (indeed a unit in every characteristic), and D is not identically zero in any field. The open parameter variety

    U = {B: det B ≠ 0, D(B) ≠ 0}

is smooth, geometrically irreducible, and nonempty in every characteristic. Over U, multiplication by J is invertible, so the Jacobian determinant is a unit and the scheme Z of solutions of (1) is finite étale of degree 2^n over U. The zero solution is a section of this finite étale cover. A section of a finite étale map is both open and closed in the source (it is closed by separatedness and open by unramified diagonal), so its complement Z* is finite étale of degree M. Its generic permutation group is a subgroup of S_M.

For n=1, B=(b), b≠0, the unique nonzero solution is x=b. Both S_1 and GL_1(F_2) are trivial, and the count laws are identically one. In the following sections n≥2 except where explicitly stated.

## 3. Double transitivity of geometric monodromy

Let k be algebraically closed. For distinct nonzero solutions x,y to (1) at an invertible B, if y=sx then s≠0 and

    s^2 x^[2] = y^[2] = By = s Bx = s x^[2].

Since x≠0, x^[2]≠0, so s=1, a contradiction. Therefore x,y are linearly independent over k. Since B is invertible, x^[2],y^[2] are also linearly independent.

Consider the nonempty open base W of pairs (x,y) in affine 2n-space for which both these pairs of vectors are linearly independent. It is irreducible, and (e_1,e_2) belongs to it. Over W, the set of all matrices B satisfying

    B x = x^[2],     B y = y^[2]

is a Zariski locally trivial affine-space bundle of relative dimension n(n−2): on a chart where a 2×2 row minor of [x y] is invertible, solve for the corresponding two coefficients of every row of B, and leave its other n−2 entries free. These charts cover W, and their pairwise nonempty intersections show that the total bundle is irreducible. Equivalently a locally trivial affine-space bundle over an irreducible base is irreducible. The restriction det B≠0 is a nonempty open subset: for any pair in W, a linear isomorphism of the two-dimensional spans extends to an invertible map of k^n. The additional restriction D(B)≠0 is nonempty, since B=I, x=e_1, y=e_2 satisfies it. The ordered-pair solution variety over U is precisely this open subvariety, by the first paragraph; in particular it is irreducible. These statements identify the reduced varieties, which suffices here, since the ordered-pair cover is finite étale over smooth U and is reduced.

A standard fact of finite étale covers is that the connected components of the cover correspond to the orbits of the geometric fundamental group on a geometric fibre. Apply it to (Z*×_U Z*) minus the diagonal. Its one irreducible component implies that geometric monodromy is transitive on ordered distinct pairs. Thus the generic group is 2-transitive. This holds in every characteristic, including characteristic two where GL_n(F_2) will indeed be 2-transitive on nonzero vectors.

## 4. A single transposition in every characteristic other than two

Assume char k≠2. We construct a one-parameter triangular family of matrices B(t). The diagonal entries of B are all one. Rows i≥2 are the corresponding rows of the identity. Row one has entries B_11=1 and B_1i=c_i for i≥2, with c_2=−1/4+t and constants c_3,...,c_n chosen as follows.

At t=0, require that the only subset of {2,...,n} with sum of corresponding c_i equal to −1/4 is the singleton {2}. Such a choice exists over the infinite field k: for any other subset containing some index ≥3, its forbidden equality is a proper affine hyperplane in the free variables c_3,...,c_n, and a finite union of proper hyperplanes is not the whole affine space. The empty subset gives sum zero, which differs from −1/4 in every odd characteristic. For n=2 there are no free variables and this already holds.

Every B(t) is invertible (upper triangular with diagonal one). Equations (1) give x_i∈{0,1} for i≥2. For each subset S of indices ≥2, the equation for x_1 becomes

    x_1^2−x_1−sum_(i in S)c_i = 0.                               (2)

At t=0, all these quadratics have two distinct roots except the singleton S={2}, where there is a double root x_1=1/2. Its vector is nonzero because x_2=1. For S≠{2}, the discriminant of (2) at t=0 is nonzero and both roots lift uniquely to k[[t]] by Hensel's lemma, since k is algebraically closed and the derivative at the simple root is nonzero. For S={2}, (2) reduces exactly to

    (x_1−1/2)^2=t.

The two roots over k((t)) are 1/2±sqrt(t). The polynomial X^2−t is irreducible since the valuation of a square is even, and the extension k((sqrt(t)))/k((t)) is separable quadratic because char k≠2. Its nontrivial automorphism swaps the two roots and fixes all other roots. All points over the generic t are simple, since the other coordinates have Jacobian entries ±1 on their diagonal, and in the first coordinate 2x_1−1 is nonzero; this uses no exclusion of characteristic 3 or any other odd prime. Thus Spec k((t)) indeed maps to U.

The Galois action on the pulled-back finite étale cover over Spec k((t)) is a subgroup of the geometric monodromy over U, by functoriality of the finite étale fundamental group. Its image contains this single transposition. A 2-transitive subgroup of S_M containing one transposition contains all transpositions: conjugate the two exchanged letters to any ordered distinct pair. Therefore the group is S_M.

This proves the geometric generic group over every algebraically closed field of odd characteristic and of characteristic zero. Over an arbitrary base field of characteristic not two, the arithmetic generic permutation group contains the geometric group and is already a subgroup of S_M, and hence is also S_M. In particular this applies over Q with n^2 independent structure constants, since the birational parameter change B=A^(-1) identifies the rational function fields.

## 5. Characteristic two: exact generic group and count law

Assume char k=2. Let B∈GL_n(k) with k algebraically closed. The equations (1) are additive over F_2, and J=det(−B) is constant and nonzero. There are therefore exactly 2^n distinct solutions, giving an n-dimensional F_2-vector space W_B. These elementary facts agree with Liu's prior observation.

We need one basis fact. More generally, for any prime power Q=p^a and invertible matrix T over an algebraically closed field of characteristic p, the system v^[Q]=T v has Q^n distinct solutions by the same monic-leading-term argument with powers Q and the constant nonzero Jacobian −T. They form an n-dimensional vector space over F_Q. Any F_Q-linearly independent list of solutions is linearly independent over the algebraic closure. For if there is a minimal dependent sublist v_1,...,v_s over the algebraic closure, scale and write v_s=sum_(i<s) a_i v_i, where the first s−1 vectors are independent. Raising coordinates to the Q-th power gives T v_s=sum a_i^Q T v_i, hence v_s=sum a_i^Q v_i. Uniqueness of coefficients forces a_i^Q=a_i, i.e. a_i∈F_Q, contradicting F_Q-independence. The same argument applies to row-vector equations v^[Q]=v T.

Thus an ordered F_2-basis of W_B forms the columns of an invertible matrix V. The equation for all columns is equivalent to

    V^[2] = B V,  equivalently B = V^[2] V^(-1).                  (3)

Conversely every invertible V gives an invertible B by (3), and its columns are F_2-independent solutions, hence a basis of W_B. The ordered basis cover over GL_n is consequently isomorphic as a variety to GL_n itself via graph (3): the equations V^[2]=B V, det V≠0 present the same cover, and B is uniquely determined regularly. This is the usual Lang map in an equivalent orientation. The cover is irreducible, and it is finite étale because it is the ordered-basis subcover of the n-fold product of solution covers. Explicitly the F_2-independence condition excludes finitely many linear equalities among columns, each a union of fibre components because these sums are sections of the finite étale solution scheme; it is open and closed. Its fibres are all the ordered bases of W_B. Every geometric monodromy preserves the F_2-linear operations and hence is a subgroup of GL_n(F_2). It acts transitively on the ordered bases by irreducibility, and GL_n(F_2) acts freely and transitively on those bases. Thus the subgroup equals GL_n(F_2). The arithmetic group is also this group because the F_2-linear operations are rational over any characteristic-two field, and it contains the geometric group.

Now let q=2^r and let B be uniform on GL_n(F_q). For every ordered basis V of W_B, q-th power Frobenius fixes B and permutes W_B F_2-linearly. There is a unique T∈GL_n(F_2) with

    V^[q]=V T.                                                  (4)

We show that exact uniform sampling of B gives the fixed-vector distribution of a uniformly random T in GL_n(F_2), not merely a limit. Count pairs (B,V) with B as above and V an ordered F_2-basis of W_B. Each B has exactly |GL_n(F_2)| such V. For any fixed T∈GL_n(F_2), solutions V∈GL_n(algebraic closure) to (4) exist: by the row-vector version of the basis fact with Q=q, the F_q-space of row solutions v^[q]=vT has dimension n with a basis independent over the algebraic closure. Stack those rows to get one invertible V_0. Every solution V is of the form H V_0 with H∈GL_n(F_q), since V V_0^(-1) is fixed under q-th power Frobenius, and conversely every such H gives a solution. Thus exactly |GL_n(F_q)| invertible solutions V occur for each T.

Each produces B by (3), and B lies in GL_n(F_q): indeed B^[q]=(V^[q])^[2](V^[q])^(-1)=(V T)^[2](V T)^(-1)=V^[2] T T^(-1)V^(-1)=B. The columns are a basis of W_B. Conversely all counted pairs occur this way. So the number of pairs belonging to each T is the same. Choosing a pair uniformly (first B uniformly, then V uniformly in its bases) makes T exactly uniform. For that pair the `F_q`-rational solutions are the vectors V a with a∈F_2^n and V^[q] a=V a iff T a=a. Therefore, writing X_(n,q) for the number of nonzero idempotents,

    Law(X_(n,2^r)) = Law( 2^dim_F2 ker(T−I) − 1 ),
                    T uniform on GL_n(F_2), all r≥1.             (5)

This exact probability law includes n=1 and n=2. It is independent of r.

For an explicit zero-idempotent probability, let K=ker(T−I). The Möbius function of the lattice of F_2-subspaces is mu(0,S)=(-1)^j 2^(j(j−1)/2) for a j-dimensional subspace (from the q-binomial theorem, or induction from sum_(S⊂K) mu(0,S)=1_(K=0)). The expected number of j-dimensional subspaces fixed pointwise by T is 1/|GL_j(F_2)|: the group acts transitively on ordered independent j-tuples, and the expected number of fixed such tuples is one by orbit counting; divide by the number of ordered bases of a j-space. Hence

    P(X_(n,2^r)=0)
      = sum_(j=0)^n (-1)^j / prod_(i=1)^j (2^i−1),               (6)

where empty products are one. In dimension three this is 1/3−1/21=2/7. The seven-letter symmetric-group derangement probability is !7/7!=103/280, different from 2/7. Thus the source's separately printed zero-count consequence also fails along powers of two for n=3. The known prior disproof of the full distribution is even simpler: X_(3,2^r) cannot equal two, whereas a five-cycle on seven letters has precisely two fixed points. We credit that refutation to the source cited in Section 1.

## 6. Uniform odd-characteristic finite-field distribution

Fix n. We give a direct point-count proof rather than require a separate Chebotarev hypothesis about arithmetic constants. Let q be any odd prime power, and sample B uniformly in GL_n(F_q), notation as above. The bad matrices outside U are in the zero locus of D(B), whose total degree is bounded only in terms of n and which does not vanish identically in any characteristic. The Schwartz–Zippel bound is O_n(q^(n^2−1)). Also |GL_n(F_q)|=q^(n^2) prod_(j=1)^n(1−q^(-j))=q^(n^2)(1+O_n(q^(-1))), so the bad proportion is O_n(q^(-1)).

For 1≤s≤M, let Y_s be the ordered s-tuple distinct nonzero solution cover over U. It is the s-fold product of Z* over U minus all pair diagonals, a nonempty finite étale variety of degree M(M−1)...(M−s+1) over U. In every odd characteristic its geometric monodromy S_M acts transitively on ordered distinct s-tuples, so Y_s is geometrically connected. Since it is finite étale over smooth U, it is smooth; a connected smooth variety over the algebraic closure is irreducible (the irreducible components of a regular scheme cannot meet). It has dimension n^2.

These varieties have geometric complexity bounded solely by n: they are open subsets in an affine space of dimension at most n^2+nM, defined by the quadratics (1) on each of the s vectors, the nonvanishing of det B and D(B), and nonzero/distinct vector conditions which are finite unions of principal open conditions on coordinate differences. In particular the closures have degree bounded by a Bézout bound on the defining quadratics; the removed boundary is defined by a fixed number of conditions of degree bounded by n and has dimension at most n^2−1. To use a closed-affine version of Lang–Weil, choose a principal open chart distinguished by one nonvanishing coordinate in each required vector/difference condition, and include one auxiliary inverse variable for the product of all these nonvanishing polynomials. Pick a nonempty chart, dense by irreducibility. Its ambient dimension and defining degrees are bounded by n. The complement has a bounded finite chart decomposition of dimension at most n^2−1 with similarly bounded degrees, so its F_q point count is O_n(q^(n^2−1)). This gives uniform Lang–Weil across every odd field:

    |Y_s(F_q)| = q^(n^2)+O_n(q^(n^2−1/2)).                        (7)

By definition each B∈U(F_q) contributes (X_(n,q))_s ordered distinct rational nonzero solutions, where (x)_s=x(x−1)...(x−s+1). At bad matrices the number of distinct nonzero solutions is still at most M by the length computation in Section 2. Thus their contribution to any such factorial moment is O_n(q^(-1)). Dividing (7) by |GL_n(F_q)| yields

    E[(X_(n,q))_s]=1+O_n(q^(-1/2)),   1≤s≤M.                    (8)

For s=0 the moment is exactly one. A uniform permutation pi of M letters has E[(#Fix(pi))_s]=1 for each s≤M because each specified ordered s-tuple is fixed with probability (M−s)!/M! and there are (M)_s tuples. Since both counts take values in {0,...,M}, their laws are determined by these M+1 factorial moments. More explicitly the probability generating polynomial is sum_(s=0)^M E[(X)_s](z−1)^s/s!, obtained by expanding z^X=(1+(z−1))^X. Comparing finitely many coefficients, one obtains for every 0≤j≤M

    P(X_(n,q)=j) = [binom(M,j) !(M−j)]/M! + O_n(q^(-1/2)),       (9)

and the same order in total variation. Uniformity is over all odd prime powers, including sequences with fixed odd characteristic. In particular the zero-count limiting probability through odd prime powers is sum_(j=0)^M (-1)^j/j!, proving the corrected version of the finite-field consequence. Together with (5) the count law is now identified in both characteristic regimes. No assertion is made about uniform sampling of isomorphism classes.

## 7. Scope, significance, and verification status

The source's rational generic-group statement follows from Esterov's 2019 Theorem 1.5, as explained explicitly in Section 1. The direct proof above realizes the degeneration suggested by the source and additionally covers every odd characteristic uniformly. It identifies the generic characteristic-two group and gives the exact finite-field law in that characteristic. The uniform all-prime-power limit printed in the source is mathematically false; prior formal counterexample and Liu observation are credited, not claimed as new. The correction covers the separately printed zero-count probability as well.

Conventional public searches on 26 December 2026 UTC for exact source ID, authors, idempotent monodromy, Galois group, transposition, finite-field count, and characteristic two found the previous all-q disproof and Esterov's applicable general theorem. The direct Liu PDF was inaccessible, so no priority claim about the exact characteristic-two law is justified. Standard Lang and Lang–Weil machinery is fully acknowledged. The odd-characteristic elementary argument is a complete independent reconstruction, but priority for the sharper finite-field and all-characteristic statements remains provisional. Two independent internal mathematical audits have reported no blocking gap in the exact preceding proof. This is not human peer review or formal machine verification. No claim of priority is made for the characteristic-zero assertion or the previously known all-q counterexample; priority for the sharper all-characteristic laws remains provisional.
