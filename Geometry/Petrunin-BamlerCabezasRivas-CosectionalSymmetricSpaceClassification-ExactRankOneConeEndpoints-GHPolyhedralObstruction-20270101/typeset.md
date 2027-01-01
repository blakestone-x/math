# Irreducible symmetric spaces in the cosectional curvature cone: exact rank-one thresholds and polyhedral GH obstructions

Blake Stone — January 1, 2027

## 1. Statements and conventions

Identify \(\Lambda^2V\) with \(\mathfrak{so}(V)\) for a real Euclidean space \(V\), using
\[
 (u\wedge v)w=\langle u,w\rangle v-\langle v,w\rangle u,\qquad
 \langle A,B\rangle_{\mathfrak{so}}=\tfrac12\operatorname{tr}(A^{\mathsf T}B).
\]
Thus the wedge of orthonormal vectors is unit, and the unit constant sectional curvature operator is \(I\) on \(\Lambda^2V\). Work in the space of self-adjoint algebraic curvature operators, with the sign in which spheres have positive curvature. Let
\[
 \mathcal C(V)=\left\{\sum_i a_i\,\alpha_i\otimes\alpha_i:
 a_i\ge0,\quad \alpha_i\in\Lambda^2V\text{ unit simple bivectors}\right\}.
\tag{1}
\]
Here \((\alpha\otimes\alpha)(z)=\langle\alpha,z\rangle\alpha\). This is the closed convex rotation-invariant cone of geometrically nonnegative curvature, also called nonnegative cosectional curvature by Petrunin; each generator is the curvature operator of \(S^2\times\mathbb R^{\dim V-2}\) in its associated two-plane. A simple bivector square satisfies the algebraic Bianchi identity, and every operator in (1) is positive semidefinite. Closedness follows because the generating unit simple bivector squares form a compact trace-one family, whose convex hull is compact and whose total nonnegative coefficients are exactly the trace. Haar averages of these generators therefore belong to the cone. In particular, \(I\) belongs to it.

Define the two signed cone endpoints
\[
 \underline c(R)=\sup\{a:R-aI\in\mathcal C(V)\},\qquad
 \overline c(R)=\inf\{b:bI-R\in\mathcal C(V)\}.
\tag{2}
\]
These definitions fix both signs explicitly, rather than relying on a sign convention for the phrase “upper cosectional curvature.” For the tensors considered below the endpoints are finite and attained. For constant sectional curvature \(K\), both endpoints equal \(K\); replacing \(R\) by \(-R\) sends the ordered pair to \((-\overline c(R),-\underline c(R))\).

**Theorem A (classification).** Let \((M,g)\) be a connected complete locally symmetric Riemannian manifold. Its curvature operator belongs pointwise to \(\mathcal C(T_pM)\) if and only if its simply connected Riemannian universal cover is isometric to a product of a Euclidean space, round spheres and Fubini–Study complex projective spaces, with arbitrary positive constant scalings of the nonflat factors. In particular the only irreducible nonflat simply connected models are round spheres and \(\mathbb{CP}^q\) (including the constant-curvature \(\mathbb{CP}^1\) case).

Dually, if \(-R\in\mathcal C\) pointwise, the irreducible nonflat simply connected locally symmetric models are real hyperbolic spaces of constant negative curvature and complex hyperbolic spaces, up to positive constant metric scalings, and the general complete models are their products with a Euclidean factor, followed by local isometric quotient.

**Theorem B (sharp rank-one constants).** Normalize each nonconstant-curvature compact rank-one symmetric space to have sectional curvature range \([1,4]\). The exact cone endpoints under (2) are
\[
 \begin{array}{c|c|c}
 \text{space}&\underline c(R)&\overline c(R)\\ \hline
 \mathbb{CP}^{q},\ q\ge2&0&2(q+1)\\
 \mathbb{HP}^{q},\ q\ge2&-2&4q\\
 \mathbb{OP}^{2}&-6&12.
 \end{array}
\tag{3}
\]
For their noncompact duals, with the negated curvature convention at the corresponding scale, the endpoints are respectively
\[
 (-2(q+1),0),\quad(-4q,2),\quad(-12,6).
\tag{4}
\]
In each case the endpoint tensors are explicitly positive multiples of the isotropy-group averages of a simple bivector square from a plane of maximal or minimal sectional curvature. In the normalization (3) the projective lines of real dimension two or four are just round spaces of constant curvature four, and are excluded from the nonconstant-curvature rows.

For a Riemannian product of two or more positive-dimensional factors with known finite endpoints, the endpoints of the product are
\[
 \underline c(R_{\rm prod})=\min(0,\min_i\underline c(R_i)),
 \qquad
 \overline c(R_{\rm prod})=\max(0,\max_i\overline c(R_i)).
\tag{5}
\]
For an intrinsically one-dimensional factor there is no \(\Lambda^2\) and its internal endpoint is immaterial; the mixed zero curvature is accounted for by the explicit zeros in (5).

**Theorem C (GH obstruction, conditional only on cited smoothing input).** A smooth compact \(m\)-dimensional Riemannian manifold, \(m\ge2\), that is the Gromov–Hausdorff limit of compact \(m\)-dimensional Euclidean polyhedral spaces without boundary and with nonnegative Alexandrov curvature has nonnegative cosectional curvature. We use as stated the recent smoothing theorem of Bamler and Cabezas-Rivas described below, and the established curvature-closure theorem of Lebedeva and Petrunin. In particular, if the smooth target is locally symmetric, Theorem A gives the necessary classification of its universal-cover factors; every other compact locally symmetric metric lies at strictly positive GH distance from the class of such same-dimensional polyhedral spaces. The same obstruction applies to a compact Einstein metric except for products in Theorem A, since the classical Einstein nonnegative-curvature-operator rigidity theorem implies local symmetry. This is a necessary condition and positive separation statement for excluded targets, not a proof that every permitted target admits such an approximation.

Petrunin's [arXiv:2207.07559v1](https://arxiv.org/pdf/2207.07559v1), *Polyhedral approximations of Riemannian manifolds*, §1.E and Local Theorem 0.1, already identifies the cosectional cone and its necessity in the lower-curvature-bound **Lipschitz** polyhedral approximation problem. The corresponding upper-curvature necessity is in his §3, Local Theorem 3.1. The open problem of approximating the Fubini–Study metric specifically is also discussed there and in Petrunin's [gallery, arXiv:2510.11908v3, §8](https://arxiv.org/pdf/2510.11908v3). We do not assert an affirmative construction for Fubini–Study, or the first cosectional necessary condition. The recent Richard H. Bamler and Esther Cabezas-Rivas, [arXiv:2609.37549v1](https://arxiv.org/pdf/2609.37549v1), *Smoothing polyhedral spaces via Ricci flow*, Theorem 1.1, proves the actual polyhedral-to-orbifold smoothing; Nina Lebedeva and Anton Petrunin, [arXiv:2202.13420v3](https://arxiv.org/pdf/2202.13420v3), *Curvature tensor of smoothable Alexandrov spaces*, Corollary 1.4, proves retention of closed convex invariant curvature conditions at smooth noncollapsed GH limits of complete manifolds. Theorem C applies these inputs, with the essential orbifold singularity exclusion justified in §6, rather than re-proving either analytic theorem. The algebraic classification in Theorem A and exact endpoint values (3) are the additional geometric conclusions.

## 2. The rank-two Lie algebra rigidity lemma

We first give an elementary general statement, so that no enumeration of exceptional holonomy representations is needed.

**Lemma 2.1.** Suppose a real Lie subalgebra \(\mathfrak h\subseteq\mathfrak{so}(V)\) acts irreducibly on \(V\), and contains a nonzero rank-two skew endomorphism. Then either \(\mathfrak h=\mathfrak{so}(V)\), or \(V\) is even-dimensional and \(\mathfrak h=\mathfrak u(V,J)\) for an orthogonal complex structure \(J\) on \(V\). The two alternatives coincide in dimension two.

*Proof.* Scale the rank-two skew endomorphism and choose orthonormal \(u,v\) such that
\[
 A=u\wedge v\in\mathfrak h,\quad
 P=\operatorname{span}(u,v),\quad W=P^\perp .
\]
The adjoint action of the rotations \(\exp(tA)\) on \(\mathfrak{so}(V)\) fixes the block-diagonal part \(\mathfrak{so}(P)\oplus\mathfrak{so}(W)\) and rotates the mixed \(P\wedge W\) component. Averaging over \(t\) shows that both the block-diagonal and mixed components of every element of \(\mathfrak h\) belong to \(\mathfrak h\). In particular the mixed space has form
\[
 \mathcal M=\{u\wedge a+v\wedge b:(a,b)\in E\}
 \quad\text{for a real linear subspace }E\subseteq W\times W,
\tag{6}
\]
and \(\operatorname{ad}A\) maps \((a,b)\) to \((-b,a)\). If \(W=0\), the conclusion already follows. Otherwise the mixed space is nonzero by irreducibility.

For any \(X=u\wedge a+v\wedge b\in\mathcal M\), using the bracket identity
\([B,x\wedge y]=(Bx)\wedge y+x\wedge(By)\)
for \(B\in\mathfrak{so}(V)\), one obtains
\[
 [X,[A,X]]
 =(|a|^2+|b|^2)A-2a\wedge b .
\tag{7}
\]
Hence \(a\wedge b\in\mathfrak h\).

First suppose there exists a mixed pair with \(|a|\ne |b|\) or \(\langle a,b\rangle\ne0\), that is, its two-column linear map is not conformal. Conjugating by a rotation in \(P\) diagonalizes its \(2\times2\) Gram matrix, so we may assume \(a\perp b\) and their lengths \(\alpha,\beta\) are unequal, with \(\alpha>\beta\ge0\) after a rotation interchanging labels if necessary. If \(\beta=0\), the element \(u\wedge a\) is a nonzero pure mixed rotation lying in \(\mathfrak h\). If \(\beta>0\), put \(e=a/\alpha\), \(f=b/\beta\). By (7), \(B=e\wedge f\) lies in \(\mathfrak h\) as well. We have
\[
 [A,X]=\alpha v\wedge e-\beta u\wedge f,\qquad
 [B,X]=\alpha u\wedge f-\beta v\wedge e.
\]
Their linear combinations isolate the pure rotations \(u\wedge f\) and \(v\wedge e\), since \(\alpha^2-\beta^2\ne0\). In either case \(\mathfrak h\) contains \(A\) and a pure mixed plane rotation connecting \(P\) to a nonzero vector in \(W\). Their brackets give the full \(\mathfrak{so}(U)\) supported on a three-dimensional subspace \(U\subseteq V\).

We show that once a full \(\mathfrak{so}(U)\) is contained in \(\mathfrak h\) for some \(\dim U=d\ge3\), it grows to the full orthogonal Lie algebra. If \(U\ne V\), irreducibility guarantees some element with nonzero mixed component with respect to \(U\oplus U^\perp\). Subtract its \(\mathfrak{so}(U)\)-block, which is already in \(\mathfrak h\), obtaining an element of \(\mathfrak h\) of form \(C+Y\) with \(C\in\mathfrak{so}(U^\perp)\) and nonzero \(Y\in U\wedge U^\perp\). For a suitable rotation \(g\in SO(U)\) acting trivially on \(U^\perp\), \(\operatorname{Ad}_gY-Y\ne0\) (a mixed element invariant under all \(SO(U)\) would be zero). Thus
\(\operatorname{Ad}_g(C+Y)-(C+Y)\)
is a nonzero *pure mixed* element of \(\mathfrak h\); here the rotations of \(SO(U)\) act by conjugation preserving \(\mathfrak h\), being generated by its included \(\mathfrak{so}(U)\).

Write such an element as \(\sum_{j=1}^d e_j\wedge w_j\) in an orthonormal basis of \(U\), with \(w_j\in U^\perp\). The subgroup of sign changes \(e_j\mapsto \epsilon_j e_j\), \(\prod_j\epsilon_j=1\), consists of rotations in \(SO(U)\). For \(d\ge3\) its coordinate sign characters \(\epsilon\mapsto\epsilon_j\) are pairwise distinct. Averaging the conjugated element against the \(j\)-th sign character isolates \(e_j\wedge w_j\in\mathfrak h\). Choose \(j\) with \(w_j\ne0\). Brackets with \(\mathfrak{so}(U)\) give all \(e_i\wedge w_j\), so \(\mathfrak h\) contains the full \(\mathfrak{so}(U+\mathbb Rw_j)\). Repeating this strictly dimension-increasing step gives \(\mathfrak h=\mathfrak{so}(V)\).

It remains to consider the case in which every mixed pair obeys
\[
 |a|=|b|,\qquad \langle a,b\rangle=0 .
\tag{8}
\]
Projection of \(E\) onto its first coordinate is injective, since \(a=0\) in (8) implies \(b=0\). Let \(W_0\subseteq W\) be its image. Thus \(E=\{(a,J_0a):a\in W_0\}\) for a linear map \(J_0:W_0\to W\). The action of \(\operatorname{ad}A\) on pairs gives \(-J_0a\in W_0\) and \(J_0(-J_0a)=a\), so \(J_0(W_0)=W_0\) and \(J_0^2=-I\). The length identity in (8) makes \(J_0\) orthogonal. In particular it is a complex structure on \(W_0\).

Every block-diagonal element of \(\mathfrak h\) is of form \(\rho A+C\) with \(C\in\mathfrak{so}(W)\). Its bracket with \(u\wedge a+v\wedge J_0a\) has the mixed pair
\[
 (Ca-\rho J_0a,\ C J_0a+\rho a).
\tag{9}
\]
As this belongs to the graph of \(J_0\), the first coordinate implies \(Ca\in W_0\), and the equality of the second coordinate to its \(J_0\)-image implies \(CJ_0a=J_0Ca\). Thus all block-diagonal elements preserve \(W_0\) and commute with \(J_0\) on it. Mixed elements by construction preserve \(P+W_0\). Hence \(P+W_0\) is invariant under all of \(\mathfrak h\); it contains \(P\ne0\), so irreducibility forces \(W_0=W\).

Extend \(J_0\) to \(J\) on \(V=P\oplus W\) by \(Ju=v,Jv=-u\). Every mixed element \(u\wedge a+v\wedge Ja\) commutes with \(J\), as is seen by conjugation by \(J\) itself, and (9) shows the same for every block-diagonal element. Therefore \(\mathfrak h\subseteq\mathfrak u(V,J)\). Conversely, choose a complex orthonormal basis with first vector \(u\). The element \(A\) is the imaginary diagonal generator of that first coordinate. The mixed elements with \(a\) every remaining real basis vector and its \(J\)-image give respectively both skew-Hermitian off-diagonal generators connecting the first complex coordinate to each other one. Their commutators give the between-other-coordinate off-diagonal generators and all differences of imaginary diagonal generators. Together with \(A\) these span the entire \(\mathfrak u(V,J)\). Thus equality holds, completing the proof. \(\square\)

The argument uses only real orthogonal algebra, irreducibility and one rank-two element, and includes the exceptional-dimensional cases without assumptions on the commuting algebra or complex/quaternionic type of the representation.

## 3. Locally symmetric classification

Let \(\mathfrak{hol}\subseteq\mathfrak{so}(T_pM)\) be the restricted holonomy Lie algebra. The Ambrose–Singer theorem gives the inclusion
\[
 \operatorname{im}R_p\subseteq\mathfrak{hol}.
\tag{10}
\]
Indeed the endomorphism \(R_p(x\wedge y)\) is the curvature infinitesimal transformation at \(p\), up to the consistent wedge sign, and these elements span the image. In a locally symmetric manifold \(\nabla R=0\), so the holonomy acts preserving \(R_p\). The inclusion suffices for the following necessity; equality with holonomy in the symmetric case also follows directly from the same theorem and parallelness.

If \(R_p\in\mathcal C\) is nonzero, express it as in (1), discarding zero coefficients. Positivity gives
\[
 \ker R_p=\bigcap_{i:a_i>0}\alpha_i^\perp,\qquad
 \operatorname{im}R_p=\operatorname{span}\{\alpha_i:a_i>0\}.
\tag{11}
\]
Consequently \(\mathfrak{hol}\) contains at least one nonzero simple bivector, i.e. a rank-two skew endomorphism. This use of the cone is stronger than mere positive semidefiniteness of the curvature operator; a decomposition into squares of arbitrary bivectors would not give the conclusion. The same argument holds if \(-R_p\in\mathcal C\) is nonzero, since it has the same image.

Passing to the simply connected complete universal cover, use the de Rham decomposition into its Euclidean factor and irreducible Riemannian factors. If a curvature tensor satisfying (1) is restricted to an orthogonal factor \(U\subseteq V\), it still lies in the cone of that factor: restriction of a generator \((x\wedge y)\otimes(x\wedge y)\) is the square of the projection \((P_Ux)\wedge(P_Uy)\), which is simple or zero. The converse inclusion for products follows by extending each factor's simple squares by zero. These statements also hold for the negative cone.

For each nonflat irreducible factor, the holonomy is irreducible and (10)–(11) apply at every point with nonzero curvature. Lemma 2.1 gives exactly two possibilities:

* If it is \(\mathfrak{so}(d)\), where \(d\) is the factor's real dimension, its curvature tensor is invariant under the full connected rotation group. This group is transitive on unoriented two-planes; thus every sectional curvature at the point is the same. Sectional curvature determines the algebraic curvature tensor, and \(\nabla R=0\) makes the common value constant on the factor. The factor is therefore a real space form.
* If it is \(\mathfrak u(d/2,J)\), the restricted holonomy fixes an orthogonal complex structure. On the simply connected factor it extends by parallel transport to a parallel \(J\), so the factor is Kähler. The curvature tensor is invariant under the unitary group, which acts transitively on unit tangent vectors and hence on complex lines, giving constant holomorphic sectional curvature at the point. Parallelness again makes this constant across the factor. The standard polarization of Kähler algebraic curvature by its holomorphic sectional curvatures identifies the tensor with that of a complex space form; equivalently, use the classical classification of complete simply connected Kähler manifolds of constant holomorphic sectional curvature.

The sign of the cone is decisive: \(R\in\mathcal C\) has nonnegative sectional curvatures, so the nonflat real and complex space forms above have positive curvature and are round spheres and Fubini–Study projective spaces. For \(-R\in\mathcal C\) their nonzero curvatures are negative and the models are real and complex hyperbolic spaces. Flat irreducible one-dimensional factors are included in the Euclidean factor. This proves the necessary classification in Theorem A.

For sufficiency, constant positive sectional curvature is in the cone, since \(I\) is the sum of simple coordinate bivector squares. The positive Fubini–Study case is also in the cone. One direct way to see this, independent of the sharper computation in §4, is to average \((x\wedge Jx)\otimes(x\wedge Jx)\) over unit vectors \(x\) in the standard complex Euclidean tangent space. Every generator is simple and its associated skew operator commutes with \(J\), so the result is a nonzero unitary-invariant Kähler algebraic curvature tensor. Its holomorphic sectional curvature is strictly positive: evaluation on any fixed complex line is the integral of a nonnegative squared pairing and is positive on an open set of \(x\). Its invariance makes that value constant, so by the same Kähler polarization it is a positive multiple of the Fubini–Study tensor. In particular the Fubini–Study tensor lies in the closed cone. The noncompact complex-dual curvature tensor is its negative at the corresponding scale, giving the opposite sign assertion. Finally products and local isometric quotients preserve the relevant sign as noted above. This completes Theorem A.

For the additional Einstein statement used in Theorem C, recall the established Tachibana-type rigidity theorem that a compact Einstein manifold with nonnegative curvature operator is locally symmetric (see for example Petersen and Wink's discussion of Tachibana's theorem in their [*Tachibana-type theorems and special holonomy*](https://doi.org/10.1007/s10455-022-09837-1)). Since the cone (1) consists of nonnegative curvature operators, the locally symmetric conclusion of Theorem A then applies to Einstein metrics as well. We use this classical rigidity theorem as stated, not as a new Bochner argument.

## 4. Exact rank-one calculations: complex and quaternionic cases

Let \(\alpha=x\wedge y\) be a unit simple bivector. For the complex or quaternionic projective model of sectional range \([1,4]\), write \(t\) for its squared complex or quaternionic line angle:
\[
 \begin{split}
 \mathbb{CP}^q:\quad &t=\langle Jx,y\rangle^2,\\
 \mathbb{HP}^q:\quad &t=\sum_{\nu=1}^3\langle J_\nu x,y\rangle^2,
 \end{split}
 \qquad 0\le t\le1.
\tag{12}
\]
Here \(J\) is the usual parallel complex structure, and \(J_\nu\) are the local quaternionic right-multiplication structures. The classical rank-one symmetric curvature formula in both cases is \(K(x,y)=1+3t\); the holonomy algebras are respectively \(\mathfrak u(q)\) and \(\mathfrak{sp}(q)\oplus\mathfrak{sp}(1)\). These are the standard symmetric metric isotropy and curvature data, used at this stated scale (see for example Karcher's [*A geometric classification of positively curved symmetric spaces and the isoparametric construction of the Cayley plane*](https://archive.numdam.org/item/AST_1988__163-164__111_0.pdf), Astérisque 163–164 (1988), and the standard complex and quaternionic space-form formulas). In each row \(q\ge2\), so both extreme values of \(t\) occur.

We use the following practical invariant-tensor observation. The invariant algebraic curvature tensors for the full isotropy in each of these two cases form a space of dimension at most two, indeed their sectional quadratic value has form \(a+b t\). To verify this without a decomposition of every representation in \(\Lambda^2\), fix a unit vector \(x\). In the complex case, its isotropy stabilizer contains \(U(q-1)\), acting transitively on the unit sphere of the orthogonal complement of the complex line \(\mathbb C x\); it also contains the sign change on this complement. The quadratic form \(y\mapsto R(x,y,x,y)\) on \(x^\perp=\mathbb RJx\oplus(\mathbb Cx)^\perp\) has no cross term between these components and is a constant multiple of the Euclidean norm squared on each. In the quaternionic case the stabilizer contains \(\operatorname{Sp}(q-1)\) on the complementary quaternionic subspace, including its sign change, and the simultaneous left-right unit quaternion rotations fixing \(x\), acting transitively on the unit sphere of the three-dimensional imaginary part of \(\mathbb Hx\). Thus the same assertion holds on \(x^\perp=\operatorname{span}(J_1x,J_2x,J_3x)\oplus(\mathbb Hx)^\perp\). In both cases transitivity of the full isotropy on unit \(x\) makes the two coefficients independent of \(x\). Since sectional values determine the tensor, the dimension is at most two. It is exactly two, spanned by \(I\) and the given curvature tensor \(R\), because \(t\) is nonconstant and \(K=1+3t\).

For any isotropy-invariant self-adjoint operator, normalized averaging of \(\alpha\otimes\alpha\) over the full compact isotropy group produces a trace-one invariant algebraic tensor \(T_t\in\mathcal C\), and its trace on any invariant subspace \(E\) equals \(\|P_E\alpha\|^2\). This follows by Haar invariance, since the trace of the rank-one generator on \(E\) is exactly that squared projection. If an invariant curvature operator lies in the cone, its normalized trace on \(E\), obtained as a nonnegative average over such simple squares, must obey the same lower and upper limits as these projection masses. We now identify the endpoint tensors by such traces; the preceding dimension-two observation ensures that the total trace and one additional independent invariant trace suffice to determine the entire operator, not just its sectional bounds.

### 4.1. Complex projective space

Here \(V=\mathbb C^q\) as a real Euclidean space and \(D=\dim\Lambda^2V=q(2q-1)\). The orthogonal projection of \(\alpha\) onto \(\mathfrak u(q)\) is \(\frac12(\alpha+J\alpha J^{-1})\); its squared norm is
\[
 \|P_{\mathfrak u(q)}\alpha\|^2=\frac{1+t}{2}.
\]
Indeed \(\langle\alpha,J\alpha J^{-1}\rangle=t\) by the bivector pairing formula. The center \(\mathbb RJ\) has squared norm \(\|J\|^2_{\mathfrak{so}}=q\), and \(|\langle\alpha,J\rangle|^2=t\), whence
\[
 \|P_{\mathbb RJ}\alpha\|^2=\frac{t}{q},\qquad
 \|P_{\mathfrak{su}(q)}\alpha\|^2=\frac{1+t}{2}-\frac{t}{q}.
\tag{13}
\]
The operator \(R\) has image in \(\mathfrak u(q)\) by holonomy. It is self-adjoint, invariant under the isotropy, and therefore acts by scalars on the simple adjoint module \(\mathfrak{su}(q)\) and the central line, with zero on their common orthogonal complement. That these modules cannot mix follows from simplicity and the nontrivial adjoint action. Evaluating \(K=1+3t\) against (13) gives the two eigenvalues
\[
 R|_{\mathfrak{su}(q)}=2I,\qquad
 R|_{\mathbb RJ}=2(q+1)I .
\tag{14}
\]
Its trace is \(2(q^2-1)+2(q+1)=2q(q+1)\).

For a nonzero cone operator, its normalized central trace is in \([0,1/q]\) by (13). Also, total trace together with central trace determine an invariant algebraic curvature tensor: on the basis \(I,R\) of the invariant tensor space these linear functionals are independent, since their ratios \(1/D\) and \(1/q\) differ for \(q\ge2\).

The normalized \(R\) has central trace exactly \(1/q\), equal to that of \(T_1\). Thus \(R=(2q(q+1))T_1\in\mathcal C\). Since \(D-q^2=q(q-1)>0\), \(R\) has a nontrivial kernel, so \(R-aI\) cannot be positive semidefinite for any \(a>0\). This proves \(\underline c(R)=0\), with the explicit lower endpoint tensor \(R\).

In the other direction, \(bI-R\) cannot be positive semidefinite unless \(b\ge2(q+1)\), by (14). At \(b=2(q+1)\) its central trace is zero and its total trace is strictly positive. After division by total trace it agrees in both invariants with \(T_0\), so is exactly \(T_0\) by the preceding independence. It belongs to the cone. Adding further positive multiples of \(I\) preserves membership, proving \(\overline c(R)=2(q+1)\) and the claimed endpoint realization.

### 4.2. Quaternionic projective space

Now \(V=\mathbb H^q\) as a real Euclidean space and \(D=\dim\Lambda^2V=2q(4q-1)\). The holonomy summand \(\mathfrak{sp}(q)\) is the skew algebra commuting with the three quaternionic structures. Its orthogonal projection on skew operators is the average of conjugations by \(1,J_1,J_2,J_3\): the corresponding group of four conjugations is a finite group whose common fixed subspace is exactly that algebra. Against a simple \(\alpha\), its squared projection norm is therefore
\[
 \|P_{\mathfrak{sp}(q)}\alpha\|^2
 =\frac14\left(1+\sum_{\nu=1}^3
                 \langle\alpha,J_\nu\alpha J_\nu^{-1}\rangle\right)
 =\frac{1+t}{4}.
\]
As before each pairing in the sum equals \(\langle J_\nu x,y\rangle^2\). The \(\mathfrak{sp}(1)\) summand is spanned by the three pairwise orthogonal \(J_\nu\), each of squared norm \(2q\) in our skew inner product. It is orthogonal to \(\mathfrak{sp}(q)\), as follows also by the averaging projection just described. Thus
\[
 \|P_{\mathfrak{sp}(1)}\alpha\|^2=\frac{t}{2q}.
\tag{15}
\]
It follows in particular that the total projection mass on holonomy is bounded strictly below one for \(q\ge2\), which already shows no pure simple rotation in that holonomy.

By the same image and invariance argument, \(R\) acts as scalar on each of the simple adjoint modules \(\mathfrak{sp}(q)\) and \(\mathfrak{sp}(1)\), and vanishes on their orthogonal complement. These simple ideals are distinct for \(q\ge2\) and the actions of the two factors prevent any mixing. Evaluating \(K=1+3t\) against (15) and the previous projection formula gives
\[
 R|_{\mathfrak{sp}(q)}=4I,\qquad
 R|_{\mathfrak{sp}(1)}=4qI .
\tag{16}
\]
The dimensions are respectively \(q(2q+1)\) and \(3\). Consequently
\(\operatorname{tr}R=4q(2q+1)+12q=8q(q+2)\).

For every nonzero cone operator the normalized trace on \(\mathfrak{sp}(1)\) lies between zero and \(1/(2q)\) by (15). Again total trace and this trace determine an invariant algebraic curvature tensor, since they are independent on \(I,R\): the two trace fractions \(3/D\) and \(12q/(8q(q+2))\) are distinct for \(q\ge2\).

If \(R+sI\in\mathcal C\), positivity on the nontrivial holonomy complement first forces \(s\ge0\). The trace fraction bound then gives
\[
 \frac{3(4q+s)}{8q(q+2)+2q(4q-1)s}\le\frac1{2q}.
\tag{17}
\]
All denominators are positive. Multiplying them out gives
\(16q(q-1)\le8q(q-1)s\), hence \(s\ge2\). At \(s=2\) equality holds in (17); after trace normalization, \(R+2I\) has the same invariant traces as \(T_1\), and is therefore exactly \(T_1\) after normalization. In particular \(R+2I\in\mathcal C\). This proves \(\underline c(R)=-2\), with equality attained by the simple maximal-plane average.

Similarly for \(bI-R\) positivity on the \(\mathfrak{sp}(1)\) summand gives \(b\ge4q\). At \(b=4q\) that trace vanishes, and the total trace is positive because \(q\ge2\) and the operator is nonzero on the complement. Its normalized traces equal those of \(T_0\), proving membership at the threshold and thereby \(\overline c(R)=4q\). This also gives the minimal-plane average representation.

## 5. Cayley plane and products

For the Cayley plane the isotropy is \(\operatorname{Spin}(9)\) on its real sixteen-dimensional spin representation \(V\). The standard symmetric metric of sectional range \([1,4]\) has Jacobi eigenvalue four on a seven-dimensional subspace of \(x^\perp\) and eigenvalue one on its remaining eight dimensions. These classical data follow from the rank-one symmetric space structure; the explicit Cayley-plane isotropy and Jacobi calculation are given in Karcher's Astérisque paper cited above. In particular the metric is Einstein with Einstein constant
\[
 \operatorname{Ric}(x,x)=7\cdot4+8\cdot1=36
\]
for unit \(x\), so its curvature operator has trace half the scalar curvature, \(16\cdot36/2=288\).

We recall the tangent representation decomposition, with an elementary verification of precisely the needed complement irreducibility. Maurizio Parton and Paolo Piccinni, [*The even Clifford structure of the fourth Severi variety*, arXiv:1506.04624](https://arxiv.org/pdf/1506.04624), §2, equations (2.5)–(2.7), give the nine symmetric Clifford involutions \(I_1,\ldots,I_9\) on \(V=\mathbb R^{16}\), their invariant span, and the decomposition of two-forms into dimensions \(36\) and \(84\). Let \(E=\operatorname{span}\{I_j\}\) be this nine-dimensional vector representation of \(\operatorname{Spin}(9)\), with relations \(I_iI_j+I_jI_i=2\delta_{ij}I\). The products of two distinct generators, and the products of three distinct generators, are skew; there are respectively \(36\) and \(84\). These products are pairwise orthogonal in the trace inner product. To see this, the product of two different basis words, after cancellation and reordering, is up to sign a product of a nonempty subset of at most six distinct generators. Such a product has trace zero: if the number is even, conjugate by a generator in the subset, giving a sign minus; if the number is odd, conjugate by an unused generator, again giving a sign minus. Trace is preserved by conjugation, proving zero. Each word is orthogonal and nonzero. All \(120=\dim\mathfrak{so}(16)\) words therefore form an orthogonal basis.

Conjugation by \(\operatorname{Spin}(9)\) on \(E\) is the standard rotation action on \(\mathbb R^9\); alternating multiplication of words shows that these two subspaces of skew endomorphisms are the representations \(\Lambda^2\mathbb R^9\) and \(\Lambda^3\mathbb R^9\). The first is the actual holonomy Lie algebra \(\mathfrak h=\mathfrak{spin}(9)\); the second is its orthogonal complement. Both are irreducible and nonisomorphic real representations. For completeness, irreducibility of these exterior powers of the standard \(SO(9)\) module follows already from its subgroup of even sign changes and from orientation-preserving signed permutations: the coordinate \(r\)-wedge basis vectors have pairwise distinct characters of the even-sign group for \(r=2,3\) (two subsets give the same character only if they are equal or complementary, and the latter cannot happen for these sizes in dimension nine). Averaging projects onto each character line, and the signed permutations act transitively on those coordinate wedge lines. Any nontrivial invariant real subspace thus contains them all. This proves the required irreducibility without further representation assumptions.

It follows that every invariant self-adjoint operator on \(\Lambda^2V\) is scalar on the two indicated subspaces, and determined by its total trace and its trace on \(\mathfrak h\). The actual symmetric curvature operator has image in \(\mathfrak h\); it is thus \(R=\lambda P_{\mathfrak h}\). The previous trace \(288\), with \(\dim\mathfrak h=36\), gives \(\lambda=8\). Hence for every unit simple bivector
\[
 \|P_{\mathfrak h}\alpha\|^2
 =\frac{\langle R\alpha,\alpha\rangle}{8}
 =\frac{K(\alpha)}8\in[1/8,1/2],
\tag{18}
\]
with both endpoints attained by the extreme sectional planes.

For every nonzero invariant cone operator the normalized trace on \(\mathfrak h\) is in the same interval. Conversely, the Haar averages of the simple squares from the maximum and minimum sectional planes have the indicated two endpoint trace fractions and trace one, and both lie in the cone. As just proved, any invariant operator is uniquely fixed by these two traces.

If \(R+sI\) lies in the cone, its positivity on the complement gives \(s\ge0\). Its normalized holonomy trace must be at most \(1/2\):
\[
 \frac{36(8+s)}{288+120s}\le\frac12 .
\tag{19}
\]
This gives \(s\ge6\). At \(s=6\), equality holds and its normalized operator agrees with the simple maximal-plane average. Thus \(R+6I\in\mathcal C\) and \(\underline c(R)=-6\).

If \(bI-R\) lies in the cone, its positivity gives \(b\ge8\). Its normalized holonomy trace must be at least \(1/8\):
\[
 \frac{36(b-8)}{120b-288}\ge\frac18.
\tag{20}
\]
This gives \(168b\ge2016\), or \(b\ge12\). Equality at \(b=12\) makes the normalized tensor equal to the simple minimal-plane average, proving membership at the threshold and \(\overline c(R)=12\). This completes the exceptional row of (3).

The constant-curvature row and the negation rule following (2) prove (4). To see (5), restrict the operator on a product to each tangent factor. Restriction of simple squares remains simple or zero, giving the corresponding necessary factor inequalities. In addition, there are nonzero mixed two-planes in a genuine product and their curvature is zero, so positivity forces a lower endpoint to be at most zero and an upper endpoint at least zero. Conversely, the full identity splits as the sum of the factor identity operators and the identity on all the mixed bivector subspaces. The latter equals the sum of the squares of mixed simple coordinate bivectors using orthonormal bases in each factor. For any \(a\le0\) no larger than every factor's lower endpoint, \(R_{\rm prod}-aI\) is thus the sum of its factor cone tensors and the nonnegative mixed identity term \(-aI_{\rm mixed}\). This belongs to the full cone. The same reasoning with \(bI-R_{\rm prod}\) for \(b\ge0\) no smaller than the factor upper endpoints proves the other direction. Formula (5) follows. In a product with one-dimensional factors the internal statements are vacuous on their zero bivector spaces and the mixed argument is unchanged.

In terms of Petrunin's lower-curvature approximation problem, (3) gives exact *necessary curvature margins at the algebraic level*. For example, the standard quaternionic projective metric of sectional range \([1,4]\) cannot be a same-dimensional Lipschitz limit of \(\kappa\)-polyhedral metrics with Alexandrov lower curvature bound \(\kappa\) for any \(\kappa>-2\), and the Cayley plane has analogous threshold \(-6\), by Petrunin's Local Theorem 0.1. Their noncompact duals cannot be same-dimensional Lipschitz limits in the corresponding upper-curvature problem with bound \(\kappa<2\) or \(\kappa<6\), respectively, by his Theorem 3.1. The corresponding complex-projective and dual thresholds are zero. These values describe the exact Bianchi cone test, not global approximation sufficiency at equality. The strict-lower-margin local and additional tangent-bundle-conditioned global approximation theorems of Petrunin remain as stated in his paper and are not re-proved here. No analogous upgrade from Lipschitz to GH for upper-curvature polyhedral approximations is asserted.

## 6. From recent smoothing to the smooth GH obstruction

Let \(P_j\) be compact \(m\)-dimensional Euclidean polyhedral spaces without boundary, with Alexandrov curvature \(\ge0\), and suppose \(P_j\) GH converges to a smooth compact \(m\)-dimensional Riemannian manifold \(M\). We show that \(\operatorname{Rm}_M\) lies in (1). This step uses both the recent smoothing theorem and the established tensor-cone GH closure theorem with their hypotheses explicitly.

By Bamler–Cabezas-Rivas Theorem 1.1, for each \(j\) choose a compact smooth Riemannian orbifold \(Q_j\), of dimension \(m\), with geometrically nonnegative curvature and GH distance at most \(1/j\) from \(P_j\). The same-dimensional compact orbifold and its approximating time slices are explicit in their Theorem 1.3; we can choose one sufficiently small positive time of that flow for each fixed \(j\). Thus \(Q_j\to M\) in GH by the triangle inequality. The sectional curvature of their orbifold charts is nonnegative, since the cone implies the curvature operator is positive semidefinite. As metric length spaces they are Alexandrov spaces of curvature \(\ge0\): the local quotient charts have that lower bound and the compact complete global length metrics inherit it by Alexandrov globalization. All have dimension \(m\), and the limit has dimension \(m\), so there is no collapse.

Lebedeva–Petrunin Corollary 1.4 is stated for complete smooth Riemannian manifolds, not orbifolds. We now justify their direct application. In an effective Riemannian orbifold, a point \(q\) with nontrivial finite isotropy group \(G_q\) has \(m\)-dimensional Euclidean-normalized Hausdorff density \(1/|G_q|\), at most \(1/2\). Indeed its metric tangent cone is the Euclidean linear quotient \(T_qQ/G_q\), and the volume of this finite quotient is the Euclidean volume divided by the group order (almost every point has trivial stabilizer); the smooth local quotient metric has the same leading density. We may use the effective reduction of any orbifold without changing its metric. The Bishop–Gromov monotonicity for nonnegative-curvature Alexandrov spaces therefore gives
\[
 \mathcal H^m(B_{Q_j}(q,r))
 \le \tfrac12\omega_m r^m
 \quad\text{at every such singular point and every }r>0 .
\tag{21}
\]
Here the right side uses the unit Euclidean \(m\)-ball volume \(\omega_m\). Equivalently apply local volume density and the usual nonnegative Ricci Bishop–Gromov comparison for orbifolds; the Alexandrov version avoids choices of a Riemannian chart across singularities.

If infinitely many of the \(Q_j\) had effective singular points, take one \(q_j\) in each and pass to a subsequence converging to some \(q\in M\) through the GH identifications. The smooth compact target has a small radius \(r_0>0\) such that every ball \(B_M(q,r)\) with \(0<r<r_0\) has volume greater than \(3\omega_m r^m/4\), by smooth metric normal coordinates (uniformity follows from compactness, although a radius at this specific \(q\) suffices). Choose a fixed such radius \(r\) for which the boundary of the target ball has zero \(m\)-volume, for instance below its injectivity radius. Noncollapsed volume convergence for Alexandrov spaces with a common lower curvature bound gives
\[
 \mathcal H^m(B_{Q_j}(q_j,r))\longrightarrow
   \operatorname{Vol}_M(B_M(q,r)).
\tag{22}
\]
This is the standard Hausdorff measure convergence theorem of Burago–Gromov–Perelman in the same-dimensional Alexandrov setting; ball convergence at a radius with zero boundary measure follows also by inclusions of balls of radii \(r\pm o(1)\) under the GH approximations. The limit in (22) exceeds \(3\omega_m r^m/4\), contradicting (21). Hence for all sufficiently large \(j\), the effective orbifolds \(Q_j\) have trivial isotropy everywhere and are ordinary smooth Riemannian manifolds. They are compact and complete.

Now \(\mathcal C(\mathbb R^m)\) is a closed convex rotation-invariant subset of algebraic curvature tensors, all of whose sectional curvatures are at least zero and thus at least \(-1\). These are exactly the hypotheses of Lebedeva–Petrunin Corollary 1.4: under same-dimensional GH convergence of complete Riemannian manifolds to a smooth manifold, any such tensor class is retained at every point of the smooth limit. Applying that corollary to the \(Q_j\) proves \(R_M\in\mathcal C\), completing Theorem C.

In the locally symmetric case, if \(M\) does not have the universal-cover decomposition of Theorem A, it therefore cannot be the limit of such a sequence of polyhedra. Equivalently the infimum of the GH distances from \(M\) to this class of compact same-dimensional Euclidean nonnegatively curved polyhedral spaces without boundary is strictly positive: an infimum zero would itself supply a forbidden sequence. In particular all nonconstant quaternionic projective spaces, the Cayley plane, and every compact irreducible higher-rank symmetric metric are excluded, as are products containing any excluded symmetric factor. In the Einstein case locally symmetric rigidity gives the same conclusion for every Einstein target not possessing the stated product universal-cover metric. This separation is qualitative for each fixed target; we make no explicit numerical GH lower bound or dimension-independent separation claim here.

## 7. Prior boundaries and remaining questions

Petrunin's 2003/2022 work defines and studies the cosectional cone, its dual sectional cone, its role in local Lipschitz approximation, and global approximation under additional tangent bundle hypotheses. Böhm and Wilking, *Manifolds with positive curvature operators are space forms*, Ann. of Math. 167 (2008), remark following Proposition 3.2, explicitly discuss the cone of sums of rank-one nonnegative algebraic curvature operators and its preservation under the Ricci-flow ODE. All these fundamental geometric inputs are credited. The ordinary compact symmetric space classification, the usual holonomy algebras, the Jacobi spectra, and the Clifford representations used above are likewise classical, not new calculations claimed independently of these sources. The additional Lie algebra argument in §2 is an elementary rank-two criterion, avoiding a case-by-case holonomy or symmetric-space list.

The 2024 Lebedeva–Petrunin theorem establishes smooth-limit cone closure for manifolds; the 2026 Bamler–Cabezas-Rivas result supplies an orbifold Ricci-flow smoothing of nonnegatively curved Euclidean polyhedra. The GH obstruction is their consequence together with the eventual exclusion of effective orbifold singularities in a smooth noncollapsed limit. It uses the cited 2026 smoothing theorem as stated, with no claim to a separate proof or stronger singular regularity. No analytic passage from upper-curvature polyhedral approximations under mere GH convergence is claimed. Neither this obstruction nor the algebraic positivity of Fubini–Study answers Petrunin's question of constructing its polyhedral approximations.

Direct current searches for cosectional curvature of symmetric spaces, rank-two holonomy and simple bivectors, rank-one signed thresholds in the geometric curvature cone, and smooth GH polyhedral obstructions located the cited antecedents but no exact general classification (Theorem A) or quantitative table (3). The strongest scope is the exact identification of the irreducible locally symmetric models satisfying either sign of the cone, the quantitative signed endpoints for all rank-one projective models, and the obstructed class of smooth same-dimensional limits. No priority is asserted for the underlying symmetric geometry, holonomy theorem, curvature-measure convergence, orbifold smoothing or prior Lipschitz cone necessity.

