# Reversible circuits with transitive single-wire controls

**Status.** Candidate proof for arbitrary finite wire count. This note addresses the weaker local symmetry conjectured in the discussion of Krumm and Müller [1, preprint p. 14]. It uses the compact sphere-action classification reviewed in [2]. Independent review and a fuller priority search are warranted.

## Claim

Use the state, measurement, product preparation, nonsignaling and local tomography assumptions in gates.md. Replace access to full single-wire rotations with the following assumption. On each wire the closure of the available independent single-wire controls contains a compact connected group $H_i\subseteq\mathrm{SO}(d)$ transitive on the unit sphere. The groups may differ from wire to wire. All wires have the same ball dimension $d\ge2$.

For any finite $n$ and $d\ne3$, every reversible gate is a permutation of wires followed by local orthogonals. This includes disconnected gates. No transitivity of the global gate group on joint pure states is assumed.

## 1. Local constraints from positivity and purity

Let $G$ be the compact closure of the reversible gate group, as in gates.md. Its identity component has Lie algebra $\mathfrak g$. Write $e=(1,0)$ on each wire. The all-scalar normalized state $e^{\otimes n}$ is fixed by $G$. Indeed, averaging any state over $G$ gives an invariant state, and independent transitive local actions have only this normalized invariant vector. Every $X\in\mathfrak g$ kills this vector and has all-scalar row zero by normalization.

Distinguish wire $i$. Its space is $\mathbb R e\oplus U$, with $U=\mathbb R^d$. Write $W$ for the tensor product of all remaining wire spaces, $u$ for the all-scalar vector of $W$, and $f$ for the all-scalar row on $W$. For every unit $x\in U$, input $(1,x)$ and effect $(1,-x)/2$ give zero probability on this wire. With arbitrary product inputs and product effects on the remaining wires, the joint probability under $\exp(tX)$ is nonnegative for both signs of $t$, hence has zero derivative at zero. Product inputs and effects span. Therefore
$$
((1,-x)\otimes I)X((1,x)^\mathsf T\otimes I)=0.
$$
Comparing $x$ and $-x$, then polarizing, gives the familiar tangent constraint [1]
$$
X= I\otimes K+\sum_\alpha A_\alpha\otimes R_\alpha
             +\sum_{j=1}^d B_{e_j}\otimes S_j, \qquad
A_\alpha=\begin{pmatrix}0&0\\0&a_\alpha\end{pmatrix},\quad
B_v=\begin{pmatrix}0&v^\mathsf T\\v&0\end{pmatrix}.
\tag{1}
$$
Here $a_\alpha$ form a basis of the skew matrices on $U$ and $e_j$ are spatial basis vectors. In particular $S_j u=0$ and $f S_j=0$. Applied on all wires this says $X$ belongs to the tensor product of the corresponding local matrix subspaces.

**Lemma 1.** If $K=0$ and all $S_j=0$ on the distinguished wire, then $X=A\otimes I$ for one spatial skew block $A$.

**Proof.** On discarding the distinguished wire, $\exp(tX)$ leaves the entire remaining marginal fixed, since the scalar row is unchanged. For a normalized input $a\otimes b$ with $b$ a pure product on the remaining wires, each of those wires therefore keeps its pure marginal. Such an output factors as $a'\otimes b$. Indeed, conditioning a pure one-wire marginal on product outcomes on the other wires gives an ensemble of ball states with that pure average, so every positive-probability conditional is the same pure state. Factor the joint probabilities one pure wire at a time and use tomography. This uses only positivity of product probabilities and does not require closure of an arbitrary composite under conditioning.

Each block $M$ of $\exp(tX)$ viewed as a matrix of operators on $W$ consequently sends each pure product $b$ to a scalar multiple of itself, since normalized $a$ span. That scalar is continuous in $b$ and lies in the finite real spectrum of $M$. Pure products are connected for $d\ge2$, so it is constant. They span $W$, hence $M$ is scalar. Differentiation proves the lemma.

Choose a $G$-invariant positive definite inner product by averaging, with matrix $D$. On the distinguished wire it is block diagonal for the decomposition $W\oplus(U\otimes W)$, say $D_0\oplus D_1$, because $H_i$ has no invariant spatial vector. For $X$ as in (1) write $M:W\to U\otimes W$ for the column of $S_j$ and $L$ for the row of the same $S_j$. From $DX+X^\mathsf{T}D=0$ we get
$$
 D_0\sum_j S_j^2=D_0 LM=-M^\mathsf{T}D_1M. \tag{2}
$$
In particular $\sum_j S_j^2=0$ implies every $S_j=0$.

**Lemma 2.** A generator consisting only of the $B$ terms in (1) vanishes.

**Proof.** Denote the space of such generators by $\mathfrak b$. For $X,Y$ in it, with coefficients $S_j,T_j$, their bracket has no mixed block. Its scalar block is $K=\sum_j[S_j,T_j]$, and its spatial diagonal blocks are $[S_j,T_j]$. By (1) each diagonal block equals $K$, so $dK=K$ and $K=0$. Lemma 1 makes the bracket local on wire $i$. Both generators kill the whole subspace $(\mathbb R\oplus U)\otimes u$ since $S_j u=T_j u=0$. Their local bracket must vanish. Thus $\mathfrak b$ is abelian. For any local $Z\in\operatorname{Lie}(H_i)$, $[Z,X]\in\mathfrak b$. By invariance of the positive inner product $-\operatorname{tr}(XY)$ on the compact matrix Lie algebra,
$$
 \|[Z,X]\|^2=\langle Z,[X,[Z,X]]\rangle=0 .
$$
Thus $X$ commutes with connected $H_i$. Its vector of coefficients must be invariant under $H_i$, hence zero.

## 2. Reducing the classification

Suppose some generator has a nonzero $B$ component at $i$. That projection of $\mathfrak g$ is an $H_i$-invariant subspace of copies of its standard irreducible real module $U$. Complete reducibility gives an $H_i$-equivariant linear family $v\mapsto X_v\in\mathfrak g$, $v\in U$, with nonzero projection onto the $B$ terms. Explicitly decompose $\mathfrak g$ as a sum of irreducibles and pick one on which at least one coordinate in a basis of $\operatorname{End}(W)$ in that projection is nonzero. Its map onto $U$ is an isomorphism. No $I\otimes K$ occurs in the family by equivariance. If $U$ admits no equivariant linear map to $\mathfrak{so}(U)$ except zero, Lemma 2 gives an immediate contradiction.

Use the list of compact connected sphere-transitive actions, up to orthogonal equivalence [2, §IV.A, Table I and appendices].

* If $-I_U\in H_i$, it acts trivially by conjugation on skew matrices and by negation on $U$. This covers even orthogonal groups, unitary groups, all the symplectic cases, the spin representations of $\mathrm{Spin}(7),\mathrm{Spin}(9)$, and even complex-degree special unitary groups.
* For $\mathrm{SO}(d)$, $d\ge4$, a skew matrix associated with a unit $v$ must commute with its $\mathrm{SO}(d-1)$ stabilizer. It vanishes on the fixed line and is scalar, hence zero, on the standard complement.
* For $\mathrm{SU}(q)$ on $U=\mathbb C^q$ treated as real, $q$ odd and $q\ge5$, the central $q$th roots of unity act with weights $\pm1$ on the complexification of $U$, and weights $0,\pm2$ on its exterior square. The weights are disjoint modulo $q$.

Two cases remain besides the excluded $d=3$.

## 3. The six-dimensional special unitary action

For $\mathrm{SU}(3)$ let $J$ be multiplication by $i=\sqrt{-1}$. Fix a unit vector $v$, put $w=Jv$, and let $E$ be their real span. The stabilizer of $v$ fixes exactly $E$, so the vector coefficients in $X_v$ lie in $E$. Each skew coefficient matrix commutes with the stabilizer, hence preserves $E$. It vanishes on $E$: a special unitary acting by $-I$ on $E$ sends $v$ to $-v$ but leaves the restriction of the skew matrix unchanged by conjugation. The same holds for $X_w$. A special unitary rotating $v$ to $w$ acts by $J$ on $E$. Thus the mixed terms of $X_v,X_w$ are
$$
 B_v\otimes S+B_w\otimes T,\qquad
 B_w\otimes S-B_v\otimes T
$$
respectively. The skew terms act entirely on $E^\perp$. Therefore $[X_v,X_w]$ has no mixed part. Its scalar block is $-2[S,T]$ and each spatial diagonal block on $v,w$ equals $-[S,T]$. By (1) these agree, so the scalar block vanishes. Lemma 1 now forces its $(v,w)$ block $S^2+T^2$ to be scalar on $W$. This block kills $u$, so it is zero. Equation (2) gives $S=T=0$, a contradiction.

## 4. The seven-dimensional exceptional action

For $H_i=G_2$, identify $U$ with the imaginary octonions and write $a_v z=v\times z$, the imaginary part of $vz$; $A_v$ denotes its skew block extension in (1). The stabilizer of a unit vector $v$ fixes its line and acts as $\mathrm{SU}(3)$ on the orthogonal complement, with complex structure $a_v$ there. Equivalently, the invariant skew matrices for this stabilizer form the one-dimensional span of $a_v$ [2, Appendix F]. By transitivity and equivariance there are fixed operators $R,S$ on $W$ such that
$$
 X_v=A_v\otimes R+B_v\otimes S .
$$
For $F_{vw}=vw^\mathsf T-wv^\mathsf T$ and $s=v\times w$ the cross product satisfies
$$
 [a_v,a_w]=-2a_s-3F_{vw}. \tag{3}
$$
For orthonormal $v,w$, their quaternion subalgebra has imaginary part spanned by $v,w,s$. On it the bracket is $a_s=-F_{vw}$. On the orthogonal four-space, written $\mathbb H\ell$ by Cayley–Dickson doubling, left multiplication by $v$ sends $b\ell$ to $(bv)\ell$, so the bracket is $-2a_s$. This proves (3) by bilinearity [3].

The bracket $[X_v,X_w]$ has scalar block zero and spatial block
$$
 [a_v,a_w]\otimes R^2+F_{vw}\otimes S^2 .
$$
Its bottom-left and top-right blocks are $2s\otimes RS$ and $2s^\mathsf T\otimes SR$. Choose two orthonormal pairs with the same $s$ but different planes. One can choose any two orthogonal complex lines in $s^\perp$ and take $w=a_s v$ on each. Subtract the two brackets. Only the spatial block remains, equal to the difference of the two $F$ matrices tensored with $S^2-3R^2$. Lemma 1 gives
$$
 S^2-3R^2=cI_W . \tag{4}
$$

In dimension seven all available transitive groups on the other wires are $G_2$ or $\mathrm{SO}(7)$ [2]. On each such wire the only invariant element in the local tangent space (1) under conjugation is scalar: there are no invariant vectors or invariant skews. For $G_2$, an invariant skew matrix in odd dimension has a nonzero invariant kernel and irreducibility forces the entire space into that kernel. Thus averaging the original bracket over the other wires keeps precisely the coefficient obtained by contracting its $W$ blocks with row $f$ and column $u$, tensored with $I_W$. Since $Su=0$ and $fS=0$, the result is the local spatial block
$$
 (fR^2u)[a_v,a_w]\otimes I_W .
$$
If $fR^2u\ne0$, all $[a_v,a_w]$ are available as local generators. These span $\mathfrak{so}(7)$. Indeed the linear map $F_{vw}\mapsto a_{v\times w}$ sends $a_s$ to $-3a_s$, since $a_s$ is the negative sum of three $F_{v_j,w_j}$ in an orthonormal complex frame on $s^\perp$ with $w_j=a_s v_j$. Its image is the span of the $a_s$ and it vanishes on its kernel, so by (3) the bracket map has eigenvalues $3,-3$ and is invertible. The resulting local $\mathrm{SO}(7)$ case was already excluded in §2. Consequently $fR^2u=0$ and (4) gives $c=0$.

Finally $D_1=I_U\otimes D'$ for $D'>0$ because the commutant of this irreducible odd-dimensional action is real scalar (symmetric parts are scalar and skew parts vanish). The spatial block of $DX_v+X_v^\mathsf TD=0$ implies $D' R=R^\mathsf T D'$. Thus $R$ is self-adjoint in a positive metric and $\operatorname{tr}R^2\ge0$. Equation (2) makes $\operatorname{tr}S^2\le0$, with equality only for $S=0$, by multiplying by $D_0^{-1}$ and taking the trace. This contradicts $S^2=3R^2$ and the nonzero mixed projection.

## 5. Disconnected gates

There are no mixed terms in any generator on any wire. Every element of $G^\circ$ therefore preserves each tensor sector specified by the positions of spatial rather than scalar factors. The single-wire sectors give orthogonal transformations of the marginals, since the generators restrict to skew matrices there. Pure product inputs retain pure marginals, so the factorization argument of Lemma 1 and linear spanning imply
$$
 G^\circ\ \subseteq\ \mathrm{SO}(d)^n
$$
in its tensor representation. Equality is unnecessary.

For each wire choose a circle of local transformations generating only the weights $0,1,-1$ on its scalar and vector space. Such a circle exists by [2]. Use an ordinary plane rotation in the orthogonal case, the pair of phases $e^{it},e^{-it}$ in a special unitary subgroup, and a single quaternionic coordinate phase in the symplectic cases. The $G_2$ action contains the stabilizer $\mathrm{SU}(3)$. For the spin actions use $\exp(t e_1e_2)$ in the Clifford algebra, whose generator squares to $-I$ in the spin representation. In all cases the zero weight includes the scalar coordinate.

Every $g\in G$ conjugates this circle into $G^\circ$. Its image can move only one wire. In fact a circle in the local product projects on each wire to a circle representation with integer weights. The largest weight of the tensor product is the sum of the largest weights, and each nontrivial real representation contributes at least one. The unchanged largest weight is one. Applying the same argument to the original circle's conjugates by $H_i$, the target wire is constant since $H_i$ is connected and the conjugated generators are nonzero and continuous in a finite union of disjoint punctured single-wire subspaces.

The closed group generated by those original conjugates has no fixed vector in $U$. Its fixed subspace is invariant under transitive $H_i$ and cannot be all of $U$. Its fixed subspace on the joint space is thus exactly the sector with scalar component on wire $i$, all other wires unrestricted. Its conjugate under $g$ fixes at least the analogous sector at the target wire, and equality follows by dimension. These sectors differ for different wires, hence the assignment is a permutation. Averaging these groups on all wires except one intertwines the corresponding marginal projections, as in gates.md. Thus every gate acts by a wire permutation followed by local orthogonal maps. This proves the claim.

## Scope and sources

The distinction between the coordinates of a state and coordinates of space still requires a physical bridge. This proof also relies on sharp local effects, independent local controls, tomographic locality and the sphere-action classification. Real two-level quantum systems violate tomography, and finite classical bits are outside $d\ge2$.

[1] Krumm and Müller (2019), [Quantum computation is the unique reversible circuit model for which bits are balls](https://arxiv.org/pdf/1804.05736), §II and final discussion, especially preprint p. 14. Their theorem concerns full local rotations and connected global gates.

[2] Masanes, Müller, Pérez-García and Augusiak (2014), [Entanglement and the three-dimensionality of the Bloch ball](https://arxiv.org/pdf/1111.4060), §IV, Table I and Appendices A–F. In particular their two-wire argument already distinguishes the special unitary and exceptional groups.

[3] Baez (2002), [The Octonions](https://arxiv.org/abs/math/0105155), on doubling, quaternion subalgebras and $G_2$. See also Biss, Christensen, Dugger and Isaksen (2009), [Eigentheory of Cayley–Dickson algebras](https://arxiv.org/pdf/0905.2987), §3.
