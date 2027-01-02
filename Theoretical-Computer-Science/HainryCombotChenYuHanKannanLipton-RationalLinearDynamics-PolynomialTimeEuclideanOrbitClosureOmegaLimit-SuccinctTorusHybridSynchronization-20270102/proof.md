# Exact polynomial-time point membership in Euclidean orbit closures of rational linear dynamical systems

January 2, 2027. Candidate complete proof.

## 1. Scope and theorem

Let \(A\in\mathbb Q^{d\times d}\) and \(x,y\in\mathbb Q^d\), with ordinary binary rational input. Consider discrete dynamics \(X_j=A^j x\), \(j\in\mathbb Z_{\ge0}\), and continuous dynamics \(X(t)=e^{tA}x\), \(t\in\mathbb R_{\ge0}\). Their **Euclidean** orbit closures are taken in \(\mathbb R^d\), not in the Zariski topology. Define the \(\omega\)-limit set to be all limits along times tending to infinity; it does not include an isolated point reached only at a finite time.

Hainry [H, 2008] establishes computability and semialgebraicity of the full continuous linear \(\omega\)-limit set, using Jordan decompositions and algebraic relations. Classical descriptions of discrete torus closures via integer multiplicative relations and Kronecker's theorem are used widely in linear-system verification; e.g. Karimov [K, ICALP 2025, §3.2] and Ben-Amram–Genaim–Ouaknine–Worrell [BGOW, §2.1.6]. These are exact qualitative antecedents. Kannan–Lipton [KL] and Chen–Yu–Han [CYH], respectively, prove polynomial-time decidability of **exact finite-time** point reachability in discrete and continuous rational linear dynamics. The present contribution is the polynomial bit-complexity of the topological limit problem, and polynomial-size descriptions of the entire limit set.

**Theorem 1.** In either time model, given \(A,x,y\) as above, membership of \(y\) in the \(\omega\)-limit set can be decided in deterministic polynomial time in the binary input length. Membership in the full Euclidean orbit closure can also be decided in deterministic polynomial time.

**Theorem 2.** From \(A,x\) alone one can compute, in deterministic polynomial time, an exact semialgebraic description of the \(\omega\)-limit set by a polynomial-size system of rational polynomial equations and inequalities with auxiliary existential real variables, each equation of degree at most two after introducing arithmetic-circuit variables. In fact, after computing polynomial-size isolating representations for certain algebraic constants, the description is a conjunction of equalities in the target coordinates given by arithmetic circuits of polynomial size over those constants. The latter description has no quantified variables and does not require expanding large exponents into dense polynomials.

If the \(\omega\)-limit set is nonempty, it is homeomorphic, by an explicitly described injective real-linear embedding on torus coordinates, to a closed subgroup of a finite product of unit circles. Its torus dimension and number of connected components (the latter as a binary integer) can be computed in polynomial time. In continuous time this group is connected. In discrete time its finite component group is cyclic, as for any compact monothetic abelian group.

**Theorem 3 (synchronized discrete–continuous dynamics).** Suppose there are finitely many rational discrete systems \(A_i,x_i\) and finitely many rational continuous systems \(B_j,u_j\), all observed at the same nonnegative integer clock \(n\). Their joint \(\omega\)-limit set of
\[
 (A_1^n x_1,\ldots,A_r^n x_r,e^{nB_1}u_1,\ldots,e^{nB_s}u_s)
\]
is exactly the Cartesian product of the joint discrete \(\omega\)-limit set (with one shared discrete time among its factors) and the joint continuous \(\omega\)-limit set (with one shared continuous time among its factors). Thus rational point membership, succinct semialgebraic construction, topology, and emptiness of the synchronized joint \(\omega\)-limit set also have deterministic polynomial-time algorithms in the total input size. Rational point membership in the full Euclidean closure of this synchronized hybrid orbit is also in deterministic polynomial time. This does not assert a Cartesian product between two discrete factors or between two continuous factors with the same clock. It is the discrete-versus-continuous separation that is automatic for rational system data, by the transcendence argument in §6. In particular continuous systems sampled at any positive rational step have the same \(\omega\)-limit sets as their continuous-time versions.

The computational input that makes these results possible is Combot's polynomial-time additive and multiplicative relation algorithms for roots of arbitrary squarefree rational polynomials [C, actual Theorem 1, online 2025, journal 2026]. This crucial theorem is neither asserted nor reproved as new. It replaces constructions using the full splitting field, which may have degree factorial in the matrix order, or a brute-force basis search after Masser's bound. The reduction below uses only rational cyclic modules of dimension at most \(d\), single-polynomial root isolation, and exact integer-lattice preimages and inclusions. No numerical near-relation is used as an exact certificate.

The scope concerns point membership in the exact closure and an exact description of the \(\omega\)-limit set; it does **not** give polynomial-time arbitrary semialgebraic reachability, positive-radius hitting or safety with an externally prescribed threshold, descriptions of the finite transient orbit by polynomial-size algebraic data, or a resolution of the general Skolem/Positivity problems.

## 2. The rational cyclic module and all finite limit points

If \(x=0\), both orbits and limit sets are the singleton \(\{0\}\); this case is trivial. Henceforth assume \(x\ne0\). Let
\[
 V=\operatorname{span}_{\mathbb Q}(x,Ax,A^2x,\ldots),\qquad
 \ell=\dim_{\mathbb Q}V\le d.
\]
The vectors \(x,Ax,\ldots,A^{\ell-1}x\) are a basis: at the first linear dependence among successive powers, all further powers lie in the span by multiplication by \(A\). There is a unique monic polynomial \(p\in\mathbb Q[z]\) of degree \(\ell\) with \(p(A)x=0\). The matrix of \(A|_V\) in this basis is its companion matrix. The rational-linear map
\[
 \mathbb Q[z]/(p)\longrightarrow V,\qquad f\longmapsto f(A)x
 \tag{1}
\]
is a vector-space isomorphism intertwining multiplication by \(z\) with \(A\); it extends to real and complex vector spaces. In particular in the cyclic representation the initial vector is the class of the constant polynomial 1. All these statements hold for nonnormal and nondiagonalizable \(A\), even singular \(A\).

Both orbits remain in \(V_\mathbb R\), a closed real linear subspace. If a proposed rational \(y\) is not in \(V_\mathbb R\), it is outside both closures. This test is exactly rational linear algebra: a rational-coefficient linear system with a rational right-hand side and any real solution also has a rational solution, by row reduction. Otherwise compute the unique polynomial \(f_y\in\mathbb Q[z]\) of degree less than \(\ell\) with \(y=f_y(A)x\). The entries of the Krylov basis, \(p\), and \(f_y\) have polynomial bit size and are computed in polynomial time. Indeed multiply by a common integer denominator for \(A\) and \(x\), whose binary length is at most the sum of the input denominator lengths. Powers only up to \(d\) are required, and the integer numerators grow by at most repeated factors bounded by the largest entry and \(d\); exact rational row reduction and determinants have polynomial bit-size bounds. Subsequent rational polynomial operations likewise have polynomial bit complexity in the displayed dimensions and coefficient lengths. We do not compute a common splitting field to perform (1).

For the proof alone, factor over \(\mathbb C\):
\[
 p(z)=\prod_{\lambda}(z-\lambda)^{m_\lambda}.
\]
The complex Chinese remainder map identifies the cyclic module with a direct sum of local algebras \(\mathbb C[w]/(w^{m_\lambda})\) with \(z=\lambda+w\). The real subspace corresponds to complex conjugation compatibility. It is an invertible linear change of coordinates between finite-dimensional spaces, hence convergence and divergence tests can be done in these coordinates. The initial element is 1 in every factor.

For discrete time its \(\lambda\)-component is \((\lambda+w)^j\) modulo \(w^{m_\lambda}\), and for continuous time it is \(e^{t\lambda}\sum_{a=0}^{m_\lambda-1}t^a w^a/a!\). This follows by the binomial theorem and exponential series. In discrete time \(\lambda=0\) gives zero component for \(j\ge m_0\). Classify a root as stable, neutral or unstable according respectively as \(|\lambda|<1\), \(|\lambda|=1\), \(|\lambda|>1\) in discrete time, and \(\operatorname{Re}\lambda<0\), \(=0\), \(>0\) in continuous time.

If any unstable root is present, the modulus of its scalar coefficient diverges at every time tending to infinity. If any neutral root has \(m_\lambda\ge2\), the modulus of its \(w\)-coefficient diverges: it equals \(j\) in the discrete modulus-one case, and \(t\) in the continuous purely imaginary case. Thus in either situation no sequence of times tending to infinity has a finite limit, and the \(\omega\)-limit set is empty. There is no possibility of cancellation between distinct local factors, since the CRT coordinate projection is a fixed continuous linear map. Conversely, if every root is stable or neutral and every neutral root is simple, then the stable factors tend to zero, including their nilpotent coordinates (exponential decay dominates each fixed polynomial factor), while every neutral scalar has modulus one. In this case the orbit is bounded and the limit set is nonempty by compactness, and its precise structure is given by the rotating neutral tuple.

These root-type tests are polynomial bit-complexity operations. Factor \(p\) over \(\mathbb Q\) by classical rational polynomial factorization and isolate the distinct complex roots to certified rational boxes. To decide \(\lambda\)'s stability at the modulus-one or imaginary-axis boundary exactly, use the normalized real algebraic comparisons of \(\lambda\bar\lambda\) with 1 or \(\lambda+\bar\lambda\) with 0, respectively. The product or sum is a root of the characteristic polynomial of the product or sum of two commuting companion tensor factors (dimension at most \(\ell^2\)). Its coefficients have polynomial bit length, and root separation for a univariate integer polynomial gives polynomial bits of precision sufficient to identify its value among its distinct roots. Thus there is an exact comparison even on the boundary, with no ambiguous numerical tolerance. Equivalent classical complex algebraic number arithmetic of bounded pairwise degree gives the same complexity. Repeated irreducible factor powers are obtained by gcd/factorization and give \(m_\lambda\) exactly.

There is a useful rational refinement in the nonempty case: every irreducible factor of \(p\) contains either stable roots only, or neutral roots only. In discrete time, an irreducible factor with a modulus-one root \(\lambda\) also contains \(\bar\lambda=1/\lambda\). Its reciprocal polynomial shares a root and is therefore proportional to the original factor (the factor has nonzero constant). Its roots are closed under inversion. Hence any stable root of that factor would force an unstable reciprocal, impossible by the nonemptiness test. In continuous time, an irreducible factor with a purely imaginary root \(\lambda\) contains \(-\lambda=\bar\lambda\); its sign-reflected polynomial is proportional to it and the roots are closed under negation. A root of strictly negative real part would force one of positive real part. The rational factors \(z\) or \(z\pm1\) at exceptional real neutral roots obey the same conclusion directly. Consequently the factorization
\[
 p=p_{\rm st}\,p_{\rm ne},\qquad \gcd(p_{\rm st},p_{\rm ne})=1
 \tag{2}
\]
can be computed over \(\mathbb Q\), with \(p_{\rm st}\) carrying every stable factor with its full multiplicity and \(p_{\rm ne}\) exactly the simple neutral factors. Either polynomial may be 1; the neutral polynomial is squarefree. Thus one need not describe the stable subspace using any large algebraic extension.

For a rational or real point \(y\) represented by a polynomial \(f_y\) through (1), its stable coordinates are all zero if and only if
\[
 p_{\rm st}\mid f_y .
 \tag{3}
\]
Indeed this is precisely the condition that it vanish modulo every \((z-\lambda)^{m_\lambda}\) in the stable components. It is an exact rational divisibility test for rational \(y\), and a rational linear condition on its coefficient vector for a variable real \(y\).

## 3. Neutral torus closures and exact lattice inclusion

Assume the \(\omega\)-limit set is nonempty and let \(\lambda_1,\ldots,\lambda_h\) be all the distinct roots of \(p_{\rm ne}\), including both members of each complex conjugate pair. The case \(h=0\) means the whole orbit tends to zero and is already solved. In discrete time define the integer multiplicative relation lattice
\[
 L_{\rm dis}=\{b\in\mathbb Z^h:\ \lambda_1^{b_1}\cdots\lambda_h^{b_h}=1\}.
 \tag{4}
\]
In continuous time define the integer additive relation lattice
\[
 L_{\rm con}=\{b\in\mathbb Z^h:\ b_1\lambda_1+\cdots+b_h\lambda_h=0\}.
 \tag{5}
\]
For convenience write \(L\) for the appropriate lattice. Let
\[
 \mathcal T_L=
 \{(z_1,\ldots,z_h)\in (S^1)^h : \prod_i z_i^{b_i}=1 \text{ for all } b\in L\}.
 \tag{6}
\]
The closure of the neutral tuple at nonnegative times is exactly \(\mathcal T_L\), and every point of (6) is reached as a limit along times tending to infinity.

We recall the standard compact-torus character criterion (equivalently Kronecker's theorem): a closed subgroup of a torus equals the set of points on which all its annihilating integer characters take value 1. For the closed subgroup generated by the tuple \(\lambda\) of unit complex numbers, the annihilating characters are exactly (4). For continuous time, put \(\lambda_i=i\nu_i\) with \(\nu_i\) real. The character along the time orbit is \(e^{it\sum_i b_i\nu_i}\) and is identically 1 for all real times precisely when the sum vanishes, which is (5). This proves the full group closure. To check the forward tails as well, every nonnegative-time rotation orbit in a compact torus has arbitrarily late approximate returns to its identity: for discrete time, take a convergent subsequence of the positive integer powers, selected with gaps tending to infinity, and differences of successive times converge to the identity in the group; the same argument applies to integer samples of the continuous rotation. Negative times are limits of positive times by adding such return times, and any fixed orbit time can be approximated along a diverging positive sequence in the same way. A diagonal sequence then gives all closure points along diverging times. No dense negative-time path assumption is needed.

Inside (6), complex conjugate coordinates automatically obey \(z_j=\overline{z_i}\) whenever \(\lambda_j=\bar\lambda_i\), since in the discrete case \(\lambda_i\lambda_j=1\), and in the continuous case \(\lambda_i+\lambda_j=0\). These are the corresponding relations with exponents one; in the continuous zero root case the coordinate is forced to 1. For real neutral roots \(+1\) and \(-1\) in discrete time the appropriate order-one or order-two relation also holds. Accordingly (6) already lies in the real-conjugate locus of the CRT decomposition.

Let \(z_i=f_y(\lambda_i)\). The CRT description and stable-zero condition give the exact point-membership test
\[
 y\in\omega(X)\quad\Longleftrightarrow\quad
 y\in V_{\mathbb R},\
 p_{\rm st}\mid f_y,\
 |z_i|=1\ \ (1\le i\le h),\
 L\subseteq L(z),
 \tag{7}
\]
where
\[
 L(z)=\{b\in\mathbb Z^h:\prod_i z_i^{b_i}=1\}.
\]
Necessity of the stable condition and neutral modulus is immediate from §2. The relation condition is exactly membership of the target neutral tuple in (6). Conversely every point satisfying these has the stated neutral limit along arbitrarily late times while stable coordinates vanish, so the inverse CRT map makes the original sequence converge to \(y\). This proves (7) for all real \(y\); the complexity assertion only concerns rational \(y\).

We next justify every arithmetic step of (7) in polynomial time, without using the potentially exponentially large compositum of all the roots. For rational \(y\), let \(C\) be the rational companion matrix of \(p_{\rm ne}\). Reduce \(f_y\) modulo this polynomial and compute \(f_y(C)\) by matrix Horner evaluation. Its characteristic polynomial is
\[
 Q_y(z)=\det(zI-f_y(C))=\prod_{i=1}^h(z-f_y(\lambda_i)).
 \tag{8}
\]
This identity follows by diagonalizing \(C\) over \(\mathbb C\), possible because \(p_{\rm ne}\) is squarefree. It is used only as an identity; the computation of (8) uses a rational matrix of order \(h\le d\). All entries and coefficients have polynomial bit size by the elementary bounds of §2. Remove repeated factors by \(Q_y/\gcd(Q_y,Q_y')\) and obtain its monic squarefree part \(Q_y^{\rm sf}\); the distinct values \(z_i\) are its roots. Certified complex root isolation of \(p_{\rm ne}\) and \(Q_y^{\rm sf}\), and polynomial evaluation in each isolating box at sufficiently large polynomial precision, identify each labeled \(z_i\) with its distinct root of \(Q_y^{\rm sf}\). To see that polynomial precision suffices, the root separation of \(Q_y^{\rm sf}\) is at least \(2^{-P(d,H)}\) for some fixed polynomial \(P\) in degree and coefficient bit length \(H\), and the derivative of \(f_y\) on a disk containing the roots of \(p_{\rm ne}\) is bounded by \(2^{P'(d,H)}\). Refining the input root boxes by their product separation margin makes the evaluation image fit into the unique target root's isolating neighborhood. Repeated target values are assigned the same root, not artificially separated. Checking \(|z_i|=1\) is the exact degree-at-most-\(h^2\) algebraic comparison already described in §2, now applied to (8). In particular a zero target coordinate is rejected before invoking multiplicative relations.

By [C, Theorem 1], the rational linear relations between all roots of \(p_{\rm ne}\) and the integer multiplicative relations between all its nonzero roots are computable in polynomial time in degree and coefficient bit size. In continuous time a rational basis of its additive relation space can be converted to the full integer lattice by clearing denominators in equations for the space and computing the saturated integer kernel (Smith or Hermite methods); in discrete time the multiplicative algorithm provides the full integer relation lattice including torsion effects. No saturation of the latter is allowed: for example a root \(-1\) has lattice \(2\mathbb Z\), not \(\mathbb Z\). This distinction is essential to the correctness of (7). These algorithms label roots by explicit isolating representations; the pairing in (8) thus uses the same root labels. The exact result [C] also computes multiplicative relations among the distinct roots \(\zeta_1,\ldots,\zeta_q\) of \(Q_y^{\rm sf}\) in polynomial time. All such roots are nonzero once the modulus test in (7) passes.

Let \(D\) be the \(q\times h\) zero-one matrix with \(D_{ji}=1\) when \(z_i=\zeta_j\), zero otherwise. Each column has exactly one 1; there may be any number of repeated target phases. If
\(\Lambda_\zeta=\{a\in\mathbb Z^q:\prod_j\zeta_j^{a_j}=1\}\), then
\[
 L(z)=\{b\in\mathbb Z^h: Db\in\Lambda_\zeta\}.
 \tag{9}
\]
It suffices to test (9) for each vector in the computed integer basis of \(L\). Lattice membership and inclusions are exact integer linear algebra with polynomial-time Smith/Hermite algorithm and multiplier matrices. In particular the total number of basis entries and their bit lengths are polynomial by the output bounds of [C] and standard integer normal form algorithms. This avoids exponentiating potentially huge integers into algebraic numbers with exponentially many bits or storing a compositum of many number fields. The only needed computations of powers are the low-degree matrix Horner evaluation and the integer matrix operations on compactly encoded exponents. It proves polynomial bit complexity of (7), completing the \(\omega\)-limit assertion of Theorem 1.

To pass to the full Euclidean orbit closure, observe in either time model that a point of this closure is either reached at a finite time or is an \(\omega\)-limit point. Indeed any times whose states approach the point either have an unbounded subsequence (then choose a diverging subsequence) or are bounded. A bounded discrete time sequence has a constant subsequence; a bounded continuous time sequence has a convergent subsequence, and the orbit map is continuous. The converse inclusions are tautological. Exact finite-time rational point reachability is in P by [KL] for \(A^j x\) and [CYH, Theorem 3] for \(e^{tA}x\), with precisely the rational input hypotheses used here. Running that prior decision procedure and (7) and disjoining their answers proves the full closure assertion. We claim no new result about the exact finite-time component.

## 4. Polynomial-size exact representation of the entire limit set

The computations in §2 up to the emptiness and cyclic module tests depend only on \(A,x\). If the answer is empty, output an inconsistent equation; if \(x=0\) or there are no neutral roots in the nonempty case, output the singleton condition \(y=0\). In the remaining case, retain the rational basis \(K=(x,Ax,\ldots,A^{\ell-1}x)\), the rational factor \(p_{\rm st}\), the isolated algebraic numbers \(\lambda_i\), and a basis \(b^{(1)},\ldots,b^{(r)}\) for the appropriate \(L\). All have polynomial bit size and are computed in polynomial time, as above. The limit set is exactly the real points satisfying the following finite system in real unknown polynomial coefficients \(c=(c_0,\ldots,c_{\ell-1})\) and their neutral coordinates:
\[
 \begin{split}
 y&=Kc,\qquad f(z)=\sum_{j=0}^{\ell-1}c_j z^j,\qquad p_{\rm st}\mid f,\\
 z_i&=f(\lambda_i),\qquad |z_i|^2=1 \quad (1\le i\le h),\\
 \prod_i z_i^{b_i^{(a)}}&=1 \quad (1\le a\le r).
 \end{split}
 \tag{10}
\]
This is just (7) before substituting a particular rational target; the proof of its correctness for arbitrary real \(y\) is already the analytic CRT and torus-closure proof, not an invocation of the rational point algorithm on real numbers. The stable divisibility constraint means that the coefficients of the remainder on division by the fixed monic polynomial \(p_{\rm st}\) vanish; those are rational linear forms in \(c\). The evaluation coordinates are algebraic linear forms in \(c\) over the real and imaginary parts of the constants \(\lambda_i^j\). These powers for \(j<\ell\) can either be reduced modulo the appropriate rational minimal polynomials or formed by repeated multiplication, using only one algebraic root at a time and polynomially many operations.

Each torus monomial in (10) may have enormous total exponent, but every exponent is in binary of polynomial bit size. On the unit circle negative powers can be replaced by positive powers of the complex conjugate, and multiplication/exponentiation by an integer represented in binary requires only a number of complex multiplication gates linear in its binary length, by repeated squaring. Express complex multiplication with two real bilinear equalities, and the final monomial equals one when its real part is one and its imaginary part is zero. Thus the system of relations in (10) has a polynomial-size arithmetic-circuit representation. The row basis \(K\) has full column rank, so \(c\) can be expressed as a rational linear function of \(y\) on the linear subspace \(V_\mathbb R\), via a fixed rational left inverse and linear membership constraints. This gives the claimed quantifier-free conjunction of circuit equalities over algebraic constants, without expanding large polynomials.

Alternatively we can remove algebraic constants from the language by introducing real and imaginary variables for each isolated root \(\lambda_i\), forcing its fixed rational polynomial equation and its isolating rational box. The isolation box contains exactly that one complex root; conjugate variables may be fixed jointly, or individually isolated. Polynomial equations in complex variables are expressed as pairs of real equations. Each evaluation of a rational polynomial and each arithmetic-circuit gate can be introduced via additional existential real variables with at most quadratic equations (addition, scalar multiplication and multiplication). Rational box constraints have degree one, and unit-circle constraints degree two. All coefficients and box endpoints are of polynomial bit size. The result is a polynomial-size existential real formula over rational coefficients for the exact \(\omega\)-limit set, with no hidden exponential expansion or full splitting field. This proves the representation part of Theorem 2. It does not entail polynomial-time intersection of this set with arbitrary given semialgebraic sets: that would require solving a distinct existential real decision problem, not the rational point algorithm (7).

## 5. Exact topology in binary size

For the nonempty case the stable coordinates all vanish, and the real CRT map from §2 restricts to a real-linear bijection between their zero subspace and the real-conjugate neutral coordinate space. Thus the map from \(\mathcal T_L\) into the \(\omega\)-limit set by insertion of zero stable coordinates and inverse CRT is an injective real-linear map on real-conjugate tuples. As a map of the compact torus subgroup it is a homeomorphism onto its image; its inverse is evaluation at the neutral roots. The conjugate compatibility was automatic in §3, and it is not an extra topological quotient. This observation also treats singleton or finite sets.

Let the lattice rank be \(r\), and take the integer Smith normal form of a generator matrix for \(L\) as a subgroup of \(\mathbb Z^h\). After an automorphism of the ambient torus given by a unimodular integer matrix, the character constraints in (6) reduce precisely to
\[
 z_1^{d_1}=\cdots=z_r^{d_r}=1,\qquad
 (z_{r+1},\ldots,z_h)\in(S^1)^{h-r},
 \tag{11}
\]
where the positive integers \(d_i\) are the Smith invariants. Therefore the torus dimension is \(h-r\) and the number of connected components is \(\prod_{i=1}^r d_i\), with empty product one. Their bit lengths are polynomial by the normal form algorithm, and the number of components is returned as a binary integer, not an explicit list.

In continuous time (5) is a saturated subgroup of \(\mathbb Z^h\), because an integer multiple of a relation can vanish only when the relation itself vanishes. Its \(d_i\)'s are all one. This agrees with the connectedness of the closure of the continuous real one-parameter group. In discrete time finite component group \(\prod_{i\le r}\mathbb Z/d_i\mathbb Z\) is cyclic: the original neutral tuple generates a dense cyclic subgroup of \(\mathcal T_L\), so its projection generates the finite component quotient. No saturation is applied in this case, and disconnected finite or mixed torus sets are retained exactly. The effective computation of the analogous character-group structure for differential and difference Galois groups is already in [C, Proposition 10]; it is expressly credited. Here the calculation identifies the topology of the actual real Euclidean limit set through (10), not merely a Zariski or differential-Galois group dimension.

## 6. Joint synchronization of rational discrete and continuous systems

Combine all the discrete systems into one block-diagonal rational matrix \(A\) with concatenated initial vector \(x\), and all continuous systems into a second such matrix \(B\) with initial vector \(u\). This preserves the shared time within each family and costs polynomial binary size. Apply the preceding cyclic reduction separately to the two blocks. If either has empty \(\omega\)-limit set, the synchronized joint set is empty: in that block the orbit has a component whose modulus diverges for every sequence of times tending to infinity, including integer times. The product of limit sets is then also empty.

Otherwise retain only the neutral tuples. Write the discrete one as \(\alpha=(\alpha_1,\ldots,\alpha_j)\) with \(|\alpha_a|=1\), and the continuous generator's neutral roots as \(\beta=(i\nu_1,\ldots,i\nu_k)\) with \(\nu_b\in\mathbb R\) algebraic. At integer time \(n\) the combined unit-torus tuple is the \(n\)-th positive power of
\[
 (\alpha_1,\ldots,\alpha_j,e^{i\nu_1},\ldots,e^{i\nu_k}).
\]
The annihilator of its closed subgroup is the set of integer vectors \((v,w)\) with
\[
 \prod_{a=1}^j\alpha_a^{v_a}\,
       e^{i\sum_{b=1}^k w_b\nu_b}=1.
 \tag{12}
\]
The first factor is a nonzero algebraic number. The exponent \(i\sum_b w_b\nu_b\) is algebraic, because every \(\nu_b\) is the imaginary part of a purely imaginary root of a rational polynomial. If this exponent is nonzero, Hermite–Lindemann says its exponential is transcendental, which contradicts (12) requiring that exponential to be the reciprocal of a nonzero algebraic number. Hence its exponent is zero exactly, and then the first factor is one. The converse is immediate. Thus the joint annihilator is exactly the direct sum
\[
 L_{\rm dis}(\alpha)\oplus L_{\rm con}(\beta).
\]
By the same compact-torus character theorem, its orbit closure, and its closure along diverging integer times, is precisely the product of the two individual torus closures. Their stable parts decay along such times, so applying the separate inverse cyclic maps gives the product equality for the actual synchronized joint \(\omega\)-limit set in the problem's coordinates. Empty tuples are harmless. For continuous sampling at any positive rational step \(\tau\), replace \(\nu_b\) by \(\tau\nu_b\); the same proof applies. A negative nonzero step reverses time, so the sampling assertion for the original forward limit set uses a positive step. Neither (12) nor its proof assumes rational independence of eigenvalues within either clock family.

Hence decide joint rational membership by the two instances of Theorem 1's \(\omega\)-limit procedure, use the conjunction of the two polynomial-size systems of Theorem 2 for its representation, and add their torus dimensions and multiply their component counts. This proves Theorem 3. Note that one-dimensional rotations at rates \(\nu_1,\nu_2\) can be rationally dependent; the proof does not allow replacing one common continuous clock by independent clocks. Similarly two identical discrete rotations can force a diagonal subtorus. The product theorem separates the algebraic-multiplicative and algebraic-additive clock classes only.

The use of algebraicity in (12) is substantive. Bare real generators and multipliers would not obey the separation: for example a discrete multiplier \(e^{i\theta}\) and a continuous angle rate \(\theta\) with general real \(\theta\) give identical rotations at integer times and a diagonal limit set rather than the independent product when the circle is densely filled. The exact rational/algebraic inputs here are necessary for the stated independence argument.

### 6.1. Exact finite integer times and full synchronized hybrid closure

The preceding synchronized result also extends to its **full Euclidean orbit closure**, even though an arbitrary finite hybrid-time reachability query cannot be replaced by two independent finite-time tests. We show directly that the finite integer-clock point problem for rational input is in P. As above, combine the continuous systems into one rational \(B,u\) and target \(v\), and the discrete systems into one \(A,x\) and target \(y\). Empty families may be omitted.

First check the possible time \(n=0\) directly by \(y=x,\ v=u\). In positive time, if \(u\ne0\), form its rational \(B\)-cyclic module (1). Necessarily \(v=f_v(B)u\) with a rational polynomial \(f_v\) of degree less than the cyclic dimension \(\ell\), or else no finite target time exists. If a root \(\lambda\ne0\) occurs in the cyclic polynomial, the scalar CRT coordinate of an equality \(v=e^{nB}u\) would be
\[
                      f_v(\lambda)=e^{n\lambda}.
 \tag{13}
\]
Here the left side is algebraic, while \(n\lambda\ne0\) is algebraic for every positive integer \(n\). The Hermite–Lindemann theorem makes the right side transcendental. This contradiction proves that no positive integer time can reach \(v\) in that case. It has nothing to do with numerical approximate reachability or with the asymptotic torus test above.

It remains to consider a cyclic continuous module with only the zero root, so \(p_B=z^\ell\) and \(B\) acts nilpotently on this module. In the exact rational Krylov basis the equality at time \(n\) is simply
\[
 f_v(z)\equiv \sum_{j=0}^{\ell-1}\frac{n^j}{j!}z^j\pmod{z^\ell}.
 \tag{14}
\]
If \(\ell=1\), the continuous trajectory is constant and just requires \(v=u\); the same applies if \(u=0\). Then any positive discrete time can be tested by the classical exact discrete orbit algorithm starting at \(Ax\) instead of \(x\). If \(\ell\ge2\), the coefficient of \(z\) in \(f_v\) determines the only possible \(n\) exactly. Check it is a positive integer, and check (14) by comparing all rational coefficients up to degree \(\ell-1\). The bit length of \(n\) is at most the computed coefficient's length, already polynomial. Hence computing the powers \(n^j\) and factorials for \(j<\ell\) and carrying out these comparisons also has polynomial bit complexity. There is no search through all times up to \(n\).

Finally it remains to decide whether \(A^n x=y\) at this particular specified integer. Rather than forming a rational matrix power whose entries may have exponentially many bits in the input length, append a rational Jordan clock
\[
 J=\begin{pmatrix}1&1\\0&1\end{pmatrix},\qquad
 J^a(0,1)^T=(a,1)^T .
\]
Use the ordinary Kannan–Lipton exact discrete orbit algorithm on \(A\oplus J\), initial vector \((x,0,1)\), target \((y,n,1)\). Any exact hitting time in this augmented system is forced to be \(n\); the input has only two extra coordinates and the polynomial-size binary integer \(n\). Thus that classical P result supplies this constrained-time check as well.

All cases in this decision are polynomial and complete, including an empty continuous contribution or a constant trajectory. The full synchronized Euclidean orbit closure is the union of its finite integer-time orbit and its \(\omega\)-limit set, by the same bounded/unbounded sequence argument as §3. Disjoin this finite-time test with the synchronized late-time test of §6. This proves the final full-closure assertion of Theorem 3. In fact each component of this proof gives exact constructive algebraic tests; it introduces no new high-degree number field. The argument also works if the continuous sample clock is \(t=\tau n\) for a fixed positive rational input \(\tau\), by replacing \(B\) by \(\tau B\).

All three theorems immediately extend to rational affine dynamics \(X_{j+1}=AX_j+b\) and \(X'=AX+b\) by adjoining one constant coordinate: the discrete block matrix is \(\bigl(\begin{smallmatrix}A&b\\0&1\end{smallmatrix}\bigr)\) and the continuous generator is \(\bigl(\begin{smallmatrix}A&b\\0&0\end{smallmatrix}\bigr)\), each with initial and target last coordinate 1. This coordinate remains 1 exactly and adding or deleting it is an affine homeomorphism of the corresponding hyperplane with the original state space. Consequently the polynomial time, circuit representation and topology claims apply unchanged, as do synchronized results when affine systems are concatenated.

**Application to finite-dimensional quantum dynamics.** A quantum channel whose matrix entries as a linear map are Gaussian rational, or a Lindblad generator with Gaussian-rational matrix entries as a linear map, acts on Hermitian matrices as a real rational linear system: use real diagonal entries and the real and imaginary parts of upper-triangle entries as coordinates. Thus prescribed rational density matrix membership in the ordinary Euclidean closure and \(\omega\)-limit set is decidable in deterministic polynomial time in the explicit rational data, with the corresponding succinct descriptions and synchronization results above. In particular, for a Gaussian-rational Hermitian Hamiltonian \(H\) and nonzero Gaussian-rational vectors \(x,y\), form the rational Hermitian densities \(P_x=xx^*/\|x\|^2\), \(P_y=yy^*/\|y\|^2\), and use generator \(-i[H,\cdot]\). The identity \(\|P_u-P_y\|_F^2=2(1-|\langle u/\|u\|,y/\|y\|\rangle|^2)\) proves equivalence with phase-insensitive pure state approximation; the density reformulation therefore includes PGST as an application, not a first PGST complexity result (see exact antecedent [MP] below).

## 7. Verification and comparison with exact primary sources

[H] Emmanuel Hainry, *Computing omega-limit Sets in Linear Dynamical Systems*, Unconventional Computation 2008, DOI 10.1007/978-3-540-85194-3_9, actual author PDF https://members.loria.fr/EHainry/papers/omega_hal.pdf . Its actual §2 Problem 1 and Theorem 1 assert computation and semialgebraicity of the continuous \(\omega\)-limit set; §4 uses Jordan reduction and algebraic relations, Appendix A explicitly introduces a field containing all characteristic roots. These exact qualitative results are credited. No first characterization of such limit sets is claimed here.

[KL] Ravindran Kannan, Richard J. Lipton, *Polynomial-time algorithm for the orbit problem*, J. ACM 33 (1986), 808–821. This exact prior decision theorem is the discrete finite-time point problem \(A^n x=y\). We use it as a black-box prior at the final disjunction.

[CYH] Taolue Chen, Nengkun Yu, Tingting Han, *Continuous-time orbit problems are decidable in polynomial-time*, Information Processing Letters 115 (2015), 11–14, DOI 10.1016/j.ipl.2014.08.004, actual author PDF https://chentaolue.github.io/pub-papers/ipl15.pdf . Theorem 3 exactly gives polynomial-time decidability for \(A\in\mathbb Q^{n\times n}\), \(x,y\in\mathbb Q^n\) and existence of \(t\ge0\) with \(e^{tA}x=y\). We use precisely this antecedent, not a claim about arbitrary semialgebraic target sets.

[C] Thierry Combot, *Computing linear relations between polynomial roots*, Mathematics of Computation 95 (358), 999–1022 (2026), DOI 10.1090/mcom/4081, 2025 online, author's uploaded full paper https://www.researchgate.net/publication/389769045_Computing_linear_relations_between_polynomial_roots , author software https://combot.perso.math.cnrs.fr/software.html . Actual Theorem 1 explicitly establishes polynomial-time algorithms **both** for additive rational relations between roots of a squarefree monic rational polynomial and for multiplicative integer relations. Sections 2.3–2.4 implement them by subfield traces and norms, with the full torsion correction for multiplicative relations; the actual multiplicative proof uses rational recovery of the torsion phase and integer equations. Proposition 10 computes constant-coefficient differential/difference Galois groups in polynomial time. These strong recent algorithmic antecedents are crucial to the theorem and completely credited. The new application is an exact Euclidean point-limit algorithm for an arbitrary rational matrix and initial vector, with cyclic-module evaluation allowing all standard algebraic computations to stay at polynomial degree; no new general algebraic relation algorithm or first Galois-group theorem is asserted.

[K] Toghrul Karimov, *Verification of Linear Dynamical Systems via O-Minimality of the Real Numbers*, ICALP 2025, LIPIcs 334:163, DOI 10.4230/LIPIcs.ICALP.2025.163, actual https://drops.dagstuhl.de/storage/00lipics/lipics-vol334-icalp2025/html/LIPIcs.ICALP.2025.163/LIPIcs.ICALP.2025.163.html , §3.2, and [BGOW] Amir M. Ben-Amram, Samir Genaim, Joël Ouaknine, James Worrell, *Termination Analysis of Linear-Constraint Programs*, actual arXiv:2509.06752v1, https://arxiv.org/html/2509.06752v1 , §2.1.6, give exact torus closures from multiplicative relation lattices and algorithms for related verification problems. In the latter actual lines 289–306, Masser's basis bound and polynomial-space basis search are given. Their qualitative torus characterization is not new in this work; using Combot's later explicit polynomial basis algorithm and avoiding exponentially large target evaluation fields yields the polynomial bit conclusion here. The related 2027 own paper on growing symbolic-window densities and conditional diagonalizable semialgebraic reachability is distinct (see exact own canonical gate below).

[MP] Ruitong Ma and Shengyong Pan, *Perfect and pretty good state transfer under matching perturbations*, actual https://hexagonmath.org/pdf/2612.12779v1, Theorem 6.2 and Remark 6.4, pp.17–19. This recent source gives an exact polynomial-time simultaneous PGST decision algorithm via normalized trace Gram on products of frequencies and explicitly extends it to arbitrary symmetric integer matrices, including common or separate phases. Its §7 also gives quantitative waiting bounds. We had independently considered that same result and recognized it as exact prior. This manuscript instead considers arbitrary rational (possibly nonnormal, nondiagonalizable) real linear systems, actual prescribed target coordinates without a free transition phase, stable/neutral/unstable modes, multiplicative target phase lattice inclusion, and discrete–continuous simultaneous integer observations. We make no claim of a first polynomial PGST decision or quantitative waiting-time theorem.

Classical computational primitives: A. K. Lenstra, H. W. Lenstra Jr., L. Lovász, *Factoring polynomials with rational coefficients*, Math. Ann. 261 (1982), 515–534, actual author PDF https://pub.math.leidenuniv.nl/~lenstrahw/PUBLICATIONS/1982f/art.pdf; R. Kannan, A. Bachem, *Polynomial algorithms for computing the Smith and Hermite normal forms of an integer matrix*, SIAM J. Comput. 8 (1979), DOI 10.1137/0208040. Certified polynomial-complexity complex root isolation/refinement of univariate rational polynomials, including separation bounds after squarefree reduction, is standard (e.g. V. Pan and modern refinements, M. Sagraloff and K. Mehlhorn). Kronecker's compact torus character theorem and Hermite–Lindemann are classical. All orbit arguments use only these explicitly identified antecedents plus the elementary rational cyclic module reduction and relation-lattice inclusion.

Exact own canonical gate: main 3c50be90cc329514e5f7ea523cc123ed87d3c0a7, personally retrieved complete nontruncated relevant trees Algebra 4,535, Analysis 4,284, Linear-Algebra 871, Dynamical-Systems 224, Control-Theory 41, Theoretical-Computer-Science 1,831, Mathematical-Physics 3,752, Quantum-Information 777, Numerical-Linear-Algebra 179, Math-Physics 162, Number-Theory 3,485, Combinatorics 3,615, Logic 37, Algorithms 38, Algebraic-Combinatorics 122, notes 3,236, Papers 160, papers 89, Archive 20. Broad Hainry/KannanLipton/Almagor/Ouaknine/Worrell/Combot/OmegaLimit/OrbitClosure/OrbitProblem/LinearDynamical aliases. Nearest own actual immutable Jan1 Theoretical-Computer-Science/AlmagorOuaknineWorrell-Kelmendi-SemialgebraicOrbitQueries-EffectivePowerSavingGrowingWordFrequencies-DiagonalizableExactDecision-20270101/paper.md was retrieved and read: its results are unconditional quantitative symbolic-window distributions and conditional exact arbitrary semialgebraic source-target reachability for diagonalizable maps, not rational point limit/closure polynomial complexity. Benso–Worrell context-free matrix Zariski closure is a different topology and input model. No exact own packet found.

Independent current query gate: 16:42 UTC fresh AIRR 5,406 title/abstract and known-complete WRS 14,045 cached after live HTTP403, separate dual rankings for exact rational single linear-system point \(\omega\)-limit/Euclidean closure, synchronized hybrid and relation-lattice polynomial-size circuits. No exact retrieved match: nearest WRS hierarchical population omega-limit, matrix conjugacy algebraic closure, and automatic orbit closure are distinct, AIRR group/representation closure likewise. Direct current and explicitly targeted Hexagon checks found the Hainry qualitative and Karimov/BGOW exact torus antecedents, Combot general algorithms and Ma–Pan PGST exact prior as already credited, but no exact binary-polynomial point \(\omega\)-limit/full Euclidean closure or hybrid theorem in the returned literature. This is a scoped prior gate, not a claim of absolute priority. The 16:50 UTC narrower direct hybrid integer-clock and affine gate also returned only the credited qualitative/finite-time antecedents, LICS2026 subspace/simultaneous Skolem (different target), and matrix-group algebraic closure (different model and topology). Independent peer hard audits confirm the 38,730-byte base (combinatorics) and 43,328-byte integrated proof including the exact finite integer-clock and affine extension (prior specialist). Both independent reviewers then confirmed HARD on the integrated 44,946-byte version, including the integer-clock/affine delta and the quantum rational density application. The director likewise independently reconstructed the entire 44,946-byte manuscript and recorded HARD: cyclic CRT and reciprocal/reflection factor argument, algebraic root isolation and target coalescing, additive versus torsionful multiplicative lattices, torus tails and real conjugacy, circuit and topology, finite-time antecedents, Hermite–Lindemann hybrid separation and nilpotent exact clock with augmented Kannan–Lipton test, affine augmentation and quantum density realification. These mathematical audits and the exact current/own prior gates are complete. No external referee or machine-formalization claim is made.
