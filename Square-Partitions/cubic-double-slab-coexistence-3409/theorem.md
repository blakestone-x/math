# The Double Slab persists across all scalar slab ties on the cubic three-torus

## 1. Results

Let \(T^3=\mathbb R^3/\mathbb Z^3\). A partition \(\mathcal E=(A,B,E)\) has three positive prescribed volumes \(\mathbf v=(a,b,d)\) summing to one. Its interface area is \(P=\tfrac12(P_A+P_B+P_E)\), where \(P_i\) is the full perimeter of chamber \(i\). All sets are understood up to null sets. The **Double Slab** is a partition into three consecutive coordinate slabs, whose interfaces are three parallel unit flat two-tori. It has \(P=3\) for every volume triple. Write \(\mathcal I(\mathbf v)=\min P\).

**Theorem.**

1. There is a uniform open neighborhood, in the positive volume simplex, of the whole closed triangle
   \[
                  K=\{\mathbf v:\min(a,b,d)\ge1/\pi\}
   \]
   on which every minimizer is a Double Slab. In particular this is a strict extension across each scalar tube–slab tie, including the vertices with two tied chamber volumes. More quantitatively, for any reference Double Slab of minimum width \(\rho\), every finite-perimeter partition of area at most \(3\) at mismatch volume less than \(\rho^3/192\) from it is itself a Double Slab. This local assertion does not fix the competing volumes.

2. On the equal-volume section \((u,u,1-2u)\), as \(u\) decreases from \(1/3\), there is a first boundary of the strict inequality \(\mathcal I(u,u,1-2u)<3\). Denote it by \(u_*\). Then
   \[
      u_C:=\frac{3-\pi/3-\sqrt3/2}{4}\ \le u_*<1/\pi .
   \]
   At \(u_*\), a Double Slab and a non-slab minimizer coexist. All non-slab minimizers with these volumes have mismatch volume at least \(u_*^3/192\) from every Double Slab of these volumes. If \(u_*=u_C\), the explicit equal-area Cylinder Strings are global minimizers at coexistence. If \(u_*>u_C\), no non-slab minimizer there has any nontrivial continuous translation invariance.

3. Hold \((u_*,u_*,1-2u_*)\) fixed. Give the two interfaces against \(E\) tension \(1-\epsilon\) and the \(A,B\) interface tension \(1+2\epsilon\), with \(-1/2<\epsilon<1/4\). Let \(G(\epsilon)\) be the weighted minimum. Then \(G(\epsilon)=3\) for \(\epsilon\le0\), and the only minimizers for \(\epsilon<0\) are Double Slabs. For \(\epsilon>0\) one has \(G(\epsilon)<3\). The left derivative at zero is \(0\), and the right derivative is explicitly
   \[
          G'_+(0)=6-3\max\{P_E(\mathcal F):
                   \mathcal F\text{ is an isotropic minimizer
                   at }(u_*,u_*,1-2u_*)\}<0.
   \]
   Thus the coexistence causes an exact corner as the relative surface tensions vary, at fixed volumes. No derivative discontinuity for the *isotropic* profile along the volume section is asserted.

For the volume neighborhood in part 1, the corresponding theorem is also exact on **every orthogonal rectangular three-torus**: every minimizer is a Double Slab perpendicular to a longest coordinate direction. Further rectangular equality cases at \(u_*\) are described in §6.

## 2. An explicit BV basin for a Double Slab

Use a coordinate splitting \(T^3=T^2\times T^1\) with the reference slabs perpendicular to the last coordinate \(t\). Let \(\lambda\) be the projection onto \(T^1\) of the total area measure of the three interfaces, counted once. Let \(\lambda_t,\lambda_x\) be projections of the same area measure weighted respectively by \(|\nu_t|\) and by \(|\nu_x|\), where \(\nu=(\nu_x,\nu_t)\) is either unit normal at an interface point. Thus \(\lambda\ge\lambda_t,\lambda_x\). For chamber \(i\) put \(a_i(t)=|\mathcal E_i\cap(T^2\times\{t\})|\). BV structure and slicing [BV] give
\[
           \lambda_t\ge |Da_i|,
       \qquad
           \lambda_x\ge P_{T^2}(\mathcal E_i(t))\,dt.       \tag{1}
\]
Indeed a single chamber uses each of its incident interfaces once, and projecting its signed vertical derivative gives \(Da_i\). Slicing its horizontal derivative gives the second inequality. The functions \(a_i\) have bounded variation.

We only need
\[
          P_{T^2}(F)\ge 2\sqrt2\,\sqrt w
                     \qquad(0\le w=|F|\le1/64).           \tag{2}
\]
For a finite-perimeter set, cut on one regular slice in each coordinate. The expected sum of the two cut traces under uniform independent translations is \(2w\), so choose regular cuts with sum at most \(2w+\zeta\). Unwrap into a unit square and extend the set by zero to the plane. The additional perimeter is at most twice the cut sum; the volume is unchanged. Planar isoperimetry and then \(\zeta\downarrow0\) give \(P_{T^2}(F)\ge2\sqrt{\pi w}-4w\). For \(w\le1/64\), \(2\sqrt\pi-4\sqrt w\ge2\sqrt\pi-1/2>2\sqrt2\), proving (2).

We use the one-dimensional trace estimate [3382, §2]. In its notation, if \(f\) is nonnegative BV, \(0\le f\le M\) almost everywhere on \(I=(p,q)\), and \(\lambda\ge |Df|\), \(\lambda\ge c\sqrt f\,dt\), then
\[
         4\sqrt M<c|I|
         \quad\Longrightarrow\quad
         \lambda(I)\ge f(p)+f(q),                         \tag{3}
\]
at endpoints of continuity of \(f\) carrying no atoms of \(\lambda\). The inequality is strict if the essential infimum of \(f\) on \(I\) is positive. To recall why: at zero essential infimum, split the variation at points tending to zero. Otherwise let \(m_0>0\) be the essential infimum and suppose \(\lambda(I)\le f(p)+f(q)\). Smooth with a nonnegative approximate identity and work on the inward-trimmed interval. At an interior Lebesgue point \(s\), split \(\lambda_\delta/\sqrt{f_\delta}\) using the nonnegative differences \(\lambda_\delta+f_\delta'\) to the left and \(\lambda_\delta-f_\delta'\) to the right. Divide those differences by \(\sqrt{m_0}\) to upper-bound, and integrate the remaining signed \(f_\delta'/\sqrt{f_\delta}\) exactly. Pass to the limit by endpoint continuity and absence of atoms, and take \(f(s)\downarrow m_0\). This bounds the integral in the limit above by \(2(\sqrt{f(p)}+\sqrt{f(q)}-\sqrt{m_0})\le4\sqrt M\). On the other hand \(\lambda_\delta\ge c(\sqrt f)_\delta\) and Fatou give lower limit at least \(c|I|\). This proves the strictness assertion as well.

Let \(\Delta=\tfrac12\sum_i|\mathcal E_i\mathbin\triangle S_i|\) for the reference Double Slab \(\mathcal S=(S_i)\). This is the volume where the label differs. If \(\Delta=0\) there is nothing to prove. Suppose \(0<\Delta<\rho^3/192\) and put \(\eta=8\Delta/\rho\). In the first and last quarters of each reference slab, choose times \(p_i,q_i\) where \(f_i=1-a_i\) is at most \(\eta\). Each quarter has length at least \(\rho/4\), and the integral of \(f_i\) there is at most \(\Delta\), so suitable times have positive measure. Also choose them as continuity points of all marginal BV functions, with no atoms of \(\lambda\). The disjoint intervals \(I_i=(p_i,q_i)\) have lengths at least \(\rho/2\).

If \(\lambda(I_i)>f_i(p_i)+f_i(q_i)\), the desired trace bound on this interval is strict already. Otherwise (1) shows \(f_i\le3\eta=:M\) almost everywhere on \(I_i\). Here \(M<\rho^2/8\le1/72<1/64\). Apply (2) to the complement of the slice of chamber \(i\) and then (1), giving \(\lambda\ge2\sqrt2\,\sqrt{f_i}\,dt\) on \(I_i\). The strict assumption on \(\Delta\) gives \(4\sqrt M<\sqrt2\,\rho\le2\sqrt2\,|I_i|\). This proves (3) on each \(I_i\), with equality only if \(\operatorname{ess\,inf}_{I_i} f_i=0\).

On each intervening arc from \(q_i\) to \(p_j\) where \(i,j\) are consecutive reference labels, \(a_i(q_i)=1-f_i(q_i)\) and \(a_i(p_j)\le f_j(p_j)\). Thus (1) gives cost on that arc at least \(1-f_i(q_i)-f_j(p_j)\). Add the estimates on the three arcs and the three interiors. All endpoint errors cancel, so \(P\ge3\).

If \(P\le3\), equality holds everywhere. In each \(I_i\) choose a sequence of regular times where \(a_i\to1\). Using just \(\lambda_t\ge|Da_i|\) on the three arcs between successive chosen nearly pure times gives \(\lambda_t(T^1)\ge3\) in the limit. Thus equality \(P=\lambda_t(T^1)\) forces \(|\nu_t|=1\) almost everywhere on the interfaces, and hence the horizontal distributional derivatives of every chamber vanish. Slicing on the connected horizontal torus shows all labels depend only on \(t\). A finite-perimeter positive three-label circle partition has at least three unit jumps, and exactly three at equality. Each label then occupies one interval. This proves the asserted basin and explicitly covers arbitrarily thin connecting channels or satellite components.

## 3. The open volume neighborhood and coexistence

The exact single-chamber theorem [O, Theorem 1.1] gives the scalar profile
\[
 I_{\mathrm{sc}}(V)=\min\{(36\pi)^{1/3}w^{2/3},\,2\sqrt{\pi w},\,2\},
                    \qquad w=\min(V,1-V).
\]
For \(1/\pi<V\le1/2\) only coordinate slabs minimize. At \(V=1/\pi\) there is exactly the additional circular tube type, around a shortest (coordinate) geodesic, of radius \(1/\pi\). For \(\mathbf v\in K\), each chamber volume is at most \(1-2/\pi<1/2\), so \(P_i\ge2\) for every \(i\). Equality \(P=3\) forces scalar equality for all chambers. At least the largest chamber, of volume at least \(1/3\), is a coordinate slab. Any two disjoint positive coordinate slabs have parallel axes of their normals, since slabs with distinct coordinate normals intersect in positive volume.

If exactly one chamber is a tube, the other two slabs are parallel. A tube disjoint from them cannot run along their normal circle; for any parallel-to-face tube direction its normal-coordinate projection is an interval of width \(2/\pi\). The available projected complement has total width only \(1/\pi\), impossible. If there are two tubes, their volumes are both \(1/\pi\) and the complement of the remaining slab is an interval of width \(2/\pi\) in its normal coordinate. Both tube axes must run parallel to the faces and at the midpoint of that interval. If their coordinate directions are distinct, their axis geodesics intersect. If they are the same, the transverse in-face distance of the axes is at most \(1/2<2/\pi\). In either case the open tubes overlap, again impossible. Thus all equality partitions on \(K\) are Double Slabs.

The isotropic minimum is continuous on the positive simplex. Lower semicontinuity follows by BV compactness of minimizers with \(P\le3\). For the upper bound use local smooth volume corrections on two distinct pairwise regular interface patches of a fixed minimizing cluster. The adjacency graph is connected: otherwise a nonempty proper union of positive labels would have perimeter zero. Choose a spanning tree of two pair types and smooth bumps on their disjoint patches. The first volume-derivative vectors are nonzero multiples of the corresponding signed difference vectors of the tree and hence span the constraint plane; the inverse function theorem gives exact nearby volumes with vanishing area error. Existence of minimizers is also immediate from BV compactness. The local regular patches are provided by the usual compact flat-manifold cluster regularity [A, §1.1] (singular sets carry zero interface area).

If the claimed open volume neighborhood of \(K\) failed, there would be non-slab minimizers at volumes tending to \(K\). Pass to a convergent subsequence of fractions in this compact triangle and then to an \(L^1\) limit of partitions. By lower semicontinuity the limit has \(P\le3\), and by the preceding equality analysis it is a Double Slab. The basin of §2 then forces the approximants to be Double Slabs, a contradiction. In particular there exists a uniform \(\delta>0\) such that every positive triple with all entries at least \(1/\pi-\delta\) has only Double Slab minimizers; for example this follows by contradiction and compactness of the simplex if no such \(\delta\) exists.

For the equal-volume section let \(k_0=\pi/3+\sqrt3/2\), so \(u_C=(3-k_0)/4\). There is a period-one planar equal-area standard chain whose two enclosed areas are \(u\) and whose interface length is \(4u+k_0\) for \(u\) sufficiently close to \(u_C\). Directly, set the chart chords of [3366, §2] to \(y=z=1/2,\ \delta=0,\ x=2u-M(\pi/6)/2\), where \(M(\pi/6)=\pi/3-\sqrt3/2\). The two transverse separators are straight and the four exterior arcs each bow out beyond their chord line. The combined transverse width is at most \(x+\tfrac12\tan(\pi/12)<1\) for \(x<1/2\), so this drawing embeds on the square torus. Indeed the exterior arcs are graphs over their two separate axial intervals and meet the straight separators only at their endpoints. At \(u_C\), \(x=3/2-\pi/3\) lies strictly between 0 and \(1/2\); therefore the same drawing is available slightly below \(u_C\). The area and length follow from the two circular segments of each bounded cell. Multiplying by a unit orthogonal circle gives a Cylinder String of area \(4u+k_0\), strictly below \(3\) immediately below \(u_C\).

Define \(u_*=\sup\{0<u<1/3:\mathcal I(u,u,1-2u)<3\}\). It satisfies \(u_*\ge u_C\) by the preceding competitor and \(u_*<1/\pi\) by the open slab neighborhood. By continuity \(\mathcal I(u_*,u_*,1-2u_*)=3\). Take minimizers at deficient volumes tending to \(u_*\); their limit minimizes at \(u_*\). It is not a Double Slab, since otherwise §2 would force the area-deficient approximants to be Double Slabs. The same basin gives the stated positive separation for all non-slab minimizers at coexistence.

## 4. No hidden translation-invariant competitor on the diagonal

Here \(u_C\le u\le1/3\). We show that among all partitions invariant under a nontrivial continuous group of translations, the minimum is \(3\), with precisely the Double Slabs at \(u>u_C\), and Double Slabs and the coordinate Cylinder Strings at \(u=u_C\).

Invariance extends in \(L^1\) to the closed connected group generated by the translations by continuity, and the indicators factor through its quotient by Haar averaging. A three-dimensional closure is impossible. A two-dimensional closure is the kernel of the character \(x\mapsto k\cdot x\bmod1\) for a primitive integer vector \(k\), whose gradient has length \(|k|\). By coarea and congruence of fibres, every level torus has area \(|k|\). At least three interfaces occur on the quotient circle, and equality in the bound \(3|k|\ge3\) gives just the coordinate Double Slabs.

A one-dimensional closure has primitive integer generator \(v\in\mathbb Z^3\). Put
\[
 W=|v|,\qquad M=\min_{w\in\mathbb Z^3,\ v\times w\ne0}|v\times w|.
\]
The orthogonal projection of \(\mathbb Z^3\) onto \(v^\perp\) is a lattice, because \(v\) extends to an integer basis. The quotient has area \(1/W\) and systole \(M/W\) by the projected-length formula. All fibres have length \(W\); local flat product charts show that pullback multiplies areas of the quotient chambers and lengths of quotient interfaces by \(W\). After rescaling the quotient systole to one, the two smaller areas are \(u'=uW/M^2\), and the quotient perimeter scores must be multiplied by \(M\). Here \(1\le M\le W\), the latter using an integer coordinate vector nonparallel to \(v\) as a trial \(w\).

Apply the complete list of quotient minimizers in [3366]. The planar score is \(>3\): indeed even the sum of the three planar single-region bounds (for the two bounded cells and their union, divided by two) gives \(M F(u',u')\ge(2+\sqrt2)\sqrt{\pi uW}>3\), since \(u\ge u_C>13/50\) and \(W\ge1\). The lens score is \(2M+c\sqrt{uW}>3\), where \(c^2=8\pi/3-2\sqrt3>9/2\). To check the elementary strict constants one may use \(3<\pi<22/7\), \(7/5<\sqrt2\) and \(\sqrt3<7/4\).

Any minimizing chain encloses the two equal smaller masses on a shortest direction; its equal-area chart must have \(y=1/2\), by [3366, §2]. Its score is
\[
                  M(4u'+k_0)=4u\,W/M+k_0M .
\]
If \(M>1\), then \(W/M\ge1\), so it is strictly larger than \(4u+k_0\ge3\). If \(M=1\), again it is strictly larger unless \(W=1\). In the latter case the fibre is coordinate and length exactly \(3\) is possible only at \(u=u_C\), giving the stated coordinate Cylinder Strings. A minimizing band or hexagonal tiling has score \(3M\); equality requires \(M=1\). There an attaining cross product is a unit coordinate vector, so \(v\) has zero component in that coordinate, say \(v=(a,b,0)\) after permuting directions. Bezout gives a basis of the projected lattice with orthogonal lengths \(1/W\) in the first two coordinates and 1 in the third. Thus the quotient is rectangular and not hexagonal. If \(W>1\), its shortest curves are in the projected first-two-coordinate line; bands pull back to coordinate slabs normal to the third direction. If \(W=1\), the quotient is square and both shortest directions likewise give coordinate slabs. This exhausts all continuously invariant equality cases. Applying it at \(u_*\) proves the alternatives in part 2.

## 5. The surface-tension corner and the full flat-face equality test

At \(u_*\) the largest volume \(d=1-2u_*\) satisfies \(1/\pi<d<1/2\): it is at least \(1/3\) and \(u_*>13/50\). The two other scalar perimeters are strictly greater than \(1\) by [O] (their volumes lie in \((13/50,1/3)\)). Hence \(P_E\ge2\).

We claim that any isotropic minimizing cluster at these volumes with \(P_E=2\) is a Double Slab. By [O] the chamber \(E\) is precisely a coordinate slab. In a normalized cluster representative each of its entire flat faces is contained in the closed support of the cluster boundary: indeed it is the reduced boundary of the slab chamber. At every point of either face the tangent support of the cluster must contain the full tangent plane of that face, since the whole plane is already present at every sufficiently small scale. Taylor's local regularity [LM, Theorem 1.1] allows a plane, a \(120^\circ\) Y cone, or a tetrahedral T cone. The Y cone contains no whole plane: any candidate plane would have to be one of the three support planes of its half-planes, and those are distinct. Likewise the T cone has six distinct supporting planes for its six sectors. One way to see that they are distinct is that any three vectors from the center to the vertices of a regular tetrahedron are linearly independent. A different plane intersects each support plane in at most a line; a finite union of lines cannot cover a plane. And in a coincident support plane its single incomplete sector, together with finitely many lines from the other sectors, cannot cover it. Thus no singular point can occur on a flat face, including singularities arising as limits from the complementary slab.

At each regular point just one local smooth sheet separates two fixed labels. Since the entire flat face is in this sheet, the local sheet there is the flat face, and the other label is locally constant along the face. Connectedness of each face implies that it has one adjacent label throughout and hence constant one-sided traces. If the two faces saw the same label, the absent label would have its full interface only against the other non-\(E\) label, of area \(P-P_E=1\), contradicting its scalar bound \(>1\). Therefore opposite faces see different labels. In the complementary coordinate slab, slicing on vertical line segments from one face to the other gives their \(A,B\) interface area at least \(1\), because almost every segment has different endpoint traces. Here equality holds, so the sliced vertical projection exhausts the entire \(A,B\) area and its normals are vertical almost everywhere. Vanishing horizontal distributional derivatives then make \(A,B\) constant on almost every horizontal slice of this complementary slab, and exactly one unit jump is possible. This proves the claim.

Let \(P_{AB}=P-P_E\), the area of the \(A,B\) interface. The weighted area is
\[
        P_\epsilon=P+\epsilon(2P_{AB}-P_E)
                   =P+\epsilon(2P-3P_E)
                   =(1+2\epsilon)P-3\epsilon P_E.
\]
The stated tension range gives positive triangle coefficients: as a combination of chamber perimeters the coefficients are \((1+2\epsilon)/2,(1+2\epsilon)/2,1/2-2\epsilon\), all positive. Consequently compactness and lower semicontinuity give a weighted minimizer, and the infimum of these affine functions is finite and concave in \(\epsilon\). For \(\epsilon<0\), \(P\ge3\) and \(P_E\ge2\) give
\[
 P_\epsilon\ge (1+2\epsilon)\,3-6\epsilon=3,
\]
with equality only if \(P=3,\ P_E=2\), which is the Double Slab by the claim. For \(\epsilon>0\) take any of the non-slab isotropic minimizers from §3. It has \(P_E>2\), so this same test has \(P_\epsilon<3\).

For the exact right derivative, the set of isotropic minimizers is compact in \(L^1\), and each chamber perimeter is continuous along it: all three perimeters are lower semicontinuous and their sum is the fixed value \(6\). Thus the maximum of \(P_E\) is attained. Using one maximizing partition as a competitor gives the claimed upper slope. Conversely, take \(\epsilon_j\downarrow0\) and corresponding weighted minimizers \(\mathcal E_j\). Their isotropic areas tend to \(3\), because the weights converge uniformly to one and the weighted areas are at most \(3\). A subsequence converges in \(L^1\) to an isotropic minimizer; again the sum of the three perimeters converges, so each converges separately. Since
\[
 \frac{G(\epsilon_j)-3}{\epsilon_j}
       =\frac{P(\mathcal E_j)-3}{\epsilon_j}
                       +2P(\mathcal E_j)-3P_E(\mathcal E_j),
\]
the first term is nonnegative and the limit inferior of the latter two is at least the claimed slope. This proves the exact formula. In particular small positive-\(\epsilon\) weighted minimizers cannot approach the Double Slab orbit: otherwise the same limit argument would give a nonnegative limiting difference quotient instead of the strict negative derivative.

## 6. Rectangular consequence and scope

Let the rectangular periods be \(\ell_1,\ell_2,\ell_3>0\), \(L=\max_i\ell_i\), and \(V=\prod_i\ell_i\). Pull back competitors to the unit cube torus. The fractions do not change, and the physical area divided by \(V/L\) is obtained by integrating \(\sqrt{\sum_i (L/\ell_i)^2\nu_i^2}\) against the unit cube's interface measure. Thus at any fractions with unit-cubic minimum 3, the rectangular minimum is exactly \(3V/L\), achieved by slabs perpendicular to a longest coordinate. Equality requires a cubic minimizer and invariance in every direction with \(\ell_i<L\). In the open slab window of part 1, this specifies all minimizers. At \(u_*>u_C\) every noncubic rectangular aspect likewise has only slabs perpendicular to a longest direction, by §4. At \(u_*=u_C\), a noncubic rectangle with two equal longest sides also permits the Cylinder Strings using the unique shorter circle as invariant axis, by §4; if the longest side is unique, only Double Slabs remain by two independent invariances.

This settles an open part of the Double Slab region of [A, Conjecture 2.1 and Figure 2], with an unconditional coexistence and quantitative separation result. It does not identify \(u_*\) with \(u_C\), exclude additional nonproduct minimizers at \(u_C\), decide the Cylinder String onset in a different rectangular family, or prove the full ten-type cubic classification. The strict corner proved here is in an explicit tension parameter, not a claimed derivative of the isotropic volume profile.

### Sources

- [A] M. Carrión-Álvarez, J. Corneli, G. Walsh, and S. Beheshti, [Double Bubbles in the Three-Torus](https://genevieve.walsh.math.tufts.edu/papers/corneliproofs.pdf), §1.1 and §2, especially Conjecture 2.1 and Figure 2.
- [O] OpenAI, [The Isoperimetric Conjecture for the Cubic Flat Three-Torus](https://github.com/openai/math/blob/adc7f1241b42e322a6451854ab7e4b4c146bf78a/preprints/The-Isoperimetric-Conjecture-for-the-Cubic-Flat-Three-Torus-September-24-2026/build/paper.tex), Theorem 1.1 (pinned TeX); the full single-chamber classification, not a two-volume assertion.
- [LM] G. P. Leonardi and F. Maggi, [Improved convergence theorems for bubble clusters. II. The three-dimensional case](https://arxiv.org/pdf/1505.06709), Theorem 1.1 and equations (1.3)–(1.6) for local Taylor cones and normalized representatives.
- [BV] L. Ambrosio, N. Fusco, D. Pallara, Functions of Bounded Variation and Free Discontinuity Problems, Oxford University Press, 2000, Chapters 3–4.
- [3366] [Short axes and the double-bubble phase portrait of every flat two-torus](https://github.com/blakestone-x/math/blob/6447aa2c183b11ddc36acf35290994320d2338bf/Square-Partitions/flat-torus-phase-portrait-3366/theorem.md), §§2–4.
- [3382] [The slab lens for one small chamber on the cubic three-torus](https://github.com/blakestone-x/math/blob/210a1b82a0dd885b82a9b2400184287d1c119342/Square-Partitions/cubic-three-torus-slab-lens-3382/theorem.md), §2 only for the BV trace estimate.

A literature screen on December 17, 2026 for Double Slab and Cylinder String phase boundaries and cubic three-torus volume plateaux located the original numerical conjecture and the scalar theorem used here. This is not an assertion of historical priority, external peer review, or formal verification.
