# When reversible probes select three plus one dimensions

**Candidate theorems.** A device can act as a probe of another device. Ask whether the first derivative of the probe's output state, as the interaction strength passes through zero, distinguishes every pair of input states. No assumption is made that a single observation identifies the state. One can vary the probe preparation, repeat the experiment and use any separating local measurements.

Under the hypotheses below, a family of such probes on a system of binary information capacity forces the four-dimensional Lorentz cone. A stronger single-generator premise on a system of arbitrary capacity forces the whole family of complex quantum matrix cones. The argument assumes neither a preferred dimension nor a transitive local symmetry group. The identification of the device cone with the cone of possible increments of a computation is a separate operational premise.

## 1. Exact assumptions and results

Let $V$ be a finite-dimensional real space of dimension at least two. Let $K\subset V$ be a closed pointed generating convex cone, $u$ an interior point of its dual, and $\Omega=\{x\in K:u(x)=1\}$. The following are the operational assumptions.

1. Two identical copies have a compact convex normalized state set in $V\otimes V$, containing every $x\otimes y$ for $x,y\in\Omega$. Its normalization is $u\otimes u$. Every product $a\otimes b$ of positive functionals is nonnegative on the joint states. This is a locally tomographic tensor model with positive conditional states. Only the stated cone inequalities are used. A positive functional here need not itself be a physically implemented effect.
2. Let $G$ be a closed group of linear reversible transformations preserving the joint set and let $H$ be a compact connected group of budget-preserving linear automorphisms of $K$. Each copy admits the $H$ action independently inside $G$. Write $\mathfrak g,\mathfrak h$ for their Lie algebras. The representation on $V$ is faithful since $H$ is a matrix group.
3. **Marginal control.** For $X\in\mathfrak g$ define the maps
$$
M_X(x)y=(u\otimes I)X(x\otimes y),\qquad
N_X(y)x=(I\otimes u)X(x\otimes y).
$$
For every normalized preparation $x,y$, assume $M_X(x),N_X(y)\in\mathfrak h$. This holds if either marginal experiment can be iterated independently on one site, using fresh partners, and its reversible limits are among the local controls. Indeed the marginal operation at strength $t/n$ equals $I+(t/n)M_X(x)+O(n^{-2})$ on the probe. Its $n$th power tends to $\exp(tM_X(x))$ for either sign of $t$. The same argument works on the other site. Extending those controls independently to a pair matters. This closure requirement does not follow just from positivity on the two-copy cone.

Let $U=\ker u$. Define **separation by a family** to mean
$$
\bigcap_{X\in\mathfrak g}\ker(M_X|_U)=\{0\}. \tag{1}
$$
Equivalently for each two distinct source states some choice of generator and probe preparation gives unequal probe derivatives. Differences of normalized states contain a neighborhood of zero in $U$. For **separation by one generator** a single $X$ must have $M_X|_U$ injective. The probe preparation can still vary. Neither condition requires a reverse-direction separation assumption.

**Theorem A.** Suppose (1) holds. If at least one of the following conditions holds, $K$ is linearly isomorphic to the Lorentz cone in dimension four and $\Omega$ is affinely a three-ball.

- Its intrinsic information capacity is at most two. Here the capacity is the maximum $r$ for which states $x_i\in\Omega$ and functionals $a_i\in K^*$ satisfy $\sum_i a_i=u$ and $a_i(x_j)=\delta_{ij}$. Interpreting this as observable capacity requires that such positive tests are available.
- Its normalized base is strictly convex. Equivalently any two independent allowed increments in $K$ sum to an interior increment.

**Theorem B.** Suppose a single generator separates. Without either binary premise, there is an integer $n\ge2$ such that $(K,u)$ is linearly equivalent to the cone of complex positive semidefinite $n$-by-$n$ matrices with trace as budget. Its intrinsic capacity is $n$. This identifies the local ordered vector space. A classification of the entire composition rule is a separate issue.

Conversely ordinary complex systems with the usual composite satisfy even the single-generator condition. Let $S$ exchange two complex Hilbert space factors. The group of conjugations by $\exp(-it S)$ has derivative $X(Z)=-i[S,Z]$. Tracing out the source gives
$$
M_X(\rho)\sigma=-i[\rho,\sigma].
$$
A traceless Hermitian difference commuting with all density matrices is zero. Thus the hypotheses admit exact realizations for every $n$. In particular the information-capacity or strict-convexity condition is instrumental in selecting $n=2$.

## 2. Separation forces an open orbit

The dual cone $C=K^*$ is homogeneous under (1). To see this, choose a normalized $y$ and a nonzero positive functional $b$ with $b(y)>0$. The block $R v=(I\otimes b)X(v\otimes y)$ belongs to the Lie algebra of $\operatorname{Aut}(K)$. Indeed applying $\exp(tX)$ to a product, evaluating $b$ on the second site and dividing by $b(y)$ gives a positive map on $K$, equal to $I+tR/b(y)+O(t^2)$. Taking powers as in Section 1 gives positive exponentials in both directions. Approximation by $b+\delta u$, $\delta>0$, and linearity remove the restriction on $b$. These positive maps are mathematical constructions, regardless of whether the conditional tests can actually be implemented.

Their transposes act infinitesimally on $C$. In particular
$$
(R^*u)(v)=b(M_X(v)y).
$$
The annihilator in $U$ of these functionals is zero by (1). With the scaling generator $I$ the tangent vectors at $u$ therefore span $V^*$. By the submersion theorem the orbit of $u$ is open. It is also relatively closed in the interior. If $A_j^*u$ converges to an interior point, $A_j\in\operatorname{Aut}(K)$, then $c u\le A_j^*u\le C_0u$ eventually for some $c,C_0>0$. Thus $A_j$ sends a fixed basis of normalized positive vectors to a bounded set by compactness of $\Omega$, and the same holds for $A_j^{-1}$ using the reverse bounds. A convergent subsequence of both gives an automorphism realizing the limit. The interior is connected, proving homogeneity.

**Reduction for Theorem A.** Use Vinberg's triangular algebra representation of the homogeneous cone $C$, as stated in [1, Theorem 2 and Propositions 3–6]. In its coordinates take $u$ to the identity by homogeneity. If the rank is $r$, the diagonal units $a_1,\ldots,a_r$ belong to $C$ and sum to the identity. Their corresponding real diagonal evaluation functionals $x_1,\ldots,x_r$ are nonnegative on $C$ by the diagonal sum-of-squares formula. Thus $x_j\in K$ and $a_i(x_j)=\delta_{ij}$, $u(x_j)=1$. Rank at least three contradicts the binary assumption and would also place $x_1,x_2$ in the same proper face exposed by $a_3$, contradicting strict convexity. By the rank-one and rank-two classification in [1], the remaining cones are a ray, an orthant of dimension two or a Lorentz cone. The ray is excluded by dimension. The orthant admits no connected nontrivial normalized controls, excluding (1). The Lorentz cone is self-dual in suitable Euclidean coordinates. Any interior budget can be carried to the standard one by an automorphism. Thus the state base is a Euclidean ball. Section 4 proves that its dimension must be three.

## 3. Why the adjoint representation occurs

Choose an $H$-fixed interior normalized state $e$ by averaging. Then $V=\mathbb R e\oplus U$. The action on $U$ is faithful at Lie algebra level. Both $M_X$ and $N_X$ are linear with values in $\mathfrak h$ even for unnormalized arguments. Remove their constant local parts by working in the invariant linear space
$$
\mathfrak m=\{X\in\mathfrak g:M_X(e)=N_X(e)=0\}.
$$
Subtracting $I\otimes M_X(e)+N_X(e)\otimes I$ puts any generator in $\mathfrak m$ without changing its two restrictions to $U$. The two maps
$$
M:\mathfrak m\longrightarrow U^*\otimes\mathfrak h,\qquad
N:\mathfrak m\longrightarrow \mathfrak h\otimes U^*
$$
intertwine the independent actions of $H\times H$. The action on each Lie algebra factor is conjugation.

**Pure marginal lemma.** A joint state with pure first marginal $x$ equals $x\otimes y$ for its second marginal $y$. For any $0\le b\le u$, the unnormalized conditional states from $b,u-b$ are positive and sum to $x$. Extremality forces each to be a nonnegative multiple of $x$. Since these tests span the dual, the assertion follows.

For $X\in\mathfrak m$ with $N_X=0$, the entire first marginal stays constant under $\exp(tX)$. This follows since $(I\otimes u)X=0$ on all simple tensors, hence everywhere. For each pure $x$ and normalized $y$, the pure marginal lemma and differentiation give
$$
X(x\otimes y)=x\otimes M_X(x)y. \tag{2}
$$
Consequently for fixed $y,b$, each pure $x$ is an eigenvector of the same linear map $(I\otimes b)X(\,\cdot\,\otimes y)$ with eigenvalue $b(M_X(x)y)$. A continuous function on a connected group orbit taking values in a finite spectrum is constant. Thus $M_X(hx)=M_X(x)$ for all $h\in H$. Pure states span, so $M_X$ vanishes on the sum $U'$ of all nontrivial irreducible summands of $U$.

It follows that $X\mapsto M_X|_{U'}$ factors equivariantly through $\operatorname{im}N$. Under the first group this image contains only subrepresentations of copies of the adjoint representation $\mathfrak h$. By complete reducibility and (1), each nontrivial irreducible type in $U$ must occur in $\mathfrak h$. Indeed projection onto the dual of any such summand in the first slot of $M$ is nonzero, and compact group representations are orthogonally self-dual over the reals. The center of the Lie algebra therefore acts trivially on $U$, forcing it to be zero. Thus $\mathfrak h$ is compact semisimple, and $U$ consists of copies of its simple adjoint summands with possibly some trivial coordinates. Every simple ideal must occur at least once by faithfulness. In particular
$$
\dim U\ge\dim\mathfrak h.
$$
A single separating generator gives the opposite inequality. In Theorem B we therefore have exactly
$$
U\simeq\mathfrak h\quad\text{as an adjoint module}. \tag{3}
$$
There are no trivial or repeated summands in (3).

## 4. The ball case without transitivity

Suppose the base is $e$ plus the Euclidean unit ball of $U$ of dimension $d\ge2$, taking $e$ to be its center. The controls are orthogonal. On $\mathfrak m$, both $M$ and $N$ are injective. Indeed in (2) the entire pure sphere is connected, so each eigenvalue is constant there. Averaging over antipodes shows the constant is zero as $M_X(e)=0$. Thus $X=0$. The other direction is identical. Condition (1) ensures $\mathfrak m\ne0$.

Since $\mathfrak h$ is semisimple, $\operatorname{im}N$ is a sum of modules of type $\mathfrak h_i\otimes\mathfrak h_j$, by Section 3 and injectivity of both maps. A trivial factor cannot appear since the corresponding slot of the other map lies in the adjoint. Here $\mathfrak h_i$ denotes a simple ideal. Each such tensor product is irreducible for the two independent groups. Indeed the complexification of each compact simple ideal is simple, hence its adjoint is absolutely irreducible. Equivalently the real commutant is scalar. By Schur's lemma a single irreducible copy in $\mathfrak m$ has a parametrization by $a\otimes b$ satisfying
$$
N_{X_{a,b}}(y)=\lambda_b(y)\,a,\qquad
M_{X_{a,b}}(x)=\mu_a(x)\,b.
$$
The functionals $\lambda_b,\mu_a$ are nonzero for nonzero $b,a$, extend by zero on $e$, and arise from equivariant linear embeddings of the two ideals in $U^*$. Indeed on each adjoint factor the intertwiner to the corresponding adjoint factor is scalar, leaving only the map to the multiplicity space in the other slot. This is true also when $U$ contains repeated copies.

Fix nonzero $a,b$. Identify the functional $\mu_a$ with its Euclidean vector. Equivariance gives $a\mu_a=0$ since $[a,a]=0$. For any unit $v\in\ker(a|_U)$, the first marginal of the input $(e+v)\otimes y$ stays $e+v$ for this generator. Its projection onto $v$ has zero derivative at every stage, because the marginal derivative on all joint states lies in the range of the skew $a$, perpendicular to $v$. Its initial projection is one, exposing a unique point of the ball. The same argument applies at $-v$. Use (2)'s pure product argument on these particular inputs and average over their two signs. This yields
$$
X_{a,b}(e\otimes y)=v\,\mu_a(v)\otimes b y. \tag{4}
$$
The left side does not depend on $v$. Taking $v$ parallel to $\mu_a$ makes it nonzero for suitable $y$. Any second orthogonal kernel vector would make it zero. Thus $\ker(a|_U)$ has dimension one for every nonzero $a$ in this ideal.

The adjoint copy of this ideal already supplies a kernel vector. All trivial coordinates, all other ideals and any repeated copies would supply more. Hence $U$ is a single compact simple adjoint representation. A Cartan subalgebra commutes with each of its members, so its rank is one. The sole compact simple algebra of rank one is $\mathfrak{su}(2)$ of dimension three. This proves Theorem A. It also settles Theorem B when its normalized base is a ball, since the Lorentz cone in dimension four is identified with complex two-by-two positive matrices by the Pauli coordinates.

## 5. Symmetric infinitesimal lifts

It remains to prove Theorem B when the base is not already a ball. Work on $W=V^*$ with unit $u$ and cone $C=K^*$. The group $H$ acts contragrediently, preserving $C$ and fixing $u$. Define on its interior
$$
F(s)=\log\int_K e^{-s(x)}\,dx,\qquad
g=D^2F(u),\qquad T=D^3F(u).
$$
Interior functionals bound a positive multiple of a norm on $K$, justifying differentiation. The Hessian is positive definite as the covariance of a full-dimensional tilted law. A change of variables gives $F(Bs)=F(s)-\log|\det B|$ for $B\in\operatorname{Aut}(C)$. In particular $g,T$ are $H$-invariant. Set $P=u^{\perp_g}$. By (3), $P$ is again the compact semisimple adjoint representation.

The surjectivity in Section 2 supplies a linear lift $a\mapsto Y_a$ on $P$ into the Lie algebra of $\operatorname{Aut}(C)$ with $Y_a u=a$. Average the lift over $H$ to make it equivariant. Differentiate the transformation rule of the Hessian at $u$ along $\exp(tY_a)$ to obtain
$$
g(Y_a v,w)+g(v,Y_a w)=-T(a,v,w). \tag{5}
$$
Since $F(tu)=F(u)-(\dim V)\log t$ and the Hessian is homogeneous of degree minus two, $T(a,u,w)=-2g(a,w)$. Thus the symmetric part $L_a$ of $Y_a$ in $g$ satisfies $L_a u=a$. Its skew remainder fixes $u$ infinitesimally. We show that the skew remainder itself lies in the local Lie algebra action. This makes $L_a$ an infinitesimal cone automorphism, a conclusion that does not follow from ordinary symmetrization alone.

**Adjoint calculation.** For a compact semisimple Lie algebra $\mathfrak h$, every equivariant map from its adjoint module into the skews on that module takes values in $\operatorname{ad}\mathfrak h$. To verify this, identify the module isometrically with $\mathfrak h$ equipped with the negative Killing form. Such an identification is possible by positive square roots of invariant metrics. Write $\beta:\bigwedge^2\mathfrak h\to\mathfrak h$ for the bracket. With an orthonormal basis $z_i$ and $D_i=\operatorname{ad}(z_i)$, the adjoint Casimir $-\sum_i D_i^2$ is the identity by the Killing normalization. On the exterior square the corresponding Casimir is
$$
2I-2\beta^*\beta.
$$
Indeed the cross term $\sum_i D_i x\wedge D_i y$ paired with $v\wedge w$ gives
$$
\langle[x,v],[y,w]\rangle-\langle[x,w],[y,v]\rangle
=\langle[x,y],[v,w]\rangle
$$
by invariance and Jacobi. Any intertwiner from the adjoint module therefore has image in the eigenvalue-one subspace, hence in $\operatorname{im}\beta^*$. Under the identification of two-forms with skew maps, this is precisely $\operatorname{ad}\mathfrak h$. Apply the result to the skew remainder on $P$, extending it by zero on $u$.

We have proved
$$
L_a\in\operatorname{Lie}\operatorname{Aut}(C),\qquad
L_a u=a,\qquad g(L_a v,w)=-T(a,v,w)/2. \tag{6}
$$
The last formula is fully symmetric for $a,v,w\in P$. Define $h=g/g(u,u)$. Then
$$
L_a b=h(a,b)u+S(a,b),\qquad a,b\in P,
$$
where $S$ is symmetric bilinear and $h(S(a,b),c)$ is an invariant symmetric cubic tensor.

## 6. Classification by the cubic

If the cubic vanishes, $L_a$ interchanges $u$ and $a$ for each $h$-unit $a$, and vanishes on their orthogonal complement. Its exponentials send $u$ to $\cosh(t)u+\sinh(t)a$. Positive multiples fill the interior of the standard Lorentz cone, so $C$ contains its closure. Conversely, if $s u+b\in C$ with $s<\|b\|_h$, apply the boost along $b/\|b\|_h$ with parameter tending to minus infinity and rescale by the positive decaying factor. The limit is a negative multiple of $u-b/\|b\|_h$, contradicting pointedness. The case $b=0,s<0$ is immediate. Thus $C$ is Lorentzian, handled in Section 4.

If $\mathfrak h$ has two or more simple ideals, the cubic has no mixed terms since each such term has a factor occurring linearly without an invariant vector. For $a,b$ in distinct ideals the commutator $[L_a,L_b]$ fixes $u$ infinitesimally and acts on $c\in P$ by
$$
c\longmapsto h(b,c)a-h(a,c)b .
$$
Indeed $S(a,S(b,c))=S(b,S(a,c))=0$. These cross rotations and their commutators span all rotations of $P$. The cubic is invariant under every cone automorphism fixing $u$, so full rotational invariance makes it zero. Therefore a nonzero cubic requires a single simple ideal.

**Nonzero cubic.** The standard invariant degrees of the simple Lie algebras [2, Table 1] show that an invariant cubic exists only for type $A_{n-1}$, $n\ge3$, and then spans a one-dimensional space. Here $D_3$ is the same type as $A_3$. There are no lower-degree products of total degree three because no invariant linear form exists. Thus identify $P$ with the traceless complex Hermitian $n$-by-$n$ matrices under unitary conjugation, the adjoint representation of $\mathfrak{su}(n)$. With $\langle a,b\rangle=\operatorname{tr}(ab)/n$ and $a\circ b=(ab+ba)/2$, the invariant metric is proportional to this pairing and the cubic is proportional to $\operatorname{tr}(a^3)$. Polarization gives
$$
L_a(tu+b)=\alpha\langle a,b\rangle u+t a+
\eta(a\circ b-\langle a,b\rangle I),\qquad \alpha>0,\quad\eta\ne0.
$$
A direct multiplication on $P$ yields
$$
[L_a,L_b]c=(\alpha-\eta^2)
\big(\langle b,c\rangle a-\langle a,c\rangle b\big)
+\tfrac{\eta^2}{4}[[a,b],c].
$$
Both terms vanish on $u$ by extending the first as a rotation and the second by commutation. The last term belongs to the local Lie algebra action since $[a,b]$ is skew-Hermitian. If $\alpha\ne\eta^2$, subtraction gives every rotation fixing $u$, again killing the cubic. Thus $\alpha=\eta^2$.

The isomorphism $tu+b\mapsto t I+\eta b$ carries $L_a$ to Jordan multiplication by $\eta a$. Together with scaling, exponentiation supplies congruence by every positive definite matrix, since $\exp(L)$ for Jordan multiplication by a Hermitian matrix $A$ acts by $Z\mapsto e^{A/2}Ze^{A/2}$. Applying these maps to the identity and taking closures shows that $C$ contains all positive semidefinite matrices. If $C$ contained any Hermitian $Z$ with negative expectation on a unit vector, congruence by positive matrices converging to the corresponding rank-one projector would put a negative multiple of that projector in $C$, impossible. Hence $C$ is exactly the positive matrix cone. Duality with the trace pairing identifies $K$ with the same cone and $u$ with trace.

Finally $n$ mutually orthogonal rank-one projectors show capacity at least $n$. If positive tests $a_i$ summing to the identity distinguish states $\rho_i$, then $\operatorname{tr}(a_i\rho_i)=1$ and $\rho_i\le I$ give $\operatorname{tr}(a_i)\ge1$. Summing gives the reverse bound. This completes Theorem B.

## 7. Failure modes and the geometry of changes

**One weak reversible interaction does not suffice.** For every odd $d\ge3$ there is a counterexample on a ball of dimension $d$ if the separating condition is dropped. Write $U=\mathbb R z\oplus W_0$ with unit $z$, and choose an orthogonal complex structure $J$ on $W_0$. On $V=\mathbb R e\oplus U$, let $A$ vanish on $e,z$ and act by $J$ on $W_0$. Let $B$ interchange $e,z$ and vanish on $W_0$. Use independent local rotations generated by $A$ and the joint generator
$$
X=A\otimes B+B\otimes A.
$$
These three generators commute. The resulting compact connected group preserves the compact convex hull of its orbits of normalized product states. Each product lies in a pair of four-dimensional subspaces of the form $\operatorname{span}\{e,z,w,Jw\}$ with $w$ a unit transverse vector, one choice per copy. The subspaces stay invariant. In the Pauli coordinates $e,z,w,Jw$ of each, $A$ is the commutator generator $-i[\sigma_z,\cdot]/2$ and $B$ is the Jordan action $(\sigma_z Z+Z\sigma_z)/2$ on a matrix $Z$. Thus $X$ on the two subspaces is the ordinary interaction $-i[\sigma_z\otimes\sigma_z,\cdot]/2$. Every positive test on the big ball restricts to a positive test on the slice, proving joint positivity. These formulas also show periodicity and genuine creation of correlations, for instance from two transverse pure inputs. The marginal controls use only the chosen local rotations. The first-order response $M_X(e+x)=\langle z,x\rangle A$ sees just one coordinate. All the assumptions on the composite and the binary local system are satisfied except separation.

**How a device cone becomes an order on changes.** The selection theorem is about the underlying operational states. To make it a statement about durations, additional input is needed. One implementation assigns every increment nonnegative unnormalized response weights, such as an additive budget times the normalized distribution of each test. Require these weights to add on concatenation, distinguish increments, and realize exactly all states in $K$, including zero and every scaling of every ray. Require that any admissible increment can follow any other, with no side constraint on concatenation. Only the weights are additive. Ordinary probabilities are recovered by dividing by the budget for a nonzero increment. In the resulting faithful additive coordinates the extension order is exactly $y-x\in K$. Use its strict interior for strict order. Physical durations and spatial axes have not been specified in these coordinates.

Under Theorem A, the coordinates can therefore be chosen as
$$
Z=\tfrac12(tI+x_1\sigma_1+x_2\sigma_2+x_3\sigma_3),\qquad
Z\ge0\iff t\ge\|\mathbf x\|,\qquad
4\det Z=t^2-\|\mathbf x\|^2 .
$$
The scalar $t$ is initially a budget coordinate. If the independently sampled intervention model and the established clock limit of the companion argument are added, the normalized minimum rounds recover Minkowski time-separation ratios for uniform sampling. The earlier serialization inequality then gives the least worst-case serialization probability as a consequence of the probe assumptions. The optimization itself need not be a postulate. If only a proper subset of the device states can label physical increments, or if the order and the probe cone are unrelated, no dimensional prediction for physical space follows. The derivative parameter labels gate strengths and does not supply an external clock.

## Sources and status

[1] M. Ito and B. F. Lourenço, [The p-cones in dimension n ≥ 3 are not homogeneous when p ≠ 2](https://arxiv.org/pdf/1701.05801), Theorem 2 and Propositions 3–6. These give the structural facts about homogeneous cones used for the family argument. The single-generator proof can bypass the triangular algebra classification.

[2] A. J. Macfarlane and H. Pfeiffer, [On characteristic equations, trace identities and Casimir operators of simple Lie algebras](https://arxiv.org/pdf/math-ph/9907024), Table 1. See also the Lie-theoretic invariant ring statement in [G. Moore, Appendix I](https://www.physics.rutgers.edu/~gmoore/TASI-ChernSimons-StudentNotes.pdf#page=214).

[3] M. P. Müller and L. Masanes, [Three-dimensionality of space and the quantum bit](https://arxiv.org/abs/1206.0630), and L. Masanes et al., [Entanglement and the three-dimensionality of the Bloch ball](https://arxiv.org/abs/1111.4060). The connection between interaction, information and three dimensions has substantial prior work under direction and transitivity assumptions.

[4] H. Barnum, M. P. Müller and C. Ududec, [Higher-order interference and single-system postulates characterizing quantum theory](https://doi.org/10.1088/1367-2630/16/12/123029), on energy observability and Jordan structure. The injectivity premise there concerns a map from generators to observables.

[5] Y. Li, [Quantum State Spaces from a Single Reversible Orbit on Two Copies](https://hexagonmath.org/pdf/2612.03937v1), a recent AI-assisted research draft. Related work derives matrix systems under assumptions about orbits and composition. A single generator separating via its family of marginal derivatives is a different premise from orbit transitivity.

The principal claims here are the two conditional reconstructions, especially the argument from conditional responses to adjoint multiplicity and the elimination of the skew part of the cone lift. The proofs are intended for independent scrutiny. No priority over other reconstructions is asserted. Numerical checks of low-dimensional examples do not verify the general theorems.

[6] L. Giannelli and G. Chiribella, [Information-theoretic derivation of energy, speed bounds, and quantum theory](https://arxiv.org/abs/2403.13223), main-text Theorem 2 and supplementary Theorem 7. Under their dynamics from informational nonequilibrium postulate they link uniqueness of an invariant state with an injective correspondence between states and generators. Their reconstruction uses further conditions including purity preservation and strong symmetry. The response mechanism here is closely related. The extra argument in complete.md addresses a family of first-order marginal responses under the stated two-copy hypotheses. No priority is claimed for the correspondence principle.
