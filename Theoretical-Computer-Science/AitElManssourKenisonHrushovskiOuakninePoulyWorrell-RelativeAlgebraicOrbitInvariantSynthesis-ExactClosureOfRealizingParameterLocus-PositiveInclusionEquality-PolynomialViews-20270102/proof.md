# Computing the algebraic closure of parameter loci realizing simultaneous orbit-closure inclusions and equalities

**Independently audited, January 2, 2027.** This is a relational inverse synthesis theorem, with effective construction of the Zariski closure of the entire realizing parameter locus. It extends [S] (arbitrary singular finite-control exact target synthesis) and [Hyb] (guard-free hybrid synthesis) rather than claiming novelty for computing a given matrix semigroup closure, which is classical [DJK,H]. All parameter variables range over algebraic numbers. We do not claim that the realizing locus itself is constructible.

## 1. Statement and model

Write \(k=\overline{\mathbb Q}\subset\mathbb C\). There are finitely many unknown algebraic parameters \(p\in X\subseteq k^b\), subject to explicitly given constructible constraints. The input includes finitely many separate finite-control systems. Each is of the model of [S], allowing arbitrary ranks and constructible independent choices \(M\in A_e(p)\) on each discrete matrix edge and constructible initial-vector families. In addition it may include finitely many fixed-for-\(p\) continuous linear generators \(A(p)\), with transitions \(x\mapsto e^{tA(p)}x\) for real \(t\ge0\), as in [Hyb]. These continuous modes are optional; no state-dependent guards or parameter-changing continuous choice families are included. Affine maps/flows are allowed via homogeneous coordinates. Let \(S_i(p)\) be the accepting-output set of the \(i\)-th system, and \(Z_i(p)\) its affine Zariski closure over \(\mathbb C\). Equivalently for the strictly algebraic discrete systems one may take closure over \(k\). Unknown parameters may be shared arbitrarily, but choices along separate paths are independent.

One may compare the resulting closed sets directly. More generally define finitely many *views* of the following two forms:

- A parameterized target fiber given by a polynomial list in \((p,z)\), or more generally the fiberwise closure of a supplied constructible family.
- The affine closure of a polynomial observation
\[
   V(p)=\overline{\{\,f(p,x_1,\ldots,x_\ell):
                        x_j\in S_{i_j}(p)\,\}},
                        \tag{1}
\]
  with independent choices of the finite list of output vectors, and a fixed finite polynomial map \(f\) in those vectors whose coefficients are given polynomial functions of \(p\) (or prescribed rational formulas on a domain of nonzero denominators). Multiple choices from the same system are allowed and independent. In particular the identity observation recovers \(Z_i(p)\). These are polynomial **observations**, not nonlinear state updates.

The input contains a finite conjunction of comparisons
\[
                   V_a(p)\subseteq V_b(p)                 \tag{2}
\]
between views of the same ambient dimension; an equality means the two directed inclusions. Thus fixed or parameter-dependent prescribed exact target closures, comparisons of two unknown systems, comparisons across specified output locations, and shared unknown matrix constraints all fit. Only positive inclusions/equalities are considered.

Define the actual realizing set
\[
               R=\{p\in X(k):\text{all comparisons (2) hold}\}.
\]

**Theorem.** There is an algorithm that outputs defining polynomial equations over \(k\) for the affine Zariski closure \(\overline{R}\subseteq k^b\) of the entire realizing parameter locus. Consequently existence is decidable, an algebraic realizing tuple can be found in yes instances, and the dimension and irreducible components of the closure can be computed. The theorem is qualitative, without a complexity bound. In particular it decides whether unknown linear or guard-free linear-hybrid systems can have exactly equal or nested strongest accepted-output algebraic invariants, with arbitrary shared constructible parameters, and computes their closed parameter locus.

This is not a claim that \(R\) itself is constructible or given by these equations. For example the scalar system \(x\mapsto p x,\ x_0=1\) has closure \(\mathbb A^1\) exactly when \(p\ne0\) is not a root of unity, a dense nonconstructible parameter subset. The algorithm must distinguish computable closure of a parameter locus from symbolic closed-form representation of that locus itself. We make no general assertion about negative inclusions/disequalities, arbitrary quantification alternating over systems, rational-only or real-only synthesis, Euclidean closures, state-dependent branching or nonlinear state dynamics.

We prove two ingredients: **effectivity** of all relevant generic closures, and **exact generic profile retention** on algebraic specializations. The latter is why the closure of the entire realizing set, rather than only its nonemptiness, is computable.

## 2. Effective arithmetic of generic relation lattices

Let \(Y\) be an irreducible variety over \(k\), \(K=k(Y)\), and let \(\Omega=\overline K\). All finite data in \(\Omega\) can be held in finite algebraic extensions of \(K\). We recall standard effectivity conventions and then give a direct specialized lattice computation.

Over affine charts, the function field is the fraction field of the coordinate domain; equality of rational functions is equality modulo its defining prime ideal and is effective by Gröbner bases. A finite algebraic extension has an effective finite presentation by adjoining algebraic roots, for instance a primitive element in characteristic zero; one can represent it as the function field of an irreducible variety mapping dominantly to \(Y\) after restricting denominators. Standard field arithmetic, factoring, linear algebra and algebraically closed field quantifier elimination therefore operate effectively on finite coefficient extensions.

For clarity one need not assume a pre-existing oracle for arithmetic in an abstract algebraic closure. Descend the finite variety and coefficient data to some finite number field \(K_0\); the field generated over \(K_0\) by its generic coordinates is a finitely generated field \(F_0\) of characteristic zero with an effective presentation. The algebraic closure of \(F_0\) in \(\Omega\) is all of \(\Omega\), since \(k\) is algebraic over \(K_0\) and \(K\) is generated over \(k\) by these same generic coordinates. Finite coefficient field extensions can be managed by the usual effective algorithms for finitely generated fields and their algebraic closures, as in [DJK, §3.1–3.2]: Gröbner, radical, primary decomposition and finite extensions. In particular one can enumerate algebraic extension elements, compare them exactly, test solvability of finite polynomial conditions by ACF, and find an algebraic solution when it exists by enumeration. Irreducible decomposition over the algebraic closure is effective by the usual primary decomposition and splitting algorithms; if geometric decomposition is needed, its finitely many defining coefficients lie in some finite algebraic extension. This is standard effective algebraic geometry over finitely generated characteristic-zero fields, not a uniform complexity assertion.

Consider a finite list of nonzero elements \(b_j\in\Omega^\times\) and arbitrary \(a_i\in\Omega\). We show directly how to compute the entire two relation lattices
\[
  \mathcal M=\{e\in\mathbb Z^n:\prod_j b_j^{e_j}=1\},
  \quad
  \mathcal A=\{c\in\mathbb Z^m:\sum_i c_i a_i=0\}.             \tag{3}
\]
In fact multiplicative relations over finitely generated fields were already computable in [DJK, §3.2 Case 3], and the additive problem is classical finite-dimensional dependence. Our alternate algorithm makes the connection to generic-to-algebraic specialization transparent and does not claim these arithmetic problems as new.

Choose an irreducible \(k\)-variety model of the finite extension containing these functions, and restrict to a nonempty open where every function is regular and the \(b_j\)'s are nonzero. This model can be obtained from a finite presentation/primitive-element equation and its irreducible generic factor, clearing denominators; the generic point has precisely the specified finite function-field extension. Enumerate its algebraic points in this open effectively by enumerating coordinate tuples in \(k\) and checking the finite equations and nonvanishing conditions. At each valid point \(y\), compute a basis of the multiplicative relation lattice of the specialized algebraic numbers \(b_j(y)\) by the classical effective algorithm for algebraic numbers (Masser bound, [DJK §3.2 Case 2]); compute a basis of the additive integer relation lattice of \(a_i(y)\) by rational coordinates in their joint number field, then integer Smith kernel computation. Both are finite exact lattice-basis computations. For each basis vector test its corresponding identity **as a rational function identity in the generic field**, not merely at further sample points. These tests use effective field arithmetic.

Generic identities specialize to identities on the selected open, even for negative multiplicative exponents since all denominators \(b_j\) are nonzero. Hence always
\[
         \mathcal M\subseteq \mathcal M_y,\qquad
         \mathcal A\subseteq \mathcal A_y .
\]
If every specialized basis vector in both lattices is a generic identity, the reverse inclusions follow, so both computed lattices are exactly (3). The simultaneous specialization lemma of [Hyb, Lemma 1] (or [P] for multiplicative lists alone) supplies at least one algebraic point in the open with these exact lattices. Consequently this enumeration algorithm terminates and returns the correct bases. It neither guesses a bound on generalized relation coefficients nor assumes that the good points form a nonempty Zariski open (in general they do not).

This alternate proof also provides an effective algebraic point preserving the two particular lattices when the input is an effective algebraic function field. We do not require a bound on its degree or height.

## 3. Computing the generic semigroup and hybrid closures

### 3.1. Finite invertible groups

We include a finite-certificate algorithm for the group step over \(\Omega\). Given \(g_1,\ldots,g_h\in\mathrm{GL}_r(\Omega)\), let \(G\) be the relative Zariski closure of their generated group. A word matrix has a Jordan decomposition over a finite algebraic coefficient extension. Its connected cyclic closure is computed from the saturated multiplicative eigenvalue lattice (3) and the nilpotent part, by the usual torus-times-unipotent formula used in [P,DJK]. The lattice saturation, Laurent monomial parametrization and nilpotent polynomial exponential are all effective; closure of the image is a Gröbner/ACF operation. The construction is also valid if the cyclic closure is finite (its connected component is then the identity).

The finite cyclic-product witness theorem of [P] states that for a finitely generated linear group in characteristic zero there are finitely many group words whose connected cyclic closures have product dense in \(G^\circ\), and finitely many group words representing the connected components. Hence by enumerating finite lists of words and finite lists of component representatives we eventually obtain a candidate of the form
\[
                  C=\overline{\bigcup_j w_j
                       H_1^\circ \cdots H_t^\circ}^{\,\mathrm{GL}_r}
                     \subseteq G
\]
equal to \(G\), where each \(H_i^\circ\) is the connected cyclic closure of the corresponding enumerated word. For each candidate compute this relative closed set, test that it contains the identity and all \(g_i\)'s and is closed under multiplication and inverses. These are finite first-order tests over \(\Omega\) (inverse may be written by the equations \(AB=BA=I\)), so are decidable. Any passing candidate equals \(G\): it is a closed group containing all generators and it was already inside \(G\). The witness theorem guarantees a passing candidate. This is a direct qualitative group computation using the arithmetic above; it is an alternative to the classical general [DJK] algorithm, which is expressly prior and works over finitely generated fields.

### 3.2. General constructible generators

We now execute the finite construction of Hrushovski–Ouaknine–Pouly–Worrell [H, §§5–6, Theorem 16] over \(\Omega\). The proofs of their rank graph bounds, SCC path decompositions, pseudoinverse membership, group closures of constructible generators and rank recursion are algebraic characteristic-zero arguments. The only step involving non-finitary relations is computing the finitely generated invertible group closure, just handled in Section 3.1. All other operations are finite constructible manipulations including irreducible decomposition, regular map images, rank tests, product, relative or affine closure by elimination, and selection of points in nonempty constructible sets. These are effective over the coefficient fields specified in Section 2; the selected points use only finite algebraic extensions. In particular [H, §6.5]'s bounded-path predicates on complementary subspace bases are first-order with fixed finite path-length bounds, and choosing one representative of each nontrivial rank-preserving SCC terminates by their finite exterior-algebra bound. If one prefers, execute verbatim the finite expression construction proved in [S], with all choices now effective: root representatives via bounded incidence formulas, actual group pseudo-inverse inclusion, finite products and rank descent. At the maximum rank the exact expression uses [H, Proposition 15], and the lower rank recursion uses the finite union and outer affine closure of [S]. Thus the closure of the semigroup generated by any constructible matrix subset over \(\Omega\) is computable.

This is not a uniform algebraic family closure operation on all parameter points; it computes the generic closure individually for a specified irreducible parameter piece. In the example \(p\) scalar root-of-unity, no single finite family formula for all closures would be possible. We use the generic computation in conjunction with specializable expression witnesses, not to claim the latter uniformity.

### 3.3. Continuous dynamics and finite control

For each generic continuous generator, compute its generic additive eigenvalue lattice by Section 2 and use the relative algebraic group formula of [Hyb, §3] (also the given-matrix exponential closure of [M]). This constructs the family of possible continuous matrices as a constructible group over a finite generic extension; formal exponential density identifies it with the correct generic algebraic substitute for actual nonnegative time. Discrete edges already have constructible matrix families, allowed arbitrary rank. Hence apply Section 3.2 to the augmented block family encoding each finite-control graph, as in [S, §5] and [Hyb]. In that construction each valid nonempty path has a single block with one last diagonal coordinate, while incompatible products yield zero outside all accepted slices. Intersect with the appropriate slices, evaluate on permitted initial vectors, and take fiberwise affine closure; include accepted empty paths. This computes the generic accepted-output sets' exact affine closures. Actual algebraic specializations with continuous time have the same complex Zariski closures as the corresponding discrete constructible-group substitution by [M,Hyb].

Equation (1) is now an effective constructible image plus closure. It can be evaluated on the product of the generic accepted closures instead of actual accepting sets: products of dense sets are dense and polynomial maps preserve density in the image closure. For a parameterized target fiber use the constructible fiber closure theorem of [S, Lemma 1]. This computes every generic view and decides all their inclusions/equalities by ACF. Thus for each irreducible parameter piece the generic truth value of (2) is **decidable**, not only semidecidable from a degree-rank deficit.

## 4. Bounded-degree rank tests for views

For a closed subset \(Z\subseteq F^d\), let
\[
  L_D(Z)=\operatorname{span}_F\{m_D(z):z\in Z\}
                   \subseteq F^{\binom{d+D}{D}},
\]
where \(m_D(z)\) is the vector of all monomials of total degree at most \(D\), including the constant one. Empty \(Z\) has zero span. This space is unchanged if \(Z\) is replaced by a dense subset, because linear functionals on the monomial vector correspond exactly to such polynomials. For closed sets of the same ambient dimension,
\[
             Z_1\subseteq Z_2
         \quad\Longleftrightarrow\quad
             L_D(Z_1)\subseteq L_D(Z_2)\text{ for all }D\ge0.
                        \tag{4}
\]
Indeed inclusion implies the span inclusions, and noncontainment gives a polynomial vanishing on \(Z_2\) but not at some point of \(Z_1\), with some finite degree. Its linear functional annihilates \(L_D(Z_2)\) but not \(L_D(Z_1)\). Equality is the two inclusions.

For each fixed \(D\), the parameterwise space \(L_D(V(p))\) of any view has effectively first-order testable rank and all pairwise inclusions as in (4). We justify this in both the actual and generic settings.

For a target fiber, evaluate monomial vectors at points of the constructible family before closure; span is unchanged on taking closure. A rank bound is witnessed by finitely many such points and a nonzero determinant minor, all first-order. Even if the supplied fibers are not closed, the definition uses their closure and the same span test works.

For a system output, [S, §§5–6] gives the finite direct-sum monomial span construction, and [Hyb, §4] adds the infinitesimal monomial generator for each continuous mode. More explicitly, for degree \(e\), the lifted state dimension is \(N_e=\binom{d+e}{e}\); place monomial vectors at their vertex summands in the \(qN_e\)-dimensional direct sum. Each discrete update becomes one linear operator \(L_e(M)\), and each continuous mode an infinitesimal linear operator \(B_e(A)\). The actual continuous-flow span equals the span of powers of this latter operator; generically the same equality holds using formal exponential density in the corresponding algebraic group. Taking bounded words of length at most \(qN_e\) in these operators, starting with the allowed initial monomial vectors, spans all reachable monomials. Projection summing the accepting summands gives \(L_e(Z_i(p))\). All entries of these lifted operators are polynomial expressions in the matrices; quantifying bounded word choices and initial vectors therefore gives a first-order family of spanning vectors. For actual continuous systems the spanning vectors of lifted words need not themselves be monomial evaluation vectors, but their span is exactly the one needed. The same rank formulas apply at the generic point because [Hyb, §4] establishes equality of spans over the algebraic function field as well. For an actual algebraic parameter the lifted spanning families have algebraic entries; their span over \(\mathbb C\) is the scalar extension of their span over \(k\), so the complex-flow ranks and inclusions are exactly the algebraic field tests.

For a polynomial observation (1), let \(e_j\) be \(D\) times any upper bound for the degree of \(f\) in the \(j\)-th input vector. Then a monomial of degree at most \(D\) in its output expands as a linear combination of entries of
\[
               m_{e_1}(x_1)\otimes\cdots\otimes m_{e_\ell}(x_\ell).
\]
The coefficient matrix \(C_D(p)\) of this expansion is polynomial in the given coefficients of \(f\) (or regular on the prescribed parameter domain). Thus
\[
       L_D(V(p))=
       C_D(p)\bigl(L_{e_1}(Z_{i_1}(p))\otimes\cdots
                          \otimes L_{e_\ell}(Z_{i_\ell}(p))\bigr).
                         \tag{5}
\]
Here the tensor products correspond to *independent choices* of reachable output states; their pure spanning vectors span the tensor product of the individual spans, so the identity is exact also with repeated systems and with an empty input set. Degree zero is handled by the constant coordinate. No assertion is made that independent paths can be synchronized by identical time choices or a common word; such synchrony is outside the input model.

Use the bounded-word spanning vectors described above in each factor of (5), followed by \(C_D(p)\). These vectors form an effectively first-order family spanning \(L_D(V(p))\) over the actual and generic fields. Nonzero minors of collections of these vectors decide the rank by existential first-order conditions, and equality or inclusion of two spans is likewise decidable as a parameter condition: one may compare the rank of the union family to the rank of the second family,
\[
       L_D(V_a(p))\subseteq L_D(V_b(p))
         \iff
       \dim(L_D(V_a(p))+L_D(V_b(p)))=\dim L_D(V_b(p)).
                         \tag{6}
\]
For every dimension value there is a finite first-order test for rank at least that value; finite Boolean combinations give (6). By ACF this inclusion locus is an effectively computable constructible subset of parameter space. This statement holds regardless of jumps in the true exponential or semigroup closure at exceptional parameters.

## 5. Exact retention of the full generic closure profile

The earlier specialization theorem [S, §3] constructed, for a generic constructible matrix family on an irreducible parameter piece \(Y\), a finite constructible expression \(E\) whose generic fiber is its true closed semigroup. On a suitable irreducible finite extension cover of the piece, after preserving a finite full multiplicative relation lattice, every specialized \(E_p\) is **contained in** the actual specialized closed semigroup. This one-sided direction was sufficient when a fixed target had already been imposed. Here there is no fixed target, and we must recover the entire generic profile exactly at chosen specializations.

For hybrid systems first construct the generic algebraic continuous groups as in [Hyb, §3], spread their fixed generic additive eigenvalue lattices and Jordan data, and combine them with the discrete families. Use the finite constructible expressions of [S] for all following block semigroup closures simultaneously. On the resulting common finite extension cover of \(Y\), preserving the finite additive list makes each specialized continuous group exactly the corresponding real-time relative closure; preserving the appropriate multiplicative list retains all semigroup expressions on the required one-sided direction. Lemma 1 of [Hyb] preserves both lists at a common algebraic point in any specified nonempty open. For strictly discrete systems only the multiplicative part is needed.

Apply to these semigroup expressions the monotone accepting-output operations (block slices, evaluation on initial choices, projection, affine closure, accepted empty paths). Apply polynomial observations to the independent products of these expressions and take their fiberwise affine closures. Parameterized target fibers may be taken exactly as supplied, using fiberwise closure if necessary. This gives a finite family of constructible expressions \(E_i(p)\) whose fibers are closed, by the fiber closure theorem of [S], such that
\[
                 E_{i,\eta}=V_i(\eta)
\]
at the generic point and, under the relation-preserving specialization conditions,
\[
                 E_i(p)\subseteq V_i(p).                 \tag{7}
\]
For observations the inclusion follows from monotonicity of product, image and closure; for target fibers it is equality. These expressions and their generic defining coefficients lie in a common finite algebraic extension after spreading.

**Reverse containment.** For each view choose a finite set of generic defining polynomials
\[
                  F_{ij}(z)=0\quad (1\le j\le s_i)
\]
for its closed expression fiber \(E_{i,\eta}\), with coefficients in that finite extension. Choose the extension cover and restrict to a dense open where all coefficients are regular. By the first-order spreading principle in [S, §2], on a further nonempty open the equalities of constructible sets
\[
          E_i(p)=\{z:F_{ij}(p,z)=0\ \text{for every }j\}
                         \tag{8}
\]
hold for every parameter in that cover: the universal equality sentence is true generically. The degrees in \(z\) are bounded by the fixed generic presentation.

In addition require that every actual view lie in the right side of (8), for every \(i\). These are **finite first-order parameter conditions** by Section 4: each \(F_{ij}(p,\cdot)\) is a linear functional on the degree-bounded monomial span of that view, so use all the explicitly described bounded-word spanning vectors (and for targets the prescribed constructible family points) to assert it vanishes. These conditions are true at the generic point, since \(V_i(\eta)=E_{i,\eta}\). Quantifier elimination supplies a dense open on the cover where they remain true. Notice that this argument uses the genuine finite monomial procedure at every algebraic specialization, which is exact for all actual continuous generators and all possible jumping constructible discrete families; it does not presuppose that their generic eigenvalue relations remain true at arbitrary points of that open.

Together with (7), this yields
\[
                        V_i(p)=E_i(p) \quad\text{for all }i
                         \tag{9}
\]
whenever we choose an algebraic specialization in the accumulated dense open preserving the finite additive and multiplicative lattices. This exact profile retention holds simultaneously for all prescribed views, not just for their dimensions.

A consequence needed for the algorithm is the following density statement.

**Lemma.** If the generic views on an irreducible locally closed piece satisfy all specified comparisons (2), then the actual algebraic realizing parameter points are Zariski dense in that piece.

**Proof.** Generic truth of (2) is truth of the finite universal inclusion sentences for the constructible generic expression fibers. Therefore on another dense open of the cover, all the finite inclusions hold for the expression fibers. Choose a relation-preserving algebraic point in this open and the open conditions for (9), via [Hyb, Lemma 1]. Every inclusion then holds for the actual views. Moreover we may prescribe any nonempty open subset of the original irreducible piece before choosing the point: its inverse image under the dominant morphism from the finite coefficient cover is a nonempty open, and intersects all the other dense opens because the cover is irreducible. The same specialization lemma applies there. Hence every nonempty open of the original piece contains an actual realizing algebraic point. This proves density. \(\square\)

The proof does not assert that *every* point in some dense open is a solution. Relation lattices may drop or gain identities on arithmetic subsets with dense complement, exactly as in the scalar root-of-unity example. Density, not constructibility, is the property we need.

## 6. Algorithm for the entire realizing parameter-locus closure

We now give a terminating finite recursion. Start by decomposing the constructible input parameter set \(X\) into finitely many irreducible locally closed pieces (over \(k\)). At each nonempty piece \(Y\):

1. Compute all generic views by Sections 2–3 and decide all generic inclusions (2) by ACF.
2. If every generic inclusion is true, record the affine Zariski closure \(\overline Y\) in the original \(k^b\) as one output component set. There is no need to descend further into this piece, because the Lemma in Section 5 says its actual realizing parameter points are dense in it.
3. If a generic inclusion \(V_a\subseteq V_b\) fails, use (4) to find a finite degree \(D\) where the corresponding monomial-span inclusion fails. This may be found by enumerating degrees and testing generic ranks as in Section 4; since failure is known, the enumeration terminates. Define the exact constructible locus \(Y'\subseteq Y\) on which
\[
                       L_D(V_a(p))\subseteq L_D(V_b(p)).
\]
It is effectively computed by (6). Every actual solution in \(Y\) lies in \(Y'\), by (4), whereas \(Y'\) does not contain its generic point. A dense constructible subset of an irreducible piece contains a nonempty open, hence contains the generic point in the ACF sense. Therefore the closure of \(Y'\) in \(Y\) is proper, and every irreducible locally closed piece of a finite decomposition of \(Y'\) has strictly smaller dimension. Recurse only on those pieces. If the locus is empty discard this branch.

All steps terminate: generic computation is effective by Sections 2–3, and the finite-degree search is entered only for a known false generic comparison. Each negative recursion reduces dimension, with finitely many children, so the recursion tree is finite. Take the finite union of all recorded \(\overline Y\)'s, computing its defining equations by intersection of ideals (or finite polynomial union). This is exactly \(\overline R\). To see both inclusions, every actual solution survives every false-piece descent that reaches it, since each descent retains a necessary finite rank condition. Thus it eventually lies in a recorded true piece. Conversely in each recorded piece, actual solutions are dense by Section 5, so that entire recorded closure lies in \(\overline R\). Finite unions commute with closure, proving the equality. The empty union is the empty set. Irreducible components and dimension of the resulting affine algebraic closed set are computable by standard algebraic geometry.

If the output closure is nonempty, enumerate algebraic parameter tuples satisfying the input constraints and compute their actual accepting closures by [H,M] (and the elementary view operations), checking the finite inclusion list by elimination. The nonempty result guarantees an actual point exists, so enumeration finds one. Conversely the empty result means no solution by the proven equality. One could also extract a realizing point from the generic witness data of a recorded piece by the effective lattice-preserving specialization enumeration of Section 2, but the simpler enumeration suffices. No complexity or height bound is claimed.

The recursion uses actual generic truth computation rather than assuming generic maximum ranks of the parameter fibers. For arbitrary constructible transition/initial families those ranks can increase on exceptional loci. Likewise continuous spectra may acquire new relations. The descent via exact necessary rank-inclusion conditions is precisely what makes the algorithm robust to those changes. At no step is the infinite set of true solutions assumed constructible or is its closure obtained merely by interpolating a finite sample.

## 7. Prior and scope

[DJK] Harm Derksen, Emmanuel Jeandel, Pascal Koiran, *Quantum automata and algebraic groups*, J. Symbolic Computation 39 (2005), 357–371, DOI 10.1016/j.jsc.2004.11.008, actual https://perso.ens-lyon.fr/pascal.koiran/Publis/qaag.elsevier.pdf . Section 3.1 gives effective algebraic geometry over finitely generated fields, §3.2 Case 2 gives effective multiplicative relations of algebraic numbers (Masser bound) and **Case 3 treats fields with transcendental elements**, and §3 gives group closure computation over finitely generated fields. These are explicitly prior. Our alternate relation-lattice-by-specialization algorithm is a consequence of the already-established specialization mechanism; we do not claim first computability of multiplicative relations over function fields or group closure.

[H] Ehud Hrushovski, Joël Ouaknine, Amaury Pouly, James Worrell, *Polynomial Invariants for Affine Programs*, LICS 2018, arXiv:1802.01810, extended *On Strongest Algebraic Program Invariants*, J. ACM 70(5), Article 29, 2023, DOI 10.1145/3614319, actual https://people.mpi-sws.org/~joel/publications/strongest_algebraic_invariants23.pdf . Given constructible matrix semigroup closure Theorem 16, group step Theorem 7 and exact rank graph computation §§6.1–6.5 are all prior and used.

[M] Rupak Majumdar, Joël Ouaknine, Amaury Pouly, James Worrell, *Algebraic Invariants for Linear Hybrid Automata*, CONCUR 2020, DOI 10.4230/LIPIcs.CONCUR.2020.32, actual https://arxiv.org/pdf/1902.10452 . Given-system constructible affine and guard-free hybrid forward algorithms, exact exponential Zariski closure and discretization, are prior. We do not claim a new forward hybrid invariant computation.

[P] Ait El Manssour, Kenison, Shirmohammadi, Varonka and Worrell, *Determination Problems for Orbit Closures and Matrix Groups*, POPL 2026, DOI 10.1145/3776698, actual https://arxiv.org/abs/2407.04626. Our separately audited solution of their bounded noncommutative algebraic problem supplies the finite cyclic witness and multiplicative specialization, immutable proof https://github.com/blakestone-x/math/blob/2696d606b037a43d71e500e9ce528ffa2bf0b336/Theoretical-Computer-Science/AitElManssourKenisonShirmohammadiVaronkaWorrell-GroupAndOrbitClosureDetermination-NoncommutativeBoundedGenerators-DecidabilityGenericToAlgebraicSpecialization-20270102/proof.md .

[S] Our arbitrary-rank finite-control exact prescribed target synthesis (constructible transition families, fiber-closure specialization), immutable proof https://github.com/blakestone-x/math/blob/fc390e5ced598b874bff652a432600bf120ab0b4/Theoretical-Computer-Science/HrushovskiOuakninePoulyWorrell-AKSVW-ExactAlgebraicInvariantSynthesis-ArbitrarySingularMatrices-ConstructibleTransitionFamilies-FiberClosureSpecialization-20270102/proof.md . We use its specializable finite expressions, constructible fiber closure, finite-span tests, augmented-block control representation and exceptional-locus descent. The new result beyond fixed target existence is exact generic **profile** retention by imposing reverse containment, comparing unknown closures to each other, and computing the Zariski closure of the entire realizing parameter set.

[Hyb] Our guard-free hybrid exact algebraic invariant synthesis with unknown continuous/discrete generators, immutable proof https://github.com/blakestone-x/math/blob/169f6593433845737efd12ced2e4f50bda49bdcd/Theoretical-Computer-Science/MajumdarOuakninePoulyWorrell-AKSVW-GuardFreeHybridExactAlgebraicInvariantSynthesis-UnknownContinuousAndDiscreteGenerators-SimultaneousAdditiveMultiplicativeSpecialization-20270102/proof.md . We use its simultaneous additive and multiplicative preservation lemma (via Drinfeld's approximation), generic exponential closure and finite-degree infinitesimal lift. The strictly discrete version of the present theorem uses only [P,S]; the hybrid version additionally uses [Hyb].

For avoidance of doubt, the separate orbit problems for prescribed representation group actions in geometric complexity theory (matrix tuple conjugacy orbit equality/inclusion, etc.) are not the unknown finite-control reachability-closure synthesis problem considered here. We make no priority claim for fixed action orbit closure comparison or for the known given-program algorithms. The exact new scope is parameter-locus closure computation for simultaneous positive inclusions/equalities of unknown linear or guard-free hybrid accepted-output algebraic closures, with polynomial observations and parameterized target fibers. Nonconstructible actual solution loci, arbitrary negative constraints, state-dependent guards, real/rational-only synthesis, nonlinear update systems and finite-time questions are outside this statement.

Independent mathematical cold audits: prior and combinatorics specialists HARD on exact34,828B mathematical draft, including effective generic lattice computation and DJK prior, polynomial-view tensor spans, reverse containment for exact profile, finite rank descent and closed parameter-locus equality. The later edits clarify scalar extension of the actual algebraic lifted spans and pin [S], without mathematical changes. Final independent current prior gate 18:52 UTC full WRS14,045/AIRR5,415 dual normalized independent claim rankings, no exact among top20 each; direct exact positive-inclusion/equality/polyview and full realizing-locus searches returned given-system HOPW/MOPW and fixed-action GCT adjacent only. Own actual canonical aca9cf2e2cc164652a94ab052896b5a243f99b8b 22 complete recursive relevant subtrees no matching own result. Immutable [Hyb] publication pin inserted; final proof frozen at Director's direction. No first-priority claim for DJK group computation.
