# A direct convex construction of the almost translation-invariant set in Hollom's Komlós proof

Blake Stone — January 1, 2027

## Abstract

Hollom's exposition of the recent Komlós theorem asks for a direct geometric construction of a centrally symmetric set in a dimension-independent cube that has almost full overlap with each of its translations by twice a Euclidean sub-unit vector. We give such a set as a single level of a product of squared cosines. Its boundary is real analytic and strictly convex. The key is to choose the level by the coarea formula using a first Dirichlet eigenfunction, and use signed-permutation symmetry to turn its total perimeter bound into a simultaneous bound in every direction. A cube of half-width \(\pi/\delta\) suffices for overlap fraction \(1-\delta\), improving the quadratic order in \(1/\delta\) of Hollom's displayed tiled construction; no cube of half-width less than \(1/\delta-1\) can work even for arbitrary measurable sets. For convex sets the lower width is \(1/\delta\). We explain the connection to the classical Cheeger and isotropic-surface-area approach of Naor and others, and give an explicit near-homothetic version using convolution, crediting the recent general reverse-isoperimetry method of Su, Sun and Xiong. The proof concerns the construction asked for in Hollom's Question 3.4, not a new proof of the already established Komlós theorem or its optimal constant.

## 1. Source and exact statement

The precise primary source is L. Hollom [H], *Proving the Komlós conjecture slowly*, arXiv:2611.03427v2, December 11, 2026. Its Lemma 2.3 constructs a symmetric \(\delta\)-invariant set in a cube of half-width \(16\sqrt3\,\delta^{-2}\) for small \(\delta\), by putting many representative density superlevels into tiled translates. The author remarks on printed p.15 that with additional effort one can instead take one superlevel. His Question 3.4, printed p.17, explicitly asks for a direct and conceptually transparent construction of a symmetric \(K\subset[-C,C]^d\), with C independent of d, satisfying
\[
 |(K-u)\cap(K+u)|\ge .99|K|
                 \quad(\|u\|_2\le1).                         \tag{1}
\]
The \(\delta\)-invariance notation replaces .99 by \(1-\delta\), where \(0<\delta<1\).

Here and below \(|K|\) is d-dimensional Lebesgue measure. We require it to be strictly positive; a null set would make the overlap inequality vacuous. We use the closed cube for containment; changing a set by a null boundary does not affect any overlap volumes.

**Theorem 1 (one analytic convex level).** For each integer \(d\ge1\) and every \(C>0\), there is a number \(t\in(0,1)\) for which
\[
 K=K_{d,C,t}
   =\left\{x\in(-C,C)^d:
             \prod_{i=1}^d\cos^2\!\left(\frac{\pi x_i}{2C}\right)
                \ge t\right\}                                \tag{2}
\]
is a positive-volume convex body, invariant under every signed coordinate permutation, and
\[
 \frac{|K\setminus(K+v)|}{|K|}
             \le \frac{\pi\|v\|_2}{2C}
                    \quad\text{for every }v\in\mathbb R^d.     \tag{3}
\]
Its boundary is real analytic and, when \(d\ge2\), has positive principal curvatures. In particular \(C=\pi/\delta\) suffices for the \(\delta\)-invariant set, simultaneously in all d. For the literal \(0.99\) in (1) one may take \(C=100\pi\). The same t works for every direction; there is no direction-dependent selection of the level.

**Theorem 2 (optimal width order).** If a measurable \(K\subset[-C,C]^d\) of positive measure satisfies
\[
 |(K-u)\cap(K+u)|\ge(1-\delta)|K|\quad(\|u\|_2\le1),
\]
then \(C\ge1/\delta-1\) and more precisely,
\[
 \delta\ge\frac1{\lfloor C\rfloor+1}.                         \tag{4}
\]
If K is convex, then in fact
\[
 C\ge 1/\delta.                                               \tag{5}
\]
Thus the dimensional-uniform necessary and sufficient half-width is of order \(\delta^{-1}\) as \(\delta\downarrow0\) even if smooth convex sets are required. We do not determine its best absolute multiplicative constant. Theorem 1 is a direct answer to the question of constructing the set, not an algorithm for choosing Komlós signs.

## 2. One-line principle: total perimeter from an eigenfunction, directional perimeter from symmetry

Let \(\Omega=(-C,C)^d\), and on its closure define
\[
 \phi(x)=\prod_{i=1}^d\cos\!\left(\frac{\pi x_i}{2C}\right),
 \qquad F(x)=\phi(x)^2,
\]
extending both by zero outside. This \(\phi\) is the positive ground-state Dirichlet eigenfunction of the cube:
\[
 -\Delta\phi=\lambda\phi,\quad
 \lambda=\frac{d\pi^2}{4C^2},\quad \phi|_{\partial\Omega}=0.
                                                                    \tag{6}
\]
The identity follows by differentiating the product, and integration by parts gives \(\int_\Omega|\nabla\phi|^2=\lambda\int_\Omega\phi^2\). We only need this explicit test function and identity, so one does not need a separate eigenfunction existence theorem for the cube.

The function \(F\) is compactly supported and belongs to \(W^{1,1}(\mathbb R^d)\); it is continuous with zero boundary trace and its derivative on the cube is \(2\phi\nabla\phi\). By Cauchy–Schwarz,
\[
 \int_{\mathbb R^d}|\nabla F|
 =2\int_\Omega\phi|\nabla\phi|
 \le 2\left(\int_\Omega\phi^2
                \int_\Omega|\nabla\phi|^2\right)^{1/2}
 =\frac{\pi\sqrt d}{C}\int_{\mathbb R^d}F.                    \tag{7}
\]
This is exactly the ordinary Dirichlet-eigenvalue-to-perimeter coarea argument underlying one direction of Cheeger's inequality; the classical antecedent is not claimed as new.

For \(0<t<1\) let \(K_t=\{F\ge t\}\). Every such level is compact in the open cube and has positive volume, since \(F(0)=1\). Its boundary has measure zero: on the positive cube, \(-\log F\) is smooth and strictly convex, its gradient vanishes only at the origin and its level \(-\log t\) is positive. Thus either choice of weak or strict level gives the same volume. By the layer-cake identity and the coarea theorem,
\[
 \int_0^1 |K_t|\,dt=\int F,\qquad
 \int_0^1 P(K_t)\,dt=\int|\nabla F|,                            \tag{8}
\]
where \(P(K_t)\) is perimeter (ordinary boundary surface measure for these smooth bodies). Comparing (7) and (8), at least one \(t\in(0,1)\) has
\[
 P(K_t)\le\frac{\pi\sqrt d}{C}|K_t|.                           \tag{9}
\]
Indeed if the strict reverse inequality held almost everywhere on \((0,1)\) the positive weighted integral in (8) would contradict (7). This selects one level based only on the total perimeter and volume. No net of directions, random tiling or high-dimensional union bound enters.

The body K in (9) is invariant under all coordinate signs and permutations. Let \(\nu(x)\) be its outer Euclidean unit normal and \(dS(x)\) its surface measure. On the boundary define the symmetric positive matrix
\[
 M=\int_{\partial K}\nu(x)\nu(x)^{\mathsf T}\,dS(x).
\]
Changing the sign of the ith coordinate preserves K and transforms the normal accordingly. It follows that \(M_{ij}=0\) for \(i\ne j\). Permuting coordinates makes all diagonal entries equal. Since \(\operatorname{tr}M=P(K)\), this gives the exact elementary isotropy identity
\[
 M=\frac{P(K)}d I_d.                                         \tag{10}
\]
For any \(v\in\mathbb R^d\), by Cauchy–Schwarz,
\[
 \int_{\partial K}|v\cdot\nu(x)|\,dS(x)
 \le \sqrt{P(K)}\sqrt{v^{\mathsf T}Mv}
 =\frac{\|v\|_2}{\sqrt d}P(K).                               \tag{11}
\]
This is the known isotropic-surface-area argument, e.g. Giannopoulos–Papadimitrakis [GP] and Naor [N, Section 1.6.2]. Its role here is to remove the apparent \(\sqrt d\) in (9).

Finally the directional translation estimate for a convex body with smooth boundary is
\[
 \left\|1_K(\,\cdot-v)-1_K\right\|_{L^1}
         \le \int_{\partial K}|v\cdot\nu|\,dS.                 \tag{12}
\]
For completeness take \(v=re\) with \(r=\|v\|_2\) and \(e\) unit. On any line parallel to \(e\), the intersection with K is an interval of length \(\ell\) or empty. Its symmetric difference with its translate by r has length \(2\min(r,\ell)\), hence at most \(2r\) whenever the interval is nonempty. Integrating over the projection onto \(e^\perp\), this gives \(2r|\operatorname{Proj}_{e^\perp}K|\). The Cauchy projection formula gives \(2|\operatorname{Proj}_{e^\perp}K|=\int_{\partial K}|e\cdot\nu|\,dS\); alternatively this follows by the two graph sheets of the convex body's boundary. This proves (12). The same formula is the standard BV translation inequality and holds for arbitrary finite-perimeter sets, but no irregularity is needed here.

Since K and \(K+v\) have equal measure, their one-sided difference is exactly half their symmetric difference. Combining (9), (11), (12) proves
\[
 \frac{|K\setminus(K+v)|}{|K|}
 \le \frac{\|v\|_2}{2\sqrt d}\frac{P(K)}{|K|}
 \le \frac{\pi\|v\|_2}{2C},
\]
which is (3). In particular translating both \(K-u\) and \(K+u\) by u gives \(K\) and \(K+2u\); the last bound with \(v=2u\) is \(\pi\|u\|_2/C\). This proves all overlap assertions.

We verify the strict geometric claim explicitly: write
\[
 U(x)=-\log F(x)
     =-2\sum_{i=1}^d\log\cos\!\left(\frac{\pi x_i}{2C}\right).
\]
On \((-C,C)^d\),
\[
 \partial_i U=\frac{\pi}{C}\tan\!\left(\frac{\pi x_i}{2C}\right),
 \quad
 \partial_{ij}U
   ={\bf1}_{i=j}\frac{\pi^2}{2C^2}
                   \sec^2\!\left(\frac{\pi x_i}{2C}\right).   \tag{13}
\]
Thus U is real analytic, its Hessian is positive definite everywhere, and \(U\to+\infty\) near the cube boundary. Its gradient is nonzero on each level \(U=-\log t>0\). The analytic implicit function theorem gives the claimed boundary, and its second fundamental form on a tangent vector \(\zeta\) is \(D^2U(\zeta,\zeta)/|\nabla U|\), strictly positive for \(\zeta\ne0\). The body is strictly convex, smooth in the stated strong sense, and fully signed-permutation invariant because U is. This completes the direct construction.

The level t need not be expressed by an elementary closed-form constant. It is selected by the explicit one-dimensional coarea ratio \(P(K_t)/|K_t|\), and there is at least one value with (9). For example one may choose a slightly relaxed bound \((\pi+\varepsilon)\sqrt d/C\) and search over positive rational t: these smooth regular levels vary continuously in perimeter and volume on compact subintervals of \((0,1)\), so one can find a rational t satisfying the relaxed bound. None of this uses a probabilistic count of exponentially many signings.

## 3. Sharp-order lower bounds without assuming any regularity

Suppose that an arbitrary positive-volume measurable K in the stated cube satisfies the overlap requirement for all Euclidean sub-unit vectors. Use \(u=e_1\). Translating by \(u\) leaves the intersection volume unchanged, so
\[
 \|1_K-1_{K+2e_1}\|_1
   =2(|K|-|K\cap(K+2e_1)|)\le2\delta |K|.                    \tag{14}
\]
Let \(k=\lfloor C\rfloor+1\). Then \(2k>2C\), hence K and \(K+2ke_1\) are disjoint. By the translation invariance of the \(L^1\)-norm and the triangle inequality iterating (14),
\[
 2|K|=\|1_K-1_{K+2ke_1}\|_1
       \le k\|1_K-1_{K+2e_1}\|_1
       \le2k\delta |K|.
\]
Cancel the positive volume and obtain (4). Since \(\lfloor C\rfloor+1\le C+1\), one has the nonstrict consequence \(C\ge1/\delta-1\). The integer inequality is the precise assertion; the nonstrict endpoint cannot be excluded by this argument alone.

If K is convex, each fiber in the \(e_1\) direction is an interval of length \(\ell\le2C\). Its one-sided lost volume under shift by \(2e_1\) is \(\min(2,\ell)\). If \(C<1\), all such intervals lose their whole positive length, making overlap zero, impossible for \(0<\delta<1\). If \(C\ge1\), then
\[
 \min(2,\ell)\ge\ell/C\qquad(0\le\ell\le2C).
\]
Indeed when \(\ell\le2\) this reads \(\ell\ge\ell/C\), and when \(\ell\ge2\) it reads \(2\ge\ell/C\). Integrating over fibers, the lost fraction is at least \(1/C\), proving (5). Both bounds are independent of d and require only one direction. They establish the sharp order in \(\delta\), not equality of the upper and lower constants.

## 4. Broader spectral formulation and explicit near-homothetic smoothing

For context and a useful variant, the same two steps extend to symmetric convex domains invariant under an irreducible orthogonal group. The underlying geometric mechanism is already present in Naor [N, equation (1.61), Lemma 42 and proof of Theorem 46]: his canonical-position symmetry makes the Cheeger body's boundary area isotropic, so maximum projection divided by volume is controlled by the square root of the first Dirichlet eigenvalue divided by \(\sqrt d\). The following single-level description gives a direct construction without identifying the Cheeger minimizer.

Let \(B\) be an origin-symmetric convex body in \(\mathbb R^d\), with a subgroup \({\cal G}\subset O(d)\) acting irreducibly and preserving B. If a nonzero, nonnegative log-concave function \(F\in W^{1,1}(\mathbb R^d)\) is supported in B and invariant under \({\cal G}\) and central reflection, with
\[
 \int|\nabla F|\le A\int F,
\]
then some positive-volume convex symmetric superlevel K satisfies \(P(K)/|K|\le A\), by coarea. On its reduced boundary the matrix \(M=\int\nu\nu^{\mathsf T}dS\) is symmetric and commutes with all orthogonal matrices in \({\cal G}\). Each of its eigenspaces is \({\cal G}\)-invariant. Irreducibility therefore forces \(M=(P(K)/d)I\). Cauchy–Schwarz and the BV translation inequality yield
\[
 \frac{|K\setminus(K+v)|}{|K|}
            \le \frac{A\|v\|_2}{2\sqrt d}.                     \tag{15}
\]
No smoothness of the group or its finiteness is required: ordinary orthogonal invariance and irreducibility suffice. Convex positive superlevels have finite perimeter; the coarea statement selects a level of finite perimeter even without that observation.

For example, the positive first Dirichlet eigenfunction of \(B^\circ\) is unique up to scaling and invariant under the symmetry group. Its log-concavity on convex domains is the classical Brascamp–Lieb theorem [BL]. Its square, extended by zero, therefore satisfies the hypotheses, with \(A=2\sqrt{\lambda_1(B^\circ)}\) by exactly the same integration-by-parts and Cauchy–Schwarz argument (7). One obtains a symmetric convex body \(K\subseteq B\) with
\[
 \frac{|K\setminus(K+v)|}{|K|}
          \le \sqrt{\lambda_1(B^\circ)/d}\,\|v\|_2.             \tag{16}
\]
This is a direct eigenfunction-level alternative to the known Cheeger-body construction and spectral projection bound of [N]. In the cube the first eigenfunction is the explicit product and all positive nonmaximal levels are analytic, giving the stronger explicit (2).

We include a near-homothetic variant, with attribution to the convolution plateau argument in Su–Sun–Xiong [SSX, Theorem 1.1 and its proof]. No first proof of their general reverse-isoperimetry theorem or Naor's general canonical-symmetry conjectures is claimed.

For \(0<\varepsilon<1\), replace the density \(F\) just considered by a rescaled version supported in \(rB\), with \(r=\varepsilon/2\), and convolve with the indicator of \((1-r)B\). Write \(F_r(x)=r^{-d}F(x/r)\), and
\[
 G=F_r*1_{(1-r)B}.
\]
Then \(G\ge0\) is log-concave by the Prékopa–Leindler theorem [BL], invariant under the same symmetries, and supported in \(rB+(1-r)B=B\). It attains its maximum \(\int F_r\) throughout \((1-2r)B=(1-\varepsilon)B\). Indeed if \(x\in(1-2r)B\) and \(y\in rB\), then \(x-y\in(1-r)B\) by symmetry and convexity, so the whole support of \(F_r\) contributes to the convolution. Conversely every convolution value is at most \(\int F_r\), since its other factor is an indicator. The integral and gradient estimate follow by Fubini and convolution:
\[
 \int G=|(1-r)B|\,\int F_r,\qquad
 \int|\nabla G|\le |(1-r)B|\,\int|\nabla F_r|
                     \le \frac{A}{r}\int G.                   \tag{17}
\]
A coarea-selected nonmaximal positive level of G therefore contains \((1-\varepsilon)B\), lies in B and satisfies \(P(K)/|K|\le2A/\varepsilon\). Equation (15) gives the explicit directional conclusion
\[
 \frac{|K\setminus(K+v)|}{|K|}
                 \le\frac{A\|v\|_2}{\varepsilon\sqrt d}.       \tag{18}
\]
For the cube choice \(A=\pi\sqrt d/C\), every \(0<\varepsilon<1\) yields a body in the same orientation, with
\[
 (1-\varepsilon)[-C,C]^d\subseteq K\subseteq[-C,C]^d,\qquad
 |(K-u)\cap(K+u)|\ge
        \left(1-\frac{2\pi}{\varepsilon C}\right)|K|
             \quad(\|u\|_2\le1).
\]
So even when a prescribed large subcube must be retained, the needed outer half-width is \(O(\varepsilon^{-1}\delta^{-1})\). Smooth analytic boundary is asserted for (2), not for every convolved level. The near-homothetic variant makes clear that the basic construction is consistent with the more general recent spectral/Fisher-information geometry, without depending on the difficult Monge–Ampère inputs for its cube instance.

A further elementary illustration is \(B=B_p^d\), the unit \(\ell_p\) ball, \(1\le p\le\infty\). Put \(b=d^{-1/p}\), with \(b=1\) for \(p=\infty\), and take the product cosine square supported on \([-b,b]^d\subseteq B_p^d\). Then \(A=\pi\sqrt d/b\). Convolution as in (17) gives, for every \(\varepsilon\in(0,1)\), a signed-permutation invariant convex body K with \((1-\varepsilon)B_p^d\subseteq K\subseteq B_p^d\) and
\[
 \frac{P(K)}{|K|^{(d-1)/d}}
 =\frac{P(K)}{|K|}|K|^{1/d}
 \le\frac{2\pi\sqrt d}{\varepsilon b}|B_p^d|^{1/d}
 \le C_0\varepsilon^{-1}\sqrt d.                              \tag{19}
\]
The last bound is uniform in d,p: \(|B_p^d|^{1/d}=2\Gamma(1+1/p)/\Gamma(1+d/p)^{1/d}\le C_1 d^{-1/p}\), by the usual Stirling bound for \(d/p\ge1\), and for \(p>d\) use the trivial cube bound and \(d^{-1/p}\ge d^{-1/d}\ge1/2\) for \(d\ge1\). For the Stirling range the factor \(p^{1/p}\) is universally bounded. This construction is elementary and keeps full symmetry for every d and p. Naor [N, Theorem 48] established canonical symmetry for admissible block dimensions and ordinary isomorphic reverse isoperimetry for all dimensions; [SSX] subsequently established the general near-homothetic theorem. Their proof uses the canonical potential and the positive matrix \(M_6\) of averaged Hessians. For a canonically positioned B this matrix commutes with the irreducible orthogonal symmetry group, hence is scalar, making their displayed volume-preserving normalizer the identity. Their convolution then preserves the full symmetry. Thus (19) is not claimed as the first proof of that general canonical conclusion. Its value here is a direct elementary construction with an explicit product-cosine seed, in the exact geometric form useful for the Komlós discussion.

## 5. Scope and references

The proof answers the direct-construction question [H, Question 3.4] by a single explicit class of analytic convex level sets and obtains sharp first-order width scaling. The classical components are important: the coarea argument is the familiar spectral bound on the Cheeger constant, signed permutation gives isotropic surface area as in [GP,N], and the near-homothetic convolution mechanism is explicitly credited to [SSX]. Hollom [H] already remarks that a single level is possible with further effort; the present solution does not claim that this possibility itself was unobserved, but provides the actual simple proof and sharper \(\delta\)-dependence. No new solution of the Komlós conjecture, no prefix-sign bound, no sharp Komlós constant, and no first proof of the general reverse-isoperimetry theorem is asserted.

Direct primary source [H] v2 (printed pp.15–17) and adjacent [N] and [SSX] were read. Own broad theorem/author/ID searches and raw WRS (14,045 entries) and AIRR (5,191 entries) source/semantic queries returned no exact matching paper about Hollom's one-level construction and sharp width lower bound. Current targeted exact searches returned the primary [H] and the established Cheeger/isotropic and reverse-isoperimetry antecedents credited above. This is a scoped search, not an exhaustive historical priority claim.

[H] L. Hollom, *Proving the Komlós conjecture slowly*, arXiv:2611.03427v2, https://arxiv.org/pdf/2611.03427v2 . Lemma 2.3 and its proof (printed pp.14–15), Question 3.4 (printed p.17).

[BL] H. J. Brascamp and E. H. Lieb, *On extensions of the Brunn–Minkowski and Prékopa–Leindler theorems, including inequalities for log concave functions, and with an application to the diffusion equation*, J. Functional Analysis 22 (1976), 366–389. Log-concavity of the first Dirichlet eigenfunction on convex domains and log-concavity preserved by convolution.

[GP] A. Giannopoulos and M. Papadimitrakis, *Isotropic surface area measures*, Mathematika 46 (1999), 1–13, especially Proposition 3.1, cited in [N] for directional projection control. The exact elementary matrix identity used above is independently derived.

[N] A. Naor, *Extension, separation and isomorphic reverse isoperimetry*, Memoirs of the European Mathematical Society 11 (2024), https://ems.press/content/book-files/47359 . Equation (1.61) spectral Cheeger bounds, Lemma 42 inherited symmetries, Section 1.6.2 isotropic boundary and Theorem 46 (printed pp.38–42), Theorem 48 and Conjecture 47 (printed pp.42–43). These are direct geometric antecedents.

[SSX] M. Su, Q. Sun and G. Xiong, *A complete solution to the Naor isomorphic reverse isoperimetry conjecture*, arXiv:2611.16898v1, November 12, 2026, https://arxiv.org/pdf/2611.16898v1 . Theorem 1.1 and proof (especially the displayed determinant-normalized \(M_6^{1/2}\) and the convolution with an inner-body indicator, printed pp.12–13). We credit their general convolution plateau and coarea construction and its symmetry-preserving consequence.

Proof status: complete mathematical derivation above, independently reconstructed by an internal mathematical reviewer without a proof blocker; external peer review is not claimed. The main cube result uses explicit products, Cauchy–Schwarz, coarea and elementary symmetry/slicing; the auxiliary general log-concave construction uses the cited classical log-concavity theorem. No experimental evidence is used.
