# A polynomial-time decision algorithm for the Cai–Ihm annihilator tractability criterion, without computing a Zariski closure

January 2, 2027. Complete candidate. The original dichotomy theorem is credited; the result answers its separate algorithmic question about recognizing the annihilator tractability condition.

## 1. Exact question, input, and statements

Jin-Yi Cai and Jin Soo Ihm, *Group Action and Spin Representation Lead to a Holant* Complexity Dichotomy on Domain Size 3*, arXiv:2610.04750v1 (October 3, 2026), establish the domain-three symmetric complex-valued Holant* dichotomy. In §4.5.3, printed p. 48, they explicitly ask whether the tractability criterion of §4.5.2 is decidable in polynomial time in the signature set size and whether there are methods not requiring the Zariski closure. We address precisely the nonzero-annihilator criterion of their Theorem 4.4, not every other case of their dichotomy.

Let \(\mathcal F\) be a finite list of nondegenerate symmetric tensors of arity \(r\ge3\) on \(\mathbb C^3\) with nonzero annihilator, and let \(\mathcal B\) be a finite list of \(3\times3\) complex matrices representing binary signatures. They may be singular. The bilinear pairing is the ordinary transpose pairing, not Hermitian. The original theorem assumes its binary signatures nondegenerate, and we retain this assumption when applying the original tractability theorem; the recognition algorithm itself does not require any nonsingularity or rank assumption on them.

In finite bit-complexity statements every signature entry is an explicitly encoded algebraic complex number: give a polynomial over \(\mathbb Z\) and an isolating representation of the chosen root, in the usual dense bit model. Gaussian rationals and an explicitly supplied common number field are special cases. Each tensor is supplied either by its full table or by all distinct entries of its symmetric table, indexed by nonnegative triples summing to its arity. The arity is thus at most the input length. We make no algorithmic claim about arbitrary unencoded complex constants or arithmetic circuits specifying exponentially large signature tables.

**Theorem A.** There is a deterministic polynomial-bit-time algorithm deciding the full compatibility condition of Cai–Ihm Theorem 4.4 on that input. It includes arbitrary singular binary matrices and arbitrary arities in the stated representation. It never computes a defining ideal for the Zariski closure of the matrix monoid. The number of matrix monomials needed is exactly bounded by the constant
\[
                              N=\binom{9+4}{4}=715.
\tag{1}
\]
In fact the entire matrix-product condition is equivalent to testing only an explicitly computable list of at most \(715\) actual binary-matrix products, each of length at most \(714\), simultaneously for all ordered tensor pairs. Every failure of the criterion has such a short word witness and a specified failing pair. This includes the empty word for failure of compatibility without binary signatures.

For every \(\mathcal F,\mathcal B\) in the original scope, the consequent tractability/#P-hardness classification of their annihilator class is therefore effectively recognizable in polynomial bit time. Their Theorems 4.4, 8.13 and 9.11 already prove the tractability and hardness statements; we do not re-prove the dichotomy or claim priority for it. The new contribution is its recognition complexity, including the requested alternative to closure computation.

The exact polynomial criterion below holds with arbitrary complex entries and no field restrictions. The restriction to algebraically encoded coefficients is for finite input complexity only.

## 2. Compatibility from two-dimensional support spaces

For a symmetric order-\(r\) tensor \(F\), define \(W_F\subset\mathbb C^3\) to be the column span of its first-mode flattening, a \(3\times3^{r-1}\) matrix. The annihilator in Cai–Ihm is precisely \(W_F^\perp\) for the bilinear pairing. Indeed contracting a covector against \(F\) in the first mode is zero exactly when it annihilates every flattening column. Symmetry gives the same support in all modes, so \(F\in\operatorname{Sym}^r(W_F)\): choose any algebraic linear projection onto \(W_F\) and apply it successively in all modes, which leaves the tensor unchanged. Nondegeneracy here means that the tensor is not a product of unary tensors. A nonzero symmetric tensor is degenerate if and only if \(W_F\) has dimension one. For one direction all factors of a nonzero symmetric product are proportional; alternatively the same projection in all modes shows a one-dimensional support tensor is a scalar pure power. A zero tensor is also degenerate. Thus under our standing assumptions
\[
                             \dim W_F=2.
\tag{2}
\]

There are three disjoint types of these two-dimensional tensors, using the actual notation and representations in [CI, Definition 4.1 and §4.5.2]:
* Type U if \(F=u^{\otimes r}+v^{\otimes r}\) with \(u,v\) independent. We may equivalently write \(F=a u^{\otimes r}+b v^{\otimes r}\) with \(a,b\ne0\), because in \(\mathbb C\) nonzero scalars have \(r\)-th roots.
* Type V if \(F=\lambda x^{\otimes r}+\operatorname{Sym}(x,\ldots,x,y)\) with \(x,y\) independent; an arbitrary nonzero factor on the symmetrized term can be absorbed in \(y\). We use the sum, rather than the average, symmetrization of the \(r\) possible positions of \(y\), harmless because the factor \(r\) is nonzero.
* Type O otherwise.

The U type gives the unique unordered pair of projective lines \(\langle u\rangle,\langle v\rangle\), and the V type gives the unique distinguished projective line \(\langle x\rangle\); these are exactly the uniqueness results [CI, Propositions 2.13 and 2.14]. We use only their projective form. For completeness, their distinction and invariance can also be seen in a two-dimensional coordinate space: U has symmetric rank two, whereas the nonzero tangent term of V has rank \(r\ge3\) ([CI, Proposition 2.10]). The uniqueness statements remain valid when the complementary V vector is changed by scaling and addition of a multiple of \(x\) with compensating \(\lambda\).

Fix independently a \(3\times2\) column frame \(C_F\) for each \(W_F\). For U choose its columns on its two projective lines; for V choose the first column on the distinguished projective line and the other any independent vector of \(W_F\); for O choose any basis.

For any \(M\in M_3(\mathbb C)\), define the \(2\times2\) cross matrix for an ordered pair \((F,G)\) by
\[
                     Z_{F,G}(M)=C_G^T M C_F,
             \qquad \delta_{F,G}(M)=\det Z_{F,G}(M).
\tag{3}
\]
Here \(MF\) in the source notation means \(M^{\otimes r}F\).

**Lemma 1.** The condition “\(MF\) is degenerate, or \((MF,G)\) is a compatible pair” is equivalent to the following polynomial equations in the nine entries of \(M\):
\[
\begin{array}{c|l}
 F,G\text{ both U}
  &\delta Z_{11} Z_{12}=\delta Z_{11} Z_{21}
   =\delta Z_{22} Z_{12}=\delta Z_{22} Z_{21}=0;\\
 F,G\text{ both V}
  &\delta Z_{11}=0;\\
 \text{all other type pairs}
  &\delta=0 .
\end{array}
\tag{4}
\]
All coefficients depend on the frames, and all equations have total degree at most four in \(M\). Include the same ordered pair twice only if desired; the proof works also when \(F=G\). The zero in \(M=0\) causes no difficulty.

**Proof.** First, \(\dim W_{MF}\le1\) exactly when \(M|_{W_F}\) has rank at most one. When that restriction has rank two, it is an isomorphism onto the two-dimensional image \(MW_F\). The support of \(MF\) is then exactly that image because the inverse on the image recovers \(F\) and contractions span \(W_F\). In this case \(MF\) has the same type as \(F\) and the projective lines are precisely its mapped ones. This holds also conversely for type O: any U or V representation of \(MF\) must use vectors in its flattening support, since for independent vectors the indicated tensor has two-dimensional support equal to their span. The inverse on that plane would therefore give a U or V representation of \(F\). In particular no new U or V types arise by a rank-two restriction of a singular ambient matrix.

If the restriction has rank at most one, \(MF\) is degenerate and \(Z\) has rank at most one. Hence (4) is automatically true. Conversely if \(\delta\ne0\), the restriction necessarily has rank two and both tensors are nondegenerate. We therefore only need the source's Definition 4.1 compatibility in rank-two planes.

For any two planes \(U,V\subset\mathbb C^3\) with one-dimensional bilinear annihilators, their annihilator vectors are orthogonal if and only if the cross pairing has rank at most one ([CI, Proposition 4.8]). To reconstruct: the map \(V\to U^*\) induced by the bilinear form has kernel \(V\cap U^\perp\). Its rank is at most one exactly when the line \(U^\perp\) lies in \(V=(V^\perp)^\perp\); equivalently their annihilator lines pair to zero. This argument uses nondegeneracy of the ambient bilinear form, not nonisotropy of either plane. In (3) the cross pairing for \(MF,G\) is \(Z\), so compatibility by clause 1 of Definition 4.1 is exactly \(\delta=0\).

If \(\delta\ne0\), the other two clauses of that definition require both tensors to have the same special type. In U–U the uniqueness of the unordered two projective lines shows that the allowed zero pairings are exactly diagonal or antidiagonal cross matrices; rescaling the lines never affects zeros. The union of those two patterns is equivalent to all four products of a diagonal and an off-diagonal entry being zero. Indeed if neither of the two groups of entries is identically zero, one of their products is nonzero. Including the factor \(\delta\) makes the equations valid in the rank-one alternative as well. In V–V the other compatibility clause is precisely orthogonality of the two distinguished lines, \(Z_{11}=0\). Again the factor \(\delta\) includes the rank-one alternative. For every other pair type neither extra clause is available, leaving \(\delta=0\). This proves (4) for all ambient \(M\). \(\square\)

This proof treats even O–O ordered pairs directly from the source definition, without needing to infer which \(\mathcal G\)-to-\(\mathcal G\) constraints are implicit in the grouped restatement in §4.5.2. It exactly tests Theorem 4.4 and its compatibility definition, including all original ordered pairs and the empty word. In particular no additional condition on the nonzero matrix products is substituted for the original criterion.

## 3. A finite matrix-product test with constant dimension

Let \(\mathcal M=\langle I,\mathcal B\rangle\) be the monoid of all finite products of the binary matrices. For \(M\in M_3(\mathbb C)\) let
\[
                v(M)=\left(\prod_{i,j}M_{ij}^{\alpha_{ij}}
                                 \ :\ |\alpha|\le4\right)
                         \in\mathbb C^N
\tag{5}
\]
be its vector of all ordinary commutative monomials of degrees zero through four, including the constant one. The number is (1), and all polynomial equations (4) are linear functionals of this vector.

For each \(B\in\mathcal B\), right multiplication \(M\mapsto MB\) is a linear map on the nine matrix entries. Substitution into monomials of degree at most four thus gives an induced linear map \(L_B\) on \(\mathbb C^N\) such that
\[
                              v(MB)=L_B v(M).
\tag{6}
\]
This is the usual finite-degree affine-invariant or monomial-lift mechanism; no inverse of \(B\) is needed. The number of coordinates in (5) is fixed, unlike a general high-degree tensor lift.

Start with \(v(I)\) and an associated empty word. Repeatedly scan the currently independent word vectors and all \(B\in\mathcal B\). When \(v(MB)\) is outside their current linear span, append it with the actual product word. Continue until no addition occurs. This finite algorithm has at most \(N-1=714\) additions beyond the initial vector. At every stage every stored vector is an actual monoid product; every appended vector extends a previously stored word by one letter, so its word length is at most the number of additions so far. At termination the span is invariant under all \(L_B\) by (6), so it contains \(v(M)\) for every monoid word by induction on length. Conversely it is spanned by actual such words. Thus the final list \(\mathcal W\) of at most \(715\) actual words of length at most \(714\) satisfies
\[
            \operatorname{span}_{\mathbb C}\{v(M):M\in\mathcal M\}
            =\operatorname{span}_{\mathbb C}\{v(M_w):w\in\mathcal W\}.
\tag{7}
\]
In fact this establishes the universal length bound independently of implementation: the spaces of words of length at most \(j\) stabilize at the first nonincrease, then stay equal forever. Their dimensions start at one and increase strictly at every earlier step, so stabilization occurs by length \(N-1\). The algorithm avoids enumerating all short words, although since the length bound is an absolute constant, exhaustive short-word testing is itself polynomial in the number of generators.

Every linear functional on (7) vanishes for all monoid words if and only if it vanishes on these selected words. Apply that equivalence to all the polynomials (4) for all ordered pairs. By Lemma 1 this exactly tests the second condition of [CI, Theorem 4.4] for all products; because \(I\) is included it tests the first condition as well. A failed equation identifies a stored word and a failing ordered pair. Thus the source's infinite implicit multiplicative-closure test is equivalent to a constant-length product condition and a small universal certificate basis. This is an algebraic span computation, not computation of the Zariski closure or its vanishing ideal.

## 4. Obtaining the frames from the original tensor data

We next prove polynomial recognition and exact recovery of the needed projective lines from the raw signatures without assuming that their decompositions are part of the input. This section also handles separately encoded algebraic entries without needing to construct the compositum of *all* the input fields.

### 4.1 Support planes and cubic probes

Obtain a basis of \(W_F\) by testing flattening columns against one or two previously independent columns. On the symmetric table, columns are indexed by the three counts summing to \(r-1\), each consists of three entries indexed by adding one to the counts, so their enumeration is polynomial in table size. Each rank check uses at most nine entries. A full column basis of size two gives the support plane; the stated assumptions can also be checked by rejecting flattening rank different from two.

For an order-\(r\) tensor, \(r\ge3\), write \(T_i(F)\in\operatorname{Sym}^3(\mathbb C^3)\) for contraction of \(r-3\) modes against the standard coordinate covector \(e_i^T\), \(1\le i\le3\). It is just the 27 tensor entries with those remaining modes all fixed to \(i\). Consider the at most six cubic probes
\[
                      T_i(F),\quad T_i(F)+T_j(F)\quad(i<j).
\tag{8}
\]
Every probe uses at most 54 raw entries. These are ordinary tensor contractions, not derivatives with variable coefficients; at \(r=3\) they reduce to \(F\) or \(2F\). All lie in \(\operatorname{Sym}^3(W_F)\).

**Lemma 2 (constant cubic probes).** If \(F\) is type U, at least one probe (8) is a nondegenerate type U cubic with exactly its same two projective lines. If \(F\) is type V, at least one probe is a nondegenerate type V cubic with exactly its same distinguished line.

**Proof.** For U write \(F=a u^r+b v^r\), with both coefficients nonzero. The probe \(T_i\) has coefficients \(a u_i^{r-3}\) and \(b v_i^{r-3}\) on the same two cubic powers. For \(r=3\) use \(T_i=F\). For \(r>3\), if a coordinate is nonzero for both vectors, choose it. Otherwise their coordinate supports are disjoint; choose \(i\) in the support of \(u\) and \(j\) in the support of \(v\). The sum probe then has both coefficients nonzero, with no possibility of cancellation, and preserves the lines.

For V write \(F=\lambda x^r+\mu\operatorname{Sym}(x^{r-1},y)\), \(\mu\ne0\), \(x,y\) independent. Pick \(i\) with \(x_i\ne0\). With the sum convention for symmetrization its cubic probe is
\[
 \left(\lambda x_i^{r-3}+\mu(r-3)x_i^{r-4} y_i\right)x^3
          +\mu x_i^{r-3}\operatorname{Sym}(x,x,y).
\tag{9}
\]
When \(r=3\) the second summand in the parenthesis is absent (the expression is well-defined since \(x_i\ne0\)). The coefficient of the tangent term is nonzero, so the probe is a nondegenerate type V cubic preserving the distinguished line by the source uniqueness result. \(\square\)

### 4.2 Recovering lines from a cubic

For every probe with flattening rank two, recover its possible special cubic types and their projective lines by fixed-size polynomial systems over its coefficient field. We give explicit systems, so no tensor-decomposition algorithm or numerical root fitting is assumed.

For U use complex variables \(u,v\in\mathbb C^3\) and impose the 27 coefficient equations
\[
                         P_{ijk}=u_i u_j u_k+v_i v_j v_k .
\tag{10}
\]
Require \(u,v\) independent, which is a finite disjunction of nonzero \(2\times2\) minors and can be encoded by introducing an inverse variable in each checked branch. The polynomial degree and number of variables are absolute constants. If there is a solution, [CI, Proposition 2.13] says the two projective lines are unique up to order; any solution recovers them. All normalized representations differ only by multiplication of each vector by a cube root of unity and swapping, so the solution set of (10) with independence is finite.

For V it is enough to obtain the line of \(x\). Use one of three affine charts \(x_i=1\), and one vector \(y\) from a fixed basis of the two-dimensional plane \(W_P\), requiring \(x,y\) independent. Solve the coefficient system
\[
                     P=\lambda x^3+\mu\,\operatorname{Sym}(x,x,y),
                            \quad \mu\ne0.
\tag{11}
\]
Every genuine tangent cubic admits such a representation for some chart and one of the two chosen plane basis vectors: its true distinguished vector spans \(x\), its original complementary vector is a linear combination of \(x,y\) with nonzero \(y\)-coefficient, and a multiple of \(x\) in that complementary vector merely changes \(\lambda\). Conversely any solution is a V-type cubic. The distinguished projective line is unique by [CI, Proposition 2.14], and the chart determines \(x\). For that \(x\) the two tensors \(x^3\) and \(\operatorname{Sym}(x,x,y)\) are independent, so \(\lambda,\mu\) are unique for that chosen \(y\). Each chart/choice thus has either no solution or a finite set (in fact one tuple if feasible). Again the number of unknown coordinates, constraints and degrees is fixed.

Standard effective algebraic geometry in fixed numbers of variables and bounded degree computes a solution with explicitly encoded algebraic coordinates, or decides no solution, in polynomial bit time. One may use real-algebraic sample-point algorithms after splitting real and imaginary parts; here all equations are over a fixed-count compositum of the probe entries, and an explicit embedding of that field is available. No assumption that the cubic solution is rational is needed. We spell out the field-size and bit complexity below. The two types cannot both occur by the source rank distinction for cubic tensors.

### 4.3 Verify the whole tensor, not just a cubic

A special cubic probe does not by itself certify that the full tensor has that type. For each candidate from (10) or (11), perform an exact full tensor test.

For a U candidate, use its independent projective vectors \(u,v\), check they lie in \(W_F\), and form the two entries of \(u^r,v^r\) at each symmetric tensor coordinate by ordinary powers. Check whether \(F\) lies in their linear span with both coefficients nonzero. They are linearly independent: there exist dual covectors separating \(u\) and \(v\), so evaluation of the pure powers separates them. Thus scanning tensor entries finds two positions where the two-column coefficient matrix has nonzero determinant. Solve the resulting two-by-two system for coefficients \(a,b\), reject if either is zero, and check every symmetric tensor entry exactly. This is necessary and sufficient for the U representation in §2, since all nonzero complex scalars admit \(r\)-th roots.

For a V candidate, verify \(x\in W_F\) and choose a vector \(y\) from the previously computed basis of \(W_F\) independent of it. Test membership in the span of \(x^r,\operatorname{Sym}(x^{r-1},y)\) with nonzero coefficient of the tangent term. These tensors are independent as can be seen in the basis \(x,y\): their monomials are distinct. Solve coefficients by scanning for two independent entries as above, then check all entries exactly. At a symmetric coordinate with counts \(k_1,k_2,k_3\), the second tensor's value is explicitly
\[
         \sum_{i:k_i>0} k_i y_i x_i^{k_i-1}
                        \prod_{j\ne i} x_j^{k_j},
\]
so zero components and zero exponents cause no division. Nonzero tangent coefficient guarantees the chosen type. A true V tensor with that distinguished line has such a representation for every independent \(y\) in its plane by the same complementary-basis argument used for (11).

By Lemma 2, if the full tensor is U or V, at least one of the six probes supplies its correct lines and the corresponding full test succeeds. Conversely a successful full test certifies the type by definition. If none succeeds the tensor is O. The projective uniqueness results guarantee consistency of any successful special frames, but only one per tensor is needed. This completes exact preprocessing of all raw inputs.

## 5. Polynomial bit complexity for arbitrary individually algebraic entries

All computations just described have polynomial bit complexity, including when the algebraic entries are presented individually in different fields. A crucial point is that the number of input algebraic numbers simultaneously needed for each calculation is an absolute constant, not the number of tensors, tensor entries, or binary matrices.

We use the classical computational-algebraic facts that a fixed number \(c\) of explicitly isolated algebraic numbers of degrees at most \(D_{\rm in}\) and coefficient bit heights at most \(H_{\rm in}\) can be placed in a common primitive-element number field of degree at most \(D_{\rm in}^{c}\), with polynomial bit-size representation and polynomial-time arithmetic/rank/equality operations (for fixed \(c\)). This follows by iterating the primitive-element theorem and resultants, using polynomial-time exact univariate factorization and complex root isolation to select the specified embeddings. Degree and logarithmic height bounds under addition and multiplication of a fixed number of algebraic numbers are polynomial in the input parameters. A polynomial power of any already represented algebraic number is computed by repeated squaring; its coordinates and bit heights grow at most polynomially in the exponent and original parameters. In particular powers up to the input arity are safe, including their possibly large numerical absolute values. These standard algorithms do not require an oracle for arbitrary real or complex numbers. Fixed-dimensional algebraic solution sampling of bounded-degree systems over such explicit fields is likewise polynomial: reduce to a fixed number of real variables for real and imaginary parts, include the isolating algebraic-coefficient descriptions using a fixed number of coefficient/root variables, and apply fixed-dimensional real algebraic quantifier elimination/sample-point algorithms. Input polynomial degrees (including coefficient minimal degrees) and binary coefficient heights remain polynomial, and the resulting algebraic degrees and bit heights are polynomial as well.

Here are the exact applications of these facts.

* **Support and cubic probes.** Testing a support column against at most two existing ones uses a bounded number of original entries; the selected support vectors consist entirely of original entries. Each cubic probe uses at most 54 input entries, and each cubic-solving system uses only those and a bounded number of chosen support coordinates. Fixed-size systems (10),(11) thus produce algebraic vectors of polynomial description size. To solve coefficients in a full high-arity test, scan for two independent coordinate pairs of already represented pure or tangent tensors, each computed as a product/sum of at most three powers. The corresponding two entries of \(F\) are the only new input algebraic numbers needed to solve its two-by-two system. Every subsequent single coordinate comparison needs only the fixed algebraic data of the candidate frame and its two coefficients, plus the one raw input coefficient being checked. That comparison does not permanently adjoin the latest coefficient. Thus the possibly large number of unrelated coefficient fields never makes a single compositum exponential in their count. The number of coordinate comparisons is polynomial, and \(r\) is bounded by table size.

* **Matrix-product span.** Maintain only actual stored word matrices \(M_w\), never arbitrary linear combinations as the basis vectors. Each basis word has length at most714, and at most715 basis words are ever stored. Therefore their matrix entries involve at most \(9\cdot715\cdot714\) original generator entries (a fixed constant, even if the actual number is much smaller). A candidate tested for addition involves at most one additional generator's nine entries. The basis-rank calculation in (7) uses at most this fixed number of underlying algebraic inputs and an absolute-dimensional rational/algebraic matrix. It is hence polynomial bit time by the above field bounds. Failed candidates' fields may be discarded; the retained word products, not field embeddings accumulated over all failed tests, are the canonical stored data. Word lengths are constant and each monomial degree is at most four, so their bit heights stay polynomial. There are at most \(O(N^2|\mathcal B|)\) candidate checks under full repeated scans.

* **Final pair tests.** Each of the polynomial equations (4) evaluated at one of the at most715 stored products uses only the fixed-size frames of the two tensors and that one word matrix. Their algebraic representations have polynomial size by the preceding points, and the number of algebraic operands is bounded by an absolute constant. Thus the evaluation and exact zero test are polynomial. There are at most \(4N|\mathcal F|^2\) such evaluations.

This proves the full deterministic polynomial bit bound. If the tensors' entries are Gaussian rationals or already in one well-controlled explicit number field, the same argument is simpler. We made the more general individual-field issue explicit because declaring exact algebraic arithmetic unit cost, or multiplying fields from every independent input entry, would not establish the promised bit complexity.

As a weaker immediate version, if special-type frames are supplied and arithmetic with exact complex data is counted at unit field-operation cost, §3 alone gives a direct polynomial algebraic-operation test, even for transcendental coefficients modeled by such an oracle. Our finite-input theorem does not need that oracle interpretation.

## 6. Consequences and exact prior boundary

The new recognition result does not depend on whether a singular generating matrix appears. It depends on the degree-four upper bound of the *specific* compatibility polynomials (4), not on a degree bound for the defining ideal of the whole matrix monoid. In particular this is not a general polynomial-time algorithm for computing an unrestricted singular-matrix-semigroup Zariski closure. The finite-word obstruction statement also gives an explicit constant length, 714, independent of the number of tensors, the arities, coefficient heights, and binary signatures; no minimality of this bound is claimed.

[CI] Jin-Yi Cai and Jin Soo Ihm, *Group Action and Spin Representation Lead to a Holant* Complexity Dichotomy on Domain Size 3*, arXiv:2610.04750v1, actual https://arxiv.org/abs/2610.04750 and https://arxiv.org/pdf/2610.04750 . Submitted October 3, 2026. Definition 4.1 (printed p.41), Theorem 4.4 (p.45), Propositions 4.7–4.8 (pp.46–47), §4.5.2 and the explicit open question §4.5.3 (p.48) are the exact antecedent and question. Propositions 2.10, 2.13 and 2.14 give the symmetric-rank distinction and projective uniqueness used in §§2,4. Their Theorems 8.13 and 9.11 already establish the applicable dichotomy, and we rely on them only for translating recognition of the criterion into the known complexity classification. The authors themselves note that pairwise conditions are polynomial equations on the matrix monoid and use effective Zariski closure to prove decidability. That algebraic formulation and qualitative decidability are expressly credited; the new proof bounds the degrees by four directly from the compatibility definition and solves the exact decision via a constant-size monomial span and raw-input preprocessing.

[MS] Markus Müller-Olm and Helmut Seidl, *Computing polynomial program invariants*, Information Processing Letters 91(5) (2004), 233–244, the classical degree-bounded polynomial-invariant reduction to a linearized state space; also Michael Karr's earlier linear invariant algorithm. [HOPW] Ehud Hrushovski, Joël Ouaknine, Amaury Pouly, James Worrell, *Polynomial invariants for affine programs*, LICS 2018, actual author PDF https://people.mpi-sws.org/~joel/publications/zariski18.pdf , gives effective Zariski closure for rational matrix semigroups, cited in [CI]. [NPSSW] Klara Nosan, Amaury Pouly, Sylvain Schmitz, Mahsa Shirmohammadi, James Worrell, *On the computation of the Zariski closure of finitely generated groups of matrices*, arXiv:2106.01853 corrected version, actual https://arxiv.org/pdf/2106.01853 , §1.1 Theorem 1 discussion, credits the [MS] reduction in the bounded-degree setting. Monomial-span reachability in §3 is not asserted as a new general algorithm; its exact constant bound/application to the source's particular polynomial tests and the raw input recovery are the new conclusions. The use of standard fixed-dimensional quantifier elimination/real algebraic sampling and primitive-element exact algebraic arithmetic is likewise classical.

Own exact canonical gate: actual main46c0024298ab3cd24add0667471ac36be45f1826, personally inspected complete untruncated recursive trees Algebra4625, Algorithms38, Archive20, Combinatorics3619, Complexity-Theory94, Complexity20, Computer-Science567, Control-Theory41, Dynamical-Systems224, Dynamics29, Graph-Algorithms1405, Graph-Theory5909, Linear-Algebra871, Logic37, Numerical-Linear-Algebra179, Papers160, Quantum-Information777, Theoretical-Computer-Science1837, notes3236, papers89. Holant/Cai-Ihm/SpinRepresentation/annihilator/signature/tractability aliases retrieved only the distinct Aivasiliotis–Gobel–Roth–Schmitt uncoloured parity Holants trichotomy (Jan1); no same question path. Direct actual source and independent native dual current 17:38 UTC, AIRR5,411/WRS14,045: no exact §4.5.3 polynomial-time recognition proof retrieved. Closest 2025 real domain-three geometric dichotomy and older Boolean/single-ternary function criteria are different. Explicit Hexagon and direct alternate wording searches returned the original source and these adjacent antecedents only. Independent cold mathematical reconstruction: prior and combinatorics lanes each checked the entire mathematical proof (31,937-byte version), including the exact source definitions, rank-two image preservation, every compatibility polynomial, bounded word basis, cubic probes, full tensor tests, and constant-count compositum bit bounds; both reported HARD with no gap. Director independently reconstructed the same core and reported HARD, including the singular-matrix case and the individually encoded algebraic bit complexity. Final freeze January 2, 2027, after these checks. No Lean verification or external refereeing is claimed.

No claim about evaluating Holant beyond the already proved [CI] dichotomy, or polynomial recognition in other classes of Theorem 4.9, or arbitrary matrix closure computation. The exact result is the affirmative polynomial-time answer to the question of §4.5.3, with an alternative to computing the Zariski closure.
