# Generic spectra of directed matrices are governed by cycle packings and periods

## Exact Galois groups of all sparse directed adjacency and Markov transition supports, with the receiving-Laplacian separation theorem

**Consolidated research manuscript, December 2026.** This manuscript combines the previously independently audited primitive, periodic, and stochastic normalization results into one proof. The general sparse monodromy theorem is due to Esterov; the graph-specific reduction and phase generators are the main algebraic ingredients here. Full external peer review and priority determination are outstanding.

### Abstract

Let a finite directed graph carry algebraically independent weights on its allowed arcs. We show that the Galois group of the nonzero spectrum is determined exactly by two elementary graph invariants in each strongly connected component: the maximum coverage by vertex-disjoint directed cycles, and the period (the greatest common divisor of cycle lengths). If a strongly connected component has maximum coverage \(q\) and period \(d\), its geometric Galois group is the full wreath product \(C_d\wr S_{q/d}\): independent cyclic phase rotations in every necklace of \(d\) eigenvalues and all permutations of the necklaces. Over a subfield of \(\mathbb C\), the only algebraic constants introduced by splitting are the corresponding roots of unity. We prove this by reducing the sparse eigenpair equations to an irreducible reduced torus system, applying Esterov's simple discriminant branch theorem, and obtaining the missing phase rotations from maximum cycle packings or a short directed ear.

For actual row-stochastic matrices on the same support, a birational eigenvector gauge identifies the source-component group with the stabilizer of one root of the unconstrained adjacency polynomial. A second, partial-row similarity gauge handles every nonsource component. Thus stochastic normalization removes exactly one necklace from each source component, and none from other components. As a consequence, the joint property of simple spectrum, no zero eigenvector coordinates, and pairwise distinct coordinates in every nonconstant right eigenvector holds generically precisely on strongly connected primitive supports with a spanning cycle packing, together with directed cycles of prime order. For the distinct receiving-degree Laplacian we give an exact strong-connectivity classification, a homogeneous integer certificate of explicit degree, and real genericity including Lebesgue-almost-everywhere separation. This latter theorem is fully checked in Lean; the adjacency and Markov Galois group proofs remain mathematical prose.

### 1. Context and statements

Generic spectral questions for fixed matrix patterns occur in inverse eigenvalue problems, algebraic statistics, spectral graph theory, and the study of Gibbs manifolds [PST]. A support imposed on a matrix is not simply a support imposed on its characteristic polynomial: characteristic coefficients share arc parameters in highly constrained ways. In particular, the generic Galois groups of sparse polynomial equations studied by Esterov [E] and Esterov–Lang [EL] cannot be applied directly to these characteristic coefficients. We instead use the eigenpair equations as a square torus system. This preserves independent coefficients, after eliminating deterministic rows.

We use the **receiving convention**: an arc \(j\to i\) contributes the entry \(A_{ij}\). The graph is finite; loops are allowed, with no repeated arcs for simplicity. If repeated arcs have independent weights summed into the same matrix entry, replacing one by their sum and keeping the remaining weights as free spectators gives the same conclusion. Reversed arcs have independent weights, not tied weights. Fix a base subfield \(k\subset\mathbb C\); all weights or free row-simplex coordinates are algebraically independent over \(k\).

For each strongly connected component \(C\) containing an internal directed cycle, write:

- \(n_C\): its number of vertices;
- \(q_C\): the greatest number of vertices covered by a vertex-disjoint collection of directed simple cycles, allowing loops of length one;
- \(d_C\): the greatest common divisor of its directed simple-cycle lengths (its period);
- \(r_C=q_C/d_C\).

The period divides \(q_C\) because every cycle length is a multiple of the period. A singleton with no loop has no internal cycle and contributes only one fixed zero. Let \(D\) be the least common multiple of the periods of the cyclic components, with empty least common multiple equal to one.

Write \(W(d,r)=C_d\wr S_r=(\mathbb Z/d)^r\rtimes S_r\), with \(W(d,0)\) trivial and \(C_1\) trivial. The action is on \(r\) necklaces, each of \(d\) elements. The \(S_r\) factor permutes necklaces; the cyclic factors rotate them independently. In arithmetic assertions, \(\operatorname{Gal}(k(\zeta_D)/k)\) acts simultaneously on each cyclic phase by multiplication by the corresponding residue class modulo the component period.

**Theorem 1 (directed adjacency).** Let \(A_{ij}\) be an independent variable on the allowed arc \(j\to i\) and zero otherwise. In each cyclic component \(C\),

\[
\det(XI-A_C)=X^{n_C-q_C}P_C(X^{d_C}),
\]

where \(P_C\) is monic of degree \(r_C\), with nonzero constant term. Its nonzero characteristic roots are generically simple, and each corresponding right eigenvector has no zero coordinate within that component. The moving factor is irreducible over the component arc field, and its full geometric splitting group is \(W(d_C,r_C)\).

For the entire support, all nonzero roots are generically distinct across components. The geometric and arithmetic splitting groups on the nonzero spectrum are respectively

\[
G_A^{\rm geom}=\prod_C W(d_C,r_C),\qquad
G_A^{\rm arith}=G_A^{\rm geom}\rtimes\operatorname{Gal}(k(\zeta_D)/k).
\]

The algebraic constant field of the splitting field over the arc field is exactly \(k(\zeta_D)\).

**Theorem 2 (directed Markov transitions).** Suppose every vertex has at least one allowed incoming arc. Let \(T\) be the generic row-stochastic matrix on the support, parameterized by deleting one allowed entry per row and setting it to one minus the sum of the others. A component is *source* if it receives no arc from another component, in the receiving convention.

In a cyclic source component \(C\), the spectrum has \(n_C-q_C\) fixed zeros and \(d_C\) fixed roots of unity, one complete necklace. Its other \(d_C(r_C-1)\) roots are generically simple and nonconstant. In a cyclic nonsource component \(C\), it has \(n_C-q_C\) fixed zeros and \(q_C\) generically simple nonconstant roots. The nonconstant roots are mutually distinct across components and avoid all fixed roots. The full geometric and arithmetic splitting groups are

\[
\begin{aligned}
G_T^{\rm geom}
&=\prod_{C\ {\rm source}}W(d_C,r_C-1)
  \times\prod_{C\ {\rm nonsource,\ cyclic}}W(d_C,r_C),\\
G_T^{\rm arith}
&=G_T^{\rm geom}\rtimes\operatorname{Gal}(k(\zeta_D)/k).
\end{aligned}
\]

The cyclotomic factor also acts on all fixed source roots of unity by the same power. The algebraic constants are exactly \(k(\zeta_D)\), including source components where \(r_C=1\).

Here “fixed” for source roots of unity means fixed over \(\mathbb C\), not necessarily over \(k\). Ordinary Markov transition arrows reverse the receiving convention, but the SCCs and periods are unchanged, and source versus sink terminology should be adjusted accordingly.

**Corollary 3 (separating supports).** Assume \(n\ge2\). Say a positive row-stochastic weighting is separating if its complex spectrum is simple, every nonzero right eigenvector has no zero coordinate, and every eigenvector other than the constant eigenvector for eigenvalue \(1\) has pairwise distinct coordinates. A support has generically separating positive weights if and only if it is either:

1. strongly connected and primitive, with \(q=n\), or
2. a single directed cycle on a prime number of vertices.

Every positive weighting of any other support fails at least one of the conditions. There is an explicit homogeneous integer polynomial in independent positive raw arc weights whose nonvanishing is equivalent to separation on each support. The polynomial is nonzero exactly for the supports above.

The matrices in Theorems 1–2 and Corollary 3 have independent directed entries or independent row-simplex coordinates. They are not symmetric, are not assumed reversible, and are not the combinatorial directed Laplacian. We assert generic function-field groups, not the Galois group of every numerical positive specialization. Fixed-zero Jordan structure is outside our claims.

### 2. The moving characteristic polynomial

It suffices initially to consider a strongly connected digraph with at least one arc. Suppress the component subscript, and put \(q=q_C\), \(d=d_C\), \(r=q/d\).

In the determinant expansion, an arc monomial corresponds to a disjoint collection of directed cycles; uncovered vertices contribute \(X\). Distinct collections give distinct monomials because the weights are independent. Thus the precise fixed-zero factor is \(X^{n-q}\), and the remaining monic polynomial \(p(X)\) is nonzero at zero. Each arc occurs in \(p\) to degree exactly one: strong connectivity puts it on a directed simple cycle. Every cycle packing has total length divisible by \(d\), so \(p(X)=P(X^d)\).

**Lemma 4.** The moving polynomial \(p\) is irreducible over \(\mathbb C(w)\). Its roots are simple, and a right eigenvector at any moving root has no zero coordinate generically.

*Proof.* Suppose \(p=FH\). By monicity and Gauss's lemma, take monic factors in \(\mathbb C[w][X]\). Multiaffinity partitions the arc variables between factors. At zero weights, the factors become pure powers of \(X\).

Consider a directed simple cycle whose arcs lie in both factors. Every nonempty proper subset of the arcs of a simple cycle is absent from the characteristic expansion. Since the factors use disjoint sets of variables, the corresponding coefficient in its owning factor must also vanish: the complementary factor at zero weights is a power of \(X\). This forces the coefficient of the full cycle to vanish, a contradiction. Hence each cycle lies in one factor. Two cycles meeting at a vertex must lie in the same factor, too: if they share an arc this is immediate, whereas otherwise their union would give a nonzero product coefficient despite not being a disjoint cycle packing. The intersection graph of all simple cycles is connected, since each arc lies in a cycle and strong connectivity rules out a partition into vertex-disjoint cycle families. All variables belong to one factor. The other, a pure power of \(X\), is excluded by \(p(0)\ne0\). This proves irreducibility and hence separability in characteristic zero.

If a coordinate of one moving right eigenvector vanished symbolically, Galois transitivity would make that coordinate vanish on every moving eigenvector line. The generalized zero eigenspace is killed by \(A^n\), even if zero has defective Jordan blocks. Thus the corresponding row of \(A^n\) would vanish identically. At positive weights, every vertex has an incoming predecessor, and hence some walk of length \(n\) ends there; this gives a positive entry in that row, a contradiction. ∎

Consequently, on a dense regular open set, the \(q\) nonzero eigenvalues are in bijection with normalized torus eigenpairs. Anchor one coordinate \(x_a=1\); every other coordinate and \(X\) is nonzero, and the system is

\[
x_i=\sum_{j\to i} w_{j\to i}X^{-1}x_j. \tag{1}
\]

A simple root determines its normalized eigenvector rationally in its root field. Thus the moving-root and normalized-eigenpair covers have identical monodromy.

### 3. A reduced irreducible torus system for the period quotient

This section provides the first main graph-specific mechanism. Esterov's theorem is invoked only after the support conditions have been proved.

Allow each arc in (1) to carry a positive integer length \(\ell\), contributing \(cX^{-\ell}x_j\) to its target row. Initially all lengths are one. Merge duplicate monomials (same target, source, and length) by adding their independent coefficients; retaining the unused coefficients as spectators makes the change birational.

If there are at least two vertices and row \(i\) has only one incoming monomial, with source \(j\), then \(j\ne i\) by strong connectivity. Substitute \(x_i=cX^{-\ell}x_j\) in every other row and remove vertex \(i\). Each outgoing arc of \(i\) becomes an arc from \(j\) of added length \(\ell\), and its coefficient \(b\) becomes \(cb\). Keeping \(c\) as spectator again makes this an invertible rational coordinate change. Merge duplicates if necessary. All active coefficients remain independent, and all normalized torus solutions and root labels are preserved.

The resulting weighted digraph remains strongly connected. Its weighted period is unchanged: the portion \(j\to i\to k\) of a closed walk is replaced by one arc of the same total length; conversely a new arc lifts to an old path of that length. Every closed walk decomposes into simple cycles, so these equalities preserve the greatest common divisor of cycle lengths. Repeat until there is just one vertex or every row contains at least two distinct incoming monomials. Denote the final number of vertices by \(s\).

Use the character lattice \(M=\mathbb Z e_X\oplus \mathbb Z^{s-1}\), with coordinate characters \(e_i\) for \(x_i/x_a\) and \(e_a=0\). Dividing row \(i\) by \(x_i\), its support is

\[
\mathcal A_i=\{0\}\cup\{e_j-e_i-\ell e_X:j\to i\text{ of length }\ell\}. \tag{2}
\]

Multiplying each equation by an independent row scalar makes all coefficients, including the constant coefficients, independently generic. This is another birational parameter change with independent spectators, and does not change the solutions.

**Lemma 5.** For every nonempty proper subset \(I\) of rows, the union of their support differences spans a rational space of dimension strictly larger than \(|I|\).

*Proof.* Reverse the arrows and, for each \(i\in I\), choose one arc along a shortest directed path to the complement in number of arcs. These chosen arcs form a directed forest ending at roots outside \(I\). Their ordinary vertex incidence vectors are independent, also after removing the anchor coordinate, so their full characters span a rank-\(|I|\) space \(S\).

For any vertex \(i\), write \(R_i\) for its root and \(L_i\) for total positive length down its chosen path (zero at roots). In \(M_{\mathbb Q}/S\) the remaining independent coordinates are \(e_X\) and the differences between exterior roots. Indeed forest elimination introduces no cycle relation in \(e_X\). The class of a reversed arc \(i\to j\) of length \(\ell\) is therefore

\[
e_{R_j}-e_{R_i}+(L_i-L_j-\ell)e_X.
\]

If every character from the rows in \(I\) lay in \(S\), each such arc would stay in its chosen forest component and strictly decrease \(L\) by its positive length. Consider an internal vertex of smallest positive depth in a nontrivial forest component. Every reversed outgoing arc from it must end at the unique root of that component and have precisely the same length, its depth. This gives just one distinct incoming monomial in its original row, contrary to the stopping rule. ∎

**Lemma 6.** The integral sublattice \(M'\) generated by the characters in (2) has index \(d\) in \(M\), and \(M/M'\simeq\mathbb Z/d\).

*Proof.* A path of weighted length \(h_i\) from the anchor to vertex \(i\) gives \(e_i\equiv -h_ie_X\pmod{M'}\). Thus the quotient is generated by \(e_X\). Summing characters along every directed cycle shows that its length times \(e_X\) vanishes, hence \(d e_X=0\) in the quotient. Conversely, path lengths from the anchor to \(i\) are well defined modulo \(d\): appending any common return path compares two closed walks. The map \(e_X\mapsto1,\ e_i\mapsto-h_i\pmod d\) annihilates every character and is onto \(\mathbb Z/d\). The index is exactly \(d\). ∎

In the lattice \(M'\), the support tuple is reduced by definition, and Lemma 5 gives precisely Esterov's irreducibility condition for a square system: no proper subtuple of \(k\) supports translates into rank \(k\). The \(s=1\) case is vacuous for that condition. Explicit coordinates for a basis of \(M'\) are

\[
\mu=X^d,\qquad Y_i=(x_i/x_a)X^{h_i}\quad(i\ne a).
\]

Indeed the characters \(d e_X\) and \(e_i+h_i e_X\) lie in \(M'\) and have index \(d\). Each original character becomes \((Y_j/Y_i)\mu^{(h_i-h_j-\ell)/d}\), an integral monomial.

Every quotient torus solution has exactly \(d\) lifts by choosing \(X^d=\mu\) and reconstructing all eigenvector coordinates. Two distinct quotient solutions cannot share a value of \(\mu\), because lifting both to the same \(X\) would give two normalized eigenvectors for a simple eigenvalue. Hence the generic quotient has exactly \(r=q/d\) solutions, identified with the roots of \(P\).

By Esterov [E, Definition 1.3 and Theorem 1.5], a reduced irreducible generic square torus system has full symmetric monodromy on its solutions. Therefore the quotient group is precisely \(S_r\). All parameter transformations used above are birational with independent transcendental spectators. Adjoining or discarding such spectators does not change a finite splitting group. This proves Theorem 1 for \(d=1\), and shows for arbitrary \(d\) that the moving-root group surjects onto the necklace permutation group. We next establish the entire cyclic kernel, which does not follow from Esterov's quotient theorem alone.

### 4. Full independent phase freedom

Let \(G\) be the moving-root geometric group over \(\mathbb C\) for the strongly connected component. It is a subgroup of \(W(d,r)\): multiplication by the fixed primitive \(d\)-th root of unity \(\zeta\) commutes with every geometric automorphism. Its projection to \(S_r\) is onto by Section 3. If \(r=1\), transitivity from Lemma 4 proves \(G=C_d\); if \(d=1\) we already have \(G=S_q\). Assume \(r,d>1\).

With a representative chosen for each necklace, write an element of \(W(d,r)\) as a phase vector and a permutation. Define its total phase to be the sum of the phase coordinates modulo \(d\). This is a group homomorphism independent of the necklace gauges.

We require the following two kinds of elements:

- a pure \(S_r\) subgroup, after one fixed gauge change;
- an element \(g\) of total phase one such that a power of \(g\) is the pure phase indicator \(\mathbf1_J\) of a nonempty proper set \(J\) of necklaces.

These suffice. Conjugating \(\mathbf1_J\) by the pure permutations yields all indicators of its cardinality; subtracting two differing by one index gives every \(e_i-e_j\), generating the zero-sum phase subgroup over \(\mathbb Z/d\), even for composite \(d\). Removing the permutation part of \(g\) using the pure \(S_r\) leaves a pure phase vector of total phase one. It and the zero-sum subgroup generate all phase vectors.

**Simple branch gives the pure symmetric subgroup.** In the quotient system of Section 3, \(r>1\) excludes the simplex linear-system exception of [E, Theorem 1.20, Corollary 3.23]. Esterov's refined discriminant theorem [E, Theorem 3.25(2–3)] gives a generic simple branch: one multiplicity-two torus solution with the local model \(z\mapsto z^2\), every other solution simple, and no solutions escaping to a toric boundary nearby.

Choose a sufficiently small transversal disk. The two ramified solution branches remain near one central nonzero \(\mu\) value; every regular solution is analytic across the disk with nonzero central \(\mu\). On small neighborhoods avoiding zero, holomorphic \(d\)-th roots of \(\mu\) can be chosen. Thus a small loop exchanges two necklaces by a phase-adjusted transposition, has order two, and fixes all other necklaces **pointwise**. Even if several central quotient solutions have the same value of \(\mu\) at the branch point, the local \(d\)-th root branches exist since those values are nonzero. The generic punctured loop has distinct eigenvalues as needed.

This local loop represents genuine arc-weight monodromy. The previous birational changes may omit proper algebraic loci, but their inverse is regular on a dense open subset after adjoining spectators. Choose a generic fixed spectator choice, and perturb the loop in the regular covering locus to avoid the omitted proper complex algebraic subsets. Such perturbations preserve the covering permutation (real codimension at least two). Equivalently one can choose a generic transversal disk and circle avoiding the extra chart exceptions. Row scaling is invertible along the resulting loop. Thus the lifted transposition is an element of \(G\).

Conjugation by \(G\) gives such a phase-adjusted transposition for every pair of necklaces, because \(G\) surjects onto \(S_r\). For each edge of a spanning tree on the \(r\) necklaces choose one. By adjusting representative phases recursively along that tree, make all these transpositions unshifted; order two ensures opposite shifts on the two swapped necklaces, so killing one kills both. The resulting pure transpositions generate \(S_r\), as required.

**Case I: a maximum packing has at least two cycles.** Let their lengths be \(\ell_1,\ldots,\ell_t\), \(t\ge2\). Specialize all other arcs to zero. The moving polynomial is

\[
\prod_{i=1}^{t}(X^{\ell_i}-a_i),
\]

where the \(a_i\) are the cycle edge products, which can be varied independently by one arc on each cycle. Fix them at nonzero moduli with distinct root radii, and wind \(a_1\) once about zero. All moving roots remain simple and nonzero. This loop rotates the \(\ell_1\) roots of the first factor by one cyclic step and fixes all others. There are \(j=\ell_1/d\) necklaces in this factor, with \(1\le j<r\). The \(j\)-th power of the loop is pure phase \(1\) on precisely those necklaces. In cyclic order of the representatives, all shifts are zero except the final return shift of one, giving total phase one.

**Case II: a maximum packing is a single cycle and no maximum packing has more.** Fix this directed cycle \(C\) of length \(q\). Outside \(C\) there is no directed cycle, since it could augment the maximum packing. Call a simple directed path from \(u\in C\) to \(v\in C\) whose internal vertices lie outside \(C\) a \(C\)-ear; allow \(u=v\), in which case the path is a simple return cycle, also allowing a loop. Closing it by the forward arc of \(C\) from \(v\) to \(u\) produces a simple cycle.

Some ear closes to a cycle of length \(\ell<q\). For otherwise all these cycles would have length exactly \(q\). Index \(C\) cyclically modulo \(q\). Every ear length would be congruent modulo \(q\) to its endpoint-index difference. Every directed closed walk visiting \(C\) decomposes into successive ears, because the exterior is acyclic, and its length would be divisible by \(q\). Any directed cycle in the full graph can be inserted into a closed walk visiting \(C\), by strong connectivity; comparing the lengths before and after insertion makes every cycle length divisible by \(q\). This would force \(d=q\), contrary to \(r>1\).

Retain the arcs of \(C\) and one such short ear, set all other arcs to zero. There are precisely two simple cycles: \(C\) and the ear-closed cycle \(C'\) of length \(\ell\). They intersect, so cannot occur in the same packing. They each have an arc not in the other, and their respective edge products \(a,b\) are independent parameters on this specialization by varying those arcs and setting all remaining retained weights to one. The moving polynomial becomes

\[
X^q-bX^{q-\ell}-a.
\]

Fix \(b\ne0\) and wind \(a\) once on a sufficiently small circle about zero. At the center \(a=0\), the \(\ell\) roots of \(X^\ell=b\) are simple and nonzero, and hence remain single-valued regular spectators on a small disk. The other \(q-\ell\) roots are governed by

\[
a=X^{q-\ell}(X^\ell-b).
\]

Near zero choose the nonvanishing analytic \((q-\ell)\)-th root of \(X^\ell-b\). Then \(\xi=X(X^\ell-b)^{1/(q-\ell)}\) is an analytic coordinate with nonzero derivative at zero, and because \(d\) divides \(\ell,q-\ell\), it satisfies \(\xi(\zeta X)=\zeta \xi(X)\). The loop rotates the \(q-\ell\) roots near zero in a single cycle in this coordinate, fixing the other roots pointwise. With \(j=(q-\ell)/d\), \(1\le j<r\), its \(j\)-th power is pure phase one on the \(j\) near-zero necklaces, and the loop has total phase one, exactly as in Case I.

Both specialized loops lie in the regular moving-polynomial locus: the degree remains \(q\), and every moving root is nonzero and simple along the loop. The zero arc weights cause no difficulty. If the generic eigenpair chart excludes them, slightly perturb the compact loop into the chart without approaching any moving-root collision or zero. Monodromy is transferred to the common generic basepoint by a connecting path; total phase and the proper-subset phase indicator property are invariant under wreath conjugation.

The group-theoretic observation at the start of the section now proves \(G=W(d,r)\). This is the second graph-specific ingredient: the phase kernel is obtained from cycle-packing geometry, not from a blanket assertion that all nonreduced sparse systems have their expected wreath group. Such a blanket assertion is false in general [EL].

### 5. Constants and arbitrary directed supports

For any base subfield \(k\subset\mathbb C\), the splitting field of a cyclic SCC contains \(k(\zeta_d)\), since the ratio of two consecutive eigenvalues in any necklace is \(\zeta_d\). Over \(k(\zeta_d)(w)\) its group is bounded by \(W(d,r)\); extending constants to \(\mathbb C\) attains that bound. Therefore it already has this exact group and no further algebraic constants. Over \(k(w)\), an automorphism fixing the arc parameters acts on every necklace by an affine phase map \(j\mapsto uj+v\), with one common \(u\in\operatorname{Gal}(k(\zeta_d)/k)\). Restriction onto the cyclotomic subextension is surjective. The full geometric kernel and this quotient have product of orders equal to the explicit ambient affine-phase semidirect product, so the arithmetic group is exactly that semidirect product as a permutation group.

For arbitrary support, order the SCCs topologically. The characteristic polynomial is the product of diagonal SCC factors. Their internal arc parameters are independent on disjoint sets, and the remaining cross-component weights do not occur in the determinant. Nonzero roots in distinct components are generically distinct, as can be seen by scaling all internal weights in one component by an independent nonzero scalar. Over \(\mathbb C\), the irreducible splitting covers for independent parameter sets have irreducible product; equivalently their function fields are independent over the algebraically closed constants in this product. Their geometric groups therefore multiply directly. Restricting to the complement of any additional cross-component collision loci does not change this conclusion.

Primitive roots from all cyclic components generate the common field \(k(\zeta_D)\). After adjoining it the group is bounded by the geometric product and complex extension attains that product. Thus precisely these are the algebraic constants. Over the original \(k\) the common cyclotomic multiplier restricts to every component, and the same order comparison as for one component gives the arithmetic semidirect product in Theorem 1.

### 6. Genuine stochastic normalization: two birational gauges

We now pass to row-stochastic matrices. Directly dividing each row of an independent adjacency by its sum does not preserve spectral ratios. Instead we use two field equivalences by diagonal similarity.

**Source components.** Begin with the unrestricted strongly connected adjacency \(A\) on the component and its moving root \(\rho\). By Lemma 4 the root is simple, and its uniquely normalized eigenvector \(u\) has nonzero coordinates rational in \(k(w)(\rho)\). Fix \(u_a=1\). Define

\[
T=\rho^{-1}\operatorname{diag}(u)^{-1}A\operatorname{diag}(u).
\]

Then \(T\mathbf1=\mathbf1\). For a positive specialization choose the positive Perron branch, and the matrix has positive allowed entries. The inverse relation is \(A=\rho\operatorname{diag}(u)T\operatorname{diag}(u)^{-1}\).

Let \(F=k(w)\) and \(F_T\) be the subfield generated by the \(T\)-entries after deleting one allowed entry in each row. If there are \(m\) allowed arcs and \(n\) vertices, the field equality

\[
F(\rho)=F_T(\rho,u_i:i\ne a)
\]

exhibits exactly \(m-n+1+(n-1)=m\) generators over \(k\). The left side has transcendence degree \(m\); hence all displayed generators are algebraically independent. In particular \(F_T\) is exactly the generic row-simplex parameter field, and \(F(\rho)/F_T\) is purely transcendental.

Over \(F(\rho)\), dividing every moving root of \(A\) by \(\rho\) preserves the splitting field (multiply by \(\rho\) to recover it). Therefore the splitting group of \(T\) is the stabilizer of the single root \(\rho\) in the full adjacency group. The pure transcendence just proved makes this true already over \(F_T\), since adjoining independent variables does not change finite algebraic splitting-group degrees.

For \(W(d,r)\), fixing \(\rho\) fixes its necklace and its phase there, leaving all other necklace permutations and rotations free. The geometric stabilizer is exactly \(W(d,r-1)\). The distinguished necklace divides by \(\rho\) to all \(d\)-th roots of unity. Over \(k\), choosing \(\rho\) as phase-zero representative allows every cyclotomic multiplier to fix it, so the stabilizer is \(W(d,r-1)\rtimes\operatorname{Gal}(k(\zeta_d)/k)\). Its fixed necklace has the cyclotomic power action as stated.

All other roots are genuinely nonconstant. For \(d>1\), their independent cyclic phases already imply this, even when there is just one remaining necklace; for \(d=1,r\ge3\), the stabilizer permutes them nontrivially. If \(d=1,r=2\) and the other normalized root were constant \(c\), swapping the two original roots would force \(c^2=1\). Distinctness excludes \(c=1\), so original trace would vanish identically. But a support of period one with maximum coverage two has a loop, hence a nonzero independent trace contribution, contradiction. The case \(r=1\) has no remaining roots.

**Nonsource components.** Mark the set \(M\ne\varnothing\) of vertices that receive some arc from outside this component, and let \(U\) be the unmarked complement. In the actual generic row-simplex description delete one external entry in each marked row, one internal entry in each unmarked row. Thus internal marked rows have freely independent entries, and unmarked rows have row sum one; other external allocations are independent spectators.

Begin with unrestricted independent internal adjacency \(A\). Put \(u_i=1\) on \(M\), and solve

\[
(I-A_{UU})u_U=A_{UM}\mathbf1.
\]

The inverse exists symbolically (determinant constant term one), and every coordinate \(u_i\) is nonzero. Indeed specialize all internal weights to small positive values; the Neumann series is nonnegative, and from each unmarked vertex a reversed path to its first marked vertex exists by strong connectivity, supplying a positive term. Define \(B=\operatorname{diag}(u)^{-1}A\operatorname{diag}(u)\). Its unmarked rows have sum one and its marked rows are free. The inverse similarity gives

\[
k(w)=F_B(u_i:i\in U),
\]

where \(F_B\) is generated by the internal entries with one per unmarked row deleted. Again the \(m-|U|+|U|=m\) displayed generators are independent by transcendence degree. Hence this similarity, without spectral scaling, transfers the **entire** adjacency group to the actual internal block field. Its nonzero roots are nonconstant because common scaling of independent \(A\) scales every nonzero eigenvalue. This covers a singleton loop as a linear factor; a singleton without loop is fixed zero.

For a general stochastic support, the SCC factors have disjoint free row parameter sets; external allocations are spectators. Source fixed unit roots can overlap but their nonconstant roots cannot be generically shared across blocks, by independence and nonconstancy (independent variation of one block avoids finitely many specified values). As in Section 5, their splitting covers form an irreducible product over \(\mathbb C\). Each source block contributes its roots of unity directly, while nonsource blocks contribute them as necklace ratios. They generate exactly the common cyclotomic constants and synchronized multiplier group. Comparing orders once again proves Theorem 2 in full.

### 7. Separating complex right eigenvectors

This is an application to the normalized analogue of the separating-weight question in [PM] (Question 7.5). That question also treats other matrix operators, and the universal analogue is not asserted here.

If the receiving support is not strongly connected, a proper sink SCC has an invariant coordinate subspace supported on it. An eigenvector in that subspace has zero coordinates elsewhere, for every weighting.

If \(q<n\) in a strongly connected support, the determinant of the independent raw adjacency \(A\) vanishes identically. If at a positive weighting the rank is at most \(n-2\), zero is a repeated eigenvalue. Otherwise rank is \(n-1\) and \(\operatorname{adj}(A)=c z\ell^T\), with nonzero right and left null vectors. Differentiating the identically zero determinant in each allowed \(A_{ij}\) gives \(c z_j\ell_i=0\). If every \(z_j\ne0\), each receiving row has an allowed entry, forcing every \(\ell_i=0\), contradiction. Thus its right null vector has a zero coordinate. Actual stochastic row division preserves the nullspace. Separation fails in either case.

If the support is strongly connected primitive and \(q=n\), the generic independent raw spectrum has Galois group \(S_n\), and every right eigenvector coordinate is nonzero. For any two distinct rows of an invertible eigenvector matrix, some two-column minor is nonzero. Galois transitivity on unordered eigenvector pairs therefore makes *every* two-column minor of those rows nonzero symbolically; rescaling either eigenvector does not affect nonvanishing. In the Perron gauge of Section 6, other right eigenvectors become coordinate ratios \(y_i/u_i\). Nonzero coordinates follow immediately, and equality of two ratios would make the corresponding two-column minor vanish. The constant eigenvector is exempt from pairwise difference. All these finitely many algebraic nonvanishing conditions hold on a dense positive open set. This proves sufficiency.

If \(d>1\), let \(h_i\) be the path length residue modulo \(d\) from a fixed anchor. The vector \(v_i=\zeta^{-h_i}\) is a right eigenvector for eigenvalue \(\zeta\) of every row-stochastic weighting: \(h_i=h_j+1\) modulo \(d\) along \(j\to i\). If \(n>d\), some two coordinates repeat. If \(n=d\), any simple cycle has length a positive multiple of \(d\) at most \(n\), so there is a spanning cycle, each residue class is a singleton, and every arc goes to the successor class. Thus the support is precisely the directed cycle, with deterministic stochastic entries. Its nonconstant eigenvectors have coordinates \(\zeta^{-k h_i}\), \(1\le k<n\), which are pairwise distinct for every such \(k\) exactly when \(n\) is prime.

For completeness, a polynomial certificate is available. For positive raw arc weights let \(s_i=\sum_j A_{ij}\), \(s=\prod_i s_i\), and \(M=s\,\operatorname{diag}(s_i)^{-1}A\), a homogeneous degree-\(n\) integer polynomial matrix with \(M\mathbf1=s\mathbf1\). Its discriminant tests simple spectrum. For each coordinate functional \(f=e_i\), form the \(n\times n\) Krylov matrix with rows \(f^TM^j\), \(0\le j<n\). In a simple eigenbasis its determinant is a Vandermonde times the product of the coordinate evaluations, so tests nonzero coordinates. For \(f=e_i-e_j\), use \(n-1\) rows \(f^TM^h\), \(0\le h<n-1\); each annihilates \(\mathbf1\). Deleting one column gives a square matrix whose determinant tests full row rank, and after changing to the simple eigenbasis this is equivalent to all nonconstant eigenvector differences being nonzero. Multiplying these determinants and the discriminant gives the desired integer homogeneous polynomial. Positive witnesses exist exactly in the classified cases, so in those cases the polynomial is not identically zero. No minimal certificate degree is claimed.

### 8. A distinct operator: the receiving Laplacian

The Markov transition result above must not be confused with the receiving-degree combinatorial Laplacian. For this second operator a different support invariant gives an exact separation theorem. Let $D=(V,E)$ be a finite loopless digraph, $m=|V|\ge 2$, and define, with independent weights on the arcs, $L(w)=\sum_{e=(u\to v)}w_e e_v(e_v-e_u)^T.$ Here $e_i$ denotes a coordinate vector, $L\mathbf1=0$, and reversed arcs are independent. Parallel arcs can also be represented by independent summands. For numerical real weights, separation comprises (S1) simple complex spectrum; (S2) every nonzero right eigenvector has no zero coordinate; and (S3) every nonzero right eigenvector at a nonzero eigenvalue has pairwise distinct actual complex coordinates. The zero eigenspace is excluded only from (S3).

**Theorem (Exact receiving-Laplacian classification).** If $D$ is strongly connected, the moving polynomial $p(X,w)=X^{-1}\det(XI-L(w))$ is monic of degree $m-1$, has nonzero constant term, and is irreducible over $K(w)$ for every field $K$. In characteristic zero, the full characteristic polynomial is generically separable.

There is an explicit homogeneous integer polynomial $P_D(w)$ defined below whose nonvanishing at any real weighting, positive or not, is equivalent to (S1)--(S3). It is not the zero polynomial exactly when $D$ is strongly connected; in that case its total degree is $d_m=m(m-1)+m\,\frac{m(m-1)}2+
             \binom m2\,\frac{(m-1)(m-2)}2.$ The separating weights then form an open dense set of full Lebesgue measure in $\mathbb R^E$, meet every nonempty open coordinate box, and contain every choice algebraically independent over $\mathbb Q$. In particular positive separating weights exist exactly on strongly connected supports. For any other support every numerical weighting fails (S2), without any simplicity assumption.

*Proof.* Let $U,B$ have columns $e_v,e_v-e_u$, respectively, and put $G=B^TU$. Rectangular Sylvester identity and principal-minor expansion give $p(X,w)=\sum_{\substack{S\subseteq E\\|S|\le m-1}}
(-1)^{|S|}X^{m-1-|S|}\det G[S]\prod_{e\in S}w_e.$ The cutoff follows from $B^T\mathbf1=0$. Every singleton coefficient is $-X^{m-2}$, every common-target pair has zero coefficient (identical $U$-columns), and every full simple directed cycle has zero coefficient (its $B$-columns sum to zero, or its length is $m$). Every proper subset of a simple cycle has nonzero coefficient: its distinct targets and acyclic topological order make the principal matrix triangular with unit diagonal.

By monicity and Gauss's lemma, a factorization over $K(w)[X]$ would give monic factors over $K[w]$. Multiaffinity partitions the arc variables between them; at zero weights the factors are pure powers of $X$. Any two nonzero monomial coefficients supported on opposite factor-variable sets would force their union monomial to have nonzero coefficient, since its product coefficient has only one contributing term. Common-target arcs therefore belong to the same factor, as do all arcs of each simple directed cycle. Strong connectivity puts every arc on a simple cycle. Cycles meeting at a vertex have incoming arcs with that same target; the cycle intersection graph is connected, because otherwise their covered vertices would disconnect the support. Thus all weights lie in one factor. A spanning directed out-arborescence exists; specializing tree weights to one and others to zero makes $L$ triangular in depth order with diagonal $0,1,\ldots,1$. Hence $p(0,w)$ is not identically zero in any characteristic. The weight-free factor must be constant, proving irreducibility. Characteristic-zero separability now gives generically simple roots including zero.

In a splitting field, Galois transitivity and simple eigenspaces imply that if a moving eigenvector annihilates a coordinate functional $f=e_i$ or difference $f=e_i-e_j$, all moving eigenvectors do. Their span equals the image of $L$, so $f^TL=0$. But $f^TL=\sum_{e=(u\to v)}w_e f_v(e_v-e_u)^T.$ An incoming arc into $i$ has nonzero coefficient because the graph is loopless; independence of the weights excludes this identity. The zero eigenspace is spanned by $\mathbf1$. Conversely in a nonstrong graph the coordinate subspace of a proper sink strongly connected component is invariant, since no arc leaves it. An eigenvector of that nonempty complex block extends by zero outside the component, violating (S2) at every numerical weighting.

For the exact certificate let $\chi(X)=\det(XI-L)$ and $\Delta=\operatorname{Res}_X(\chi,\chi')$, the full discriminant up to sign. Let $O_f$ have rows $f^TL^k$ for $0\le k<m$. For $f=e_i-e_j$, let $R_f$ have rows $f^TL^k$ for $0\le k<m-1$, with one fixed coordinate column deleted. Set $P_D(w)=\Delta(w)\prod_i\det O_{e_i}(w)
                     \prod_{i<j}\det R_{e_i-e_j}(w).$ At $\Delta\ne0$, choose a right eigenbasis, including $\mathbf1$ at zero. Multiplying $O_f$ by this basis gives a Vandermonde times a diagonal of the functional evaluations. The determinant is nonzero precisely when every evaluation is nonzero. Difference rows annihilate $\mathbf1$; deleting one fixed coordinate gives an invertible chart on the zero-sum row space. Multiplying by the moving eigenbasis gives the analogous Vandermonde and diagonal, testing precisely the moving evaluations. At $\Delta=0$ both the certificate and (S1) fail, so the numerical equivalence is exact.

The coefficient of $X^k$ in $\chi$ is homogeneous of degree $m-k$. The Sylvester resultant has degree $m(m-1)$: using zero-based row $i$ and column $j$, a derivative column $j<m$ has entry degree $m-1+j-i$, a characteristic-polynomial column $j\ge m$ has degree $j-i$, unless that entry vanishes. Every nonzero determinant term has the same sum of column degrees minus row indices, which equals $m(m-1)$. The $k$-th Krylov row has degree $k$; summing the row degrees yields $m(m-1)/2$ and $(m-1)(m-2)/2$, with respectively $m$ and $\binom m2$ determinants. This proves the displayed homogeneous degree. Generic separation makes $P_D$ nonzero on strong supports; nonstrong support yields zero at every complex weighting and hence the zero polynomial.

For a nonzero multivariate polynomial, induction on variables shows it cannot vanish on a product of infinite subsets of a domain: choose the remaining coordinates to preserve a nonzero coefficient, then avoid the finitely many univariate roots. Applied to open real intervals this gives density and every-box existence; continuity gives openness. The same induction and Fubini give a Lebesgue-null zero set, since outside the null set of the selected coefficient, each univariate fiber has finitely many roots. Algebraic independence over $\mathbb Q$ excludes every nonzero integer polynomial's vanishing. This proves all assertions. ◻

Question 7.5 of Pineda Montoya et al. [PM] has a literal universal negative answer supplied by trureturing; we do not claim a second universal refutation. Generic simplicity for directed Laplacians with a spanning diverging tree is earlier work of Poignard, Pereira and Pade [PPP]. Here we classify supports for the entire separation property; strong connectivity rather than period or cycle coverage is the criterion.

#### Formal scope.

The exact receiving-Laplacian classification in the theorem above is checked through nine Lean modules, for a finite nonempty independent arc type and vertices indexed by $\operatorname{Fin}(n+1)$ with loopless endpoint maps. The zero-arc case for $m\ge2$ is immediate ($L=0$). The algebraic theorem uses the actual fraction field over an arbitrary field; generic separation is in characteristic zero and specializes to real weights with complex right eigenvectors. The certificate is the actual fixed-size Sylvester resultant times full/reduced observability determinants, with coordinate zero deleted in the reduced chart. The degree, real open density, positive existence, every-box existence, Lebesgue-a.e. separation by product-measure Fubini, and algebraically independent separation are all actually formalized. This is not a formal proof of the full symmetric Laplacian Galois group, the adjacency or Markov wreath groups, or the Markov support-classification theorem above.

### 9. Interpretation and limits

The invariants \(q_C,d_C\) control three different issues: the exact number of fixed zero roots, the symmetry between cyclic eigenvalue necklaces, and the freedom to permute those necklaces. In the primitive case the moving spectrum has full symmetric group even if fixed zero roots are present; in a period-two component it has the complete signed-permutation group, not just permutations of the squared eigenvalues. Row normalization on a source component simply fixes the Perron necklace. For example, a single directed cycle has raw moving group \(C_n\) geometrically, whereas its stochastic spectrum is the fixed set of \(n\)-th roots of unity; arithmetically the latter still has its cyclotomic group.

The independent adjacency, Markov and receiving-Laplacian operators have materially distinct constraints and invariants. In the receiving Laplacian case a separate companion program proves the full symmetric Galois group \(S_{n-1}\) on moving eigenvalues and SCC product generalizations, including marked blocks, through directed-ear monodromy and rank-one contraction. Those group results remain prose. Only the exact receiving-Laplacian support and certificate theorem in Section 8 is fully machine checked here. Neither adjacency nor Markov wreath-product monodromy is claimed formally verified.

Theorems 1 and 2 give the generic spectra for every fixed directed support under the stated coefficient models. They do not cover tied or symmetric weights, reversible Markov constraints, additional nonlinear parameter constraints, numerical specialization at arbitrary positive weights, zero Jordan chains, or dynamical mixing conclusions. No hardware interpretation or claim of priority over general sparse monodromy results is made.

### References and exact proof provenance

[E] A. Esterov, *Galois theory for general systems of polynomial equations*, Compositio Mathematica 155 (2019), 229–245. [DOI](https://doi.org/10.1112/S0010437X18007868); [arXiv:1801.08260v3](https://arxiv.org/pdf/1801.08260). Definition 1.3, Theorems 1.5, 1.20, 1.22 and 3.25, especially the local simple discriminant branch in Thm. 3.25(2–3). The 2020 addendum concerns Theorem 1.11 and does not alter the theorem used here.

[EL] A. Esterov and L. Lang, *Sparse polynomial equations and other enumerative problems whose Galois groups are wreath products*, Selecta Mathematica 28 (2022). [DOI](https://doi.org/10.1007/s00029-021-00741-3); [arXiv:1812.07912](https://arxiv.org/abs/1812.07912). General nonreduced sparse-system monodromy, including counterexamples to an unconditional expected-wreath-group assertion.

[PST] D. Pavlov, B. Sturmfels and S. Telen, *Gibbs Manifolds*, [arXiv:2211.15490](https://arxiv.org/abs/2211.15490), Section 3. This supplies broader motivation from structured symmetric matrix spaces; the actual independent directed support problem here is distinct.

[PPP] C. Poignard, T. Pereira and J. Pade, *Spectra of Laplacian matrices of weighted graphs: structural genericity properties*, SIAM Journal on Applied Mathematics 78 (2018), 372–394. [DOI](https://doi.org/10.1137/17M1124474); [arXiv:1704.01677](https://arxiv.org/abs/1704.01677).

[PM] S. Pineda Montoya, E. Gallego González, J. Porras Barrera and J. H. Rúa Muñoz, *Laplacian eigenvectors of generically weighted graphs have pairwise distinct coordinates*, [arXiv:2611.21979v1](https://arxiv.org/abs/2611.21979), Theorems 1.1–1.2 and Question 7.5. The literal universal extension to their other operators has a negative external prior [trureturing](https://www.trureturing.org/research/pineda-montoya-et-al-2026-separating-weights-question-7-5/); the directed row-stochastic and receiving-Laplacian complex right-eigenvector criteria here are distinct exact support classifications.

Public proof dependencies from the same research program, all preserved with their individual independent internal cold audits:

- [Primitive and periodic quotient directed adjacency](https://github.com/blakestone-x/math/tree/71b94de/Number-Theory/Generic-Directed-Adjacency-Primitive-Periodic-Galois-20261228). Sections 2–3 here reproduce this proof rather than assuming its graph reduction.
- [Full periodic adjacency wreath groups](https://github.com/blakestone-x/math/tree/71b94de/Number-Theory/Generic-Directed-Adjacency-Full-Periodic-Wreath-Galois-20261228). Sections 4–5 reproduce its complete phase proof.
- [Stochastic quotient and separation](https://github.com/blakestone-x/math/tree/7bd9aa1/Number-Theory/Generic-Markov-Transition-SCC-Spectral-Galois-Separation-20261228).
- [Full stochastic wreath groups](https://github.com/blakestone-x/math/tree/7bd9aa1/Number-Theory/Generic-Markov-Transition-Full-Periodic-Wreath-SCC-Galois-20261228). Sections 6–7 reproduce the normalization and separation mechanisms.
- Distinct receiving Laplacian program: [independent ear and contraction prose proofs](https://github.com/blakestone-x/math/tree/425424aa/Number-Theory/Pineda-Montoya-EtAl-Generic-Directed-Laplacian-SCC-Galois-20261228), [actual moving-polynomial Lean formalization](https://github.com/blakestone-x/math/tree/425424aa/Number-Theory/Pineda-Montoya-EtAl-Generic-Directed-Laplacian-SCC-Galois-20261228/DirectedMoving-Lean). That immutable historical four-module checkpoint is superseded by the [complete nine-module Lean archive](https://github.com/blakestone-x/math/tree/beb7c669e4c6423c4ab71a9c1b54ab527420292e/Graph-Theory/Pineda-Montoya-EtAl-Separating-Weights-Directed-Support-Classification-20261228/DirectedPositiveGenericity-Lean) described below.

All proofs of Theorems 1–2 and Corollary 3 are contained above, except classical Galois/monodromy, graph-period, Perron–Frobenius and finite extension facts and the explicitly cited deep sparse-system result [E]. Independent checks of earlier exact component manuscripts are not external peer review of this consolidated new editorial version.

### Nine-module formal verification and reproducibility

The receiving-Laplacian classification in Section 8 is fully machine checked across the following nine exact modules:

| Module | Unique theorem reports |
|---|---:|
| RankOnePencil | 11 |
| DirectedCycleCoeff | 39 |
| DirectedConnectivity | 5 |
| DirectedMoving | 45 |
| DirectedSeparation | 23 |
| DirectedCertificate | 26 |
| DirectedGenericity | 7 |
| DirectedDegree | 16 |
| DirectedNull | 5 |
| Total | 177 |

Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2, other dependencies pinned in the archived build script. The exact author source and a distinct fresh nine-module rebuild and standalone importer all passed. The independent replay imported pinned prebuilt dependency libraries, compiled all nine proof modules into a fresh object directory and verified Check.lean. Its 177 unique theorem reports comprised 174 with only propext, Classical.choice and Quot.sound, and three with only propext and Quot.sound; no warning/error, admission or custom axiom. Full independent replay log SHA-256 b39a688aae763216f2732f5c405ee8dc9a2a0a2bb19a9325a9a0811d2af8bbb6. This is a local independent clean proof rebuild with dependencies prebuilt at the pinned commits, not a claim of public CI or a from-source dependency rebuild.

The exact integer polynomial tests all three eigenvector conditions and is nonzero iff strong connectivity. The homogeneous degree, positive existence, Euclidean open-dense set, every-box existence, Lebesgue-a.e. and algebraic-independence consequences are all formalized. The separate full symmetric Galois theorem for Laplacians and the present work's adjacency and stochastic Galois and separation theorems remain mathematical prose.
