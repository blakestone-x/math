# Kähler cosectional curvature is bosonic separability: exact completely positive matrix sections and computational obstructions

Blake Stone — January 1, 2027

## 1. Main results and exact antecedents

Use the curvature sign in which the unit sphere has operator \(I\) on \(\Lambda^2 V\) for a real Euclidean space \(V\). Identify a bivector with the skew endomorphism
\[
 (x\wedge y)v=\langle x,v\rangle y-\langle y,v\rangle x,
 \qquad
 \langle A,B\rangle=\tfrac12\operatorname{tr}_{\mathbb R}(A^{\mathsf T}B).
\]
Let \(\mathcal A(V)\) denote the real vector space of self-adjoint algebraic curvature operators, i.e. those satisfying the first Bianchi identity, and set
\[
 \begin{split}
 \mathcal C(V)&=\operatorname{cone}\{\alpha\otimes\alpha:
            \alpha\text{ a unit simple real bivector}\},\\
 \mathcal S(V)&=\{R\in\mathcal A(V):
            \langle R\alpha,\alpha\rangle\ge0
            \text{ for every unit simple }\alpha\}.
 \end{split}
\tag{1}
\]
These are dual closed convex cones under the operator Hilbert–Schmidt pairing within the algebraic curvature space. In particular \(\mathcal C\) is geometrically nonnegative curvature, or Petrunin's nonnegative cosectional curvature; it is contained in the cone of nonnegative curvature operators. Each generator has trace one and corresponds to a curvature tensor of \(S^2\times\mathbb R^{\dim V-2}\), so compactness of the generating family also proves closedness of \(\mathcal C\).

Fix \(V=\mathbb C^q\) considered as a real orthogonal space with its usual complex structure \(J\). Let \(\mathcal K_q\) denote the linear subspace of algebraic Kähler curvature operators, equivalently those with image in the skew algebra \(\mathfrak u(q)\). This last equivalence follows from curvature pair symmetry and the Kähler \(J\)-invariance in each pair; it is used explicitly below. A nonnegative curvature operator in \(\mathcal K_q\) is necessarily zero on \(\mathfrak u(q)^\perp\); “strictly positive on \(\mathfrak u(q)\)” always means within this nonzero holonomy subspace, not on every real bivector.

**Theorem A (exact quantum-geometric isomorphism).** There is a real linear isometric isomorphism, in the natural Hilbert–Schmidt norms,
\[
 \mathcal L:\operatorname{Herm}(\operatorname{Sym}^2\mathbb C^q)
       \longrightarrow \mathcal K_q ,
\tag{2}
\]
such that
\[
 \begin{split}
 \mathcal L(\rho)\in\mathcal C(\mathbb R^{2q})
 &\iff
 \rho\in\operatorname{cone}\{|z\otimes z\rangle\langle z\otimes z|:
                                    z\in\mathbb C^q\},\\
 \mathcal L(\rho)\succeq0
 &\iff \rho^\Gamma\succeq0 .
 \end{split}
\tag{3}
\]
Here \(\rho\) is extended by zero to \(\mathbb C^q\otimes\mathbb C^q\), \(\Gamma\) denotes partial transpose in its second factor in the fixed orthonormal basis, and the second positivity is as a complex Hermitian matrix. The first cone is exactly the ordinary bipartite separable cone restricted to operators supported on the symmetric (two-boson) subspace. No assumption that \(\rho\) itself is positive is made in the second equivalence.

In complex dimensions \(q\le2\), a nonnegative Kähler curvature operator is cosectionally nonnegative. For every \(q\ge3\) there exist explicit rational algebraic Kähler operators that are strictly positive on \(\mathfrak u(q)\) yet are not cosectionally nonnegative, even invariant under the real orthogonal group \(O(q)\subset U(q)\). Thus the first dimension of this discrepancy within Kähler operators is \(q=3\). Additionally, the full Kähler cosectional cone is not a spectrahedral shadow for \(q\ge4\). We do not assert the sharp spectrahedral-shadow threshold for the full Kähler cone in complex dimension three.

**Theorem B (exact matrix cone section).** For every real symmetric \(q\times q\) matrix \(B\), define the torus-invariant Kähler curvature tensor \(R_B\) by the holomorphic sectional polynomial
\[
 H_B(z):=\langle R_B\,(z\wedge Jz),z\wedge Jz\rangle
 =\sum_i B_{ii}|z_i|^4+4\sum_{i<j} B_{ij}|z_i|^2|z_j|^2 .
\tag{4}
\]
This is a rational linear isomorphism of \(\operatorname{Sym}_q(\mathbb R)\) onto the subspace of coordinate-torus-invariant Kähler curvature operators. If
\[
 \operatorname{CP}_q=\operatorname{cone}\{pp^{\mathsf T}:p_i\ge0\},\quad
 \operatorname{DNN}_q=\{B\succeq0:B_{ij}\ge0\text{ for all }i,j\},
\]
then
\[
 \boxed{ R_B\in\mathcal C\iff B\in\operatorname{CP}_q,\qquad
 R_B\succeq0\iff B\in\operatorname{DNN}_q.}
\tag{5}
\]
More precisely, the restriction to \(\mathfrak u(q)\), identified isometrically with Hermitian matrices, splits as the block \(B\) on real diagonal matrices, and scalar \(B_{ij}\) on the two-dimensional real off-diagonal Hermitian space for each \(i<j\). The operator is zero on the remaining skew subspace. In particular it is strictly positive on \(\mathfrak u(q)\) if and only if \(B\) is positive definite and every \(B_{ij}\) for \(i<j\) is strictly positive.

On this particular torus-invariant Kähler subspace there is an exact representation phase:
* for \(q\le4\) the cosectional cone equals the nonnegative curvature-operator cone on that subspace and is a spectrahedron;
* for \(q\ge5\) the cosectional cone is strictly smaller and is **not even a spectrahedral shadow**.
There are explicit rational examples satisfying strict curvature-operator positivity on the Kähler support in every \(q\ge5\), given in §4.

**Theorem C (computational hardness).** For rational algebraic curvature tensors in varying dimension:
1. Exact membership in the cosectional cone is NP-hard under polynomial-time Turing reductions even for coordinate-torus-invariant Kähler inputs whose curvature operator is already nonnegative. This follows from the exact isomorphism (5), the established completely positive matrix membership hardness, and polynomial-time checking of the doubly nonnegative condition.
2. Weak membership in the full cosectional cone is NP-hard under polynomial-time Turing reductions, even when every oracle-query tensor is torus-invariant and has **strictly positive real curvature operator**. This additional statement crosses the Kähler-face boundary by a quantitatively controlled positive multiple of the ambient identity; the queries need not remain Kähler. We give an explicit polynomially controlled distance transfer and the identity's inverse-polynomial interior radius. Strong (exact) membership on these positive-curvature-operator queries is consequently hard as well.
3. Deciding nonnegative sectional curvature of rational algebraic curvature tensors is coNP-hard under a many-one reduction, even under a promise separating the strictly positive and negative cases by inverse-polynomial normalized curvature gaps. The tensors can be taken invariant under the same coordinate torus. Computing or certifying a given lower sectional curvature bound remains hard after shifting the input tensor to have positive curvature operator. This is not merely hardness of a general quadratic objective on the Grassmannian: our objectives satisfy algebraic curvature pair symmetry and Bianchi exactly.

**Prior credit.** Petrunin's cosectional cone, its dual sectional cone, and the dimensions in which the full geometric cone equals the full nonnegative curvature-operator cone are classical (see [arXiv:2207.07559v1](https://arxiv.org/pdf/2207.07559v1), §1.E; also Böhm–Wilking, *Manifolds with positive curvature operators are space forms*, Ann. Math. 167 (2008), remark after Proposition 3.2). Our §2 simply identifies the Kähler part of that cone with an established quantum object. Jordi Tura and collaborators, *Separability of diagonal symmetric states: a quadratic conic optimization problem*, [arXiv:1706.09423](https://arxiv.org/abs/1706.09423), Quantum 2 (2018), 45, DOI [10.22331/q-2018-01-12-45](https://doi.org/10.22331/q-2018-01-12-45), proved the completely positive matrix equivalence and doubly nonnegative/PPT criterion **for diagonal symmetric quantum states**, including the threshold \(q\le4\). Theorem B gives their precise geometric transport to the invariant Kähler curvature cone; it is not a claim to the first quantum completely-positive correspondence. Peter Dickinson and Luuk Gijben, *On the computational complexity of membership problems for the completely positive cone and its dual*, Comput. Optim. Appl. 57 (2014), 403–415 ([primary manuscript](https://optimization-online.org/wp-content/uploads/2011/05/3041.pdf)), give exact and weak completely-positive cone membership hardness. Manuel Bodirsky, Mario Kummer and Andreas Thom, *Spectrahedral shadows and completely positive maps on real closed fields*, [arXiv:2206.06312](https://arxiv.org/abs/2206.06312), JEMS 28 (2026), 2233–2259, DOI [10.4171/JEMS/1509](https://doi.org/10.4171/JEMS/1509), prove the copositive cone is not a spectrahedral shadow for matrix order at least five. The CP statement follows by duality, as observed in that literature. Claus Scheiderer's *Spectrahedral shadows*, [arXiv:1612.07048](https://arxiv.org/abs/1612.07048), Corollary 4.25, supplies the real quartic moment cone obstruction used for the full Kähler cone in Theorem A.

Renato Bettiol, Mario Kummer and Ricardo Mendes, *Convex Algebraic Geometry of Curvature Operators*, [arXiv:1908.03713](https://arxiv.org/pdf/1908.03713), Theorem A, already prove the full nonnegative sectional-curvature cone is not a spectrahedral shadow in real dimensions at least five, and provide corresponding semidefinite approximation hierarchies. Their full-cone obstruction and the equivalent dual obstruction are explicitly prior, as is the general curvature–Grassmannian polynomial identification in that paper. We do not reassert those full-dimensional SDP results as new. The additional statements here are the exact quantum-geometric cone isomorphism, explicit matrix sections, the sharp invariant-subspace phase, and rational complexity reductions respecting the actual algebraic curvature constraints. The established *Grassmannian Optimization Is NP-Hard* (SIAM J. Optim., DOI [10.1137/24M1672596](https://doi.org/10.1137/24M1672596)) result for general quadratic Grassmann objectives also does not need to be re-proved; we construct the more specific Bianchi-compatible reduction directly.

## 2. The Kähler–bosonic correspondence

Identify the real vector space \(H_q=\operatorname{Herm}(\mathbb C^q)\) of Hermitian matrices with the skew algebra \(\mathfrak u(q)\) through \(H\mapsto JH=iH\) on the realification. This is an isometry: the real skew Hilbert–Schmidt product of \(JH,JK\) is \(\frac12\operatorname{tr}_{\mathbb R}(HK)=\operatorname{tr}_{\mathbb C}(HK)\), since \(H,K\) are Hermitian. Under this map the Hermitian rank-one operator \(zz^\dagger\) corresponds precisely to the (not necessarily unit) simple bivector
\[
 \alpha_z=z\wedge Jz.
\tag{6}
\]
Indeed \(Jzz^\dagger\) acts as the prescribed rotation of magnitude \(|z|^2\) on the real plane spanned by \(z,Jz\), and is zero on its orthogonal complement. For zero \(z\) both sides vanish.

The complexification of the real Hilbert space \(H_q\) is the full complex matrix space with its complex Hilbert–Schmidt metric. Identify the latter with \(\mathbb C^q\otimes\mathbb C^q\) by vectorization
\[
 \operatorname{vec}(H)=\sum_{ij}H_{ij}e_i\otimes e_j .
\]
In particular \(\operatorname{vec}(zz^\dagger)=z\otimes\bar z\). For the bosonic pure symmetric projector, allowing unnormalized \(z\),
\[
 (|z\otimes z\rangle\langle z\otimes z|)^\Gamma
       =|z\otimes\bar z\rangle\langle z\otimes\bar z|.
\tag{7}
\]
The right side, transported back to the real Hermitian matrix space and then to \(\mathfrak u(q)\), is exactly the operator \(\alpha_z\otimes\alpha_z\), extended by zero on \(\mathfrak u(q)^\perp\). Thus it is an algebraic Kähler curvature operator: a simple real bivector square satisfies Bianchi and its image consists of a \(J\)-commuting skew operator.

The operators \(|z\otimes z\rangle\langle z\otimes z|\), \(z\in\mathbb C^q\), span the entire **real** vector space \(\operatorname{Herm}(\operatorname{Sym}^2\mathbb C^q)\). Indeed, if a Hermitian operator has zero Hilbert–Schmidt pairing with all of them, then its polynomial \(\langle z\otimes z,H(z\otimes z)\rangle\) is identically zero. Its coefficients are those of a Hermitian form on the symmetric square, expressed in the distinct monomials \(z^\alpha\bar z^\beta\) of bidegrees \((2,2)\); these are linearly independent as functions of the real and imaginary parts (the complex linear coordinate change between them is invertible). Hence all its coefficients vanish. This proves the span assertion.

Extend (7) linearly over this span. Partial transpose is linear, isometric for the real Hilbert–Schmidt norm, and invertible on the full Hermitian matrix space. Each image preserves the real Hermitian space \(H_q\) and is the complexification of the relevant real symmetric operator there, as follows first on the generators and then by real linearity. Therefore the construction gives an injective linear isometry \(\mathcal L\) into \(\mathcal K_q\). To see it is onto, the Kähler symmetries identify an algebraic Kähler curvature tensor with its Hermitian coefficient form in the symmetric complex pairs, or equivalently make its holomorphic sectional polynomial of bidegree \((2,2)\) determine the entire tensor by polarization. This follows either from the usual symmetry \(R_{i\bar j k\bar l}=R_{k\bar j i\bar l}=R_{i\bar l k\bar j}\) and the reality identity, or directly by complexifying the Kähler pair invariances and applying Bianchi. Its coefficients lie in a real vector space of dimension at most \(\bigl(q(q+1)/2\bigr)^2\), which is precisely the dimension of the injective domain just constructed. Thus equality holds and \(\mathcal L\) is onto. For every \(\rho\) in its domain,
\[
 \langle\mathcal L(\rho)\alpha_z,\alpha_z\rangle
       =\langle z\otimes z,\rho(z\otimes z)\rangle .
\tag{8}
\]
It suffices to check (8) on the spanning projectors: indeed \(\langle \alpha_w,\alpha_z\rangle=|\langle w,z\rangle_{\mathbb C}|^2\), so the square is \(|\langle w,z\rangle_{\mathbb C}|^4\) on both sides. In particular our identification is compatible with the exact holomorphic sectional normalization, with no unspecified scale.

The second statement of (3) follows immediately: nonnegativity on the real Hermitian space is equivalent to nonnegativity of its complexification, and the omitted skew complement has zero operator. To prove the first statement, its forward direction requires checking that a decomposition in the *full* geometric cone cannot use arbitrary noncomplex planes with cancelling contributions. If \(R\in\mathcal K_q\cap\mathcal C\), then
\[
 R=\sum_\ell a_\ell \beta_\ell\otimes\beta_\ell,\qquad a_\ell>0,
\]
where \(\beta_\ell\) are unit simple real bivectors. The image of this positive sum is exactly their linear span (its kernel is the common orthogonal complement). Thus every \(\beta_\ell\in\mathfrak u(q)\). A nonzero simple skew endomorphism commutes with \(J\) precisely when its two-dimensional image plane is \(J\)-invariant: necessity follows because \(J\) preserves its image, and sufficiency because a rotation of a real two-plane commutes with its orthogonal complex structure. Hence \(\beta_\ell=\pm(z_\ell\wedge Jz_\ell)\) with each \(z_\ell\) unit. The sign has no effect on its square. Applying the inverse of (7) gives exactly the bosonic positive cone in (3). Conversely every positive sum of symmetric product projectors maps by (7) to a positive sum of simple squares lying in the geometric cone. This proves (3).

Finally the first cone in (3) is precisely the separable positive cone on the symmetric subspace. One direction is automatic. For the other, if a separable positive operator supported on that subspace is a positive sum of arbitrary product projectors, each individual product vector belongs to its support (the image of a positive sum is the sum of the images). But a nonzero product \(x\otimes y\) lies in the symmetric subspace exactly if \(x,y\) are proportional, since \(x\otimes y=y\otimes x\). Each summand is then a scalar multiple of one in (3). Thus no alternative decompositions of nonsymmetric products enlarge the cone. This explains the exact, not just analogical, identification with bosonic separability.

### 2.1. Smallest Kähler discrepancy dimension

When \(q\le2\), the real dimension is at most four, and the classical equality between the full nonnegative curvature-operator cone and the full geometric cone in these dimensions implies equality on the Kähler subspace (Petrunin §1.E). For every \(q\ge3\), let
\(\Omega=\sum_{i=1}^q e_i\otimes e_i\),
\(F\) denote tensor swap, and \(P_{\rm sym}=(I+F)/2\). The vector \(\Omega/\sqrt q\) is unit symmetric. Set
\[
 \lambda=\frac{q+2}{4},\qquad
 \rho=P_{\rm sym}-\lambda\,|\Omega/\sqrt q\rangle
                                 \langle\Omega/\sqrt q| .
\tag{9}
\]
Its coefficients in the tensor-product basis are rational, and it is an operator on the symmetric subspace extended by zero on the antisymmetric subspace. It has the strictly negative eigenvalue \(1-\lambda<0\) in the \(\Omega\)-direction. Thus it is not even positive semidefinite and cannot be in the bosonic separable cone. On the other hand
\[
 \rho^\Gamma=\frac12(I+|\Omega\rangle\langle\Omega|)
                       -\frac{\lambda}{q}F ,
\tag{10}
\]
since partial transpose interchanges \(F\) and \(|\Omega\rangle\langle\Omega|\). Its least eigenvalue is \(1/2-\lambda/q>0\): the antisymmetric eigenvalue is \(1/2+\lambda/q\), the symmetric subspace orthogonal to \(\Omega\) has eigenvalue \(1/2-\lambda/q\), and the \(\Omega\) eigenvalue is \((q+1)/2-\lambda/q\). These inequalities are strict for every \(q>2\), since \(1<\lambda<q/2\). By (3) the rational curvature operator \(\mathcal L(\rho)\) is strictly positive on \(\mathfrak u(q)\) and not cosectionally nonnegative. It is even invariant under the standard \(O(q)\subset U(q)\): real orthogonal \(U\) preserves \(\Omega\) under \(U\otimes U\), and the mapping is equivariant on the defining projectors and hence on their span. This proves the precise dimension threshold asserted in Theorem A. Notice that (9) is an indefinite Hermitian operator, not a quantum density state. Its use establishes the geometric curvature cone distinction directly and does not claim a new PPT-entangled density matrix.

### 2.2. No semidefinite representation in the full Kähler cone for \(q\ge4\)

Let
\[
 \mathcal M_{q,4}=\operatorname{cone}\{x^{\otimes4}:x\in\mathbb R^q\}
      \subseteq\operatorname{Sym}^4\mathbb R^q .
\]
It is the closed real quartic moment cone: closedness follows from compactness of unit generators and their contraction against the positive polynomial \(|x|^4\), which equals one on unit \(x\). Its dual is the cone of globally nonnegative real homogeneous quartics. Scheiderer's *Spectrahedral shadows*, Corollary 4.25, proves that this latter cone is not a spectrahedral shadow whenever it differs from the sum-of-squares cone, which by Hilbert's theorem happens for real dimension \(q\ge4\). Duality for closed convex cones preserves the property of being a spectrahedral shadow, so \(\mathcal M_{q,4}\) is not a spectrahedral shadow in that range either.

There is a real linear surjection from the bosonic separable cone onto \(\mathcal M_{q,4}\). For a Hermitian operator \(\rho\) on the symmetric square, view its coefficients as a four-index array with the two unbarred and two barred indices, take the real part, and fully symmetrize over the four indices; denote this real linear map by \(L_4\). On a generator \(\rho_z\) this produces \(\operatorname{sym}\operatorname{Re}(z\otimes z\otimes\bar z\otimes\bar z)\). In fact
\[
 \frac1{2\pi}\int_0^{2\pi}
       \bigl(\operatorname{Re}(e^{i\theta}z)\bigr)^{\otimes4}\,d\theta
      =\frac38\,L_4(\rho_z).
\tag{11}
\]
To verify the factor, expand the fourth tensor power of \((e^{i\theta}z+e^{-i\theta}\bar z)/2\). Integration kills every term except the six choices with two copies of each, yielding \(6/16=3/8\) times the fully symmetrized product. In particular \(L_4(\rho_z)\in\mathcal M_{q,4}\), by positive integration and closedness. For real \(z=x\), \(L_4(\rho_x)=x^{\otimes4}\). Thus the image of the bosonic separable cone under \(L_4\) equals the full real quartic moment cone. Spectrahedral shadows are closed under linear images, so (11) and Scheiderer's theorem prove the claimed nonrepresentability for the bosonic cone and hence, via (2), for the full Kähler cosectional cone for \(q\ge4\). This argument deliberately leaves open the full-Kähler complex dimension \(q=3\); the conventional full real curvature-cone obstruction in dimension six does not automatically apply to this restricted Kähler cone.

## 3. The torus-invariant subspace and the exact CP section

In the bosonic space use the orthonormal Dicke basis
\[
 d_{ii}=e_i\otimes e_i,\qquad
 d_{ij}=\frac{e_i\otimes e_j+e_j\otimes e_i}{\sqrt2}\quad(i<j).
\]
The coordinate torus \(U(1)^q\) acts by the distinct characters \(e^{i(\theta_i+\theta_j)}\) in this basis. Thus the Hermitian operators invariant under its action are exactly those diagonal in this basis. For a real symmetric matrix \(B\), define the associated Hermitian operator
\[
 \rho_B=\sum_i B_{ii}|d_{ii}\rangle\langle d_{ii}|
               +2\sum_{i<j}B_{ij}|d_{ij}\rangle\langle d_{ij}|.
\tag{12}
\]
Projector coefficients are rational when \(B\) is rational, since the factors of two cancel the squared normalization of the off-diagonal Dicke vectors. Equivariance of (2) under \(U(q)\), seen on its spanning generators, and the distinct torus characters show that \(R_B=\mathcal L(\rho_B)\) is the full torus-invariant Kähler subspace, with \(B\mapsto R_B\) a real linear isomorphism rational in real standard coordinates. Applying (8) to (12) immediately gives (4), since the \(ij\) Dicke coordinate of \(z\otimes z\) is \(\sqrt2 z_i z_j\).

For \(p_i=|z_i|^2\), averaging \(\rho_z=|z\otimes z\rangle\langle z\otimes z|\) over the coordinate torus annihilates exactly its off-diagonal Dicke coefficients, and leaves its diagonal ones. From (12) the result is precisely \(\rho_{pp^{\mathsf T}}\). Conversely any \(p\ge0\) is \((|z_i|^2)_i\) for \(z_i=\sqrt{p_i}\). Therefore the intersection of the bosonic separable cone with this invariant subspace is exactly the image under (12) of \(\operatorname{CP}_q\): a separable invariant tensor can be decomposed into symmetric projectors and then torus averaged, and every CP decomposition conversely supplies such a positive averaged decomposition. The first equivalence in (5) follows from (3). This is the geometric form of the exact diagonal symmetric state correspondence of Tura et al., credited above.

To compute the curvature operator itself, let \(H=(h_{ij})\in H_q\). Under the isometry to skew matrices, the pairing with \(\alpha_z\) is \(z^\dagger H z\). For the torus average of its square, the diagonal and off-diagonal contributions decouple, yielding
\[
 \int_{U(1)^q}
       (z_\theta^\dagger H z_\theta)^2\,d\theta
   = \left(\sum_i p_i h_{ii}\right)^2+
                     2\sum_{i<j}p_i p_j |h_{ij}|^2 .
\]
One can verify this by expanding: the diagonal part is independent of phases, each \(ij\) term of the real off-diagonal part has mean zero and squared mean \(2p_i p_j|h_{ij}|^2\), and every mixed pair of distinct off-diagonal terms averages to zero by its nontrivial character. The equality on all symmetric matrices \(B\) follows by real linearity from the matrices \(pp^{\mathsf T}\), \(p\ge0\), which span \(\operatorname{Sym}_q(\mathbb R)\) (use \(p=e_i\) and \(p=e_i+e_j\)). We obtain the exact quadratic form
\[
 \langle R_B(JH),JH\rangle
  =\sum_{ij}B_{ij}h_{ii}h_{jj}
      +2\sum_{i<j}B_{ij}|h_{ij}|^2 .
\tag{13}
\]
The Hilbert–Schmidt norm squared of \(H\) is \(\sum_i h_{ii}^2+2\sum_{i<j}|h_{ij}|^2\). Thus (13) proves the stated diagonal block \(B\) and off-diagonal real two-dimensional eigenvalues \(B_{ij}\), along with vanishing on \(\mathfrak u(q)^\perp\). This proves every curvature-operator statement in Theorem B. In particular
\[
 \operatorname{tr}R_B=\mathbf 1^{\mathsf T}B\mathbf1,\qquad
 \|R_B\|_{\rm HS}^2=\|B\|_F^2+2\sum_{i<j}B_{ij}^2,
 \quad
 \|B\|_F\le\|R_B\|_{\rm HS}\le\sqrt2\|B\|_F.
\tag{14}
\]
These exact norm relations will be useful for computational claims.

## 4. The sharp torus-invariant phase and elementary strict examples

The classical completely positive matrix theorem states \(\operatorname{CP}_q=\operatorname{DNN}_q\) for \(q\le4\), with strict containment beyond. This yields the equality and explicit spectrahedral description in Theorem B for \(q\le4\), transported through the rational linear isomorphism (12)–(13): the description is one PSD matrix block \(B\) and entrywise nonnegative linear inequalities. It also makes clear why the phase transition in this subspace is different from the full Kähler discrepancy starting already at complex dimension three.

For \(q\ge5\), Bodirsky–Kummer–Thom's result on the copositive cone and closed cone duality prove that \(\operatorname{CP}_q\) is not a spectrahedral shadow. Since (12)–(13) give a linear isomorphism, the torus-invariant Kähler cosectional cone is not a spectrahedral shadow either. This gives a sharp phase for this particular invariant subspace even though the full real curvature cone problem had the earlier distinct dimension threshold of Bettiol–Kummer–Mendes.

Here is an explicit rational strict example, with no numerical certification needed. Let \(A_5\) be the adjacency matrix of the five-cycle, and take
\[
 B_0=\tfrac74 I_5 + A_5 .
\tag{15}
\]
Its eigenvalues are \(7/4+2\cos(2\pi j/5)\), all strictly positive because the least one is \(7/4-(1+\sqrt5)/2>0\). Thus \(B_0\) is doubly nonnegative. If it had a completely positive decomposition, its zero nonedge entries would force the support of each nonnegative factor vector to lie inside a clique of the five-cycle, hence in a single vertex or edge. For a factor supported on two adjacent vertices, diagonal mass is at least twice the product of the two coordinates, by \(a^2+b^2\ge2ab\). Summing over all factors would force \(\operatorname{tr}B_0\ge2\sum_{ij\text{ edge}}B_{0,ij}=10\), contrary to \(35/4<10\). Thus \(B_0\notin\operatorname{CP}_5\).

We can make all coordinates strictly positive while retaining nonmembership. Define \(G\in\operatorname{Sym}_5(\mathbb R)\) by diagonal entries \(1\), entries \(-1\) on cycle edges, and entries \(1\) otherwise. The matrix \(G\) is copositive: for \(p\ge0\),
\[
 p^{\mathsf T}Gp=(\sum_i p_i)^2-4\sum_{ij\text{ edge}}p_i p_j\ge0
\]
by the Motzkin–Straus bound \(1/4\) for the edge sum on the probability simplex of a triangle-free graph. Pairing it with (15) gives \(35/4-10=-5/4\), while its pairing with the all-ones matrix \(J_5\) is \(5\). Hence \(B_1=B_0+J_5/10\) is positive definite with every entry positive but
\(\langle G,B_1\rangle_F=-3/4<0\).
This is an explicit copositive witness that \(B_1\) is not completely positive. For any \(q>5\) take its direct sum with the identity of order \(q-5\) and add a sufficiently small positive rational multiple of the all-ones matrix of order \(q\), e.g. \(1/100\). The resulting \(B\) is positive definite with every entry positive, and still has a noncompletely-positive initial five-by-five principal submatrix, witnessed by \(G\). A principal submatrix of a completely positive matrix would be completely positive. Formula (13) now produces the asserted curvature operators strictly positive on their Kähler support but outside the geometric cone in every \(q\ge5\), with exact rational coefficients.

## 5. Exact and weak cone membership hardness

The exact membership reduction uses the established strong complete-positivity membership hardness of Dickinson–Gijben. Given a rational symmetric matrix, computing whether it is PSD and whether its entries are nonnegative is polynomial time in ordinary rational bit complexity (PSD can be checked by exact symmetric elimination, for example). If either fails, the matrix cannot be completely positive and the answer is known directly. For the remaining doubly nonnegative inputs construct \(R_B\) from (12)–(13). Its components in real skew coordinates are rational, of polynomial representation size; the mapping produces a curvature operator already PSD, invariant under the coordinate torus, and Kähler. By (5) its membership in \(\mathcal C\) is exactly complete positivity of \(B\). This gives Theorem C(1) under the polynomial-time Turing hardness convention of Dickinson–Gijben. It does not identify the complexity class of exact geometric membership as NP-complete; no such membership certificate bound over the rationals is assumed.

For a weak membership reduction to the *full* geometric cone, one must take account of the fact that our copies of the CP cone lie in a proper face: a point known to belong to that face is on the boundary of the full cone and a weak membership oracle would be allowed an arbitrary answer near it. We solve this issue using an explicit distance transfer and a positive interior shift.

### 5.1. Quantitative distance transfer from the full cone back to CP

Use the Euclidean Hilbert–Schmidt distance throughout, and write \(D=\dim\Lambda^2\mathbb R^{2q}=q(2q-1)\). Formula (14) immediately gives
\[
 \operatorname{dist}(R_B,\mathcal C)
    \le\sqrt2\,\operatorname{dist}(B,\operatorname{CP}_q).
\tag{16}
\]
Indeed every completely positive \(B'\) maps into the cone and the map has operator norm at most \(\sqrt2\).

Conversely let \(S\in\mathcal C\) with \(\|S-R_B\|_{\rm HS}\le\delta\), and decompose
\(S=\sum_i a_i\beta_i\otimes\beta_i\) into unit simple bivectors with \(a_i\ge0\). Each \(\beta_i=x_i\wedge y_i\) for real orthonormal \(x_i,y_i\). Set
\[
 T=\operatorname{tr}S=\sum_i a_i,\quad
 L=\operatorname{tr}(P_{\mathfrak u(q)^\perp} S)
       =\sum_i a_i\|P_{\mathfrak u(q)^\perp}\beta_i\|^2 .
\]
Since \(R_B\) is supported on \(\mathfrak u(q)\), Cauchy–Schwarz in the operator Hilbert–Schmidt norm and (14) give
\[
 0\le L\le\sqrt D\,\delta,\qquad
 0\le T\le\sqrt D\,(\sqrt2\|B\|_F+\delta).
\tag{17}
\]
We will replace all the simple real rotations by nearestly aligned complex-line rotations with an error controlled by \(L\).

Explicitly, for a unit simple \(\beta=x\wedge y\), orient its sign so that \(a=\langle Jx,y\rangle\ge0\); this changes neither its square nor any norm. Write \(y=a Jx+b Jw\) for \(b=\sqrt{1-a^2}\), where \(w\) is a unit vector complex-orthogonal to \(x\) if \(b>0\). Then
\[
 P_{\mathfrak u(q)}\beta=
 a x\wedge Jx+\frac b2(x\wedge Jw+w\wedge Jx),
\tag{18}
\]
as follows by averaging \(\beta\) with \(J\beta J^{-1}\). Under the isometry \(H\mapsto JH\) this is the Hermitian \(2\times2\) block on the complex span of \(x,w\) given by
\(\begin{pmatrix}a&b/2\\ b/2&0\end{pmatrix}\),
and zero on the remaining complex coordinates. Its eigenvalues are \((a+1)/2\) and \((a-1)/2\). The case \(b=0\) is already a complex line. Thus if \(p\) is its unit top-eigenvalue vector, the unit simple complex bivector \(\alpha_p=p\wedge Jp\) satisfies
\[
 \langle\beta,\alpha_p\rangle=\frac{1+a}{2},\qquad
 \|P_{\mathfrak u(q)^\perp}\beta\|^2=\frac{1-a^2}{2}.
\]
(Here the projection squared norm \((1+a^2)/2\) also follows immediately from averaging as in (13) of the rank-one calculation.) The squared Hilbert–Schmidt distance of the two unit rank-one orthogonal projectors is
\[
 \|\beta\otimes\beta-\alpha_p\otimes\alpha_p\|_{\rm HS}^2
 =2\left(1-\left(\tfrac{1+a}{2}\right)^2\right)
 \le2(1-a)\le 2(1-a^2)
 =4\|P_{\mathfrak u(q)^\perp}\beta\|^2 .
\tag{19}
\]
Choose such an \(\alpha_{p_i}\) for each generator of \(S\), and replace the latter by \(S_K=\sum_i a_i\alpha_{p_i}\otimes\alpha_{p_i}\). This tensor lies in the Kähler geometric cone, and by (19) and weighted Cauchy–Schwarz
\[
 \|S-S_K\|_{\rm HS}\le2\sum_i a_i\|P_{\mathfrak u(q)^\perp}\beta_i\|
                         \le2\sqrt{TL}.
\]
Average \(S_K\) over the coordinate torus. Its average lies in the same Kähler cone and has form \(R_{B'}\) with \(B'\in\operatorname{CP}_q\), by (5). Orthogonal averaging is a contraction in Hilbert–Schmidt norm and fixes \(R_B\); hence from (14) and (17),
\[
 \operatorname{dist}(B,\operatorname{CP}_q)
 \le\|B-B'\|_F
 \le\delta+2\sqrt{D(\sqrt2\|B\|_F+\delta)\delta}.
\tag{20}
\]
Together (16) and (20) are a quantitative two-way distance comparison (with a square-root loss in the reverse direction). In particular, closeness to the full cone from outside the Kähler subspace cannot make a matrix with substantial CP distance look arbitrarily close to cosectional curvature without the explicit polynomially controlled loss. This controls the weak-membership issues of using the exposed face directly.

### 5.2. An inverse-polynomial interior neighborhood of the identity

We show that the Hilbert–Schmidt ball of radius \(r=1/(8D)\) about \(I\), intersected with the algebraic curvature vector space, is contained in \(\mathcal C\). For a curvature operator \(A\in\mathcal S\), write \(M=\sup_{\alpha\ {\rm unit\ simple}}\langle A\alpha,\alpha\rangle\ge0\). A standard algebraic polarization estimate is
\[
 \|A\|_{\rm HS}\le8D M .
\tag{21}
\]
Here is a direct uniform proof. Use the convention \(A(x,y,z,w)=\langle A(x\wedge y),z\wedge w\rangle\) and let \(Q(x,y)=A(x,y,x,y)\); then \(|Q(x,y)|\le M|x|^2|y|^2\) for every \(x,y\). Polarizing in both pairs of variables gives for unit \(x,y,z,w\)
\[
 \begin{split}
 8[A(x,y,z,w)+A(x,w,z,y)]
 &= Q(x+z,y+w)-Q(x-z,y+w)\\
 &\quad -Q(x+z,y-w)+Q(x-z,y-w).
 \end{split}
\]
Each term on the right has absolute value at most \(16M\), so the bracketed sum is bounded by \(8M\). Put \(a=A(x,y,z,w)\), \(b=A(x,z,y,w)\), \(c=A(x,w,y,z)\). Bianchi and curvature symmetries give \(b=a+c\). Two applications of the displayed bound give \(|a-c|\le8M\) and \(|b+c|\le8M\); since \(a=[2(a-c)+(b+c)]/3\), we have \(|a|\le8M\). In particular every matrix entry in an orthonormal wedge basis is at most \(8M\) in absolute value, so the \(D\)-by-\(D\) matrix has Hilbert–Schmidt norm at most \(8DM\), proving (21).

For any unit simple \(\alpha\), complete its two-plane to an orthonormal basis of \(V\). The corresponding coordinate wedge vectors form an orthonormal basis of \(\Lambda^2 V\), and every diagonal value of \(A\in\mathcal S\) in that basis is nonnegative. Thus \(\operatorname{tr}A\ge\langle A\alpha,\alpha\rangle\), and taking the supremum shows \(\operatorname{tr}A\ge M\). Combining this with (21), for every nonzero dual tensor \(A\in\mathcal S=\mathcal C^*\),
\[
 \langle A,I\rangle=\operatorname{tr}A\ge\frac1{8D}\|A\|_{\rm HS}.
\tag{22}
\]
By the dual characterization of the closed cone, (22) is exactly the claimed ball inclusion: for all algebraic \(E\) of norm at most \(r\), \(\langle A,I+E\rangle\ge0\) for every \(A\in\mathcal C^*\), whence \(I+E\in\mathcal C\). This gives the required polynomial interior radius without any fixed-dimension compactness shortcut.

### 5.3. A precise weak-membership reduction with strictly positive curvature-operator queries

We use the usual weak membership oracle convention: for rational input \(X\) and rational tolerance \(\eta>0\), accept membership when \(X\) lies in the inner \(\eta\)-offset of the convex set \(\mathcal C\), reject when \(X\) is farther than \(\eta\) from \(\mathcal C\), and either answer is permitted in the uncertainty region. An exact oracle also gives a valid weak oracle. We show how to solve weak membership in \(\operatorname{CP}_q\) using such an oracle for \(\mathcal C\).

Given a rational symmetric \(B\) and rational tolerance \(\epsilon>0\), first reject if \(B\) is not doubly nonnegative: it is definitely not in CP, and rejecting an outside point is valid under the weak-membership convention. Otherwise \(R_B\succeq0\). Put
\[
 r=\frac1{8D},\qquad C_D=1+\frac{2D}{r}.
\]
Choose a rational number \(U\ge \sqrt2\|B\|_F\), e.g. \(U=2q(1+\max_{ij}|B_{ij}|)\), with polynomial encoding length. Set the small positive rational numbers
\[
 \delta_*=\min\!\left(1,\frac{\epsilon}{4},
                   \frac{\epsilon^2}{64D(U+1)}\right),
 \qquad
 \eta=\frac{\delta_*}{2C_D},\qquad
 \tau=\frac{2\eta}{r}.
\tag{23}
\]
Query the geometric-cone weak membership oracle at \(Y=R_B+\tau I\) with tolerance \(\eta\). These are rational algebraic curvature tensors of polynomial description length relative to the original input. Every query has strictly positive real curvature operator, since \(R_B\succeq0\) and \(\tau>0\), and is invariant under the coordinate torus. It is not required to be Kähler after this shift; this is exactly what avoids the proper-face issue.

If \(B\in\operatorname{CP}_q\), then \(R_B\in\mathcal C\), and the ball of radius \(\tau r=2\eta\) about \(\tau I\) is in \(\mathcal C\) by (22) and conicity. The sum of this ball with \(R_B\) is again in the cone. Therefore \(Y\) is in the inner \(\eta\)-offset, and the oracle must accept.

Conversely, if \(\operatorname{dist}(B,\operatorname{CP}_q)>\epsilon\) and the oracle accepted, then necessarily \(\operatorname{dist}(Y,\mathcal C)\le\eta\). As \(\|I\|_{\rm HS}=\sqrt D\le D\), we would have
\[
 \delta:=\operatorname{dist}(R_B,\mathcal C)
       \le\eta+\tau\sqrt D\le C_D\eta=\delta_*/2 .
\]
Using (20) and the bounds (23), this would imply
\[
 \operatorname{dist}(B,\operatorname{CP}_q)
 \le\delta+2\sqrt{D(U+\delta)\delta}
 \le\frac{\epsilon}{4}
        +2\sqrt{D(U+1)\frac{\epsilon^2}{64D(U+1)}}
 \le\frac{\epsilon}{2}<\epsilon ,
\]
a contradiction. Thus the oracle rejects all matrices beyond the required outer epsilon offset. This solves weak CP membership (indeed it accepts even points on the actual CP boundary). All arithmetic precision requirements in (23) have polynomial bit length, including when \(\epsilon\) is small; the operator dimension \(D\) is polynomial in \(q\). Dickinson–Gijben's weak CP membership hardness (their Theorem 5.5, using polynomial-time Turing reductions) therefore proves Theorem C(2). Since exact membership answers in the cone are themselves valid weak answers, the same reduction gives hardness for an exact membership oracle restricted to these strictly positive curvature-operator inputs. This does not assert polynomial-time many-one hardness for weak membership, or that a positive definite torus-invariant Kähler input remains Kähler after the required full-cone interior shift.

## 6. Bianchi-compatible hardness of nonnegative sectional curvature

We finish with an independent exact reduction for the dual sectional cone. It constructs an actual rational algebraic curvature operator, unlike a reduction for unrestricted quadratic objectives in the projection-matrix coordinates of a Grassmannian.

Given a real symmetric rational matrix \(A\) of order \(q\), put \(B_{ii}=A_{ii}\), \(B_{ij}=A_{ij}/2\) when \(i\ne j\), and let \(R_A^0=R_B\) be the operator in (4). Its holomorphic sectional polynomial is
\[
 H_A^0(z)=p^{\mathsf T}A p,\qquad p_i=|z_i|^2 .
\tag{24}
\]
Therefore this polynomial is nonnegative on every complex line exactly when \(A\) is copositive. It is crucial to promote positivity on complex lines to all real two-planes without incorrectly identifying these two tests.

Let \(\omega\in\Lambda^2V\) be the real bivector corresponding to the skew operator \(J\), so \(\langle\omega,x\wedge y\rangle=\langle Jx,y\rangle\). The symmetric operator \(\omega\otimes\omega\) has sectional evaluation \(t=\langle Jx,y\rangle^2\) on orthonormal \(x,y\), but it need not itself satisfy Bianchi. Apply the rational algebraic Bianchi projection \(Q\) to it, leaving its sectional evaluations unchanged. Explicitly, for any self-adjoint bilinear form \(T\) on \(\Lambda^2V\) its Bianchi component is the alternating four-form
\[
 \Omega_T(x,y,z,w)=\tfrac13\bigl(T(x\wedge y,z\wedge w)
                  +T(y\wedge z,x\wedge w)
                  +T(z\wedge x,y\wedge w)\bigr).
\]
Alternation follows directly from pair antisymmetry and pair interchange, and subtracting this four-form, regarded as a bilinear form on \(\Lambda^2V\), gives the Bianchi-satisfying part. Evaluations on a repeated simple two-plane annihilate any four-form. Thus \(Q=(\omega\otimes\omega)-\Omega_{\omega\otimes\omega}\) is an algebraic curvature tensor with sectional values \(t\). Its entries are rational in the standard real coordinates. Define \(P=I-Q\); it is algebraic, invariant under \(U(q)\), and satisfies
\[
 \langle P(x\wedge y),x\wedge y\rangle=1-\langle Jx,y\rangle^2
\tag{25}
\]
for orthonormal \(x,y\). This is a nonnegative sectional penalty that vanishes on all complex lines.

Take a positive rational \(M_0\ge\|R_A^0\|_{\rm op}/2\); for example \(M_0=q(1+\max_{ij}|A_{ij}|)\) suffices by (14) and the Frobenius norm bound. Construct the rational algebraic curvature operator
\[
 \widetilde R_A=R_A^0+M_0P .
\tag{26}
\]
If \(A\) is not copositive, (24) gives a unit complex vector whose holomorphic sectional value is negative after normalization. On its complex line \(P\) vanishes by (25), so \(\widetilde R_A\notin\mathcal S\).

If \(A\) is copositive, all the complex-line sectional values of \(R_A^0\) are nonnegative. Consider an arbitrary oriented real unit simple \(\beta=x\wedge y\), orienting sign as in (18) and writing \(a=|\langle Jx,y\rangle|\). Its projection onto \(\mathfrak u(q)\), under the Hermitian identification, has eigenvalues \(\lambda_+=(1+a)/2\) and \(-\lambda_-=-(1-a)/2\), and can thus be written
\[
 P_{\mathfrak u(q)}\beta=\lambda_+\alpha_p-\lambda_-\alpha_{p'}
\]
for two orthogonal unit complex lines \(p,p'\) (when \(\lambda_-=0\) choose an arbitrary orthogonal line if needed). This is exactly the diagonalization of (18). Because \(R_A^0\) is zero on \(\mathfrak u(q)^\perp\),
\[
 \begin{split}
 \langle R_A^0\beta,\beta\rangle
 &=\lambda_+^2 H_A^0(p)+\lambda_-^2 H_A^0(p')
      -2\lambda_+\lambda_-\langle R_A^0\alpha_p,\alpha_{p'}\rangle\\
 &\ge -2\lambda_+\lambda_-\,\|R_A^0\|_{\rm op}
  =-\tfrac12(1-a^2)\|R_A^0\|_{\rm op}.
 \end{split}
\tag{27}
\]
Here the first two terms are nonnegative by copositivity (and a zero coefficient term is simply omitted). Adding (25) with our choice of \(M_0\) proves nonnegativity for *every real section*. We have established the exact equivalence
\[
 \boxed{A\text{ copositive}\iff\widetilde R_A\in\mathcal S(\mathbb R^{2q}) .}
\tag{28}
\]
In particular nonnegative sectional curvature detection is coNP-hard under many-one reductions, by the classical copositive strong membership coNP-completeness result of Murty and Kabadi (1987), also reviewed and used by Dickinson–Gijben. All tensor operations above are rational with polynomially bounded representation sizes. Their coordinate torus invariance follows from (24) and (25).

For completeness this reduction can be used with an explicit inverse-polynomial gap, not just an exact zero threshold. Let \(G\) be a graph on \(q\) vertices with adjacency matrix \(A_G\), and consider the decision \(\omega(G)\ge h\) for \(2\le h\le q\). By the classical Motzkin–Straus formula
\[
 \max_{p_i\ge0,\ \sum p_i=1}p^{\mathsf T}A_Gp
    =1-\frac1{\omega(G)} .
\]
Set \(t\) midway between \(1-1/(h-1)\) and \(1-1/h\), and let \(A=tJ_q-A_G\), where \(J_q\) is the matrix of all ones. If \(\omega(G)\le h-1\), the minimum of \(p^{\mathsf T}Ap\) over the simplex is at least
\(\Delta=1/(2h(h-1))\); if \(\omega(G)\ge h\), it is at most \(-\Delta\). In the positive case, both nonzero diagonal terms on the right side of (27) are bounded below by \(\Delta\) times their squared coefficients, whose sum is \(\lambda_+^2+\lambda_-^2\ge1/2\). The same penalty cancellation therefore gives
\[
 K_{\widetilde R_A}\ge \Delta/2
 \quad\text{on every real two-plane}
\]
in the no-large-clique case, while in the other case a complex line has sectional curvature at most \(-\Delta\). Entries of \(A\) are bounded, entries of \(R_A^0\) and \(P\) are polynomially bounded, and the chosen \(M_0\) is \(O(q)\); thus the operator Frobenius norm of (26) is at most polynomial in \(q\). Dividing by a larger positive rational polynomial scaling if desired preserves a promise gap of inverse-polynomial magnitude under bounded operator norm. This proves the stated quantitative many-one promise hardness.

Finally, if a nonzero lower threshold rather than zero is allowed, add \(\Lambda I\) to (26), with a known rational \(\Lambda>\|\widetilde R_A\|_{\rm op}\) chosen from the polynomial norm bound. The resulting curvature operator is strictly positive, and the question of whether every sectional curvature is at least \(\Lambda\) is exactly (28). This shows the hardness of estimating or certifying a specified sectional bound even on positive-curvature-operator inputs. It is distinct from asking whether such an input has nonnegative sectional curvature at zero, which is of course immediate.

## 7. Scope and source boundaries

The general theory of nonnegative Hermitian form positivity and of bipartite quantum separability, the diagonal-Dicke CP/DNN matrix correspondence, cone-membership hardness of CP and copositive matrices, and the known non-spectrahedrality of the full curvature cone are prior and explicitly cited. The present results identify the **actual algebraic Kähler curvature subspace** with Hermitian operators on the symmetric complex square via partial transpose, give its exact intersection with the real simple-bivector cone, and transport these results with exact rational normalization. In particular the torus-invariant examples use no arbitrary quadratic form on the Grassmannian with the Bianchi identity left unchecked. Our full-Kähler nonrepresentability result uses the existing real quartic obstruction through the explicit projection (11), not a new proof of the Helton–Nie counterexamples. For the full real curvature cone the stronger dimension threshold of Bettiol–Kummer–Mendes and its dual already settle nonrepresentability beginning in real dimension five.

Direct recent searches for Kähler cosectional curvature, bosonic separability, partial transposition of the algebraic curvature operator, and completely positive matrix sections of the cosectional cone located the cited quantum and curvature antecedents, but no exact geometric isomorphism (2)–(3), the above restricted-subspace phase, or the Bianchi-compatible computational reductions. Own source-ID and broad semantic checks likewise yielded no overlapping geometry theorem. The exact scope distinctions are essential: the full Kähler cone differs from nonnegative curvature operators beginning at complex dimension three; we prove its nonspectrahedral-shadow obstruction for complex dimension at least four; the torus-invariant Kähler subspace has the exact different representation threshold at dimension five. Weak membership hardness in the *full* cone uses positive-curvature-operator torus-invariant queries shifted away from the Kähler face, whereas exact Kähler membership hardness already holds on nonnegative curvature-operator input without any shifting. No claim on membership in a particular exact complexity class beyond the stated hardness reductions is made.

