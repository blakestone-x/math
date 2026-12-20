# Alternate proof by polarization and local dynamics

**Research draft.** The question is whether reversible interaction singles out the three-dimensional ball even when individual controls only act transitively on pure states. Krumm and Müller [1, preprint p. 14] conjectured the corresponding extension beyond their full local rotation assumption. The argument below treats all finite wire counts. It also allows disconnected gates and unequal dimensions, provided none of the wire dimensions equals three. The proof uses the classification of sphere-transitive controls reviewed in [2]. No priority claim or independent peer review is implied.

## Assumptions and theorem

On each of finitely many wires $i$ the normalized states are $(1,x)$, $\|x\|\le1$, with $x\in U_i=\mathbb R^{d_i}$ and $d_i\ge2$. The local binary effects with probabilities $(1\pm a\cdot x)/2$ are available for every unit $a$. We impose the following finite-dimensional operational assumptions.

1. The joint normalized state space is compact and convex, contains independent product preparations and has nonnegative, normalized, nonsignaling joint probabilities for product tests. Those probabilities determine the state uniquely. Thus normalized states span $V=\bigotimes_i(\mathbb R\oplus U_i)$ and product effects act by tensor products. The all-scalar coordinate is normalization.
2. Reversible gates are affine bijections of the joint state space, closed under composition and inversion. On wire $i$, the closure of available independent controls contains a connected compact subgroup $H_i\subseteq\mathrm{SO}(d_i)$ transitive on its unit sphere. No joint transitivity, gate path or continuous time variable is required.

**Theorem.** If every $d_i\ne3$, each reversible gate acts by permuting equal-dimensional wires and applying orthogonal maps to individual wires. Thus a reversible gate creating correlations from a product input requires at least one three-dimensional ball. For identical wires, their common dimension must then be three. Complex qubits provide an example of a three-dimensional ball theory admitting such gates.

A permutation or individual orthogonal map in this description need not itself be available as a gate. The result does not classify circuits containing both three-dimensional balls and other balls.

## 1. Two consequences of positivity

An affine gate extends linearly to $V$ using normalization. Let $G$ denote the compact closure of the gate group. Compactness follows because images of a basis of normalized product states are bounded, and the same holds for inverses. Limits and their inverses preserve the state space. Conjugation by every $g\in G$ preserves its identity component $G^\circ$ and Lie algebra $\mathfrak g$. The all-scalar product state is fixed by $G$, since averaging a normalized state over $G$ gives an invariant state and this is the unique normalized vector invariant under the independent transitive local actions.

**Pure marginal rule.** A pure one-wire marginal forces factorization across that wire. Indeed, after conditioning on any product test outcomes on the other wires of positive probability, the one-wire functional is a ball state by positivity of all binary effects. Its convex average over outcomes is the given marginal, by nonsignaling. Extremality makes all these conditionals equal, and tomography gives factorization. This argument requires no extra assumption about the admissibility of conditional composite states.

Fix one wire $i$ with $U=U_i$, scalar vector $e=(1,0)$ and spatial basis $e_j$. Let $W$ be the tensor product of remaining wire spaces, $u$ its all-scalar vector, $f$ its normalization row, $fu=1$. Embed a skew matrix $a$ on $U$ as $A=\operatorname{diag}(0,a)$ and put
$$
 B_v=\begin{pmatrix}0&v^\mathsf T\\v&0\end{pmatrix}\quad(v\in U).
$$

**Tangent constraint.** Every $X\in\mathfrak g$ has the form
$$
 X=I\otimes K+\sum_\alpha A_\alpha\otimes R_\alpha
               +\sum_j B_{e_j}\otimes S_j, \qquad S_j u=0,\quad fS_j=0 . \tag{1}
$$
Here the $a_\alpha$ form a basis of spatial skew matrices. To prove (1), take input $(1,x)$ and the opposite binary outcome $(1,-x)/2$ on this wire, with $\|x\|=1$. For any remaining product input and product effect, the probability after $\exp(tX)$ is nonnegative for both signs of $t$ and zero at zero. Its derivative vanishes. By linear spanning,
$$
 ((1,-x)\otimes I)X((1,x)^\mathsf T\otimes I)=0.
$$
Comparing $x$ with $-x$ equates the two mixed blocks coefficient by coefficient. Polarization makes the symmetric spatial part equal to the scalar block times the spatial identity. The all-scalar vector and row are fixed by the group, proving the last two assertions in (1). This first-order argument is standard in [1,2].

## 2. Two local lemmas

**Lemma A.** If a generator has only the skew terms in (1), it is $A\otimes I_W$ for a single skew block $A$.

The exponential leaves the marginal on all remaining wires unchanged, since its scalar row on wire $i$ is unchanged. Thus for each pure product $b$ on the other wires, it maps every normalized input $a\otimes b$ to some $a'\otimes b$ by the pure marginal rule applied successively. Normalized $a$ span. Each block of that exponential, viewed as an operator on $W$, therefore sends every such $b$ to a multiple of itself. The multiplier depends continuously on $b$ and belongs to the finite real spectrum of that block. Pure products are connected since $d_j\ge2$, so the multiplier is constant. They span $W$, proving each block scalar. Differentiate at zero.

**Lemma B.** Suppose $X$ has $K=0$ in (1). Let $E\subseteq U$ have dimension at least two. If all its skew terms annihilate $E$ and all mixed terms are supported on $E$ (choose a basis adapted to $E$), then all mixed terms vanish.

The subspace $(\mathbb R e\oplus E)\otimes W$ is invariant. By $fS_j=0$, the local marginal there is unchanged throughout $\exp(tX)$. For a unit $x\in E$ and normalized product $b$ on the remaining wires, the output on input $(1,x)\otimes b$ must be $(1,x)\otimes b_t$ by purity, where $b_t$ is the differentiable remaining marginal. Its spatial derivative at zero belongs to $x\otimes W$. Directly it is $\sum_j e_j\otimes S_j b$, independent of $x$. Taking two independent $x$ makes it zero. Product inputs span. In particular a pure mixed-block generator is impossible.

## 3. Restricting the local symmetry

Suppose some generator has nonzero mixed projection at the distinguished wire. Projection to the mixed coefficients in (1) is an $H_i$-equivariant map to copies of its irreducible real module $U$. Decompose $\mathfrak g$ into irreducibles by compactness and select a summand on which one projected copy is nonzero. That summand is isomorphic to $U$. Hence there is an equivariant linear family $v\mapsto X_v$ with nonzero mixed projection. Its $I\otimes K$ term is zero because it would give an invariant functional on $U$. Every skew coefficient, after taking a component in a basis of $\operatorname{End}(W)$, is an equivariant map $U\to\mathfrak{so}(U)$. If all such maps vanish, Lemma B immediately contradicts the choice of family.

Use the classification of compact connected sphere-transitive actions up to orthogonal equivalence [2, §IV.A, Table I and appendices].

* If $-I_U\in H_i$, it acts trivially by conjugation on skew matrices and by negation on $U$. This covers even orthogonal groups, unitary groups, all symplectic cases, the spin representations of $\mathrm{Spin}(7),\mathrm{Spin}(9)$, and even complex-degree special unitary groups.
* For $\mathrm{SO}(d)$ with $d\ge4$, a skew matrix associated with unit $v$ must commute with the $\mathrm{SO}(d-1)$ stabilizer. It vanishes on the fixed line and is scalar, hence zero, on the standard complement.
* For $\mathrm{SU}(q)$ on $\mathbb C^q$ treated as real, $q$ odd and $q\ge5$, the central $q$th roots of unity act with weights $\pm1$ on the complexified vector module and weights $0,\pm2$ on its exterior square. The weights are disjoint modulo $q$.

**Six-dimensional case.** For $\mathrm{SU}(3)$ choose a unit $v$, let $J$ be multiplication by the imaginary unit, and put $E=\operatorname{span}_{\mathbb R}(v,Jv)$. The stabilizer fixes exactly $E$. Thus all mixed coefficient vectors in $X_v$ lie in $E$, and each skew coefficient matrix commutes with the stabilizer and preserves $E$. A special unitary acting by $-I$ on $E$ sends $v$ to $-v$ but leaves the restriction of the skew matrix to $E$ unchanged by conjugation. Linearity forces the restriction to vanish. Lemma B gives a contradiction.

## 4. Seven dimensions without assumptions on the other dimensions

For $H_i=G_2$, take $U$ to be the imaginary octonions, $a_v z=v\times z$ the imaginary part of $vz$, and $A_v$ its block extension. The stabilizer of a unit vector $v$ fixes its line and acts by $\mathrm{SU}(3)$ on the complement, with complex structure $a_v$ there. The invariant skew matrices of that stabilizer form exactly the span of $a_v$ [2, Appendix F]. Equivariance and transitivity therefore give fixed operators $R,S$ with
$$
 X_v=A_v\otimes R+B_v\otimes S,\qquad S\ne0.
$$

For unit $v$, restriction to $(\mathbb R e\oplus\mathbb R v)\otimes W$ splits into generators $S$ and $-S$. On $v^\perp\otimes W$ the generator is a complex structure tensored with $R$. Compactness of the one-parameter group closure implies that its generator is diagonalizable over $\mathbb C$ with imaginary spectrum. It follows that $S$ is diagonalizable with imaginary spectrum, and $R$ is diagonalizable with real spectrum. In particular $\operatorname{tr}S^2<0$ and $\operatorname{tr}R^2\ge0$.

Write $F_{vw}=vw^\mathsf T-wv^\mathsf T$, $s=v\times w$. The identity
$$
 [a_v,a_w]=-2a_s-3F_{vw} \tag{2}
$$
can be checked for orthonormal $v,w$. In their quaternion subalgebra the bracket on the imaginary part is $a_s=-F_{vw}$. On the orthogonal four-space, written $\mathbb H\ell$ by doubling, left multiplication by $v$ sends $b\ell$ to $(bv)\ell$, so the bracket is $-2a_s$. This proves (2) by bilinearity [3].

The bracket $[X_v,X_w]$ has zero scalar block. Its spatial block is
$$
 -2a_s\otimes R^2+F_{vw}\otimes(S^2-3R^2).
$$
Its bottom-left and top-right blocks are $2s\otimes RS$ and $2s^\mathsf T\otimes SR$. Equation (1) gives $RS=SR$. Fix unit $s$ and choose an orthonormal complex frame on $s^\perp$ with pairs $v_j,w_j=a_s v_j$ for $j=1,2,3$. Then $v_j\times w_j=s$ and $\sum_j F_{v_jw_j}=-a_s$. Subtract two of the corresponding brackets. Only the spatial block remains. Lemma A makes $S^2-3R^2$ scalar, and taking traces gives
$$
 S^2-3R^2=-3\lambda I_W,\qquad \lambda>0 . \tag{3}
$$
Now average the three brackets. For every unit $s$, and hence by linearity for all $s$, the following second family lies in the Lie algebra.
$$
 A_s\otimes R'+B_s\otimes S',\qquad
 R'=\lambda I_W-2R^2,\qquad S'=2RS .
$$
The same subtraction argument applies to every real linear combination of the two families. Polarizing the scalar conclusion in (3) shows that
$$
 SS'+S'S-3(RR'+R'R)
$$
is scalar. Since $fS=0$, (3) gives $fR^2=\lambda f$, hence $fR'=-\lambda f$ and $fS'=0$. Multiplying the polarized identity on the left by $f$ gives $6\lambda fR$ proportional to $f$. Thus $fR=\alpha f$ for a real scalar $\alpha$.

Consequently the distinguished marginal evolves autonomously by the rotation $\exp(t\alpha a_v)$ under $\exp(tX_v)$. Take a unit $x\perp v$, $\|v\|=1$, and a remaining product input $b$. The marginal stays pure with spatial vector orthogonal to $v$, so the joint state stays product across this split with zero projection on spatial direction $v$. The directly computed derivative of this projection at zero is $Sb$. Product inputs span, contradicting $S\ne0$.

## 5. Recovering the individual wires from all reversible gates

There are no mixed terms at any wire. Hence the connected group $G^\circ$ preserves each tensor sector specified by the positions of spatial rather than scalar factors. The single-wire sectors give orthogonal transformations of the marginals, as their generators are skew matrices by (1). Pure product inputs retain pure marginals. Factorization and linear spanning imply that $G^\circ$ lies in the tensor representation of $\prod_i\mathrm{SO}(d_i)$ without requiring equality.

Each local group in the classification contains a circle with weights only $0,1,-1$ on its scalar and spatial space. Use an ordinary plane rotation, the phases $e^{it},e^{-it}$ in a special unitary subgroup, or a single quaternionic coordinate phase in the symplectic cases. The exceptional group contains a stabilizer $\mathrm{SU}(3)$. In spin representations use $\exp(t e_1 e_2)$ in the Clifford algebra, whose generator squares to $-I$. The scalar coordinate always contributes zero weight.

For any $g\in G$, conjugation sends such a circle from wire $i$ into $G^\circ$. It can move only one wire $j$. Indeed each factor of the local tensor representation projects to a circle representation with integer weights. The largest weight of the tensor product is the sum of the largest weights. Each nontrivial real representation contributes at least one, and conjugation leaves the largest weight equal to one. Applying the same argument to all original conjugates of the circle by $H_i$, the target wire $j$ is constant. The conjugated generators vary continuously in a finite union of disjoint punctured single-wire subspaces and $H_i$ is connected.

Write $F_i$ for the subspace with wire $i$ scalar and all others unrestricted. The closed group generated by the original conjugates has fixed space exactly $F_i$. Its local fixed vectors in $U_i$ form a proper $H_i$-invariant subspace and hence vanish. Its image under conjugation fixes at least $F_j$. Thus $F_j\subseteq g F_i$. Applying the same construction to $g^{-1}$ at $j$ gives some $k$ with $gF_k\subseteq F_j$. Hence $F_k\subseteq F_i$, which is possible only if $k=i$. The inclusions are equalities, so the assignment permutes the wires and preserves their dimensions.

Haar averaging over each circle-generated group gives the projection replacing that wire by its scalar coordinate. The same holds for its conjugate on the target wire since it acts by local rotations with no spatial fixed vector there. Therefore $g$ intertwines these projections up to permutation. Composing all projections except one shows that each marginal transforms by an affine bijection of balls, necessarily orthogonal on spatial vectors. The pure marginal rule and linear spanning give the claimed action on all states.

## Scope and sources

This is a theorem about state coordinates. Identifying them with directions of physical displacement requires a further law. Classical bits of dimension one lie outside the theorem, and real two-level quantum systems violate local tomography. The result addresses a question about balls, not general convex state spaces.

[1] Krumm and Müller (2019), [Quantum computation is the unique reversible circuit model for which bits are balls](https://arxiv.org/pdf/1804.05736), §II and final discussion, preprint p. 14. Their theorem concerns full local rotations, identical ball dimensions and connected global gates.

[2] Masanes, Müller, Pérez-García and Augusiak (2014), [Entanglement and the three-dimensionality of the Bloch ball](https://arxiv.org/pdf/1111.4060), §IV, Table I and Appendices A–F. Their two-wire arguments already separate the special unitary and exceptional actions.

[3] Baez (2002), [The Octonions](https://arxiv.org/abs/math/0105155), for doubling, quaternion subalgebras and $G_2$. See also Biss, Christensen, Dugger and Isaksen (2009), [Eigentheory of Cayley–Dickson algebras](https://arxiv.org/pdf/0905.2987), §3.
