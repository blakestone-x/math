# Exact algebraic invariant synthesis for arbitrary finite-state control with invertible updates

January 2, 2027. Companion to [P], the complete qualitative bounded-generator noncommutative Group and Orbit-closure Determination theorem. The new result permits arbitrary finite directed control graphs, shared unknown matrices, and multiple prescribed accepted-path image closures. It is not a new algorithm for computing invariants of already specified programs.

## 1. Statements

Work over \(k=\overline{\mathbb Q}\). A finite-state control graph consists of a finite directed multigraph with edges labeled by symbols of a finite alphabet \(\Sigma\), an initial state (or set of initial states), and a set of accepting states. A word is accepted when it is the label sequence of a path from an initial to an accepting state, allowing the empty path when applicable. This is the ordinary regular-language model. We use column vectors: if the label sequence is \(a_1,\ldots,a_t\), its matrix is \(M_{a_t}\cdots M_{a_1}\). Each label's matrix is an unknown invertible \(d\times d\) matrix, shared across all occurrences of that label.

**Theorem.** Given finitely many finite-state control graphs over a common alphabet \(\Sigma\), each equipped with a prescribed affine algebraic target \(Z_j\subseteq k^d\), and additional explicit constructible algebraic constraints on the unknown matrices \((M_a)_{a\in\Sigma}\in{\rm GL}_d(k)^{|\Sigma|}\) and starting vectors \(v_j\in k^d\), there is a terminating algorithm deciding whether these unknowns can be chosen so that, for every control graph simultaneously,
\[
 Z_j=\overline{\{M_{a_t}\cdots M_{a_1}v_j:
       a_1\cdots a_t\text{ accepted by graph }j\}}^{\,\rm Zar}.
 \tag{1}
\]
A positive decision can produce exact algebraic witnesses for all shared matrices and vectors. The constraints can be arbitrary Boolean combinations of polynomial equalities and inequations over effectively encoded algebraic coefficients. They may equate some starting vectors, force specified matrices or blocks, or impose additional polynomial relations between the unknown matrices. The number of control graphs, matrix dimension, graph sizes, number of unknown labels, and degrees are arbitrary finite input parameters.

This is qualitative decidability, not a uniform complexity upper bound. We impose invertibility of each update, allow arbitrary nondeterministic finite-state control, and require exact **algebraic** orbit closure, not exact reachability, Euclidean closure, or finitely many time values. We do not claim the rational-only or integer-only synthesis variant. In particular we do not claim this result for noninvertible unknown matrices or state-dependent tests on dynamically evolving vector coordinates.

An immediate consequence is exact strongest algebraic invariant synthesis for arbitrary finite control with invertible affine updates \(x\mapsto A_ax+b_a\): augment the state by a fixed coordinate one and use
\[
                      M_a=\begin{pmatrix}A_a&b_a\\0&1\end{pmatrix}.
 \tag{2}
\]
The block equalities and the last-coordinate-one conditions are algebraic constraints; invertibility is equivalent to \(\det A_a\ne0\). Prescribed invariants at several program locations are represented by several accepting sets, using the same alphabet and initial vector. The target \(Z\) in affine coordinates is replaced by \(Z\times\{1\}\). Thus (1) synthesizes the exact strongest polynomial invariants at all those locations simultaneously.

**Prior scope.** [AKSVW] formulated bounded-generator Group and Orbit-closure Determination and established commutative polynomial-space algorithms, leaving the general question. [P] supplies the noncommutative qualitative answer and arbitrary constructible constraints in the single unrestricted-word language. Hrushovski–Ouaknine–Pouly–Worrell [HOPW] already compute the strongest algebraic invariants of a *given* affine program, with nondeterministic finite-state branching, using effective regular-language matrix closure; the 1-VASS article [ANSW] extends given-matrix closure beyond regular languages. Those forward computations, and ordinary degree-bounded monomial linearization, are expressly prior. Here the inverse problem asks whether **unknown** shared matrix updates realize the prescribed exact algebraic closures, with arbitrary finite control and constraints. We use the previously audited generic-to-algebraic specialization from [P], rather than asserting that fixed known-matrix closure computation automatically supplies a synthesis decision.

## 2. Containment can be expressed by finitely many algebraic equations

Before studying equality of closures, we first impose containment of every accepted-path evaluation in its target. This eliminates a problem that would arise if one tried to apply the previous generic orbit theorem directly: for a controlled language, each individual matrix need not preserve the target set globally. Instead we use the exact word bound for finite-degree linear representations.

Fix one control graph on \(q\) states, a starting vector \(v\), and a target \(Z\) defined by finitely many polynomials of total degree at most \(D\). If \(Z=k^d\), the defining list may be empty and containment is immediate; if \(Z=\varnothing\), use the equation \(1=0\). Put
\[
                  N_D=\binom{d+D}{D}
\]
and write \(m_D(x)\) for the vector of all monomials in \(x\in k^d\) of degree at most \(D\), including the constant monomial one. For each linear matrix \(M\), there is an induced linear matrix \(L_D(M)\) satisfying
\[
                         m_D(Mx)=L_D(M)m_D(x).
 \tag{3}
\]
Its entries are polynomials in the entries of \(M\), obtained by substituting linear forms into monomials. The monomial vector for any valid starting point is nonzero by its constant coordinate.

For a state \(u\), let \(V_u(t)\) be the linear span of all monomial vectors obtained along paths of length at most \(t\) from an initial state to \(u\). The initial vector is the same at every permitted initial state. At length zero it contributes \(m_D(v)\) to each initial state and no vector to others. The spaces satisfy the exact update
\[
       V_u(t+1)=V_u(t)+
          \sum_{\substack{e:w\to u\\\text{labeled }a}}
                    L_D(M_a)V_w(t).
 \tag{4}
\]
This follows directly by taking the final edge of each nonempty path. The direct sum
\(\bigoplus_{u}V_u(t)\) is an increasing sequence of subspaces of dimension at most \(qN_D\). If one stage has no dimension increase, all component spaces stabilize and (4) ensures no later increase. Thus every component span is already the span of its entire path family after at most
\[
                               qN_D
 \tag{5}
\]
steps. This bound applies to all choices of matrices and start vector, including special/rank-degenerate parameter values, because it uses only the ambient dimension. It equally applies over any extension field of \(k\), and does not need invertibility.

For a polynomial \(f\) of degree at most \(D\), evaluation is a linear form in \(m_D(x)\). Hence \(f\) vanishes on all accepted-path outputs if and only if it vanishes on all accepted paths of length at most (5). One implication is immediate; the converse follows because these finite words already span the monomial evaluations in each accepting state by (4). If several accepting states exist, require it for each, which is equivalent to their union.

It follows that the condition
\[
            M_{a_t}\cdots M_{a_1}v\in Z
                      \quad\text{for all accepted words}
 \tag{6}
\]
is exactly a finite effective conjunction of polynomial equalities in the entries of the unknown matrices and starting vector: enumerate the finitely many directed paths of length at most (5) from an initial to an accepting state, and for each substitute its matrix product into each defining polynomial of \(Z\). Repetition of words due to nondeterministic paths is immaterial. The number of paths may be very large; we do not claim polynomial construction time. The degree bound (5) proves existence of a finite exact containment system uniformly over the unknown parameters, so there is no quantification over infinitely many paths left in (6).

Apply this to every target/graph pair and intersect these polynomial equalities with the original explicit constructible parameter constraints and the invertibility condition on each unknown matrix. The result is one effectively given constructible parameter set \(\mathcal T\), whose points are **exactly** the tuples satisfying all the containment requirements, over \(k\) and indeed over every algebraically closed extension. This uses the same bounded-path theorem (5) over each field. If there are no accepted paths for a particular graph, (6) is vacuous; a nonempty target for such a graph will be rejected by the later density test. Conversely an empty target with any accepted path is rejected already by (6). Empty-language/empty-target pairs need no further test.

We may compute a finite cover of \(\mathcal T\) by nonempty irreducible locally closed varieties \(Y_i\) over \(k\), using ordinary effective constructible-set decomposition via field quantifier elimination and irreducible decomposition of closed parts. All of these operations are classical, and no complexity bound is needed. Our key task is to decide whether a generic accepted-path closure equality on one such parameter piece can be realized by an actual algebraic point.

## 3. Exact path-product closure via strongly connected components

We prove the particular finite-state closure description that will support specialization. It is also a direct proof of the requisite forward closure algorithm for the invertible case, so we need not assume a particular black-box regular-language closure convention.

First fix a control graph and fixed invertible matrices over an algebraically closed characteristic-zero field \(\Omega\). Within a strongly connected component \(C\), choose a base state \(r\). Choose a fixed actual path \(r\to u\) and \(u\to r\) inside \(C\) for each state \(u\), and denote their respective matrix products by \(P_u,Q_u\); put \(P_r=Q_r=I\) using empty paths. All are invertible. For each internal edge \(e:u\to w\) labeled \(a\), define the normalized matrix
\[
                         B_e=P_w^{-1} M_a P_u .
 \tag{7}
\]
It is the ratio of two actual loop products at \(r\):
\[
       B_e=(Q_wP_w)^{-1}(Q_w M_a P_u).
 \tag{8}
\]
Indeed \(Q_wP_w\) is the product of the chosen \(r\to w\to r\) loop, and \(Q_wM_aP_u\) is the chosen \(r\to u\) path, edge, then \(w\to r\) path. This verifies the orientation and order in (8).

Let \(\Gamma_C\) be the abstract matrix group generated by the finite list of \(B_e\); let \(H_C=\overline{\Gamma_C}^{{\rm GL}_d}\). Then \(\Gamma_C\) is exactly the group generated by the products of all actual directed loops at \(r\). One inclusion is (8). For the opposite inclusion, a path \(u=u_0\to u_1\to\cdots\to u_t=w\) lying in \(C\) has matrix
\[
         M_{a_t}\cdots M_{a_1}
           =P_w\,B_{e_t}\cdots B_{e_1}\,P_u^{-1},
 \tag{9}
\]
by telescoping the intermediate \(P\)'s. In particular every loop at \(r\) has product in \(\Gamma_C\). This proves the assertion, including the case of a singleton SCC without internal edges, where the only loop is empty and \(H_C=\{I\}\).

Let \(L_C\) be the monoid of actual loop products at \(r\), including the identity. Its Zariski closure relative to \({\rm GL}_d\) is a group. For clarity this follows from the usual descending-translate argument: the closure is a closed monoid \(J\), and for every \(g\in J\), the closed chain \(J\supseteq gJ\supseteq g^2J\supseteq\cdots\) stabilizes; translating back gives \(J=gJ\), whence \(g^{-1}\in J\). Thus that loop-product closure is precisely \(H_C\). In particular actual positive loops are Zariski dense in \(H_C\), even though products of inverse normalized matrices need not themselves be actual directed paths.

For any two states \(u,w\in C\) the exact relative Zariski closure of the set of all internal path products from \(u\) to \(w\) is
\[
                              P_w H_C P_u^{-1}.
 \tag{10}
\]
Inclusion follows from (9), since the coset is relatively closed and contains all actual paths. For reverse inclusion, one family of actual internal paths travels from \(u\) to \(r\) via the chosen \(Q_u\), then follows any actual loop at \(r\), then the chosen \(P_w\) path to \(w\). Its product closure contains \(P_w H_C Q_u\). Because \(Q_uP_u\) is an actual loop product, it belongs to \(H_C\), and \(H_C Q_u=H_C P_u^{-1}\). This proves (10) with both inclusions. Crucially the \(P_u,Q_u,B_e\) are fixed rational expressions in the original edge matrices and their inverses. They remain well-defined under every algebraic specialization of the invertible updates, and the same identities hold at every specialization. There is no rank-stability or genericity condition on these internal paths.

Now pass to the whole directed graph. Its strongly connected components form an acyclic condensation graph. A path from an initial to an accepting state passes through a sequence of distinct components, with one chosen intercomponent edge at each crossing. There are finitely many such sequences with chosen edges and initial/final states; their length in intercomponent crossings is at most the number of components minus one. Call one such choice a skeleton. For a fixed skeleton, the internal segments have specified start and end states in each visited component, and their path choices are independent. The crossing-edge matrices are fixed. Hence the closure of the path-image set of this skeleton in the affine vector space, for a fixed starting vector \(v\), is precisely the closure of the image of the product of the cosets (10), placed in the fixed matrix multiplication order along the skeleton, with the fixed crossing-edge matrices inserted and then applied to \(v\). Indeed the actual internal path products are dense in the respective relative cosets; independence of their path choices means the product of those dense sets is dense in the product algebraic variety. Matrix multiplication and evaluation on \(v\) are regular maps, so their images have the same closure as the images of the full coset product. The desired affine closure is the finite union of these closed images over skeletons:
\[
           \overline{\{\text{all accepted-path outputs}\}}
                =\bigcup_{\text{skeletons }\pi}
                         \overline{\operatorname{Image}(\Phi_\pi)}.
 \tag{11}
\]
This includes paths entirely within one component, empty paths when permitted, and the empty union when no path is accepted. The group-coset closures are taken relative to GL; the final image closures are taken in the full affine output space. This distinction ensures no singular limit at the matrix boundary is accidentally excluded in the final vector closure.

For specified matrices over \(k\), formula (11) is an effective closure computation: compute each \(H_C\) from the finite list (7) by the established given-matrix algebraic closure theorem [HOPW], then use polynomial graph elimination to compute coset-product image closures and their finite union. Thus it also gives a positive decision test for each enumerated parameter tuple later. Qualitative regular-language closure computability and finite-state forward strongest invariants were already established; formulae (7)–(11) are included to expose the **fixed finite generator expressions** and the precise density relation needed for specialization.

## 4. Generic-to-algebraic transfer holds simultaneously for controlled targets

Let \(Y\) be one nonempty irreducible locally closed parameter piece from Section 2. Work at its generic point, in the algebraic closure \(\Omega\) of \(k(Y)\), with generic invertible matrices and initial vectors. By construction every accepted-path orbit is contained in its prescribed \(Z_j\) over \(\Omega\). We prove:
\[
 \begin{gathered}
 \text{every accepted-path generic orbit is dense in its respective }(Z_j)_\Omega\\
 \Longleftrightarrow\\
 \text{there is a point of }Y(k)\text{ where every accepted-path orbit is dense
 in its respective }Z_j .
 \end{gathered}
 \tag{12}
\]
The implication from actual algebraic witness to generic density will be given by finite-degree ranks in Section 5. We prove the difficult specialization implication first.

For every SCC in every control graph, the corresponding generic \(H_C\) is generated algebraically by its normalized finite list (7). Apply the finite connected-cyclic witness lemma of [P, Lemma 2] to the abstract group \(\Gamma_C\). It yields finitely many actual words in the normalized generators and their inverses whose connected cyclic algebraic closures have a finite product dense in \(H_C^0\), plus finitely many normalized-generator words giving representatives of the components of \(H_C\). Recall why such a finite witness exists, even when original generators have finite order: the maximal-dimensional irreducible finite product of connected cyclic closures of group words is a connected closed normal subgroup; every group word has torsion image in the quotient, so Schur's finite torsion linear group theorem makes the quotient finite. Thus that connected subgroup equals the entire identity component. This is exactly the imported argument from [P], not a new algebraic group generation claim.

Across all finitely many SCCs in the finitely many graphs, only finitely many words are selected. Each such word matrix is a rational function of the original shared unknown matrices, with inverses available since all updates remain invertible. Thus its entries belong to \(k(Y)\). Choose a finite extension of that function field containing Jordan bases, eigenvalues, and nilpotent logarithms for all those selected matrices simultaneously. Let \(X\) be an irreducible normal projective model for this extension, with a dominant rational map to \(Y\), defined on a nonempty open. By the cyclic group parametrization of [P, §4], for each selected cyclic witness word \(w\) its connected cyclic group over \(\Omega\) has a parametrization
\[
       Q_w(x,z,t)
            =J_w(x)\,D_w(\phi_w(z))\,\exp(t L_w(x))\,J_w(x)^{-1}.
 \tag{13}
\]
Here \(J_w\) is the chosen Jordan basis, \(\phi_w\) is a fixed Laurent-monomial parametrization of the connected torus determined by the saturated lattice of the eigenvalue multiplicative relations, and \(t\) is an additive parameter if the nilpotent logarithm \(L_w\) is nonzero (otherwise it is omitted). The torus parameter space and the presence/absence of \(t\) depend only on the generic witness word. The exponential in (13) is a finite polynomial, and all parameter-dependent matrices are rational functions on \(X\). On a suitable nonempty open, the Jordan identities specialize, the eigenvalues remain nonzero, the generic Jordan blocks remain as chosen, and each nonzero logarithm remains nonzero. The connected-cyclic formula equals the actual specialized cyclic group whenever the eigenvalue relation lattices are preserved. This includes all repetitions and dependencies among eigenvalues; no generic simple-spectrum assumption is made.

For each SCC we consequently obtain a finite collection of rational maps (products of the connected maps (13) preceded by a normalized-generator component word) from products of tori/additive spaces into \(H_C\), whose generic image closures cover all its irreducible components. In each skeleton of each control graph, compose these maps with the surrounding \(P_w,P_u^{-1}\) in (10), the crossing edges in (11), and the generic start vector. Make every possible finite choice of one of these component maps for each internal segment. This gives finitely many rational families
\[
                           \Psi_e(x,\mathbf z)
 \tag{14}
\]
for each graph, each with an irreducible domain in the auxiliary variables \(\mathbf z\) (a product of tori and additive affine spaces, allowing a point). Over the generic parameter \(x\), the union of their image closures is precisely that graph's generic accepted-path orbit closure by (10)–(11), density of the finite cyclic witness product and independence of the segment parameter choices. All matrix factors outside (13) are fixed rational expressions in the shared original tuple; they specialize without changing their path interpretation.

Suppose the generic density assertion on the first line of (12) holds. For each irreducible component of each nonempty target \(Z_j\), select one of the finitely many maps (14) whose generic image closure equals that component after extension to \(\Omega\). Such a map exists because the generic closure is the finite union of the irreducible image closures. The irreducible components of the fixed algebraic targets over algebraically closed \(k\) remain irreducible under algebraically closed scalar extension. For each selected map of image dimension \(r\), the characteristic-zero differential criterion gives a nonzero \(r\times r\) Jacobian minor with respect to its **auxiliary variables only**, at the generic parameter; for \(r=0\) none is needed. Choose a nonzero coefficient of the numerator of that minor when viewed as a Laurent polynomial/rational function in the auxiliary variables. Require it to remain nonzero and defined on the parameter model, and also require all rational matrices in (13)–(14), Jordan conditions and map to \(Y\) to remain well-defined. These are finitely many Zariski-open conditions, hence define a nonempty open subset of \(X\). Every defining equation of the selected target component vanishes identically on its generic map (14), so this identity remains true at every such specialization where the formulas are defined.

Apply [P, Lemma 1] to the joint finite list of all eigenvalue functions of all selected cyclic witness words, with this chosen open subset of \(X\). It produces one point \(x\in X(k)\) preserving **every integer multiplicative relation** on that list, by the simultaneous divisor valuation and Hilbert-irreducibility argument proved there. In particular it preserves the relation lattice and its saturation for each witness word. Thus every specialized map (13) now equals the connected cyclic closure of the corresponding actual specialized word. That word is in the specialized \(\Gamma_C\), by its explicit expression using the same normalized matrices (7), so its connected cyclic group lies in the specialized loop group \(H_C\). The component representative words are in that group too. By the exact specialized version of (10)–(11), every specialized composed map (14) has image contained in the closure of the actual specialized accepted-path outputs for that control graph. This conclusion is about the closure, not membership in an actual positive-path set; no inverse word is being silently inserted into the language.

For each selected target component the preserved nonzero Jacobian minor ensures image closure dimension at least that of the component, while its defining identities restrict the image into that component. Because the component is irreducible, the specialized image closure equals the component. Thus each of the finitely many target components of each graph is contained in its corresponding specialized accepted-path orbit closure. On the other hand the specialized parameter lies in \(Y(k)\subseteq\mathcal T\), so by Section 2 all specialized accepted outputs obey the target containment conditions, making their closures subsets of the prescribed targets. Equality follows simultaneously for every graph. This proves the generic-to-algebraic implication of (12).

This proof imports exactly the relation-preserving specialization and finite cyclic witness facts from [P]. It does not presume that the same strongly connected loop group *equality* remains true under arbitrary specialization: we only need the chosen cyclic maps to remain within the actual specialized group, and specific component-image dimensions to stay full. This is why the argument is valid even if the algebraic subgroup of all loops changes with the parameter.

## 5. Effective ranks and complementary semidecision procedures

For each target \(Z_j\) and degree \(D\), define
\[
        h_j(D)=\dim_k{\rm span}\{m_D(z):z\in Z_j(k)\}.
 \tag{15}
\]
This is computable by effective algebraic polynomial ideal arithmetic, for instance reducing degree-at-most-\(D\) monomials modulo a Gröbner basis of the radical ideal of \(Z_j\) and taking the rank of their normal forms. It is unchanged by extending the algebraically closed base field.

At the generic point of a parameter piece \(Y_i\), compute for every graph the span of all accepted-path monomial evaluation vectors in degree at most \(D\), using the state-space recurrence (4) over the exact computable function field \(k(Y_i)\). Iteration stabilizes by (5), and summing the spaces of accepting states gives the exact accepted monomial span. Write its rank for graph \(j\) as \(r_{i,j}(D)\). Algebraically closed scalar extension does not alter any of these ranks. The containment conditions of Section 2 ensure
\[
                              r_{i,j}(D)\le h_j(D).
 \tag{16}
\]
Equality for every \(D\) holds exactly when the generic accepted-path orbit for graph \(j\) is dense in \((Z_j)_\Omega\). Indeed a failure of Zariski density means some polynomial over \(\Omega\) vanishes on all those outputs but not on \(Z_j\); at its degree the annihilator space of the evaluation span is strictly larger than the corresponding annihilator for \(Z_j\), giving a rank deficit. Conversely any rank deficit yields such a polynomial. Working with coefficients in the function field rather than its algebraic closure is harmless since these are rank comparisons after scalar extension.

These ranks also give the converse implication in (12). If all target densities hold at some parameter point of \(Y_i(k)\), then for every graph \(j\) and every finite \(D\), finitely many actual accepted-path word vectors at that point have rank \(h_j(D)\). A nonzero rank minor selecting them is a regular function on the parameter piece (it requires only finite positive matrix products and monomials), hence nonzero generically. Therefore \(r_{i,j}(D)\ge h_j(D)\), and (16) forces equality. This is true for all degrees and all graphs; it proves generic density simultaneously. The two directions of (12) are now both proved. Note again that no countable intersection of Zariski opens over the countable field \(k\) has been assumed nonempty: the forward implication was supplied by the finite arithmetic specialization witness in Section 4.

**Negative semidecision.** Enumerate degrees \(D=0,1,2,\ldots\), computing (15) and all ranks \(r_{i,j}(D)\) for the finite parameter pieces and target graphs. Whenever any graph \(j\) has a rank deficit on piece \(Y_i\), mark that piece impossible. By (12) and the rank characterization, no actual point in that piece can satisfy all target equalities. If every piece is marked return negative. If no tuple exists, every piece fails generic simultaneous density by (12), and some graph and finite degree witness its failure. All finitely many pieces therefore get marked eventually. Thus the negative procedure is sound and terminates on every negative instance.

**Positive semidecision.** Effectively enumerate all tuples of algebraic invertible matrices and starting vectors over \(k\), and test their membership in \(\mathcal T\) by its constructible equations. For each member, compute its accepted-path closures using the known effective matrix group closure plus the finite SCC/skeleton decomposition (7)–(11), or the established regular-language matrix closure algorithm, and compare each output algebraic set with its prescribed target by effective radical-ideal equality. These computations terminate for each tested tuple. Return positive and the actual algebraic witnesses when they all agree. On every positive instance some witness tuple appears and succeeds.

Dovetail the positive and negative procedures in ordinary effective computation. Every input is either positive or negative, and that procedure terminates without the other ever returning an incorrect result. This proves the claimed total decision and witness construction in Section 1. No effective uniform bound on the obstructing degree or enumeration depth is established here.

Multiple simultaneous control graphs were essential only as a finite collection: the containment system is a finite conjunction, the generic rank test compares all their target dimensions, and the specialization in Section 4 is made once for the joint finite eigenvalue list of all selected SCC words. The common-field witness preserves all sharing constraints. For affine updates (2), the invariant subspace with final coordinate one is preserved by every actual update and remains so in closure, and the target \(Z\times\{1\}\) is the exact affine embedding of the prescribed invariant. Consequently the affine-program corollary follows with the same proof. This is an inverse strongest-invariant decision, not a claim about reachability of a particular finite path or integer-valued loop synthesis.

## 6. Sources and novelty scope

[P] Our companion *Decidability of bounded-generator group and orbit-closure determination for arbitrary algebraic matrix groups*, January 2, 2027, actual immutable published proof https://github.com/blakestone-x/math/blob/2696d606b037a43d71e500e9ce528ffa2bf0b336/Theoretical-Computer-Science/AitElManssourKenisonShirmohammadiVaronkaWorrell-GroupAndOrbitClosureDetermination-NoncommutativeBoundedGenerators-DecidabilityGenericToAlgebraicSpecialization-20270102/proof.md (blob 51c1ec598a44bf9c80c9b65220327b10658563b3). Its Lemma 1 establishes all-relations multiplicative specialization over \(\overline{\mathbb Q}\) from principal divisor valuations and Drinfeld's simultaneous Hilbert-approximation Lemma A.3; Lemma 2 gives finite connected cyclic word witnesses by maximum product dimension and Schur's theorem; §4 gives the relation-preserving cyclic parametrization; §5 gives generic-to-algebraic orbit density; §6 gives the two semidecisions and arbitrary constructible constraints. That parent is independently fully audited and expressly imported, not claimed new again. In the new finite-control problem the target need not be invariant under each matrix, and one must first impose the exact bounded containment equations, then handle arbitrary paths through SCCs rather than a single full-word group orbit. These are the added ingredients.

[AKSVW] Rida Ait El Manssour, George Kenison, Mahsa Shirmohammadi, Anton Varonka, James Worrell, *Determination Problems for Orbit Closures and Matrix Groups*, arXiv:2407.04626v3, 17 November 2025, DOI 10.1145/3776698, actual https://arxiv.org/pdf/2407.04626 , printed p.3 §1.2, §1.3 on loop synthesis, Theorem 2 commutative polynomial-space result and explicit open general bounded-generator question. Their source model allows \(\overline{\mathbb Q}\) entries. The complete qualitative bounded-generator answer is [P]; the present result extends from all words to arbitrary regular control and simultaneous exact target invariants. We do not claim to improve their commutative space bound.

[HOPW] Ehud Hrushovski, Joël Ouaknine, Amaury Pouly and James Worrell, *Polynomial invariants for affine programs*, LICS 2018, actual https://arxiv.org/pdf/1802.01810 and fuller *On strongest algebraic program invariants*, actual https://people.mpi-sws.org/~joel/publications/strongest_algebraic_invariants23.pdf . Their given-program strongest algebraic invariants use regular-language matrix closure and effective matrix semigroup computation; the general forward theorem is expressly credited. We use it in the positive semidecision or equivalently to compute the SCC loop groups. No first regular-language forward closure or program-invariant computation is claimed. Classical degree-bounded monomial propagation is the method of Markus Müller-Olm and Helmut Seidl, *Computing polynomial program invariants*, IPL 91(5), 233–244 (2004), and Karr; our finite-state span formulation and bounded containment equations are direct standard linearized propagation. Their use here is to make a uniform all-path containment constraint in the **unknown** algebraic parameters, not a claim of a new general invariant technique.

[ANSW] Rida Ait El Manssour, Mahsa Naraghi, Mahsa Shirmohammadi, James Worrell, *Algebraic Closure of Matrix Sets Recognized by 1-VASS*, SODA 2026, actual https://arxiv.org/abs/2507.09373 . Its abstract explicitly states the known regular-language Zariski closure computability and extends given-matrix closure to one-counter languages. Here we only synthesize over finite-state regular control with invertible updates and make no synthesis or specialization claim for one-counter or general context-free languages. The strongly connected rational matrix control closure algorithm of our [P2], *Fixed-dimensional matrix-group Zariski closures are computable in polynomial bit time*, January 2, 2027, actual immutable proof https://github.com/blakestone-x/math/blob/2696d606b037a43d71e500e9ce528ffa2bf0b336/Theoretical-Computer-Science/NosanPoulySchmitzShirmohammadiWorrell-DerksenJeandelKoiran-FixedDimensionalMatrixGroupZariskiClosure-PolynomialBitTime-NoncommutingOrthogonalStrongControl-20270102/proof.md (blob e47bd14edd52775ed2bae52912d93e3add455e03), contains the same SCC normalization idea for fixed given generators. We explicitly use that elementary coset decomposition in arbitrary dimension as part of the generic specialization argument; no polynomial-time synthesis claim.

Actual own canonical main bbb74b178def7f6a93fd6088a0c5922c34f3b27d, personally inspected complete nontruncated recursive Algebra 4735, Algebraic-Geometry 479, Algorithms 38, Archive 20, Combinatorics 3639, Complexity-Theory 94, Complexity 20, Computer-Science 567, Control-Theory 41, Dynamical-Systems 224, Dynamics 29, Graph-Algorithms 1405, Graph-Theory 5909, Group-Theory 702, Linear-Algebra 871, Logic 37, Number-Theory 3485, Numerical-Linear-Algebra 179, Papers 160, Quantum-Information 791, Theoretical-Computer-Science 1849, notes 3236, papers 89. Broad regular-orbit, finite-state closure, automata, control/loop synthesis and determination aliases returned two explicitly inspected distinct own folders: Kelvin–Ercan–Guloglu regular points of finite affine groups (actual README blob 142e4042c5d676002a526ae2255f73060649fd8f), and Clemente context-free containment in unambiguous automata via matrix algebra (actual README blob 688b9c87a7025a96da500e632bbb37271a8a513f). Neither is unknown-matrix prescribed invariant synthesis. Our prior Benso–Worrell context-free given-matrix closure work and the recent noncommutative bounded-generation determination [P] are distinguished and credited. Fresh exact native dual at 18:16 UTC AIRR 5,413/WRS 14,045 found no matching finite-control constrained synthesis result. Direct and explicit Hexagon queries returned [AKSVW], [HOPW], [ANSW], simple linear loop synthesis with bounded rational constants, and unrelated automata results, not the present arbitrary invertible unknown-edge matrices with exact accepted-language closure. Current prior exact scope GREEN, immutable parent pins inserted. Independent prior and combinatorics lanes each reconstructed the full 35,624-byte mathematical proof (subsequent one-byte author-name correction only), including the uniform finite-degree containment span, SCC normalizations and both path-coset inclusions, independent skeleton products, joint cyclic/Jacobian specialization using the pinned parent, and the two semidecisions; both reported HARD. Director independently reconstructed the entire proof including simultaneous targets and affine embedding and reported HARD. Final freeze January 2, 2027. No Lean verification or external refereeing claimed. No first forward regular-language algebraic closure theorem, no general singular or rational-only synthesis decision, and no complexity class upper is claimed.
