# Equality in the Isaev non-Lorentz automorphism dimension bound: the unique second-maximizing cone

January 2, 2027. Equality classification, with the previously known sharp numerical bound explicitly credited.

## Abstract and precise prior scope

Let \(C\) be a proper cone in \(\mathbb R^N\), \(N\ge3\), not linearly isomorphic to a Lorentz cone. In the language of Lyapunov rank, the known sharp bound is
\[
\beta(C)\le 2+\binom{N-1}{2}.
\]
We prove that equality holds **if and only if** \(C\) is linearly isomorphic to the product of one ray and the \((N-1)\)-dimensional Lorentz cone. The proof uses the equality conditions in an elementary orthogonal-isotropy dimension estimate, and reduces the extremal homogeneous Lie algebra to a rotation group and a two-dimensional scalar block. A boost/rotation/parabolic trichotomy eliminates both nonproduct possibilities.

The numerical bound is not new. A. Isaev, *Further steps towards classifying homogeneous Kobayashi-hyperbolic manifolds with high-dimensional automorphism group*, J. Geom. Anal. 30 (2020), 1174–1203, [arXiv:1805.03065](https://arxiv.org/pdf/1805.03065#page=4), Lemma 2.1, explicitly proves that if an open convex cone in \(\mathbb R^N\) contains no line and its automorphism Lie algebra dimension is at least \(N+1+\binom{N-2}{2}\), it is Lorentz; this is precisely the bound just displayed by integrality. Isaev also gives the unrestricted maximum and its unique Lorentz equality case. The same bound is quoted as Lemma 20 in E. Herrington, *Continuing the classification of homogeneous Kobayashi-hyperbolic manifolds with high-dimensional automorphism group*, J. Geom. Anal. 32 (2022), 255, [DOI](https://doi.org/10.1007/s12220-022-00996-y). Orlitzky's *Tight bounds on Lyapunov rank*, Theorem 6 ([PDF](https://michael.orlitzky.com/documents/papers/tight_bounds_on_lyapunov_rank.pdf)), gives the unrestricted maximum in the cone-optimization literature. Our contribution is the classification at the **next**, non-Lorentz equality dimension, not the numerical gap or the previously known maximum equality. An independently derived dimension estimate is included solely because its equality structure is useful for the new step.

## 1. Formulation

Write \(L_j=\{(z,t)\in\mathbb R^{j-1}\times\mathbb R:t\ge|z|\}\). A proper cone is closed, pointed and full-dimensional. Let \(G=\operatorname{Aut}(C)=\{g\in GL_N(\mathbb R):gC=C\}\), with Lie algebra \(\mathfrak g\). Its dimension is the Lyapunov rank \(\beta(C)\) by the classical cross-positive/exponential characterization of Schneider–Vidyasagar (equivalently the Lie-algebra identity in Gowda–Tao). Passing from a closed proper cone to its interior does not change the automorphism group, since the cone is the closure of its interior.

**Theorem.** Let \(C\) be a proper cone in \(\mathbb R^N\), \(N\ge3\), with \(C\not\simeq L_N\). Then
\[
\beta(C)=2+\binom{N-1}{2}
\iff C\simeq \mathbb R_{\ge0}\times L_{N-1}. \tag{1}
\]

The dimension \(N=3\) gives the positive orthant. We use the classical homogeneous-cone classification in dimensions 3 and 4, explicitly credited below; the proof for all \(N\ge5\) is direct.

## 2. Compact stabilizer and the equality consequences

Here are the dimension and compactness facts needed, with proofs to fix all equality issues.

Fix \(p\in\operatorname{int}C\). The stabilizer \(G_p\) is compact, since it preserves the symmetric order interval
\[
D_p=\{v:p+v\in C,\ p-v\in C\}.
\]
The interval contains a neighborhood of 0 by interiority, and is closed and bounded: an escaping sequence divided by its norm would yield opposite nonzero vectors in \(C\), contradicting pointedness. Every linear map preserving \(D_p\) and its inverse have bounded norms, so the closed stabilizer is compact.

Average an interior dual functional over \(G_p\), obtaining a \(G_p\)-invariant \(\ell\in\operatorname{int}C^*\); normalize \(\ell(p)=1\). The compact base \(K=C\cap\{\ell=1\}\) contains \(p\) in its relative interior. Its translate \(K-p\) lies in \(E=\ker\ell\) and is invariant under \(G_p\). The stabilizer acts faithfully on \(E\), since it fixes \(p\) and \(\mathbb R^N=\mathbb Rp\oplus E\). Averaging an inner product makes the action orthogonal. If it acted transitively on the unit sphere of \(E\), the radial function of \(K-p\) would be constant, making \(K\) an ellipsoid and \(C\) Lorentz. In our non-Lorentz setting it is nontransitive.

Let \(H=G_p^0\subset O(E)\), and write \(m=\dim E=N-1\). For any \(v\in S^{m-1}\), the compact connected orbit \(Hv\) is a smooth embedded submanifold of dimension \(d\le m-2\), as otherwise it would be open and closed in the connected sphere. Its point stabilizer fixes \(v\) and preserves both tangent and normal subspaces in \(v^\perp\), so acts faithfully in \(O(d)\times O(m-1-d)\). Hence
\[
\dim H\le d+\binom d2+\binom{m-1-d}{2}\le \binom{m-1}{2}. \tag{2}
\]
The last expression is the maximum of the two endpoint values of a strictly convex quadratic on \([0,m-2]\).

Now suppose equality on the left of (1) holds. Since \(\dim G=\dim Gp+\dim G_p\), \(\dim Gp\le N\), and (2) holds, equality forces
\[
\dim Gp=N,\qquad \dim H=\binom{m-1}{2}. \tag{3}
\]
These hold at every interior \(p\). In particular the orbit \(G^0p\) under the identity component is open in the interior, by the inverse function theorem applied to \(N\) Lie algebra velocities spanning the tangent space. It is also closed relative to the interior. Indeed if \(g_jp\to q\in\operatorname{int}C\), \(g_j\in G^0\), then the order intervals \(D_{g_jp}=g_jD_p\) contain a common small ball and lie in a common large ball. The first follows from an interior neighborhood of \(q\), the second from the preceding pointedness argument using boundedness of \(g_jp\). Consequently \(g_j\) and \(g_j^{-1}\) have bounded norms, and subsequential limits give an invertible element of \(G\) by closedness of the cone. The identity component is closed in the Lie group, so the limit belongs to \(G^0\). Therefore \(q\in G^0p\). The connected interior admits no nonempty proper open-and-closed orbit, and \(G^0\) acts transitively.

Thus a second-maximizer is homogeneous, and has the maximal possible dimension of a compact nontransitive isotropy group.

## 3. Equality isotropy fixes an axis

We need the following equality statement, in dimension \(m\ge4\).

**Lemma.** If \(H\subset O(m)\) is compact connected, nontransitive on \(S^{m-1}\), and \(\dim H=\binom{m-1}{2}\), then after an orthogonal coordinate change \(H=SO(m-1)\) acting on the complement of a fixed axis.

**Proof.** Equality in (2) forces every sphere orbit dimension to be either \(0\) or \(m-2\), since the middle values give strictly smaller bounds. If some orbit has dimension 0, connectedness gives a fixed unit vector. Then \(H\subset SO(m-1)\) on its orthogonal complement, and equality of dimensions gives the whole connected \(SO(m-1)\) (a subgroup with full Lie algebra is open, and \(SO(m-1)\) is connected).

Otherwise take an orbit \(M=Hv\) of dimension \(d=m-2\ge2\). This is a compact connected embedded hypersurface of the sphere. Its stabilizer has dimension \(\binom d2\) by (3) and the orbit dimension; the stabilizer identity component fixes both \(v\) and the normal line to \(M\) in \(T_vS^{m-1}\) pointwise. It acts faithfully on \(T_vM\), and hence, by dimension and connectedness, as the full \(SO(d)\). The spherical second fundamental form on \(T_vM\) relative to either unit normal is invariant under this stabilizer, since these ambient orthogonal maps fix the normal. Every symmetric bilinear form invariant under \(SO(d)\), \(d\ge2\), is a scalar multiple of the inner product. Thus \(M\) is umbilic at every point.

For clarity, this elementary form of umbilic rigidity needs no classification of compact groups. On a small connected coordinate neighborhood in \(M\), choose a smooth unit spherical normal \(\nu\). The shape operator is \(\lambda I\). By the transitive isometric action of \(H\), the absolute value \(|\lambda|\) is independent of the point (changing unit normal only changes sign). Thus the continuous \(\lambda\) is constant in this neighborhood, including the zero case. Differentiation in the ambient Euclidean space gives
\[
D_\tau \nu=-\lambda\tau,\qquad D_\tau(\nu+\lambda y)=0
\quad(\tau\in T_yM);
\]
the first has no radial component because \(\nu\cdot y=0\) and \(\nu\cdot\tau=0\). Therefore \(\nu(y)+\lambda y\) is a fixed nonzero vector in the neighborhood, and its dot product with \(y\) equals \(\lambda\). The neighborhood is an open subset of a round hypersphere cut out by this affine hyperplane in the unit sphere. The hyperplane is uniquely determined by any such open subset (it affinely spans that hyperplane). Hence overlapping coordinate neighborhoods determine the same hyperplane. Connectedness shows the entire orbit lies in one such hyperplane; it is open and closed in the corresponding round hypersphere and so is the full hypersphere. Because \(H\) preserves the orbit, it preserves its affine span and fixes the normal direction of this hyperplane up to sign. A connected group fixes that direction pointwise. This yields a fixed unit vector, reducing to the first case and completing the proof. \(\square\)

Apply the lemma to the isotropy group of Section 2 for \(N\ge5\), and put \(k=N-2=m-1\ge3\). We may write the underlying representation space as
\[
V=W\oplus U,\qquad W=\mathbb R^k,\quad U=\mathbb R^2,
\]
with \(H=SO(W)\) acting in the standard way on \(W\) and trivially on \(U\). The two fixed directions in \(U\) are \(p\) and the axis in \(E\). Write \(p=(0,u_0)\), \(u_0\ne0\).

## 4. Exact Lie algebra reduction at the homogeneous point

The evaluation map
\[
\operatorname{ev}_p:\mathfrak g\longrightarrow V,\qquad X\longmapsto Xp
\]
is onto by homogeneity, and its kernel is exactly \(\mathfrak h=\mathfrak{so}(W)\), the stabilizer Lie algebra. This is an \(H\)-equivariant map for conjugation on \(\mathfrak g\), since \(H\) fixes \(p\). Average an inner product on \(\mathfrak g\) to obtain an \(H\)-invariant complement to the kernel. The restriction of evaluation to the complement is an equivariant linear isomorphism onto \(V\). Thus \(\mathfrak g\) has, as an \(H\)-representation, a direct-sum decomposition
\[
\mathfrak g=\mathfrak h\oplus \mathfrak b\oplus\mathfrak a,
\]
where the second summand maps isomorphically to the standard \(W\), and the third to the trivial \(U\).

Every element \(D_0\in\mathfrak a\) commutes with \(H\) and hence is of block form
\[
D_0=\begin{pmatrix}cI_W&0\\0&D\end{pmatrix}, \tag{4}
\]
where \(c\in\mathbb R\), \(D\in\operatorname{End}(U)\). Indeed \(W\) has no fixed vectors, and the commutant of its standard \(SO(k)\) representation for \(k\ge3\) consists of scalars. The latter can be seen by fixing a unit vector \(e\), whose rotation stabilizer fixes precisely its span, so any commuting map sends each unit vector into its span; linearity forces a common scalar. The two-dimensional subspace \(\mathfrak a\) maps isomorphically to \(U\) under evaluation.

Write \(B_v\in\mathfrak b\) for the linear lift of \(v\in W\) normalized by \(B_vp=(v,0)\). Equivariance implies that its off-diagonal blocks have the form \(v a^T\) and \(b v^T\), respectively, for one fixed covector \(a^T:U\to\mathbb R\) and vector \(b\in U\): apply the scalar-commutant property to each component involving the trivial \(U\)-factor. Its \(U\)-to-\(U\) block vanishes because \(W\) has no nonzero invariant linear functional.

The \(W\)-to-\(W\) block is also zero except possibly for a skew-symmetric cross-product term when \(k=3\). Here is an elementary verification. Identifying \(W\) and \(W^*\) by the invariant inner product, an equivariant linear map \(W\to\operatorname{End}(W)\) corresponds to an invariant tensor of order three. For \(k\ge4\), each component contains either one or three index values of odd multiplicity. Choose one of these and a different index outside that odd-multiplicity set; the diagonal matrix reversing those two coordinate signs belongs to \(SO(k)\) and changes the sign of the considered component. It must vanish. For \(k=3\) the same argument makes every repeated-index component vanish; the signed coordinate transpositions in \(SO(3)\) make the remaining distinct-index components alternating. This is a multiple of the usual alternating volume tensor, giving a skew-symmetric matrix for each \(v\). It belongs to \(\mathfrak h=\mathfrak{so}(W)\) and can be subtracted equivariantly without changing evaluation at \(p\). The altered \(\mathfrak b\) is still a direct complement with the same evaluation map.

Consequently in every \(k\ge3\) we have exact Lie algebra elements
\[
B_v=\begin{pmatrix}0&v a^T\\ b v^T&0\end{pmatrix}\quad(v\in W),\qquad a^Tu_0=1. \tag{5}
\]
In particular \(a\ne0\).

We now analyze the single real number \(q=a^Tb\). Every exponential \(\exp(tX)\) with \(X\in\mathfrak g\) is a linear automorphism of \(C\).

### Case I. \(q<0\): compact rotations imply a Lorentz cone

Here \(b\ne0\), and \(U=\mathbb Rb\oplus\ker a^T\). Let \(r=a^Tu\) and decompose \(u=(r/q)b+u'\) with \(u'\in\ker a^T\). In the coordinates \((x,r,u')\), (5) generates
\[
\dot x=r v,\qquad \dot r=q\,v\cdot x,\qquad \dot u'=0.
\]
Rescale \(r\) to \(t=r/\sqrt{-q}\). Then \((x,t)\) follows an ordinary Euclidean rotation field
\(\dot x=\sqrt{-q}\,t v,\ \dot t=-\sqrt{-q}\,v\cdot x\).
Together with \(\mathfrak h=\mathfrak{so}(W)\) these generate the full standard rotation algebra \(\mathfrak{so}(k+1)\) on \(W\oplus\mathbb Rb\), acting trivially on \(\ker a^T\). Their exponentials therefore give its connected compact rotation group as a subgroup of \(G\).

Average an interior primal vector and an interior dual functional over this group. Both averages remain interior (a compact orbit of interior vectors is a positive distance from the cone boundary, and interior is convex). The primal average lies on the fixed line \(\ker a^T\), and the dual average annihilates \(W\oplus\mathbb Rb\). Normalize their pairing to one, so the induced compact affine base translated to its fixed interior point is in \(W\oplus\mathbb Rb\). The full rotation group is transitive on its unit sphere, forcing that base to be a ball. Thus \(C\) is Lorentz, a contradiction.

### Case II. \(q=0\): parabolic translations imply a Lorentz cone

First \(b\ne0\). If \(b=0\), the flow of (5) sends \(p=(0,u_0)\) to \((tv,u_0)\) for all real \(t\). Dividing by \(|t|\) and taking limits would give both \((v,0),(-v,0)\in C\) for nonzero \(v\), violating pointedness.

Choose linear coordinates \(r=a^Tu,s\) on \(U\) with \(s(b)=1\), possible because \(b\ne0\) and \(a^Tb=0\). Equations (5) become
\(\dot x=r v,\ \dot r=0,\ \dot s=v\cdot x\), with complete flows
\[
(x,r,s)\longmapsto\left(x+\tau r v,\ r,\ s+\tau\,v\cdot x+\frac{\tau^2r|v|^2}{2}\right)
\quad(\tau\in\mathbb R). \tag{6}
\]
The point \(p\) has \(r=1\). Applying (6) with nonzero \(v\), dividing by \(\tau^2\), and using closedness of the cone gives the positive \(s\)-axis ray in \(C\). If any point of \(C\) had \(r<0\), the same operation would give the negative \(s\)-axis ray, contradicting pointedness. Thus \(r\ge0\) on \(C\), with \(r>0\) in its interior since \(r\) is a nonzero linear functional.

The set \(I=\{s:(0,1,s)\in C\}\) is a nonempty closed convex interval. It contains a half-line \([s_p,\infty)\) because it contains \(p\) and the cone contains the positive \(s\)-axis ray. It cannot be unbounded below, as otherwise normalizing \((0,1,s_j)\) with \(s_j\to-\infty\) would put the negative ray in \(C\). Therefore \(I=[\alpha,\infty)\) for a finite real \(\alpha\).

For any \(r>0\), use (6) with \(\tau=1,v=-x/r\) to translate \(x\) to zero. Both this map and its inverse preserve \(C\), so homogeneity under scalar dilation gives the exact equivalence
\[
(x,r,s)\in C
\iff \left(0,r,s-\frac{|x|^2}{2r}\right)\in C
\iff s\ge\alpha r+\frac{|x|^2}{2r}.
\]
Every point of \(C\) at \(r=0\) is the limit of points of \(C\) with \(r>0\), by adding \(\epsilon p\) and letting \(\epsilon\downarrow0\). It follows that after the linear change \(s'=s-\alpha r\), the whole cone is
\[
\{(x,r,s'): r,s'\ge0,\ 2rs'\ge |x|^2\},
\]
which is linearly Lorentz (take time \((r+s')/\sqrt2\) and last space coordinate \((r-s')/\sqrt2\)). Again a contradiction.

### Case III. \(q>0\): the product is forced

As in Case I split \(U=\mathbb Rb\oplus\ker a^T\) and use \(r=a^Tu\). Now the generators (5) act on \(W\oplus\mathbb Rb\) as the standard Lorentz boosts after rescaling time \(t=r/\sqrt q\), and fix \(\ker a^T\). The rotations in \(\mathfrak h\) and the boosts in \(\mathfrak b\) together give exactly the Lorentz algebra \(\mathfrak{so}(k,1)\) on that subspace, with zero action on the complementary line. This follows immediately from the standard block form of matrices \(X\) satisfying \(X^TJ+JX=0\) in the spatial/time splitting.

We determine the two-dimensional remaining algebra using the bracket with the scalar block (4). The bracket is
\[
[D_0,B_v]=
\begin{pmatrix}
0&v(ca^T-a^TD)\\
(Db-cb)v^T&0
\end{pmatrix}. \tag{7}
\]
It belongs to \(\mathfrak g\). Its evaluation at \(p=(0,u_0)\) equals \((\kappa v,0)\), where \(\kappa=(ca^T-a^TD)u_0\). Subtract \(\kappa B_v\). The resulting element annihilates \(p\), so belongs to \(\mathfrak h\), which has only a \(W\)-to-\(W\) skew block. However the resulting matrix has only off-diagonal blocks. Thus it is zero, and (7) gives
\[
ca^T-a^TD=\kappa a^T,\qquad Db-cb=\kappa b.
\]
Evaluate the first identity on \(b\) and the second by \(a^T\); adding yields \(2\kappa q=0\). As \(q>0\), \(\kappa=0\), so \(Db=cb\) and \(a^TD=ca^T\). Hence \(D\) acts by \(c\) on \(\mathbb Rb\) and preserves the one-dimensional \(\ker a^T\), acting there by some scalar \(d\).

Therefore every element of \(\mathfrak a\) is an independent scalar block on \(W\oplus\mathbb Rb\) and the complementary line. Since \(\mathfrak a\) has dimension two and these blocks form a two-dimensional vector space, all such blocks occur. The whole Lie algebra is consequently exactly
\[
\mathfrak g=
\bigl(\mathbb RI_{W\oplus\mathbb Rb}\oplus\mathfrak{so}(k,1)\bigr)
\oplus\mathbb R I_{\ker a^T}. \tag{8}
\]
The connected Lie group \(G^0\) is then exactly the product of positive scalar dilations times the connected time-preserving Lorentz group in the first block, with independent positive dilations on the remaining line. Indeed this explicit group is connected with Lie algebra (8), is generated by exponentials from that Lie algebra, and any connected matrix Lie group is generated by exponentials in its Lie algebra.

The point \(p=(0,u_0)\) has time \(r/\sqrt q=1/\sqrt q>0\) in the Lorentz block. Its coordinate in the complementary line cannot vanish: otherwise the scalar generator of that line would annihilate \(p\) while not belonging to \(\mathfrak h\), contradicting the kernel characterization, or equivalently evaluation could not be onto the line. The orbit of \(p\) under this product group is exactly the interior future Lorentz cone in the first block times one open ray in the second, with the latter sign determined by \(p\). To check the first factor explicitly, connected boosts and rotations are transitive on each future timelike hyperboloid, and positive scaling changes its radius arbitrarily. The second factor is the direct positive-scaling orbit of a nonzero coordinate. By Section 2, \(G^0p=\operatorname{int}C\); taking closure and, if necessary, reversing the sign of the complementary coordinate gives
\[
C\simeq L_{k+1}\times\mathbb R_{\ge0}=L_{N-1}\times\mathbb R_{\ge0}.
\]

This completes the necessary classification in all \(N\ge5\).

## 5. Low dimensions and sufficiency

For completeness, in dimensions 3 and 4 we use only the already established low-dimensional homogeneous-cone classification. Kaneyuki and Tsuji, *Classification of homogeneous bounded domains of lower dimension*, Nagoya Math. J. 53 (1974), 1–46, pp. 38–41 ([primary DOI](https://doi.org/10.1017/S0027763000016007)), give the relevant irreducible list. Isaev's 2020 paper above, Section 2, pp. 7–8 of the [arXiv PDF](https://arxiv.org/pdf/1805.03065#page=7), explicitly states the resulting full lists and automorphism dimensions:

- in dimension 3, the orthant has rank 3 and the Lorentz cone rank 4;
- in dimension 4, the orthant has rank 4, the ray times the three-dimensional Lorentz cone rank 5, and the Lorentz cone rank 7.

Thus at the non-Lorentz equality dimension the product in (1) is the only possibility in both cases. In dimension 3 the product is an orthant because \(L_2\) is linearly equivalent to a two-dimensional orthant. (The dimension-5 homogeneous list is also classical; it is not needed here.)

Conversely the cone \(L_{N-1}\times\mathbb R_{\ge0}\) is not Lorentz when \(N\ge3\), since its boundary includes two-dimensional cones spanned by distinct extreme rays from the factors, unlike the strictly convex compact base of \(L_N\). Its block-diagonal automorphism subgroup has dimension \(\beta(L_{N-1})+1=2+\binom{N-1}{2}\). The known Isaev bound (or the elementary dimension estimate in Section 2) gives the reverse inequality. This establishes sufficiency for every \(N\ge3\), and concludes (1).

## References and novelty boundary

- A. Isaev, *Further steps towards classifying homogeneous Kobayashi-hyperbolic manifolds with high-dimensional automorphism group*, J. Geom. Anal. 30 (2020), 1174–1203, [arXiv:1805.03065](https://arxiv.org/abs/1805.03065), Lemma 2.1 (exact prior non-Lorentz numerical bound) and Section 2 (low-dimensional lists).
- E. Herrington, *Continuing the classification of homogeneous Kobayashi-hyperbolic manifolds with high-dimensional automorphism group*, J. Geom. Anal. 32 (2022), 255, [DOI](https://doi.org/10.1007/s12220-022-00996-y), Lemma 20 quotes Isaev's bound.
- S. Kaneyuki and T. Tsuji, *Classification of homogeneous bounded domains of lower dimension*, Nagoya Math. J. 53 (1974), 1–46, [DOI](https://doi.org/10.1017/S0027763000016007), pp. 38–41.
- M. J. Orlitzky, *Tight bounds on Lyapunov rank*, [author PDF](https://michael.orlitzky.com/documents/papers/tight_bounds_on_lyapunov_rank.pdf), Theorems 5–6.

No claim is made to determine the entire rank spectrum, to classify all homogeneous cones, or to discover either the maximum or second numerical maximum. The theorem identifies the unique isomorphism class at the already known sharp non-Lorentz dimension.
