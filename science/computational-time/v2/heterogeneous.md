# Dimension selection for interacting reversible devices

**Research draft.** The question is whether reversible interaction singles out the three-dimensional ball even when individual controls only act transitively on pure states. Krumm and Müller [1, preprint p. 14] conjectured the corresponding extension beyond their full local rotation assumption. The argument below treats all finite wire counts. It also allows disconnected gates and unequal dimensions, provided none of the wire dimensions equals three. The proof uses the classification of sphere-transitive controls reviewed in [2]. Its key step equates the normalized trace of a matrix block with its scalar entry. No priority claim or independent peer review is implied.

## Assumptions and theorem

On each of finitely many wires $i$ the normalized states are $(1,x)$, $\|x\|\le1$, with $x\in U_i=\mathbb R^{d_i}$ and $d_i\ge2$. The local binary effects with probabilities $(1\pm a\cdot x)/2$ are available for every unit $a$. We impose the following finite-dimensional operational assumptions.

1. The joint normalized state space is compact and convex, contains independent product preparations and has nonnegative, normalized, nonsignaling joint probabilities for product tests. Those probabilities determine the state uniquely. Thus normalized states span $V=\bigotimes_i(\mathbb R\oplus U_i)$ and product effects act by tensor products. The all-scalar coordinate is normalization.
2. Reversible gates are affine bijections of the joint state space, closed under composition and inversion. On wire $i$, the closure of available independent controls contains a connected compact subgroup $H_i\subseteq\mathrm{SO}(d_i)$ transitive on its unit sphere. No joint transitivity, gate path or continuous time variable is required.

**Theorem.** If every $d_i\ne3$, each reversible gate acts by permuting equal-dimensional wires and applying orthogonal maps to individual wires. Thus a reversible gate creating correlations from a product input requires at least one three-dimensional ball. For identical wires, their common dimension must then be three. Complex qubits provide an example of a three-dimensional ball theory admitting such gates.

A permutation or individual orthogonal map in this description need not itself be available as a gate. An extension for circuits that also contain three-dimensional balls follows in the second part of this note.

## 1. Positivity and a trace identity

An affine gate extends linearly to $V$ using normalization. Let $G$ denote the compact closure of the gate group. Compactness follows because images of a basis of normalized product states are bounded, and the same holds for inverses. Limits and their inverses preserve the state space. Conjugation by every $g\in G$ preserves its identity component $G^\circ$ and Lie algebra $\mathfrak g$. 

**Pure marginal rule.** A pure one-wire marginal forces factorization across that wire. Indeed, after conditioning on any product test outcomes on the other wires of positive probability, the one-wire functional is a ball state by positivity of all binary effects. Its convex average over outcomes is the given marginal, by nonsignaling. Extremality makes all these conditionals equal, and tomography gives factorization. This argument requires no extra assumption about the admissibility of conditional composite states.

Fix one wire $i$ with $U=U_i$, scalar vector $e=(1,0)$ and spatial basis $e_j$. Let $W$ be the tensor product of remaining wire spaces, $u$ its all-scalar vector, $f$ its normalization row, $fu=1$. Embed a skew matrix $a$ on $U$ as $A=\operatorname{diag}(0,a)$ and put
$$
 B_v=\begin{pmatrix}0&v^{\mathsf T}\\v&0\end{pmatrix}\quad(v\in U).
$$

**Tangent constraint.** Every $X\in\mathfrak g$ has the form
$$
 X=I\otimes K+\sum_\alpha A_\alpha\otimes R_\alpha
               +\sum_j B_{e_j}\otimes S_j, \qquad fS_j=0 . \tag{1}
$$
Here the $a_\alpha$ form a basis of spatial skew matrices. To prove (1), take input $(1,x)$ and the opposite binary outcome $(1,-x)/2$ on this wire, with $\|x\|=1$. For any remaining product input and product effect, the probability after $\exp(tX)$ is nonnegative for both signs of $t$ and zero at zero. Its derivative vanishes. By linear spanning,
$$
 ((1,-x)\otimes I)X((1,x)^{\mathsf T}\otimes I)=0.
$$
Comparing $x$ with $-x$ equates the two mixed blocks coefficient by coefficient. Polarization makes the symmetric spatial part equal to the scalar block times the spatial identity. Normalization is fixed by the group, giving $fS_j=0$. This first-order argument is standard in [1,2].

**Trace identity.** Let $\mathcal T_i$ be the local matrix space spanned by the identity, spatial skews and the $B$ matrices in (1). Applying (1) at every site gives $\mathfrak g\subseteq\bigotimes_i\mathcal T_i$. Indeed expand in tensor products of local matrix bases extending bases of $\mathcal T_i$. The constraint at site $i$ eliminates every term using a basis element outside $\mathcal T_i$ there.

Every matrix in $\mathcal T_i$ has normalized trace equal to its scalar entry. Both functionals multiply under tensor products. Thus **every block $M$ on $W$ of a generator**, and any linear combination of those blocks, satisfies
$$
 \frac{\operatorname{tr} M}{\dim W}=fMu . \tag{2}
$$
Products of blocks need not obey (2). The proof below isolates a square as a linear combination of blocks of a *commutator*, which is itself a generator.

**Pure input lemma.** Suppose $X$ has $K=0$ in (1). Let $E\subseteq U$ have dimension at least two. If all its skew terms annihilate $E$ and all mixed terms are supported on $E$ (choose a basis adapted to $E$), then all mixed terms vanish.

The subspace $(\mathbb R e\oplus E)\otimes W$ is invariant. By $fS_j=0$, the local marginal there is unchanged throughout $\exp(tX)$. For a unit $x\in E$ and normalized product $b$ on the remaining wires, the output on input $(1,x)\otimes b$ must be $(1,x)\otimes b_t$ by purity, where $b_t$ is the differentiable remaining marginal. Its spatial derivative at zero belongs to $x\otimes W$. Directly it is $\sum_j e_j\otimes S_j b$, independent of $x$. Taking two independent $x$ makes it zero. Product inputs span. In particular a generator consisting only of mixed terms is impossible.

## 2. Restricting the local symmetry

Suppose some generator has nonzero mixed projection at the distinguished wire. Projection to the mixed coefficients in (1) is an $H_i$-equivariant map to copies of its irreducible real module $U$. Decompose $\mathfrak g$ into irreducibles by compactness and select a summand on which one projected copy is nonzero. That summand is isomorphic to $U$. Hence there is an equivariant linear family $v\mapsto X_v$ with nonzero mixed projection. Its $I\otimes K$ term is zero because it would give an invariant functional on $U$. Every skew coefficient, after taking a component in a basis of $\operatorname{End}(W)$, is an equivariant map $U\to\mathfrak{so}(U)$. If all such maps vanish, the pure input lemma immediately contradicts the choice of family.

Use the classification of compact connected sphere-transitive actions up to orthogonal equivalence [2, §IV.A, Table I and appendices].

* If $-I_U\in H_i$, it acts trivially by conjugation on skew matrices and by negation on $U$. This covers even orthogonal groups, unitary groups, all symplectic cases, the spin representations of $\mathrm{Spin}(7),\mathrm{Spin}(9)$, and even complex-degree special unitary groups.
* For $\mathrm{SO}(d)$ with $d\ge4$, a skew matrix associated with unit $v$ must commute with the $\mathrm{SO}(d-1)$ stabilizer. It vanishes on the fixed line and is scalar, hence zero, on the standard complement.
* For $\mathrm{SU}(q)$ on $\mathbb C^q$ treated as real, $q$ odd and $q\ge5$, the central $q$th roots of unity act with weights $\pm1$ on the complexified vector module and weights $0,\pm2$ on its exterior square. The weights are disjoint modulo $q$.

**Six-dimensional case.** For $\mathrm{SU}(3)$ choose a unit $v$, let $J$ be multiplication by the imaginary unit, and put $E=\operatorname{span}_{\mathbb R}(v,Jv)$. The stabilizer fixes exactly $E$. Thus all mixed coefficient vectors in $X_v$ lie in $E$, and each skew coefficient matrix commutes with the stabilizer and preserves $E$. A special unitary acting by $-I$ on $E$ sends $v$ to $-v$ but leaves the restriction of the skew matrix to $E$ unchanged by conjugation. Linearity forces the restriction to vanish. The pure input lemma gives a contradiction.

## 3. The seven-dimensional exception

Let $H_i=G_2$. The stabilizer of a unit vector $v$ fixes its line and acts by $\mathrm{SU}(3)$ on its orthogonal complement. Its invariant skew matrices form a one-dimensional space spanned by the complex structure on that complement, extended by zero on the fixed line [2, Appendix F]. If the equivariant family has no skew coefficient, the pure input lemma applies. Otherwise normalize one nonzero equivariant skew coefficient $a_v$ so that
$$
 a_v^2=vv^{\mathsf T}-\|v\|^2 I_U.
$$
This holds on the whole sphere by transitivity and for all $v$ by linearity of the family and homogeneity of the identity. Every other equivariant skew coefficient is a constant multiple of this one by the same stabilizer and transitivity argument. The vector coefficients are constant multiples of $v$. Thus
$$
 X_v=A_v\otimes R+B_v\otimes S,\qquad S\ne0 ,
$$
where $A_v$ is the spatial block extension of $a_v$.

Choose orthonormal $v,w$. The spatial block of $[X_v,X_w]$ is
$$
 [a_v,a_w]\otimes R^2+
 (vw^{\mathsf T}-wv^{\mathsf T})\otimes S^2 . \tag{3}
$$
The two spatial matrices are linearly independent. Choose a unit $z$ perpendicular to $v,w,a_w^{\mathsf T} v$. The second matrix kills $z$. Polarizing the square identity shows that $[a_v,a_w]z=2a_v a_w z$, which has norm two because $z\perp w$ and $a_w z\perp v$. This proves independence.

A linear functional on the spatial matrices that kills the first and gives one on the second therefore extracts $S^2$ as a linear combination of blocks of this generator. By (2) and $fS=0$,
$$
 \operatorname{tr} S^2=(\dim W)fS^2u=0 .
$$
But on the invariant subspace $(e+v)\otimes W$ the generator $X_v$ acts by $S$, since $a_v v=0$ and $B_v(e+v)=e+v$. The exponentials of $S$ are bounded for every real parameter by compactness of $G$. Thus $S$ is diagonalizable over $\mathbb C$ with imaginary spectrum, since a nonzero real part or a nontrivial Jordan block would violate boundedness. The trace of its square $\operatorname{tr}(S^2)$ must be strictly negative if $S\ne0$. This contradiction completes the local argument.

## 4. Recovering the individual wires from all reversible gates

There are no mixed terms at any wire. Hence the connected group $G^\circ$ preserves each tensor sector specified by the positions of spatial rather than scalar factors. The single-wire sectors give orthogonal transformations of the marginals, as their generators are skew matrices by (1). Pure product inputs retain pure marginals. Factorization and linear spanning imply that $G^\circ$ lies in the tensor representation of $\prod_i\mathrm{SO}(d_i)$ without requiring equality.

Each local group in the classification contains a circle with weights only $0,1,-1$ on its scalar and spatial space. Use an ordinary plane rotation, the phases $e^{it},e^{-it}$ in a special unitary subgroup, or a single quaternionic coordinate phase in the symplectic cases. The exceptional group contains a stabilizer $\mathrm{SU}(3)$. In spin representations use $\exp(t e_1 e_2)$ in the Clifford algebra, whose generator squares to $-I$. The scalar coordinate always contributes zero weight.

For any $g\in G$, conjugation sends such a circle from wire $i$ into $G^\circ$. It can move only one wire $j$. The tensor representation is faithful because its single-wire sectors recover the individual rotations. Thus projection to each factor gives a circle representation with integer weights. The largest weight of the tensor product is the sum of the largest weights. Each nontrivial real representation contributes at least one, and conjugation leaves the largest weight equal to one. Applying the same argument to all original conjugates of the circle by $H_i$, the target wire $j$ is constant. The conjugated generators vary continuously in a finite union of disjoint punctured single-wire subspaces and $H_i$ is connected.

Write $F_i$ for the subspace with wire $i$ scalar and all others unrestricted. The closed group generated by the original conjugates has fixed space exactly $F_i$. Its local fixed vectors in $U_i$ form a proper $H_i$-invariant subspace and hence vanish. Its image under conjugation fixes at least $F_j$. Thus $F_j\subseteq g F_i$. Applying the same construction to $g^{-1}$ at $j$ gives some $k$ with $gF_k\subseteq F_j$. Hence $F_k\subseteq F_i$, which is possible only if $k=i$. The inclusions are equalities, so the assignment permutes the wires and preserves their dimensions.

Haar averaging over each circle-generated group gives the projection replacing that wire by its scalar coordinate. The same holds for its conjugate on the target wire since it acts by local rotations with no spatial fixed vector there. Therefore $g$ intertwines these projections up to permutation. Composing all projections except one shows that each marginal transforms by an affine bijection of balls, necessarily orthogonal on spatial vectors. The pure marginal rule and linear spanning give the claimed action on all states.

## Scope and sources

This is a theorem about state coordinates. Identifying them with directions of physical displacement requires a further law. Classical bits of dimension one lie outside the theorem, and real two-level quantum systems violate local tomography. The result is restricted to ball state spaces.

[1] Krumm and Müller (2019), [Quantum computation is the unique reversible circuit model for which bits are balls](https://arxiv.org/pdf/1804.05736), §II and final discussion, preprint p. 14. Their theorem concerns full local rotations, identical ball dimensions and connected global gates.

[2] Masanes, Müller, Pérez-García and Augusiak (2014), [Entanglement and the three-dimensionality of the Bloch ball](https://arxiv.org/pdf/1111.4060), §IV, Table I and Appendices A–F. Their two-wire arguments already separate the special unitary and exceptional actions.

[3] M. P. Müller, [Probabilistic theories and reconstructions of quantum theory](https://arxiv.org/pdf/2011.01286#page=33), immediately before §4.3. The reference describes the status at the time of writing.
