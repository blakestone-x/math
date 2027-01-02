# Irreducible direct-integral normal forms for complex symmetric and transpose-equivalent operators

January 2, 2027. Mathematical manuscript.

## Abstract

The finite-dimensional decomposition of complex symmetric operators into irreducible complex symmetric matrices and transpose pairs prompted Garcia's 2010 question on its infinite-dimensional analogue. Guo and Zhu's 2014 canonical direct-sum theorem reduced the problem to these two classes and completely reducible complex symmetric operators (those with no minimal reducing subspaces). We give an irreducible direct-integral refinement of the completely reducible class and of the full bounded theory. For any countable collection of bounded operators on a separable complex Hilbert space admitting a common antiunitary transpose intertwiner \(J\), a maximal abelian von Neumann subalgebra of the joint commutant can be chosen invariant under \(X\mapsto JXJ^{-1}\) and containing \(J^2\). Its spectral decomposition has almost everywhere jointly irreducible fibers. The antiunitary induces an involution of the measure space. At fixed fibers it is real or quaternionic; all remaining fibers occur in transpose-paired orbits. If \(J^2=I\), every fixed fiber is complex symmetric. We give the measurable refinement to the exact irreducible categories, an extension to arbitrary closed densely defined operators by bounded transforms, and a precise criterion for when the direct integral can be replaced by an ordinary orthogonal sum. This is a noncanonical direct-integral description; the Guo–Zhu canonical direct-sum theorem is prior work, not a new conclusion asserted here.

## 1. The theorem and prior distinction

A conjugation of a complex Hilbert space is a conjugate-linear surjective isometry \(C\) satisfying \(C^2=I\). An operator \(T\) is complex symmetric when \(CT^*C=T\) for some conjugation. It is unitarily equivalent to its transpose (UET) when it is unitarily equivalent to \(C_0 T^*C_0\) for some (equivalently every) conjugation \(C_0\). Equivalently there is an antiunitary \(J\), not assumed involutive, such that
\[
        JT^*J^{-1}=T.
 \tag{1}
\]
For a collection \(\mathbf T=(T_j)_{j\in\mathbb N}\), the same terminology below means that the **same** conjugation or antiunitary implements (1) for every \(j\).

We call a collection jointly irreducible when the only orthogonal projections commuting with all \(T_j\) and all \(T_j^*\) are \(0,I\). Equivalently, its self-adjoint commutant is \(\mathbb CI\). Thus we use orthogonal reducing subspaces, not general invariant subspaces. A jointly irreducible UET collection is called real if it has an implementing conjugation and quaternionic if it has an implementing antiunitary with square \(-I\). These two cases are mutually exclusive for a jointly irreducible collection, as proved below.

Our principal statement preserves a given implementing \(J\).

**Theorem 1 (symmetry-compatible irreducible direct integral).** Let \(\mathcal H\) be separable, and let \(\mathbf T=(T_j)\) be any finite or countable family in \(B(\mathcal H)\) satisfying (1) with a common antiunitary \(J\). There exist a standard finite measure space \((X,\mu)\), a measurable field of nonzero separable Hilbert spaces \(\mathcal H_x\), bounded measurable operator fields \(T_j(x)\), a measurable involution \(\tau:X\to X\) preserving \(\mu\), a measurable field of antiunitaries
\[
       J_x:\mathcal H_{\tau x}\longrightarrow\mathcal H_x
\]
and a measurable unimodular scalar function \(\lambda\) such that the original family and antiunitary become, under a single unitary identification,
\[
  \mathcal H=\int_X^\oplus\mathcal H_x\,d\mu(x),\quad
  (T_j f)(x)=T_j(x)f(x),\quad
  (J f)(x)=J_x f(\tau x).
 \tag{2}
\]
Almost everywhere,
\[
 \begin{split}
 &\mathbf T(x)\text{ is jointly irreducible},\\
 &J_x T_j(\tau x)^* J_x^{-1}=T_j(x)\quad\text{for all }j,\\
 &J_x J_{\tau x}=\lambda(x)I_{\mathcal H_x},\qquad
                  \lambda(\tau x)=\overline{\lambda(x)} .
 \end{split}
 \tag{3}
\]
In this model \(J^2\) is multiplication by \(\lambda\). In particular if \(\tau x=x\), the fiber is irreducible real or quaternionic according as \(\lambda(x)=+1\) or \(-1\). The remaining fibers can be folded over a measurable fundamental domain of the two-cycles, giving a direct integral of pairs \(\mathbf A\oplus\mathbf A^t\) (a common transpose). When the original \(J\) is a conjugation, \(\lambda=1\) almost everywhere and every fixed fiber is complex symmetric.

**Theorem 2 (irreducible categories).** As a statement only about the operators, without requiring preservation of a specified antiunitary, every separable UET collection admits a measurable direct-integral decomposition into the following classes:
1. jointly irreducible real collections;
2. jointly irreducible quaternionic collections;
3. \(\mathbf A\oplus\mathbf A^t\), where \(\mathbf A\) is jointly irreducible and is not UET.

Every separable complex symmetric collection admits a measurable direct-integral decomposition into
1. jointly irreducible complex symmetric collections;
2. \(\mathbf A\oplus\mathbf A^t\), where \(\mathbf A\) is jointly irreducible and is not complex symmetric.

The converse for these forms holds provided the individual types are measurable fields: the required antiunitaries can be chosen measurably, and the pairs always have a conjugation swapping their two components. No uniqueness of the direct-integral base, nor of a maximal abelian choice, is asserted.

**Theorem 3 (closed operators and discreteness).** The direct-integral conclusions extend to a finite or countable collection of closed densely defined operators, where (1) includes equality of domains, using their bounded transforms. For bounded or closed collections, an ordinary orthogonal sum of jointly irreducible restrictions exists if and only if the joint bounded-transform commutant is atomic. For the real/transpose-pair form in the complex symmetric case, it can be chosen as an ordinary orthogonal sum whenever this atomicity criterion holds. In a non-atomic reducing part the direct integral is genuinely needed.

For a single bounded operator, Garcia's question appeared in §3 of his ESF 2010 problem sheet [Ga] and in the subsequently printed article [Ga12]. The finite decomposition is Garcia–Tener [GT, Proposition 3.6]. The actual Guo–Zhu paper [GZ, pp. 530–531] explicitly answers the infinite-dimensional question in the **direct-sum** sense: Theorem 1.6 permits a completely reducible block (meaning no minimal reducing subspaces). Its Theorem 3.1, printed p. 537, similarly decomposes UET operators into completely reducible UET, irreducible UET, and irreducible non-UET transpose pairs. Our results resolve the residual completely reducible blocks into irreducible **measurable** fibers, preserve a specified antiunitary as in (2)–(3), and treat simultaneous and closed operators. We do not claim the Guo–Zhu theorem or the general existence of irreducible disintegrations as new. The new point of this proof is imposing the transpose antiunitary on the abelian decomposition and keeping the fiber symmetry exact.

## 2. An invariant abelian algebra containing the antiunitary square

Let
\[
 \mathcal N=\{T_j,T_j^*:j\in\mathbb N\}',\qquad U=J^2 .
\]
Here \(U\) is a linear unitary. Taking adjoints in (1) gives \(JT_jJ^{-1}=T_j^*\), so applying the antiunitary twice shows \(UT_jU^{-1}=T_j\) and similarly for the adjoints. Thus \(U\in\mathcal N\).

Conjugation by \(J\) defines a conjugate-linear, multiplicative, *-preserving normal bijection
\[
     \gamma:\mathcal N\to\mathcal N,\qquad \gamma(R)=JRJ^{-1}.
\]
It satisfies \(\gamma^2=\operatorname{Ad}(U)\) and \(\gamma(U)=U\). In particular \(W^*(U)\) is abelian and \(\gamma\)-invariant.

**Lemma 1 (invariant maximal abelian subalgebra).** There exists a maximal abelian von Neumann subalgebra \(\mathcal D\) of \(\mathcal N\) containing \(W^*(U)\) and satisfying \(\gamma(\mathcal D)=\mathcal D\).

*Proof.* Among unital abelian von Neumann subalgebras of \(\mathcal N\) containing \(W^*(U)\) and invariant under \(\gamma\), take a maximal one \(\mathcal D\) by Zorn's lemma. The algebra generated by an increasing chain is abelian and invariant, using normality of \(\gamma\), so this choice is justified.

Suppose \(R\in\mathcal N\cap\mathcal D'\) is not in \(\mathcal D\). At least one self-adjoint real or imaginary part of \(R\) lies outside \(\mathcal D\); replace \(R\) by it. Since \(R\) commutes with \(U\), we have \(\gamma^2(R)=R\). Also \(\gamma(R)\) commutes with \(\mathcal D\), because \(\gamma\) permutes \(\mathcal D\). Both self-adjoint elements
\[
      R_+=(R+\gamma(R))/2,\qquad R_-=(R-\gamma(R))/2
\]
have this property, with \(\gamma(R_+)=R_+\) and \(\gamma(R_-)=-R_-\). At least one is outside \(\mathcal D\). Adjoining that single self-adjoint element to \(\mathcal D\) gives a strictly larger abelian invariant von Neumann algebra, a contradiction. Hence
\[
            \mathcal N\cap\mathcal D'=\mathcal D .
 \tag{4}
\]
This is the required maximality. \(\square\)

Notice that we take a maximal abelian algebra in the **commutant** of the family, not necessarily in \(B(\mathcal H)\), and not its center. In particular this argument applies without any type-I hypothesis. In the UET case adjoining \(J^2\) is important: it is what makes \(\gamma^2\) the identity on the residual space used in the proof. In the conjugation case the initial algebra \(W^*(U)\) is simply \(\mathbb CI\).

## 3. A symmetry-invariant spectral measure model

We describe the abelian spectral model in a way that gives a concrete measurable involution instead of assuming one. On a separable Hilbert space the unit ball of a von Neumann algebra is metrizable and separable in the weak-operator topology. By choosing a countable weakly dense set of self-adjoint contractions and their rational spectral projections, one obtains a countable family of projections \(p_n\) generating \(\mathcal D\). Adjoin their \(\gamma\)-images \(q_n=\gamma(p_n)\), also in \(\mathcal D\). On projections of \(\mathcal D\), \(\gamma^2\) is the identity since \(U\in\mathcal D\).

Use the joint projection-valued measure \(E\) of the commuting family \((p_n,q_n)\) on the standard compact product space
\[
 X_0=\{0,1\}^{\mathbb N}\times\{0,1\}^{\mathbb N},
       \qquad \tau(x,y)=(y,x).
\]
The ordinary countable joint spectral theorem gives this projection-valued measure, with \(p_n\), \(q_n\) the coordinate projections. On cylinders,
\[
       \gamma(E(S))=E(\tau S),
 \tag{5}
\]
and equality extends to the Borel sigma algebra by countable additivity and normality. For example one can construct \(E\) from the commutative C*-algebra generated by these projections; its spectrum is a closed subset of \(X_0\), and the joint spectral theorem for that representation gives the same measure.

Let \((e_m)\) be an orthonormal basis of \(\mathcal H\); in finite dimension use a finite positive weighted sum. Choose strictly positive numbers \(c_m\) summing to one. The finite measure
\[
   \mu(S)=\frac12\sum_m c_m
       \bigl(\|E(S)e_m\|^2+\|E(S)Je_m\|^2\bigr)
 \tag{6}
\]
is faithful for \(E\), i.e. \(E(S)=0\) if and only if \(\mu(S)=0\), and satisfies \(\mu(\tau S)=\mu(S)\) by (5). Indeed conjugating \(E(S)\) by \(J\) permutes the two norm expressions in (6), using \(J^{-1}=U^{-1}J\) and commutation of \(U\) with the range of \(E\). In more detail,
\(\|E(\tau S)e_m\|=\|E(S)J^{-1}e_m\|
 =\|E(S)Je_m\|\),
and \(\|E(\tau S)Je_m\|=\|E(S)e_m\|\). This proves invariance even without \(J^2=I\).

The spectral multiplicity theorem for an abelian von Neumann algebra on a separable Hilbert space gives a measurable field \(\mathcal H_x\) for which
\[
 \mathcal H=\int_X^\oplus\mathcal H_xd\mu(x),\qquad
 \mathcal D=\{M_f:f\in L^\infty(X,\mu)\}.
 \tag{7}
\]
We may take \(X=X_0\) modulo a null set; remove any zero-dimensional fibers and their \(\tau\)-images. The elementary construction uses countably many orthogonal cyclic subspaces for \(\mathcal D\), each represented as an \(L^2\) space for a scalar measure absolutely continuous with respect to \(\mu\). Radon–Nikodym derivatives identify these subspaces with coordinate sections supported on measurable subsets of \(X\). This gives the usual measurable multiplicity space and countable measurable orthonormal basis sections. It also shows explicitly that the base is standard and no nonseparable measurable selection is involved.

For projections (5) now says \(JM_{1_S}J^{-1}=M_{1_S\circ\tau}\), since \(\tau=\tau^{-1}\). Conjugate linearity and approximation by simple functions give
\[
    J M_f J^{-1}=M_{\overline{f\circ\tau}}
       \quad(f\in L^\infty(X,\mu)).
 \tag{8}
\]
Since \(U=J^2\in\mathcal D\), it is multiplication by a measurable unimodular \(\lambda(x)\). Also \(JUJ^{-1}=U\), so (8) yields \(\lambda(\tau x)=\overline{\lambda(x)}\) almost everywhere.

Every \(T_j\) commutes with \(\mathcal D\), so it is decomposable:
\[
       T_j=\int_X^\oplus T_j(x)\,d\mu(x),\qquad
       \operatorname*{ess\,sup}_x\|T_j(x)\|=\|T_j\|.
 \tag{9}
\]
We use the standard decomposable-operator theorem for scalar multiplication algebras, or the following concrete description. Order a countable measurable orthonormal basis in each fiber, define the basis sections (zero if the index exceeds the dimension), and express a commuting bounded operator by its images on these sections. Commutation with every bounded scalar multiplier makes the resulting measurable matrix field represent the operator on all simple sections; testing on such sections supported on arbitrary measurable subsets gives a uniform operator norm bound on almost every fiber by the global norm (first on countable rational linear combinations). Completion gives (9). Its adjoint is the fiberwise adjoint by testing matrix elements. We can choose common conull sets for these statements because the family of \(T_j\) is countable.

## 4. Strongly measurable irreducible fibers: the selection argument

It is essential to show that (4) implies fiberwise irreducibility, rather than assume that a direct integral over an arbitrary abelian algebra is irreducible.

The decomposable operators commuting with all \(T_j,T_j^*\) are precisely the measurable essentially bounded sections of their fiber commutants. Inclusion from right to left is immediate. The converse follows from (9) applied to the decomposable operator and the countable equalities, since an operator relation between decomposable operators holds almost everywhere. By (4) this global algebra is exactly the scalar multiplication algebra.

Suppose that the fiber commutant is nonscalar on a set of positive measure. Partition \(X\) according to its measurable dimension \(d=1,2,\ldots,\infty\), identifying \(\mathcal H_x\) on each stratum with the fixed Hilbert space \(\mathbb C^d\) or \(\ell^2\) via its ordered measurable orthonormal basis. On any such stratum the self-adjoint contractions of \(B(\mathcal H_x)\) form a fixed compact metrizable space in the weak-operator topology. The condition that a self-adjoint contraction \(R\) commute with \(T_j(x)\) for all \(j\) is a countable list of measurable-in-\(x\), weakly continuous-in-\(R\) matrix equations. Indeed, for fixed basis vectors, the equation uses \(\langle RT_j(x)e_a,e_b\rangle\) and \(\langle Re_a,T_j(x)^*e_b\rangle\); for fixed \(x\), these are continuous in \(R\) on the weak-operator ball, and their dependence on \(x\) is measurable by approximation of the measurable vector sections by simple vectors. The same applies to adjoints (or follows from self-adjointness of \(R\)).

A nonscalar self-adjoint contraction has either a nonzero off-diagonal matrix entry or two unequal diagonal entries in this basis. Thus nonscalarity is detected by one of a countable family of weakly closed tests:
\[
 |\operatorname{Re}R_{ab}|\geq1/m,\quad
 |\operatorname{Im}R_{ab}|\geq1/m\ (a\ne b),\quad
 |R_{aa}-R_{bb}|\geq1/m .
 \tag{10}
\]
For any nonscalar commutant there is such a self-adjoint contraction: take a real or imaginary part of a nonscalar element, then rescale. For one dimension stratum and one test from (10), the set of \(x\) for which at least one such \(R\) exists must therefore have positive measure. The corresponding graph of possible \(R\)'s is Borel with compact sections. The standard measurable selection theorem for Borel sets with compact sections supplies a measurable choice \(R(x)\) on that set (in a completed finite measure space, the universally measurable Jankov–von Neumann selection theorem also suffices). Set \(R(x)=0\) outside that set. The matrix entries are measurable, and the uniform norm bound gives a measurable decomposable self-adjoint contraction. It commutes with every \(T_j,T_j^*\) but is not scalar on the positive-measure selected set. This contradicts (4).

It follows that the fiber commutants equal \(\mathbb CI\) almost everywhere. This argument is valid in arbitrary von Neumann algebra type. It uses only separable measurable fibers and a countable generating family; it does not require the center to distinguish inequivalent irreducible fibers.

## 5. Disintegrating the antiunitary and tracking its square

We construct the fiber antiunitaries directly to avoid an implicit appeal to measurable antiunitary fields.

Let \(C_0\) be the fiberwise coordinate conjugation in the measurable orthonormal bases of (7). This is a globally defined conjugation satisfying \(C_0M_fC_0=M_{\bar f}\). Put \(V=JC_0\), a linear unitary. Equation (8) gives
\[
          VM_fV^*=M_{f\circ\tau}.
 \tag{11}
\]
Let \(s_n(x)\) be the \(n\)-th measurable orthonormal basis section in each fiber, zero wherever the dimension is smaller than \(n\). Since \(\mu\) is finite these sections belong to the direct integral; let \(v_n=V s_n\). For every measurable set \(S\),
\[
 \int_S \langle v_n(x),v_m(x)\rangle\,d\mu(x)
     =\langle M_{1_S}Vs_n,Vs_m\rangle
     =\langle M_{1_{\tau S}}s_n,s_m\rangle .
\]
Using invariance of \(\mu\), the last expression is
\(\delta_{nm}\mu(S\cap\{x:\dim\mathcal H_{\tau x}\geq n\})\).
The equality for all measurable \(S\), and countability, shows that for almost every \(x\) the nonzero \(v_n(x)\) form an orthonormal family indexed exactly by the basis indices available in \(\mathcal H_{\tau x}\). The family is complete: if its orthogonal complement were nonzero on a set of positive measure, the projection onto that complement applied to the first basis section not annihilated would give a nonzero measurable bounded section orthogonal to all \(v_n(x)\). Its global version would be orthogonal to every image under \(V\) of a finite simple combination of the \(s_n\), by (11), contrary to the surjectivity of \(V\). Here measurability of the orthogonal-complement projection follows from the finite partial sums of the rank-one projections onto the \(v_n\), taking their strong limit.

Hence there are measurable unitary maps \(V_x:\mathcal H_{\tau x}\to\mathcal H_x\) taking \(s_n(\tau x)\) to \(v_n(x)\). From (11) on simple sections, then density, we have
\[
       (Vf)(x)=V_x f(\tau x),\qquad
       (Jf)(x)=J_x f(\tau x),\quad J_x=V_x C_0(\tau x).
 \tag{12}
\]
The fiber dimensions along each orbit thus agree. Equations \(J^2=M_\lambda\) and (1), using (9) and (12) on the dense measurable basis sections and their linear span, yield
\[
 J_xJ_{\tau x}=\lambda(x)I,\qquad
 J_x T_j(\tau x)^* J_x^{-1}=T_j(x).
 \tag{13}
\]
For the second equality one can use \(J T_j^*=T_j J\) directly, which avoids any ambiguity from \(\lambda(x)\). All equalities hold simultaneously on a \(\tau\)-invariant conull set (intersect the conull sets and their images).

At a fixed point of \(\tau\), \(J_x\) is an antiunitary on \(\mathcal H_x\) with \(J_x^2=\lambda(x)I\). It follows that \(\lambda(x)=\pm1\): it has modulus one, and conjugating the identity for its square by \(J_x\) gives \(\bar\lambda(x)=\lambda(x)\). Equivalently this already follows from the scalar relation after (8). If \(J^2=I\), all these fixed fibers have \(J_x^2=I\).

On the complementary measurable set \(\{x:\tau x\ne x\}\), a Borel fundamental domain \(F\) is obtained by choosing the lesser of \(x\) and \(\tau x\) in the lexicographic order of the countable binary coordinates in \(X_0\). The ordered pair decomposition is a unitary identification
\[
 \int_{\{\tau x\ne x\}}^\oplus\mathcal H_x\,d\mu(x)
   \ \cong\ \int_F^\oplus(\mathcal H_x\oplus\mathcal H_{\tau x})\,d\mu(x),
 \quad f\longmapsto(f(x),f(\tau x)),
 \tag{14}
\]
using measure invariance. Let \(\mathbf A(x)=\mathbf T(x)\) for \(x\in F\). Equation (13) gives the same common transpose identification of \(\mathbf T(\tau x)\) with \(\mathbf A(x)^t\) for every member of the collection: \(J_{\tau x}\) is antiunitary from \(\mathcal H_x\) onto \(\mathcal H_{\tau x}\), so its product with \(C_0(x)\) is a linear unitary implementing this identification. This proves Theorem 1.

## 6. Exact irreducible categories and measurable splitting

First recall a simple pointwise fact. Suppose \(\mathbf A\) is jointly irreducible and \(K\) is antiunitary with \(K A_j^*=A_j K\). As before \(K^2\) lies in the joint commutant, so \(K^2=cI\) with \(c=\pm1\). If \(K'\) is a second such antiunitary, \(K'K^{-1}\) is a linear unitary in that same commutant, hence is scalar. Multiplying an antiunitary by a scalar of modulus one leaves its square unchanged. Thus the two signs are exclusive. In the \(+1\) case the collection is complex symmetric, and in the \(-1\) case it cannot have a conjugation implementing the transpose. These statements apply in finite and infinite separable dimension. In finite odd dimension the latter sign is impossible, but this restriction is not needed.

For a pair in (14), it may happen that the first irreducible fiber is itself UET. In the UET theorem that pair should then be replaced by two individual irreducible fibers of the same sign. In the complex symmetric theorem we split only when the first fiber is itself complex symmetric. To implement this consistently we verify measurability, rather than choose arbitrary pointwise conjugations.

Again partition into countably many dimension strata and use the fixed coordinate conjugation \(C_d\) in each. Every fiber antiunitary is \(K=W C_d\) for a unitary \(W\). The unitary group of \(\mathbb C^d\) or \(\ell^2\) is a Polish space in its strong-* topology (on unitaries one may equivalently use the strong topology together with the adjoint). For fixed measurable bounded operator fields \(A_j(x)\), the conditions
\[
 (W C_d)A_j(x)^*=A_j(x)(W C_d)\ \text{for all }j,\qquad
                    (W C_d)^2=\pm I
 \tag{15}
\]
are Borel on the product of the dimension stratum with this Polish unitary group. Indeed the countably many matrix equations may equivalently be tested on basis vectors; products of uniformly bounded strongly measurable operators are strongly measurable, and conjugation by \(C_d\) is strongly continuous. In particular the graph is a Borel subset with projection the set of fibers having the required symmetry. That projection is analytic and hence measurable for the completion of our finite measure; the Jankov–von Neumann selection theorem supplies universally measurable implementing unitaries on it. This is enough for direct integrals. In the irreducible case the \(+\) and \(-\) sets are disjoint by the pointwise fact. On a transpose pair the types of its two constituents agree by transport with the antiunitary between them.

Accordingly on the subset of pair fibers which themselves have the required individual symmetry, replace the direct integral of pairs by the direct sum of the two integrals of individual fibers. On the remainder retain the transpose pairs. For CSO this gives exactly the two classes asserted in Theorem 2; in particular quaternionic fibers cannot be split into single CSO constituents. For UET this gives exactly the three asserted classes. The original given \(J\) need not preserve a split individual summand, so this refinement is a statement about the operator family, not an alteration of the compatible model in Theorem 1.

The converse follows by explicitly assembling a global antiunitary. On the real and quaternionic fields choose the measurable antiunitaries using (15) if one is not already specified. For a pair on a field \(H_x\oplus H_x\) with \(A_j(x)^t=C_0(x) A_j(x)^* C_0(x)\), use the conjugation
\[
       (u,v)\longmapsto(C_0(x)v,C_0(x)u).
\]
Direct integration of these maps gives an antiunitary on the full Hilbert space, which is a conjugation when every field map squares to \(I\). This proves Theorem 2.

## 7. Closed densely defined operators

Let now each \(T_j\) be closed and densely defined, with (1) in the exact operator/domain sense. Use the bounded transform
\[
    B_j=T_j(I+T_j^*T_j)^{-1/2}.
 \tag{16}
\]
It is a contraction, with \(I-B_j^*B_j=(I+T_j^*T_j)^{-1}\) positive injective. The polar decomposition gives
\[
 B_j^*=T_j^*(I+T_jT_j^*)^{-1/2}.
\]
The antiunitary intertwining (1) and real functional calculus now give
\[
             J B_j^* J^{-1}=B_j .
 \tag{17}
\]
For instance \(J T_j^*J^{-1}=T_j\) and \(J(T_jT_j^*)J^{-1}=T_j^*T_j\); apply these to the last expression for \(B_j^*\). The equations of domains for the unbounded terms are exactly respected by the bounded transform formula.

Apply Theorems 1 and 2 to \((B_j)\). On almost all fibers \(I-B_j(x)^*B_j(x)\) is injective: the orthogonal projection onto its kernel is a measurable field obtained by bounded spectral functional calculus (e.g. the strong limit of \((I+n(I-B_j^*B_j))^{-1}\)); if a nonzero fiber projection occurred on positive measure it would give a nonzero global projection into the kernel, contrary to the globally injective operator. The same condition can be imposed on all \(j\) simultaneously.

Define
\[
      T_j(x)=B_j(x)(I-B_j(x)^*B_j(x))^{-1/2}
 \tag{18}
\]
with domain the range of \((I-B_j(x)^*B_j(x))^{1/2}\). This range is dense and the operator is closed: the map
\[
 \xi\longmapsto\bigl((I-B_j(x)^*B_j(x))^{1/2}\xi,
                         B_j(x)\xi\bigr)
\]
is an isometry onto its graph, by the norm identity, and injectivity ensures the graph is single-valued. This also proves measurable graph decomposition, since its graph projection is the product of this measurable isometry and its adjoint. Globally, the same graph isometry gives exactly the graph of the original \(T_j\). Thus these are genuine closed-operator direct integrals, including their domains. Any commuting reducing projection for \(B_j\) and \(B_j^*\) reduces \(T_j\) by (18), and any reducing projection for \(T_j\) and \(T_j^*\) commutes with the bounded transform. Here reducing means orthogonal splitting of the closed operators including domains. Accordingly joint irreducibility is unchanged. The intertwining of closed fibers follows from that of bounded fibers by the inverse transform, equivalently by their graph isometries. This proves the closed-operator part of Theorem 3.

## 8. When an ordinary sum is possible

For this paragraph interpret the joint commutant \(\mathcal N\) using bounded transforms in the unbounded case. A nonzero projection \(p\) in \(\mathcal N\) gives a reducing restriction which is jointly irreducible precisely when \(p\mathcal Np=\mathbb Cp\), i.e. \(p\) is a minimal projection of \(\mathcal N\). Both implications follow by extending any reducing projection on \(p\mathcal H\) by zero on its orthogonal complement. Therefore an orthogonal sum of irreducible restrictions exists exactly when the identity is an orthogonal sum of minimal projections of \(\mathcal N\), equivalently \(\mathcal N\) is atomic. For clarity, atomicity here means every nonzero projection majorizes a nonzero minimal projection. If atomicity holds, take a maximal orthogonal family of minimal projections; its complement must vanish. Conversely if the identity is such a sum and \(q\ne0\) is a projection in \(\mathcal N\), one of the minimal projections \(p\) satisfies \(qp\ne0\). The polar decomposition of \(qp\) supplies a nonzero subprojection of \(q\) equivalent to \(p\), hence minimal. Separability ensures countable sums.

For a specified conjugation \(C\), an atomic \(\gamma\)-invariant maximal abelian algebra can in fact be chosen. Indeed an atomic separably acting von Neumann algebra is an orthogonal sum of type-I factors on its central atoms. The conjugate-linear normal automorphism \(\gamma(R)=CRC\) permutes these central atoms in fixed points or pairs. On each pair of factors choose a diagonal atomic maximal abelian algebra in one factor and transport it to the other by \(\gamma\). On a fixed type-I factor, identify it abstractly with \(B(K)\) on a separable Hilbert space \(K\). Every conjugate-linear normal *-automorphism of \(B(K)\) is implemented by an antiunitary \(L\) on \(K\): compose it with coordinate conjugation to obtain a linear normal *-automorphism, which is spatial (this follows directly by transporting a system of matrix units). Because \(\gamma^2=1\), this implementer has \(L^2=\pm I\), by the same scalar-square argument used above. In the \(+1\) case choose an \(L\)-fixed orthonormal basis by real Gram–Schmidt. In the \(-1\) case choose a basis in pairs \(e,Le\): each such pair is orthogonal because antiunitarity and \(L^2=-I\) give \(\langle e,Le\rangle=0\), and its orthogonal complement is \(L\)-invariant, so one proceeds to a maximal family. The diagonal algebra in either basis is \(\gamma\)-invariant and atomic. Take their central direct sum. The resulting \(\mathcal D\) has minimal projections of \(\mathcal N\) as its atoms and meets all the requirements in §§2–5. Its spectral base is countably atomic, so the compatible direct integral itself is an ordinary orthogonal sum. Refinement in §6 gives exactly the discrete real/transpose-pair classification.

For arbitrary UET without a specified conjugation, the operator-only discrete paired classification whenever the commutant is atomic is already implicit in the Guo–Zhu theorem [GZ] for a single operator. One can also derive it directly from an orthogonal irreducible sum: group all unitarily equivalent irreducible restrictions (the intertwiner spaces between inequivalent irreducibles vanish by the polar decomposition and irreducibility), and observe that any transpose antiunitary pairs the isotypic classes with their transpose classes and preserves their multiplicities. A self-transpose irreducible class carries a real or quaternionic antiunitary; any multiplicity of that class is handled by taking the direct sum of that antiunitary. Distinct transpose classes must have equal multiplicities and can be paired. This is also valid for countable jointly irreducible families. We do not assert that a *fixed* arbitrary UET intertwiner \(J\) admits an atomic invariant algebra containing \(J^2\) in this situation: its square may have diffuse spectrum on an otherwise atomic algebra. The operator-only statement is what is used.

These statements explain why completely reducible operators in [GZ] are not an artificial complication. Their commutants have no nonzero minimal projections; ordinary irreducible sums are unavailable there. A normal multiplication operator with atomless scalar spectral measure already illustrates this obstruction. More generally, non-type-I commutants also prevent an atomic irreducible sum. Our construction works precisely because \(\mathcal D\) need not be central. It gives a measurable irreducible refinement of the diffuse part, where one cannot replace a disintegration by a sum.

## 9. What is and is not canonical

The direct-sum splitting of atomic and completely reducible parts is the earlier canonical result [GZ]. A choice of maximal abelian algebra in the commutant is generally not canonical, and our new refinement does not turn it into one. Distinct fields of irreducible restrictions may be associated with different choices of such an algebra, especially outside type I. Nor does the existence of an irreducible direct integral give a concrete scalar multiplication model for every irreducible complex symmetric operator. It addresses the reduction question, not Garcia's distinct model-theoretic or invariant-subspace questions.

The advantage of the refinement is the retention of the original antiunitary and its square. Formula (3) shows exactly why the real/quaternionic fixed cases and transpose pairs are the possible irreducible local structures. The same result handles arbitrarily many jointly constrained observables and their closed-operator version without a type-I hypothesis.

## References

[Ga] Stephan Ramon Garcia, *Complex symmetric operators*, ESF 2010 problem 2010-04, §3, original problem PDF https://nsa.fjfi.cvut.cz/problems/01_ESF_2010/2010-04/2010-04_ESF_Garcia.pdf . It asks for the infinite-dimensional analogue of the finite direct-sum decomposition, separately from a concrete model theory and invariant-subspace question.

[Ga12] Stephan Ramon Garcia, *Three Questions About Complex Symmetric Operators*, Integral Equations and Operator Theory 72 (2012). Printed version of the questions.

[GT] S. R. Garcia and J. E. Tener, *Unitary equivalence of a matrix to its transpose*, Journal of Operator Theory 68 (2012), 179–203, Proposition 3.6. Cited in [GZ] Theorem 1.4 for the finite CSO direct-sum form.

[GZ] Kunyu Guo and Sen Zhu, *A canonical decomposition of complex symmetric operators*, Journal of Operator Theory 72:2 (2014), 529–547, DOI https://doi.org/10.7900/jot.2013aug15.2007 . Actual primary PDF https://www.theta.ro/jot/archive/2014-072-002/2014-072-002-013.pdf . Theorem 1.6 (printed p. 531) and Theorem 3.1 (printed p. 537) establish the arbitrary-dimensional direct-sum CSO and UET classifications with completely reducible summands. These results are fully credited; our exact subject is the symmetry-compatible irreducible direct-integral refinement of those blocks.

[GPP] S. R. Garcia, E. Prodan, and M. Putinar, *Mathematical and physical aspects of complex symmetric operators*, J. Phys. A: Math. Theor. 47 (2014), 353001, https://arxiv.org/abs/1404.1304, §4.1 Theorems 4.3 and 4.4, credits the finite and Guo–Zhu general direct-sum results.

[GP] S. R. Garcia and M. Putinar, *Complex symmetric operators and applications*, Trans. Amer. Math. Soc. 358 (2006), 1285–1315, https://doi.org/10.1090/S0002-9947-05-03742-6 . Their abelian model based on \(T^*T\) is a different direct-integral approach; it does not impose irreducible reducing fibers of \(T\) by a maximal abelian commutant.

The standard abelian spectral multiplicity theorem, characterization of decomposable operators as the commutant of scalar multiplication, and measurable selection theorems on standard Borel spaces are classical ingredients (e.g. Dixmier, *Von Neumann Algebras*, direct integrals; Takesaki, *Theory of Operator Algebras I*; Kechris, *Classical Descriptive Set Theory*, measurable selection). For clarity, the needed symmetry-specific model, fiber irreducibility selection, and antiunitary disintegration are provided explicitly in §§2–6.

## Final verification and prior-art scope (2027-01-02, 11:12 UTC)

All mathematical sections were independently reconstructed and passed cold review by the director and both independent reviewers, including the invariant MASA with noninvolutive J, faithful swap-invariant spectral measure, compact measurable commutant selection, explicit normalizer sections, ± squares and pair splitting, graph-isometry unbounded transforms, and atomic criterion. No unproved symmetry-specific step was identified. The manuscript does not claim Lean formalization or external peer review.

Actual Guo–Zhu primary PDF pp. 530–531 and 537, Theorems 1.6 and 3.1, was directly checked and is credited; the new scope is the irreducible direct-integral refinement preserving the antiunitary, not the already solved infinite-dimensional direct-sum form. Actual Garcia–Prodan–Putinar arXiv1404.1304 §4.1 Theorem4.4 corroborates this precise prior. Direct current targeted searches of Garcia/Guo/Zhu, complex symmetric/transposed operators, direct integral, invariant MASA, and irreducible decomposition returned no matching refinement; adjacent 2006 model diagonalizing T*T and 2017 CSO generator paper are distinct. Fresh live WRS14,045 and AIRR5,373 record checks at 11:06 UTC returned no matching CSO direct-integral refinement (nearest unrelated Autonne–Takagi). Director's complete own canonical tree at 13bc15db had no matching path under Garcia, complex symmetric, direct integral, or ESF2010-04 aliases. Scoped current GREEN; literature screening does not establish external priority conclusively.
