# A negative solution of Soltan’s finite-family projection problem, with the sharp family-size threshold

## Abstract

Soltan's 2024 survey asks whether a convex body must be a translate (respectively directly homothetic copy) of one member of a finite list of convex bodies whenever every \(m\)-dimensional orthogonal projection agrees up to translation (respectively direct homothety) with the projection of some list member. We answer both questions negatively in every \(n>m\ge2\). Already \(m+1\) arbitrarily near-ball, centrally symmetric, smooth and positively curved candidates suffice, and every projected equality can be literal equality rather than merely a homothety. There are also rational polytope examples. The family size is sharp for both original questions without any regularity or symmetry assumption. A minimal bad subspace and compatibility of linear support corrections on hyperplanes give the full lower threshold \(t\le m\). In contrast, with real-analytic support functions every finite family satisfies the proposed rigidity.

## 1. Source and notation

The literal question is Problem 3.4, printed p.143, in Valeriu Soltan, *Classes of homothetic convex sets*, Extracta Mathematicae 39 (2024), 135–171, https://matematicas.unex.es/~extracta/Vol-39-2/910_Soltan_JL.pdf . It is posed for a finite list \(K_1,\dots,K_t\), a convex body \(K\), and all \(m\)-dimensional planes, \(2\le m\le n-1\), with the two alternatives of translated projections or directly homothetic projections. Soltan's preceding Theorems 3.1 and 3.3 recall the classical two-body projection rigidity; here the new freedom is that the selected list member can depend on the plane.

A convex body is a compact convex set with nonempty interior. We write \(P_E\) for orthogonal projection onto an \(m\)-dimensional linear subspace \(E\). An affine plane can be treated by translating it to the corresponding linear subspace. The support function of \(K\) is the positively one-homogeneous function \(h_K(x)=\max_{y\in K}x\cdot y\). Its restriction to \(E\) is precisely the support function of \(P_E K\). Let \(h=h_K\), \(h_i=h_{K_i}\), and
\[
 w(x)=h(x)+h(-x),\qquad w_i(x)=h_i(x)+h_i(-x).
\]
Widths are strictly positive off the origin. We use the orientation that \(P_EK_i\) is directly homothetic to \(P_EK\) iff some \(a>0\) and \(b\in E\) satisfy
\[
 h_i(x)=a h(x)+b\cdot x \quad (x\in E).
\tag{1}
\]
This is equivalent to the reversed orientation in the source.

## 2. Full negative answer, with literal projection equalities

**Theorem 1.** For every \(n>m\ge2\) and \(t\ge m+1\), there exist centrally symmetric \(C^\infty\) convex bodies of positive curvature \(K,K_1,\ldots,K_t\subset\mathbb R^n\) such that no \(K_i\) is directly homothetic to \(K\), but for every \(m\)-dimensional \(E\), one has \(P_EK=P_EK_i\) for some \(i\). Here \(K\) may be the Euclidean unit ball, and every candidate can be chosen arbitrarily close to it in \(C^\infty\) (for each prescribed neighborhood in the usual Fréchet topology). There are also examples with all bodies rational polytopes.

Proof. It suffices to treat \(t=m+1\), since more candidates may be added. Choose orthonormal \(e_1,\ldots,e_{m+1}\) and a real number
\[
 \sqrt{\frac{m}{m+1}}<q<1.
\tag{2}
\]
For every \(m\)-dimensional \(E\), taking traces of the orthogonal projection on \(E\) gives
\[
 \sum_{i=1}^{m+1}|P_E e_i|^2\le m.
\tag{3}
\]
Consequently there is \(i\) with \(|P_Ee_i|\le\sqrt{m/(m+1)}<q\). Every unit \(u\in E\) satisfies
\[
 |u\cdot e_i|\le |P_Ee_i|<q.
\tag{4}
\]

Let \(K=B_2^n\). Choose a smooth function \(b:\mathbb R\to[0,\infty)\) that vanishes for \(s\le0\) and is strictly positive for \(s>0\), for instance \(b(s)=\exp(-1/s)\) on \(s>0\). Define on \(S^{n-1}\)
\[
 h_i(u)=1+\varepsilon b\big((u\cdot e_i)^2-q^2\big).
\tag{5}
\]
For \(\varepsilon>0\) sufficiently small, the spherical matrix \(\nabla_S^2h_i+h_i I\) is positive definite uniformly on the sphere. The standard support-function curvature criterion then gives a convex body with support \(h_i\), smooth boundary and positive Gauss curvature; equivalently its inverse Gauss parametrization is \(u\mapsto h_i(u)u+\nabla_Sh_i(u)\), with strictly positive tangent differential. Evenness gives symmetry about the origin, and \(h_i\ge1\) ensures nonempty interior. The support is not constant, because it is \(1\) at directions orthogonal to \(e_i\) and greater than \(1\) at \(e_i\). A directly homothetic copy of the centered unit ball with center of symmetry zero would have constant support; uniqueness of the center of symmetry of a bounded body therefore excludes direct homothety. These functions tend to \(1\) in \(C^\infty\) as \(\varepsilon\downarrow0\).

For each \(E\), choose the index in (4). Formula (5) is identically \(1\) on its unit sphere, so the homogeneous support restrictions are exactly equal and \(P_E K_i=P_E K\). This proves the smooth negative result.

For the rational polytope assertion, choose \(q_0=\sqrt{m/(m+1)}\), and \(\eta>0,\delta>0\) small with \(q_0+\sqrt{2\eta}<1-\delta\), \(\delta\) rational. There is an origin-symmetric rational polytope \(P\) satisfying
\[
 (1-\eta)B_2^n\subset P\subset B_2^n,\qquad \pm e_i\in P,
\tag{6}
\]
where we now take the \(e_i\) as standard coordinate vectors. For example choose a finite symmetric fine net of rational sphere points (dense by rational stereographic parametrization), including these basis vectors, and take its convex hull; the support lower bound follows from the net. Set
\[
 K=P,\qquad K_i=P\cap\{x:|x\cdot e_i|\le1-\delta\}.
\tag{7}
\]
These are origin-symmetric rational polytopes with nonempty interior. For any unit \(u\), each support maximizer \(x\in P\) obeys
\[
 |x-u|^2=|x|^2+1-2u\cdot x\le2\eta .
\tag{8}
\]
For \(E\) select the index in (3), so for all \(u\in E\cap S^{n-1}\) one has \(|u\cdot e_i|\le q_0\). Then (8) gives \(|x\cdot e_i|\le q_0+\sqrt{2\eta}<1-\delta\), and thus \(x\in K_i\). The support on \(E\) is unchanged. Yet \(h_{K_i}(e_i)\le1-\delta<1=h_P(e_i)\), while there is literal support equality in any unit direction orthogonal to \(e_i\). Symmetry about zero rules out a nonzero translation, and these two directions rule out any scaling. Thus the polytopal examples also satisfy the theorem. \(\square\)

## 3. Sharp family size without any symmetry or regularity assumption

**Theorem 2.** Let \(1\le t\le m<n\), \(m\ge2\), and let \(K,K_1,\ldots,K_t\) be arbitrary convex bodies. If every \(m\)-dimensional projection of \(K\) is directly homothetic to the corresponding projection of some \(K_i\), then \(K\) is globally directly homothetic to some \(K_i\). If the projected hypothesis is translation instead of direct homothety, the global conclusion is translation instead. Thus the smallest number of counterexample candidates in either original question is exactly \(m+1\).

We first prove an elementary compatibility lemma. In a Euclidean vector space \(E\) of dimension \(r\ge3\), let \(f,g\) be support functions of full-dimensional convex bodies in \(E\). For each linear hyperplane \(H\subset E\), call \(H\) good if
\[
 g(x)=a_H f(x)+\ell_H(x)\quad(x\in H)
\tag{9}
\]
for some \(a_H>0\) and linear functional \(\ell_H\) on \(H\). One may instead require \(a_H=1\) throughout.

**Lemma.** If the normal lines of the good hyperplanes span at least three dimensions in \(E\), then there is a common fixed scale \(a>0\) and linear functional \(\ell:E\to\mathbb R\) such that on every good hyperplane \(g=af+\ell\). In the translation case the scale is \(1\).

Indeed all the scales \(a_H\) are equal, since any two hyperplanes intersect in dimension at least \(r-2\ge1\); widths in any nonzero direction in their intersection are positive and force the scale to be the ratio of the same widths. Set \(G=g-af\). Choose three good hyperplanes \(H_1,H_2,H_3\) with independent normals \(n_1,n_2,n_3\). Their restricted functionals agree on intersections, being restrictions of the same \(G\). Since \(H_1+H_2=E\), the first two patch to a unique linear functional \(\ell\) on \(E\): define \(\ell(x_1+x_2)=\ell_{H_1}(x_1)+\ell_{H_2}(x_2)\), which is well defined because the two agree on the intersection.

For any other good \(H\) whose normal is outside \(\operatorname{span}(n_1,n_2)\), the subspaces \(H\cap H_1\) and \(H\cap H_2\) are distinct hyperplanes in \(H\). To see this, if they coincided then the restrictions to \(H\) of the defining linear forms of \(H_1,H_2\) would be proportional, putting the normal of \(H\) in their span. The two intersections therefore span \(H\). Since \(G|_H\) is linear and \(\ell\) agrees with it on both intersections, \(G|_H=\ell|_H\). In particular this holds for \(H_3\). For a good \(H\) with normal in \(\operatorname{span}(n_1,n_2)\), either \(H=H_1\) or \(H=H_2\), or its normal lies outside \(\operatorname{span}(n_1,n_3)\) by three-way independence. In the latter case repeat the same argument with \(H_1,H_3\), which both already agree with \(\ell\). This proves the lemma.

Now suppose, towards a contradiction, that no list member is globally directly homothetic to \(K\). For a subspace \(E\), call it bad if no candidate satisfies (1) there. The entire ambient space is bad. Choose a bad subspace of smallest dimension \(r\). The projected hypothesis ensures that \(r>m\), since if \(r\le m\), any \(m\)-plane containing it has a good candidate whose relation restricts to the smaller bad subspace. Thus
\[
 r>m\ge\max(2,t),\qquad t\le r-1.
\tag{10}
\]
Every hyperplane of this minimal bad space \(E\) is good for at least one candidate, by minimality. All restricted supports of the ambient bodies are support functions of full-dimensional convex projections in \(E\), because orthogonal projection maps an interior ball onto an interior ball.

For index \(i\), let \(\mathcal H_i\) be the family of hyperplanes of \(E\) on which that candidate is good. Split the indices into two classes.

* For a regular index, the normal lines of \(\mathcal H_i\) span at least three dimensions. The lemma gives one scale \(a_i>0\) and one linear functional \(\ell_i\) on \(E\) whose corresponding relation is satisfied on every \(H\in\mathcal H_i\). Since \(E\) is bad, the continuous homogeneous residual
\[
 R_i(x)=h_i(x)-a_i h(x)-\ell_i(x)
\tag{11}
\]
is not identically zero on \(E\). Choose a nonempty open set \(O_i\) of the unit sphere of \(E\) on which \(R_i\ne0\). Every hyperplane containing a vector in \(O_i\) fails to be in \(\mathcal H_i\).

* For an exceptional index, the normals of \(\mathcal H_i\) are contained in some fixed linear subspace \(S_i\subset E\) of dimension at most two (take their span, including \(S_i=\{0\}\) for the empty family). Since \(r\ge3\), it is a proper subspace. A hyperplane with normal outside \(S_i\) is not in \(\mathcal H_i\).

Let \(k\) be the number of regular indices. Choose one vector \(u_i\in O_i\) for each such index, and let \(U\) be their span. We can choose them so that
\[
 U^\perp\not\subset S_i\quad\text{for every exceptional index }i.
\tag{12}
\]
To prove this, for each exceptional index fix a nonzero \(v_i\in S_i^\perp\). Choose the regular vectors independently with normalized spherical surface measure on their open sets. As \(k\le t\le r-1\), the fixed vector \(v_i\) and the \(k\) random vectors are linearly independent almost surely: starting with \(v_i\ne0\), each next vector avoids the proper subspace spanned by its predecessors, whose sphere intersection has measure zero. This holds for all finitely many \(v_i\) simultaneously. Thus \(v_i\notin U\) for each exceptional index, which implies (12) by orthogonal complements. If there are no exceptional indices, any choice is sufficient; if there are no regular indices, use \(U=\{0\}\), for which (12) holds.

The dimension of \(U\) is at most \(k\le r-1\), so \(U^\perp\) is nonzero. By (12), the intersections \(U^\perp\cap S_i\) are proper linear subspaces of it. A finite union of proper linear subspaces cannot cover a real vector space. Consequently there exists a nonzero \(v\in U^\perp\) lying outside every exceptional \(S_i\). Define \(H=E\cap v^\perp\). It contains all regular witnesses, so is not good for any regular index by (11). Its normal avoids all exceptional spans, so is not good for any exceptional index either. This contradicts the minimality of \(E\), since \(H\) has dimension \(r-1\). The homothety result follows.

For translations the identical proof applies with scale fixed equal to \(1\) at every occurrence; the compatibility lemma then omits the width comparison. If no body is globally translated, the whole ambient space is bad in this translation-specific sense, and the same contradiction finishes the proof. \(\square\)

For the still stronger data of literal projected equality there is a direct shorter proof: assuming no \(K_i=K\), pick one direction \(u_i\) where \(h_i(u_i)\ne h(u_i)\). With \(t\le m\), embed their span in an \(m\)-plane, on which no index gives equality. Theorem 1 demonstrates the sharpness of all three list-size thresholds, including in the smooth and polytope classes.

## 4. Analytic rigidity for arbitrarily long finite lists

**Theorem 3.** If all support functions are real analytic on \(S^{n-1}\), then for every finite \(t\) the directly homothetic projection hypothesis of Problem 3.4 implies global direct homothety to a member, and its translation hypothesis implies global translation to a member.

Proof. Write \(E_0=\operatorname{span}(e_1,\ldots,e_m)\); the group \(SO(n)\) sends this reference subspace onto all \(m\)-planes. For \(R\in SO(n)\), define analytic quantities
\[
 a_i(R)=w_i(Re_1)/w(Re_1),\qquad
 b_{i,j}(R)=h_i(Re_j)-a_i(R)h(Re_j)\quad (1\le j\le m).
\tag{14}
\]
All denominators are positive. For translation use \(a_i(R)=1\) instead. The condition that index \(i\) is good on \(RE_0\) is exactly that for every \(\theta=(\theta_1,\ldots,\theta_m)\in S^{m-1}\),
\[
 H_{i,\theta}(R)=
 h_i\!\left(R\sum_j\theta_j e_j\right)
 -a_i(R)h\!\left(R\sum_j\theta_j e_j\right)
 -\sum_j\theta_j b_{i,j}(R)=0.
\tag{15}
\]
Indeed a projected homothety must have the positive scale in (14) by widths, and its additive linear support term is determined by the basis values. Conversely (15) gives precisely such a projected homothety by homogeneity. Every \(H_{i,\theta}\) is analytic on the connected real-analytic manifold \(SO(n)\), and the simultaneous zero set \(G_i\) of (15) is closed.

By the assumed hypothesis, the finite collection of closed sets \(G_i\) covers \(SO(n)\). The Baire theorem gives some \(G_i\) with nonempty interior. For this same index \(i\), each analytic function \(H_{i,\theta}\) vanishes on that interior and therefore everywhere by the analytic identity theorem. Thus this one member is directly homothetic in projection on every \(m\)-plane (or translated in every projection). The single-member assertion of Theorem 2 applies and gives the global result. \(\square\)

The analytic statement concerns analyticity of every support function. In particular the smooth counterexample of Theorem 1 does not contradict it, despite the reference ball itself being analytic.

## Status boundaries

The full finite-family question in the source is answered negatively for each of the requested dimensions, in its stronger literal-equality form. The exact smallest list size \(m+1\) is proved for arbitrary convex bodies, including nonsymmetric and nonsmooth bodies, and for both projected relations in the source. Analytic rigidity is an additional positive theorem for every finite list. Classical single-pair projection theorems are explicitly credited. No claim about congruence with arbitrary rotations is needed.


## Final independent review and scope record (2027-01-02 04:42 UTC)

Three independent cold mathematical reviews and the director reconstructed the full 15,683-byte arbitrary-body manuscript, including the three-normal patching lemma, minimal bad subspace, exceptional normal avoidance and smooth/rational counterexamples. Focused current searches and the fresh WRS (14,045 records) and AIRR (5,340 records) title/abstract gate found only the original Soltan 2024 question and unrelated material. The repository tree at 071e67be had no matching prior packet. The result is the full original direct-homothety/translation finite-family question with the exact threshold, not a claim about rotated congruence.
