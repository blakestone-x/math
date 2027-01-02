# The ridge-skeleton inequality for products of simplices and all nonobtuse polytopes

## Abstract and scope

Zwierzyński's ridge-skeleton conjecture (arXiv:2609.27798v1, Conjecture 5.2, equation (24)) asks whether an admissible \(n\)-polytope, whose codimension-\(k\) face affine hulls are at distance at least \(\sqrt{k}\) from the origin, must have total ridge measure at least \(n(n-1)2^{n-1}\). We prove this for every orthogonal product of simplices containing the unit ball, with no other face-distance assumptions, and consequently for every bounded convex polytope with nonobtuse dihedral angles containing the unit ball. In particular every admissible tangential polytope satisfies the conjecture, without the central-symmetry assumption used in the author's Proposition 5.3. Equality in these classes is attained precisely by the centered unit cube up to orthogonal transformation. The unrestricted conjecture for general admissible polytopes remains open here.

The source is M. Zwierzyński, *A Sharp Surface-Area Extension of Vaaler's Theorem*, arXiv:2609.27798v1, https://arxiv.org/html/2609.27798v1 , §5. The surface-area inequality itself is established there in all dimensions using the Rogers–Karasev flag comparison; that result is not re-proved or claimed new. Proposition 5.3 proves the ridge inequality for centered orthotopes and for admissible centrally symmetric tangential polytopes. The new sufficient classes concern nonsymmetric and nontangential products, and all tangential admissible polytopes. The general fixed-volume face-measure comparison for simplices is closely related to the simplicial inequalities credited in that source (L. Dalla and N.K. Tamvakis, *An isoperimetric inequality in the class of simplicial polytopes*, Math. Japon. 44 (1996), 569–572); we include an elementary determinant proof of the needed simplex comparisons for self-containment, without a separate priority claim for classical simplex inequalities.

## 1. Statement

For a full-dimensional polytope \(P\) in \(\mathbb R^n\), let \(\Phi_j(P)\) be the sum of the \(j\)-dimensional Euclidean measures of its \(j\)-faces, with \(\Phi_n(P)=|P|\) and \(\Phi_0(P)\) the number of its vertices.

**Theorem.** Let \(n\ge3\) and \(P\subset\mathbb R^n\) be an orthogonal Cartesian product of one or more positive-dimensional Euclidean simplices (up to an overall translation and orthogonal coordinate change). Assume \(B_2^n\subset P\). Then
\[
 \Phi_{n-2}(P)\ge 2^n\binom n2=n(n-1)2^{n-1}.
\tag{1}
\]
Equality holds iff \(P\) is the centered cube \([-1,1]^n\) up to orthogonal transformation.

**Corollary.** Inequality (1) and its equality statement hold for every full-dimensional bounded convex polytope containing \(B_2^n\) whose internal dihedral angle at every ridge is at most \(\pi/2\). They thus hold for every admissible tangential polytope in the sense of Zwierzyński's conjecture, without central symmetry.

## 2. Measure comparison for simplices

For reference let \(S_d\) denote a regular \(d\)-simplex of inradius one. Its side length is \(\sqrt{2d(d+1)}\), and its volume is
\[
 v_d=\frac{d^{d/2}(d+1)^{(d+1)/2}}{d!}.
\tag{2}
\]
We prove that any \(d\)-simplex containing a Euclidean unit ball has at least the corresponding total measure of \(S_d\) in every face dimension.

### 2.1 Regular simplex minimizes volume for a prescribed inscribed ball

Translate the center of the contained unit ball to zero. For a simplex \(S\) containing zero in its interior, let \(\lambda_0,\ldots,\lambda_d>0\), \(\sum\lambda_i=1\), be the barycentric coordinates of zero. Its polar \(S^\circ=\{u:u\cdot x\le1\ (x\in S)\}\) obeys the exact volume product
\[
 |S||S^\circ|=\frac{1}{(d!)^2\prod_{i=0}^d\lambda_i}
 \ge \frac{(d+1)^{d+1}}{(d!)^2}.
\tag{3}
\]
To derive the identity, use an affine coordinate change mapping the simplex before translating its chosen interior point to the standard simplex \(\operatorname{conv}(0,e_1,\ldots,e_d)\). The corresponding chosen point is \(p=(\lambda_1,\ldots,\lambda_d)\). The polar of the standard simplex shifted by \(-p\) has vertices \(-e_i/\lambda_i\) for \(i=1,\ldots,d\), and \(\mathbf 1/\lambda_0\), where \(\mathbf1\) is the vector of ones. Taking their difference columns relative to the last vertex gives a determinant of absolute value
\[
 \left(\prod_{i=1}^d\lambda_i^{-1}\right)
 \left(1+\lambda_0^{-1}\sum_{i=1}^d\lambda_i\right)
 =\left(\prod_{i=0}^d\lambda_i\right)^{-1}
\]
by the rank-one determinant formula. Multiplication by \(1/d!\) gives the polar volume, and the standard simplex has volume \(1/d!\). The affine linear determinant cancels from the volume product under polarity. The inequality follows from the arithmetic-geometric mean.

Because \(S\supset B_2^d\), its polar simplex is contained in the unit ball. The maximal volume of a simplex with vertices \(x_0,\ldots,x_d\) in that ball is
\[
 \frac{\sqrt{d+1}}{d!}\left(\frac{d+1}{d}\right)^{d/2}.
\tag{4}
\]
Here is the usual short proof. Let \(X\) have columns \(x_i-\bar x\), where \(\bar x\) is their mean. The simplex volume satisfies
\[
 (d!)^2 |\operatorname{conv}\{x_i\}|^2=(d+1)\det(XX^{\mathsf T}).
\]
Indeed if \(E\) is the \(d\times d\) matrix with columns \(x_i-x_0\), then \(XX^{\mathsf T}=E(I-\mathbf1\mathbf1^{\mathsf T}/(d+1))E^{\mathsf T}\) and the middle determinant is \(1/(d+1)\). The trace of \(XX^{\mathsf T}\) is \(\sum|x_i|^2-(d+1)|\bar x|^2\le d+1\). Arithmetic-geometric mean of its eigenvalues gives (4), attained by a centered regular inscribed simplex. Combining (3) and (4) yields \(|S|\ge v_d\), and the regular simplex circumscribed about the unit ball attains this value. Formula (2) also follows directly from its side length.

### 2.2 Every total face measure is minimized at a regular simplex of fixed volume

Let \(S_0\) be any regular \(d\)-simplex and \(S=A S_0+b\) an arbitrary simplex, with \(A\) invertible. Fix a face dimension \(1\le j\le d\). All the \(j\)-faces of \(S_0\) have equal \(j\)-measure. Let \(E_1,\ldots,E_M\) be their \(j\)-dimensional direction subspaces, \(M=\binom{d+1}{j+1}\), and denote their orthogonal projections by \(P_\nu\). The regular-simplex symmetry gives
\[
 \sum_{\nu=1}^M P_\nu=\frac{Mj}{d}I_d .
\tag{5}
\]
For an elementary verification, model the simplex by the standard \(d+1\) basis vectors in the affine hyperplane \(\sum x_i=1\); its direction space is \(\sum x_i=0\). The sum of projections is invariant under every coordinate permutation, and extends by zero on the line of all ones. A matrix invariant under all these permutations has constant diagonal and constant off-diagonal entries, so is scalar on the sum-zero hyperplane. Its trace \(Mj\) gives (5).

Write \(G=A^{\mathsf T}A>0\) and use an orthonormal eigenbasis \(e_i\) of \(G\), with eigenvalues \(\mu_i>0\). For an orthonormal basis matrix \(U\) of any \(j\)-subspace \(E\), Cauchy–Binet gives
\[
 \det(U^{\mathsf T}G U)
 =\sum_{|I|=j}p_I\prod_{i\in I}\mu_i,\qquad
 p_I=(\det U_I)^2\ge0,\quad \sum p_I=1.
\tag{6}
\]
Also \(\sum_{I\ni i}p_I=|P_E e_i|^2\). This follows either by differentiating the Cauchy–Binet formula for \(\det(U^{\mathsf T}\operatorname{diag}(s)U)\) at \(s_1=\cdots=s_d=1\), or by the determinant derivative \(\operatorname{tr}(U^{\mathsf T}e_i e_i^{\mathsf T}U)=|P_E e_i|^2\). The weighted arithmetic-geometric mean in (6) yields
\[
 \det(U^{\mathsf T}G U)\ge \prod_i\mu_i^{|P_Ee_i|^2}.
\tag{7}
\]
The factor by which \(A\) scales \(j\)-dimensional measure on \(E\) is the square root of this determinant. Multiplying the factors (7) over all \(M\) face directions and using (5), their geometric mean is at least
\[
 \prod_i\mu_i^{j/(2d)}=|\det A|^{j/d}.
\]
Their arithmetic mean is at least the same. Since the original faces have equal measure, this gives
\[
 \Phi_j(S)\ge \Phi_j(S_0)\left(\frac{|S|}{|S_0|}\right)^{j/d}.
\tag{8}
\]
For \(j=0\) both simplices have \(d+1\) vertices, so the corresponding inequality holds as equality. Combining §2.1 with \(S_0=S_d\) gives \(\Phi_j(S)\ge\Phi_j(S_d)\) for every \(j\) whenever \(S\) contains a unit ball.

## 3. Explicit top three coefficients for a simplex

The volume (2) satisfies \(v_1=2\), \(v_2=3\sqrt3>4\), and \(v_d>2^d\) for every \(d\ge2\). For example
\[
 \frac{v_{d+1}}{v_d}
 =\frac{d+2}{d+1}(1+2/d)^{d/2}>2\qquad(d\ge2)
\]
by Bernoulli's inequality, and the case \(d=2\) is explicit. As \(S_d\) has all its facet distances equal to one, the pyramid volume formula gives \(\Phi_{d-1}(S_d)=d v_d\ge d2^d\). Hence for every simplex \(S\) containing a unit ball,
\[
 \Phi_d(S)\ge2^d,\qquad \Phi_{d-1}(S)\ge d2^d,
\tag{9}
\]
with strict inequalities for \(d\ge2\); when \(d=2\) the stronger perimeter bound is \(6\sqrt3\).

For \(d\ge3\), the regular simplex has \(\binom{d+1}{2}\) ridges, each a regular \((d-2)\)-simplex with side length \(\sqrt{2d(d+1)}\). Thus
\[
 \Phi_{d-2}(S_d)
 =\frac{d(d+1)}2\frac{\sqrt{d-1}\,[d(d+1)]^{(d-2)/2}}{(d-2)!}.
\tag{10}
\]
It strictly exceeds the cube's corresponding \(d(d-1)2^{d-1}\). Indeed arithmetic-geometric mean of \(1,\ldots,d-2\) bounds
\[
 (d-2)!\le ((d-1)/2)^{d-2}.
\]
Dividing (10) by the desired cube constant gives the lower bound
\[
 \frac{d+1}{4\sqrt{d-1}}
 \left(\frac{\sqrt{d(d+1)}}{d-1}\right)^{d-2}
 \ge \frac{\sqrt2}{2}
 \left(1+\frac{1}{d-1}\right)^{d-2}
 \ge \frac{3\sqrt2}{4}>1.
\tag{11}
\]
The first inequality uses \(d+1=(d-1)+2\ge2\sqrt{2(d-1)}\) and \(\sqrt{d(d+1)}\ge d\); the second is Bernoulli and \(d\ge3\). By (8),
\[
 \Phi_{d-2}(S)> 2^d\binom d2\quad(d\ge3).
\tag{12}
\]
For \(d=2\), on the other hand, the triangle has \(\Phi_0(S)=3\), one less than the square's four, exactly the elementary obstruction recognized in the original conjecture.

## 4. Orthogonal products: the triangle deficits are dominated

Let \(P=S_1\times\cdots\times S_k\) with orthogonal factor spaces of dimensions \(d_i\ge1\), \(\sum_i d_i=n\). We absorb any overall translation into the factor coordinates. Since \(P\) contains the centered unit ball, projection to each factor space shows \(S_i\) contains a unit ball there.

Normalize the top three coefficients in each factor by
\[
 A_i=\Phi_{d_i}(S_i)/2^{d_i},\quad
 B_i=\Phi_{d_i-1}(S_i)/2^{d_i},\quad
 C_i=\begin{cases}
 \Phi_{d_i-2}(S_i)/2^{d_i},&d_i\ge2,\\
 0,&d_i=1.
 \end{cases}
\]
Faces of a Cartesian product are products of faces; under an orthogonal product, their Hausdorff measures multiply. This standard face-polynomial property is also used in Zwierzyński's Proposition 5.1. Extracting the codimension-two coefficient gives exactly
\[
 \frac{\Phi_{n-2}(P)}{2^n}
 =\sum_i C_i\prod_{j\ne i}A_j+
   \sum_{i<j}B_iB_j\prod_{\ell\ne i,j}A_\ell
 \ge\sum_i C_i+\sum_{i<j}B_iB_j ,
\tag{13}
\]
since \(A_j\ge1\) and all coefficients are nonnegative.

Let \(T=\{i:d_i=2\}\) and \(t=|T|\). By (9)–(12), writing \(\alpha=3\sqrt3/2-2>1/4\), we have
\[
 B_i\ge d_i+\alpha\,1_{i\in T},\qquad
 C_i\ge\binom{d_i}{2}-\tfrac14 1_{i\in T},
\tag{14}
\]
with strict ridge inequality for every \(d_i\ge3\). Therefore the right side of (13) is at least
\[
 \begin{aligned}
 &\sum_i\binom{d_i}{2}+\sum_{i<j}d_id_j
 -\tfrac t4+\alpha\sum_{i\in T}\sum_{j\ne i}d_j
 +\alpha^2\binom t2\\
 &=\binom n2+t\big(\alpha(n-2)-\tfrac14\big)
 +\alpha^2\binom t2
 \ \ge\ \binom n2,
 \end{aligned}
\tag{15}
\]
where \(n\ge3\). This proves (1); every triangle deficit is more than compensated by its cross terms with the other factors.

For equality, if any \(d_i=2\), (15) is strict, and if any \(d_i\ge3\), (14)'s ridge estimate is strict, hence (13) is strict as well. Thus all factors are intervals. Each has length at least two, and if any has length greater than two, some term in the second sum of (13) is strictly greater than its cube value: choose this factor among the volume terms and two other distinct interval factors as the boundary terms, possible since \(n\ge3\). Consequently equality forces all intervals to have length two. Each contains the corresponding projection of the centered unit ball, the interval \([-1,1]\), so it is exactly that centered interval. Conversely this centered cube attains equality. The theorem follows.

## 5. All nonobtuse polytopes and tangential admissible polytopes

We use the established acute-polyhedron classification as stated in D.V. Alekseevskij, E.B. Vinberg and A.S. Solodovnikov, *Geometry of Spaces of Constant Curvature*, in *Geometry II*, Encyclopaedia of Mathematical Sciences (Springer, 1993), printed pp.106–107, Theorems 1.4 (attributed to Andreev) and 1.5, accessible at https://djvu.online/file/S7y9l8qGTUGD7 . Theorem 1.4 explicitly gives the passage from nonobtuse internal dihedral angles on all ridges to an acute-angled family of defining halfspaces; this checks the hypothesis even for hyperplanes of nonadjacent facets. Theorem 1.5 states that a nondegenerate acute-angled Euclidean polyhedron is an orthogonal direct product of simplices and a simplicial cone. A bounded full-dimensional polytope is nondegenerate and has no positive-dimensional cone factor, hence is a product as in the theorem proved above. This is a classical structural antecedent, not a classification claimed here.

Finally suppose \(P\) is admissible in Zwierzyński's sense and every facet is at distance one from the origin. It contains \(B_2^n\). For any two facets meeting in a ridge, let \(u,w\) denote their distinct unit outward normals and \(c=u\cdot w\in(-1,1)\). Their supporting equations are \(u\cdot x=w\cdot x=1\); the ridge's affine hull is their hyperplane intersection. The point of that affine space nearest the origin is \((u+w)/(1+c)\), and the squared distance is \(2/(1+c)\). The codimension-two admissibility condition gives \(2/(1+c)\ge2\), so \(c\le0\). The internal dihedral angle of these halfspaces is therefore at most \(\pi/2\). This puts the entire admissible tangential class, not only centrally symmetric members, within the nonobtuse theorem, proving the corollary.

The full ridge conjecture remains unresolved by this argument for admissible polytopes that are not orthogonal products of simplices and have some obtuse internal dihedral angles.


## 6. Exact finite answer to the higher-skeleton question within the nonobtuse class

The original paper's Question 5.5 asks for which pairs \((n,k)\) the cube value \(2^n\binom nk\) is a lower bound for the total \((n-k)\)-face measure of every admissible polytope, simultaneously for all codimensions up to a threshold. In the whole orthogonal-product-of-simplices class, and hence in the admissible nonobtuse class, the minimum in every dimension and codimension has the following explicit finite characterization.

For each positive integer \(d\), put
\[
 F_d(t)=\sum_{j=0}^{d}\binom{d+1}{j+1}
   \frac{\sqrt{j+1}\,[d(d+1)]^{j/2}}{j!}\,t^j .
\tag{16}
\]
This is exactly the face polynomial of the regular \(d\)-simplex with inradius one, including its vertex count at \(j=0\) and volume at \(j=d\). For integers \(0\le k\le n\), define
\[
 m_{n,k}=
 \min_{\substack{s\ge1,\ d_1,\ldots,d_s\ge1\\ \sum d_i=n}}
 [t^{n-k}]\prod_{i=1}^s F_{d_i}(t),
\tag{17}
\]
where the minimum can be taken over ordinary integer partitions of \(n\), since factor order does not matter.

**Corollary.** The least total \((n-k)\)-face measure among all orthogonal products of simplices containing the unit ball equals \(m_{n,k}\). This same number is the least among all admissible nonobtuse polytopes (with every face-distance condition of Question 5.5). In particular the restricted cube-value question for these classes is decided exactly by comparing (17) with \(2^n\binom nk\); there is always an attaining product of centered regular simplices.

Indeed §2 shows that for any given factor dimension the face polynomial of a simplex containing the unit ball dominates \(F_d\) coefficientwise. Since the coefficients are nonnegative, multiplication preserves this coefficientwise order, and the exact Cartesian product rule gives the lower bound (17) for any product. Conversely the orthogonal product of the centered regular unit-inradius simplices for any minimizing partition contains the unit ball and attains that value.

It also satisfies the full admissibility hypotheses. In a centered regular \(d\)-simplex of inradius one, the vertices \(v_i\) satisfy \(|v_i|=d\), \(v_i\cdot v_j=-d\) for \(i\ne j\). The closest point of the affine hull of a codimension-\(r\) face is the mean of its \(d+1-r\) vertices: that mean is perpendicular to every vertex difference by the constant pairwise inner products. Its squared distance from the origin is
\[
 \frac{d r}{d+1-r}\ge r\qquad(1\le r\le d).
\tag{18}
\]
For the full factor itself use \(r=0\) and distance zero. In an orthogonal product, every face is a product of factor faces, its codimension is their sum, and the squared distance from the origin to its affine hull is the sum of the corresponding squared distances. Thus (18) proves admissibility of every attaining product. A regular simplex has nonobtuse internal dihedral angles, and orthogonal products preserve this property (cross-factor dihedrals are right), so these products belong to the admissible nonobtuse class. Conversely every bounded nonobtuse polytope is such an orthogonal simplex product by the established classification in §5. This proves both minima.

The formula gives a finite exact algorithm for every \((n,k)\) by enumerating integer partitions and comparing finitely many explicit real algebraic coefficients (square roots and rational combinations), with one attaining partition. In particular the largest codimension for simultaneous validity of the cube inequalities within the nonobtuse class is obtained by testing (17) in order of \(k\). This is an exact restricted characterization, not an assertion that the unrestricted Question 5.5 reduces to these polytope classes.

## Independent verification receipt
Three independent cold reconstructions (discovery, combinatorics, and prior lanes) and director cold reconstruction all returned HARD on the complete 17,785-byte mathematical text, including the all-codimension product minimization in Section 6. The exact classical nonobtuse polytope decomposition is used with the cited Andreev/Vinberg/Alekseevskij–Solodovnikov attribution, not claimed as new. Current primary arXiv:2609.27798v1 Section 5 and Proposition 5.3 directly inspected; orthotope and centrally symmetric tangential prior credited. The current broad WRS 14,045 / AIRR 5,340 index search found no exact matching nonobtuse ridge theorem. The unrestricted ridge conjecture and unrestricted higher-codimension Question 5.5 remain open.
Canonical repository broad Zwierzyński/Vaaler/ridge/nonobtuse title-path check also returned no matching prior packet on the director's fresh main tree.
