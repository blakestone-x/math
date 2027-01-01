# Global near-equality rigidity in the three-dimensional total-mean-curvature inequality

Blake Stone — January 1, 2027

## Abstract

We prove a global compactness and stability theorem for near minimizers of the just-established sharp total-absolute-mean-curvature inequality in three dimensions. A sequence of connected closed embedded surfaces of fixed area whose total absolute mean curvatures approach the spherical constant converges, after translations, to the round sphere in Hausdorff distance, as multiplicity-one integral varifolds, and in enclosed-domain volume. Negative curvature mass vanishes, curvature measures converge to those of the sphere, and both area-weighted and absolute-curvature-weighted outward normals converge to the radial normal. No genus bound, convexity, curvature pointwise bound, or a priori graphical representation is imposed. The main mechanism is to combine the convex-hull deficit estimate of Luo and Wei with Topping's sharp boundary diameter inequality: near every exposed spherical point, a surface portion must either have appreciable curvature mass or appreciable area at that scale. Radon differentiation and integral-varifold compactness then force the entire limiting spherical area with multiplicity one, leaving no mass for inward excursions. White's compatibility theorem for mod-two chains rules out a disappearing enclosed domain. We also give the exact connected-component concentration statement for disconnected near minimizers and a linear bound on negative-curvature mass near equality. At the independent diameter endpoint, the new mean-width bounds yield the exact universal Hausdorff modulus to a diameter segment, including immersed surfaces and minimal surfaces with boundary.

## 1. Source and theorem

Use the mean curvature convention \(H=(\kappa_1+\kappa_2)/2\), with the outward unit normal of the bounded domain, so that a unit sphere has \(H=1\). Write \(A=\mathcal H^2(\Sigma)\), \(I=\int_\Sigma|H|\,dA\), and \(\mathcal E=I^2-4\pi A\). All surfaces initially are smooth. The recently proved sharp inequality is

\[
I^2\geq4\pi A,
\tag{1}
\]

with equality only for one round sphere. Our inputs are the following precise published-preprint results, not a new proof of (1).

* Luo and Wei, *Mean width and the Minkowski inequality for closed embedded surfaces*, [arXiv:2612.11337v1](https://arxiv.org/html/2612.11337v1), Theorem 1.1 and Proposition 2.1, formulas (2.4)–(2.6) and (3.1). For a connected closed embedded surface, let \(K=\operatorname{conv}\Sigma\), let \(P(K)\) be its surface area and \(W(K)=\tfrac12\int_{S^2}w_K(e)\,d\sigma(e)\). Their convex-hull deficit comparison is
\[
\mathcal E\geq\left(\int_\Sigma H_-\,dA\right)^2+W(K)^2-4\pi P(K).
\tag{2}
\]
For smooth surfaces the proof gives the stronger retained terms used in Section 5 below.
* Topping, *Sharp diameter estimates via integral geometry*, [arXiv:2610.34367v1](https://arxiv.org/html/2610.34367v1), Theorem 1.4 and Remark 1.5: every connected closed embedded \(C^{1,1}\) surface satisfies
\[
I\geq W(K)>\pi\operatorname{diam}\Sigma.
\tag{3}
\]
His Theorem 1.8, equations (1.6)–(1.7), gives for every connected smooth compact embedded surface \(M\) with nonempty boundary
\[
\operatorname{diam}M<\frac1\pi\int_M |H|\,dA+\frac12\mathcal H^1(\partial M).
\tag{4}
\]
No sign condition on the mean curvature occurs in (4).
* The independent proofs of (1) by Li and Li, [arXiv:2612.06212](https://arxiv.org/abs/2612.06212), and Fogagnolo and Mazzieri, [arXiv:2612.06586](https://arxiv.org/abs/2612.06586), are also credited. Li and Li cover arbitrary genus and disconnected smooth embedded surfaces; Fogagnolo and Mazzieri compare the original domain, the mean-convex hull, and the convex hull. The earlier sphere case is Li and Li, [arXiv:2612.04335](https://arxiv.org/abs/2612.04335). The original minimization question was posed by Dalphin, Henrot, Masnou and Takahashi, J. Geom. Anal. 26 (2016), 2729–2750, and the nonconvex mean-convex inequality was formulated by Chodosh, Eichmair and Koerber, IMRN (2026), rnag142, Conjecture 9.

The sphere is denoted \(S=\partial B_1(0)\), and \(\sigma=\mathcal H^2|_S\).

**Theorem A (global stability).** Let \(\Sigma_j\subset\mathbb R^3\) be connected smooth closed embedded surfaces, with bounded complementary domains \(\Omega_j\). Assume
\[
\mathcal H^2(\Sigma_j)=4\pi,\qquad I_j=\int_{\Sigma_j}|H_j|\,dA_j\longrightarrow4\pi.
\tag{5}
\]
Then there exist translations \(c_j\in\mathbb R^3\), which can be chosen to be circumcentres of the convex hulls, so that, after translating by \(-c_j\),
\[
\begin{gathered}
d_H(\Sigma_j,S)\to0,\qquad
d_H(\operatorname{conv}\Sigma_j,\overline B_1)\to0,\qquad
|\Omega_j\triangle B_1|\to0,\\
V_{\Sigma_j}\rightharpoonup V_S
\quad\text{as integral varifolds, with multiplicity one},\\
\mathcal H^2|_{\Sigma_j}\rightharpoonup\sigma,\qquad
|H_j|\,dA_j\rightharpoonup\sigma,\qquad
H_j\,dA_j\rightharpoonup\sigma,\\
-2H_j\nu_j\,dA_j\rightharpoonup-2x\,d\sigma(x),\qquad
\int_{\Sigma_j}(H_j)_-\,dA_j\to0,\\
\int_{\Sigma_j}|\nu_j-x|^2\,dA_j\to0,\qquad
\int_{\Sigma_j}|H_j|\,|\nu_j-x|^2\,dA_j\to0 .
\end{gathered}
\tag{6}
\]
Here \(\nu_j\) is the outward unit normal at a point \(x\in\Sigma_j\), and \(V_M\) is the multiplicity-one unoriented integral varifold of \(M\). All measures are on the translated ambient space. In particular the result gives a qualitative, universal modulus of stability in the displayed distances under area normalization. For example, for every \(\epsilon>0\) there exists \(\eta>0\) such that \(\mathcal E\leq\eta\) and \(A=4\pi\) imply that the translated surface and domain satisfy \(d_H(\Sigma,S)<\epsilon\) and \(|\Omega\triangle B_1|<\epsilon\). The theorem also holds for connected closed embedded \(C^{1,1}\) surfaces, with their almost-everywhere curvatures.

**Theorem B (disconnected concentration).** For a sequence of possibly disconnected smooth compact embedded surfaces, with total area \(4\pi\), total absolute mean curvature approaching \(4\pi\), and connected components \(\Sigma_{jr}\), choose a component of largest area, \(\Sigma_{j*}\). Then
\[
A_{j*}\to4\pi,\qquad
I_{j*}\to4\pi,\qquad
\sum_{r\ne *}\sqrt{A_{jr}}\to0,\qquad
\sum_{r\ne *} I_{jr}\to0,\qquad
\sum_{r\ne *}\operatorname{diam}(\Sigma_{jr})\to0.
\tag{7}
\]
After centring and the asymptotically trivial area normalization of the largest component, it satisfies all conclusions of Theorem A. Without connectedness, global Hausdorff convergence to one sphere is false, even after arbitrary translations.

The result is scale invariant: multiplying a surface by \(s>0\) multiplies its area by \(s^2\), total absolute curvature by \(s\), and \(\mathcal E\) by \(s^2\). The normalization in (5) is just convenient.

## 2. Convex-hull compactness and exact normalization

For a nonempty compact convex set \(K\), including lower-dimensional ones, the quantities \(P(K)\) and \(W(K)\) are the coefficients of \(t\) and \(t^2\) respectively in the ambient three-dimensional Steiner polynomial
\[
|K+tB|=|K|+P(K)t+W(K)t^2+\frac{4\pi}{3}t^3.
\tag{8}
\]
They are Hausdorff-continuous by continuity of volumes of parallel bodies and identification of polynomial coefficients. For full-dimensional \(K\), the classical Minkowski inequality and its equality case give
\[
W(K)^2-4\pi P(K)\geq0,
\qquad\text{with equality precisely for balls.}
\tag{9}
\]
For a planar convex set of positive planar area \(a\) and relative perimeter \(p\), the coefficients are \(P(K)=2a\), \(W(K)=\pi p/2\). These follow directly by integrating the two-dimensional Steiner formula for planar offsets over the height coordinate of the three-dimensional parallel body. Thus
\[
W(K)^2-4\pi P(K)=\frac{\pi^2p^2}{4}-8\pi a
\geq\pi a(\pi^2-8)>0
\tag{10}
\]
by the planar isoperimetric inequality. A segment of length \(\ell>0\) has \(P(K)=0\), \(W(K)=\pi\ell\), by the cylinder-plus-endcaps volume formula; its deficit is also strictly positive. Only a point among lower-dimensional nonempty compact convex sets has zero deficit.

Use circumcentres \(c_j\) of \(K_j=\operatorname{conv}\Sigma_j\) for the translations and write \(R_j\) for their circumradii. A smallest containing Euclidean ball exists for a compact set; it has a unique centre since the parallelogram identity implies that two distinct centres with the same minimal radius would give a strictly smaller ball about their midpoint. The circumradius is continuous in Hausdorff distance (it is 1-Lipschitz). Equations (3) and (5) bound the diameters, hence the radii and the translated supports in a common compact ball.

The first variation of area under dilations, with our convention, gives the exact identity
\[
A_j=\int_{\Sigma_j}H_j\langle x,\nu_j\rangle\,dA_j,
\qquad
A_j\leq R_j I_j .
\tag{11}
\]
Consequently \(\liminf R_j\geq1\). By Blaschke selection, every subsequence has a further subsequence whose hulls converge in Hausdorff distance to some nonempty compact convex \(K\). By (2), (5), and nonnegativity in (9)–(10), its convex-hull deficit vanishes. The point case is excluded by the lower radius bound. Hence \(K\) is a ball of radius \(R\geq1\). By continuity of the circumradius its centre is the origin, since \(K_j\subset\overline B_{R_j}(0)\). Also (3) and continuity of \(W\) imply \(4\pi R=W(K)\leq4\pi\). Thus \(R=1\). Because this identifies every subsequential limit, the whole sequence satisfies
\[
K_j\to\overline B_1(0),\qquad R_j\to1.
\tag{12}
\]

For each \(u\in S\), there exists \(x_j(u)\in\Sigma_j\) maximizing \(\langle x,u\rangle\). Its value equals \(h_{K_j}(u)\), the support function of the convex hull. Since the support functions converge uniformly to 1 and \(|x_j(u)|\leq R_j\),
\[
|x_j(u)-u|^2\leq R_j^2+1-2h_{K_j}(u)\longrightarrow0
\tag{13}
\]
uniformly in \(u\). This proves that every point of the limiting sphere is approached by surface points, uniformly. It does not yet exclude inward excursions, or assert any lower bound for the surface area near those points.

## 3. From dense support to multiplicity-one area

The following local estimate supplies the missing area.

**Lemma 3.1 (curvature or area near a surface point).** Let \(M\) be a connected closed smooth embedded surface in \(\mathbb R^3\), let \(z\in M\) and \(r>0\). Suppose \(M\) has a point outside \(\overline B(z,2r)\), and
\[
\int_{M\cap B(z,2r)}|H|\,dA\leq\frac{\pi r}{2}.
\tag{14}
\]
Then
\[
\mathcal H^2(M\cap B(z,2r))\geq r^2 .
\tag{15}
\]

*Proof.* For almost every \(t\in(r,2r)\), the distance function \(x\mapsto|x-z|\) has regular level \(t\) on \(M\), by Sard's theorem; it is smooth away from \(z\). Let \(M_t\) be the connected component of the compact sublevel surface \(M\cap\overline B(z,t)\) containing \(z\). This is a compact smooth embedded surface with boundary. Its boundary is nonempty: otherwise it would be a simultaneous open and closed nonempty subset of the connected surface \(M\), contrary to the point outside the ball. Its boundary lies in \(\partial B(z,t)\), and therefore \(\operatorname{diam}M_t\geq t\). Apply (4) and (14), using the mean curvature of the original surface on the interior:
\[
\mathcal H^1(\partial M_t)>2t-\frac2\pi\int_{M_t}|H|\,dA
\geq2t-r\geq r.
\tag{16}
\]
The length of the whole regular level is at least this boundary length. By coarea and the bound \(|\nabla_M|x-z||\leq1\), integration over \((r,2r)\) proves (15). The argument requires no intrinsic distance estimate and no bound on the number of components. \(\square\)

We now fix an arbitrary subsequence and extract further subsequences. Let \(\omega_j=|H_j|\,dA_j\), finite positive curvature measures. They have bounded total mass and common compact support, so they converge weakly on a subsequence to some finite positive Radon measure \(\omega\). The varifolds \(V_j=V_{\Sigma_j}\) are integral, have total mass \(4\pi\), and have bounded first variation measures:
\[
\delta V_j(X)=2\int_{\Sigma_j}H_j\langle\nu_j,X\rangle\,dA_j,
\qquad
\|\delta V_j\|(\mathbb R^3)=2I_j.
\tag{17}
\]
The sign in the first displayed identity is the convention for the first variation of area; equivalently the generalized mean curvature vector is \(-2H_j\nu_j\). By Allard's integral-varifold compactness theorem (W. K. Allard, *On the first variation of a varifold*, Ann. of Math. 95 (1972), 417–491, Theorem 6.4; also stated in White [arXiv:0805.2003v2](https://arxiv.org/pdf/0805.2003), Section 3), a further subsequence converges to an integral two-varifold \(V\). Its mass measure \(\mu=\|V\|\) has total mass \(4\pi\) because the supports are in a common compact set.

Fix a point \(u\in S\) at which the differentiation theorem for finite Radon measures gives
\[
\lim_{s\downarrow0}\frac{\omega(B(u,s))}{\sigma(B(u,s))}
=\frac{d\omega_{\mathrm{ac}}}{d\sigma}(u)<\infty.
\tag{18}
\]
Here the absolutely continuous part is relative to \(\sigma\), as measures on the ambient Euclidean space. This holds for \(\sigma\)-almost every \(u\) by Besicovitch differentiation. For Euclidean balls centred on the unit sphere, \(\sigma(B(u,s))=\pi s^2\) for \(0<s<2\), by the spherical cap formula. Hence \(\omega(B(u,s))=O_u(s^2)\) at these points.

Choose any sufficiently small fixed \(r>0\) so that
\[
\omega(\overline B(u,3r))\leq\omega(B(u,4r))<\frac{\pi r}{4}.
\tag{19}
\]
By Portmanteau and common compact support, for all sufficiently large \(j\) the positive measure \(\omega_j(\overline B(u,3r))\) is at most \(\pi r/2\). Use \(z=x_j(u)\) from (13), so \(B(z,2r)\subset B(u,3r)\) eventually. Points near \(-u\), also supplied by (13), are outside \(\overline B(z,2r)\) for small \(r\) and large \(j\). Lemma 3.1 therefore gives
\[
\mu_j(\overline B(u,3r))\geq r^2,
\qquad\mu_j=\mathcal H^2|_{\Sigma_j}.
\tag{20}
\]
Pass to the limit by weak convergence on the closed ball: \(\mu(\overline B(u,3r))\geq r^2\). Since this holds for every sufficiently small \(r\) at the point in (18), it follows that
\[
\liminf_{s\downarrow0}\frac{\mu(B(u,s))}{\sigma(B(u,s))}\geq\frac1{16\pi}>0
\tag{21}
\]
by taking \(s=4r\). A second application of the Radon differentiation theorem yields \(\sigma\ll\mu\).

The last implication now uses the *integer multiplicity* of \(V\), not just measure compactness. By integrality, \(\mu=\theta\,\mathcal H^2|_E\) for a countably two-rectifiable Borel set \(E\), with \(\theta\) a positive integer at \(\mathcal H^2\)-almost every point of \(E\) (after deleting a null exceptional set). Since \(\sigma\ll\mu\), the set \(S\setminus E\) is \(\sigma\)-null. Thus for any Borel set \(D\),
\[
\mu(D)\geq\mathcal H^2(D\cap E\cap S)=\sigma(D).
\tag{22}
\]
The two measures have the same total mass \(4\pi\), so \(\mu=\sigma\). The approximate tangent plane of the rectifiable varifold at \(\sigma\)-almost every spherical point is the usual tangent plane of \(S\), and the multiplicity is 1. Therefore
\[
V=V_S.
\tag{23}
\]
This identifies every possible subsequential varifold limit, independently of the chosen curvature-measure limit. It follows that the whole translated sequence converges to \(V_S\) as varifolds and its area measures converge to \(\sigma\).

## 4. Excluding inward excursions; volume, orientation and curvature measures

The dilation identity (11) has another direct consequence:
\[
0\leq\int_{\Sigma_j}(R_j-|x|)|H_j|\,dA_j
\leq R_j I_j-A_j\longrightarrow0.
\tag{24}
\]
Since \(R_j\to1\), the absolute-curvature mass on every fixed compact subset of \(B_1(0)\) tends to zero. Suppose for a contradiction that some subsequence has points \(z_j\in\Sigma_j\) with \(|z_j|\leq1-\epsilon\) for some \(\epsilon>0\). Extract a convergent further subsequence \(z_j\to z\) and choose a fixed sufficiently small \(r>0\), for example \(r=\epsilon/8\). The balls \(B(z_j,2r)\) are in a fixed compact subset of the unit ball, and the surface has points near the unit sphere outside these balls by (13). Equation (24) makes (14) valid eventually. Lemma 3.1 forces at least \(r^2\) area in these balls, contradicting convergence of area measures to \(\sigma\), since their closures are contained in a fixed compact subset of the interior. Outward excursions are already ruled out by (12). Together with (13), this proves the full surface Hausdorff convergence in (6).

For the enclosed domains, their indicators are uniformly bounded in BV with supports in a common compact ball, since their perimeters are \(4\pi\). Every subsequence has a further subsequence converging in \(L^1\) to the indicator of a finite-perimeter set \(\Omega\). One can see the indicator property by extracting almost-everywhere convergence from \(L^1\) convergence. The distributional derivative of its indicator vanishes away from \(S\): this follows either by Hausdorff convergence of the boundaries or by testing the oriented surface area measures outside \(S\) and using their total variation bound by \(\mu_j\). Since \(B_1\) and its exterior are connected, the indicator is constant almost everywhere on each of these two open sets. The exterior constant is zero because of common compact support. Thus the limit is either \(B_1\) or the empty set, up to Lebesgue-null sets.

The empty alternative is excluded by White's mod-two compatibility theorem, B. White, *Currents and flat chains associated to varifolds, with an application to mean curvature flow*, Duke Math. J. 148 (2009), 41–62, [arXiv:0805.2003v2](https://arxiv.org/pdf/0805.2003), Theorem 3.3. Its hypothesis is varifold convergence of integral varifolds with locally bounded first variations, and convergence of the boundaries of the associated mod-two flat chains. Here (17) gives the first-variation bound and all these boundaries vanish. Thus the mod-two chains of \(\Sigma_j\) converge in flat norm locally to the nonzero multiplicity-one mod-two sphere chain. But the chains are exactly the boundaries, modulo 2, of the bounded domains. If \(\Omega_j\to\emptyset\) in \(L^1\), their domain chains have mass tending to zero, so their boundary chains tend to zero in flat norm, a contradiction. Hence every BV subsequential limit equals the unit ball. This proves the domain convergence in (6). In particular the volume tends to \(4\pi/3\).

By weak varifold convergence, first variations converge on every compactly supported smooth vector field. The measures in (17) have uniformly bounded total variation, so their vector Radon measures converge weakly to the first variation of \(V_S\), namely \(2x\,d\sigma\). Their total variation masses equal \(2I_j\to8\pi\), the total variation mass of the limit. To see that their absolute measures converge as well, take any weak limit of the nonnegative absolute measures. Lower semicontinuity of total variation against nonnegative continuous compactly supported functions shows it dominates the absolute measure of the vector limit; equality of their total masses forces equality as measures. Consequently
\[
|H_j|dA_j\rightharpoonup\sigma,\qquad
-2H_j\nu_jdA_j\rightharpoonup-2x\,d\sigma.
\tag{25}
\]
Equation (2) gives \(\int (H_j)_-\,dA_j\to0\), so the signed curvature measure has the same weak limit \(\sigma\).

For orientation, the divergence theorem and domain convergence give
\[
\int_{\Sigma_j}\langle x,\nu_j\rangle\,dA_j=3|\Omega_j|\to4\pi .
\tag{26}
\]
Area-measure convergence and common compact support also imply \(\int |x|^2dA_j\to4\pi\). Expanding the square \(|\nu_j-x|^2=1+|x|^2-2\langle x,\nu_j\rangle\) proves the first normal statement in (6).

For the curvature-weighted normal statement, use the signed dilation identity (11) and the vanishing negative-curvature mass to conclude
\[
\left|\int |H_j|\langle x,\nu_j\rangle\,dA_j-A_j\right|
\leq2R_j\int(H_j)_-\,dA_j\to0.
\tag{27}
\]
The two other terms of the expanded curvature-weighted square converge to \(4\pi\) each by (5) and (25). This proves the second normal conclusion. All assertions of Theorem A for smooth surfaces are now established.

## 5. Linear deficit control near equality

The proof of Luo and Wei's Proposition 2.1 retains additional positive terms. For an individual smooth connected embedded surface, let \(E_*\) be the strictly outward-minimizing hull of its enclosed domain, \(\Sigma_*=\partial E_*\), \(A_*\) its area, and \(I_*=\int_{\Sigma_*}H_*\,dA_*\). Their contact formula gives \(d=I-I_*=\int_{\Sigma\setminus\Sigma_*}|H|\,dA\geq0\) and \(I_*\geq W(K)\geq2\pi R\), where \(R\) is the circumradius. We have
\[
0\leq A-A_*\leq Rd,\qquad A_*\leq P(K),\qquad
\begin{aligned}
\mathcal E\geq{}&W(K)^2-4\pi P(K)+4\pi(P(K)-A_*)\\
&+2(W(K)-2\pi R)d+d^2 .
\end{aligned}
\tag{28}
\]
These are exactly the inequalities in their equations (2.5), (2.6) and the two lines following (2.6), with the nonnegative cross term and area gap retained rather than discarded. The area lower inequality \(A_*\leq A\) is the perimeter-minimizing property defining the hull.

Under \(A=4\pi\), Theorem A shows that \(W(K)\to4\pi\) and \(R\to1\) whenever \(\mathcal E\to0\). Consequently (28) yields the following uniform asymptotic statements near equality:
\[
\begin{gathered}
d\leq\left(\frac1{4\pi}+o(1)\right)\mathcal E,
\qquad
\int_\Sigma H_-\,dA\leq d,\\
0\leq P(K)-A_*\leq\frac{\mathcal E}{4\pi},\qquad
0\leq A-A_*\leq\left(\frac1{4\pi}+o(1)\right)\mathcal E,\\
|P(K)-4\pi|\leq\left(\frac1{4\pi}+o(1)\right)\mathcal E .
\end{gathered}
\tag{29}
\]
Indeed, the coefficient \(2(W(K)-2\pi R)\) tends to \(4\pi\), and the contact curvature is nonnegative there. The final line follows from both nonnegative differences with common reference \(A_*\). The little-oh terms are uniform over all smooth connected embedded surfaces of the normalized area as the deficit tends to zero: otherwise a contradicting sequence would violate Theorem A. We do not claim an optimal constant in (29), only the stronger linear scale in this near-equality regime. The same compactness and approximation below extend the negative-mass and convex-hull perimeter conclusions of (29) to \(C^{1,1}\) surfaces, without requiring any separate regularity assertion about their outward-minimizing hulls.

## 6. Regularity extension and disconnected surfaces

For a closed embedded \(C^{1,1}\) surface, approximate a parametrizing embedding by smooth embeddings in \(C^1\cap W^{2,2}\) exactly as Luo and Wei do in their Section 3. Smooth embeddings remain embeddings by \(C^1\) openness for a compact source manifold. Induced area densities and normals converge uniformly, and pulled-back mean curvatures converge strongly in \(L^2\): they are obtained by contraction of second derivatives against the unit normal and inverse induced metric. Thus the area and absolute and negative total mean curvatures converge, and the curvature and area measures and integrals of the normal expressions in (6) converge for each fixed surface under this approximation. Uniformly close embeddings have Hausdorff-close images; their varifolds converge by continuity of tangent planes and area densities. Their bounded-domain volumes in symmetric difference converge as well: a sufficiently small \(C^1\) perturbation of a compact embedded hypersurface has its boundary in a shrinking tubular neighbourhood and is ambient-isotopic there, fixing the distant points (use the normal graph in the positive-reach tubular neighbourhood of a \(C^{1,1}\) hypersurface). Thus its bounded domain differs only in that shrinking neighbourhood, of volume tending to zero. Circumcentres converge under Hausdorff convergence by their uniqueness and boundedness, and the radius is continuous.

For the sequence in Theorem A choose for each \(j\) such a smooth approximation with the preceding errors less than \(1/j\), in particular area and total curvature error, Hausdorff and volume errors, and measure convergence tested against a finite increasing dense list of continuous compactly supported functions (or a bounded-Lipschitz metric on a common compact support). Translate to its circumcentre and rescale by the area normalization, a factor tending to 1. The smooth theorem then transfers all conclusions to the original sequence. For the two normal-square integrals choose their approximation errors tending to zero using the uniform convergence of the normals and positions and strong curvature convergence, with the convergent circumcentres included. For the linear statements in (29) choose errors \(o(\mathcal E_j)\) for any positive-deficit sequence, possible by approximation; zero-deficit surfaces are spheres by Luo and Wei's Theorem 1.1. This proves the claimed extension.

For Theorem B, each compact smooth embedded surface has finitely many connected components, since a compact manifold is locally connected and its components are open. Apply (1) to every component; the absolute mean curvature is independent of the choice of orientation for this purpose. Put \(a_{jr}=A_{jr}/(4\pi)\), with \(\sum_r a_{jr}=1\). Then
\[
1\leq\sum_r\sqrt{a_{jr}}\leq\frac{\sum_r I_{jr}}{4\pi}\to1.
\tag{30}
\]
If \(a_{j*}=\max_r a_{jr}\), then
\[
1=\sum_r a_{jr}\leq\sqrt{a_{j*}}\sum_r\sqrt{a_{jr}},
\tag{31}
\]
so \(a_{j*}\to1\). The sum of the other square roots tends to zero. Equation (1) implies \(I_{j*}\geq4\pi\sqrt{a_{j*}}\); since all other curvature terms are nonnegative and their total is approaching \(4\pi\), \(I_{j*}\to4\pi\) and their sum tends to zero. Equation (3) bounds the sum of component diameters by the corresponding total curvature divided by \(\pi\), proving (7). The largest component is now normalized and treated by Theorem A.

Global Hausdorff convergence in Theorem B is demonstrably impossible without further constraints: take the sphere of radius \(\sqrt{1-\epsilon_j^2}\) at the origin and a sphere of radius \(\epsilon_j\to0\) at distance tending to infinity. Their total area is exactly \(4\pi\) and their total curvature tends to \(4\pi\), but their union has diverging diameter and hence cannot approach one unit sphere after translations.

## 7. Exact scope

The recent papers prove the sharp total curvature inequality and equality case; that headline is not new here. In particular the convex-hull deficit estimate (2) and the retained terms (28) are from Luo and Wei, and the sharp local diameter with boundary (4) is from Topping. The new use is the global passage from a nearly spherical convex hull to the actual surface and its domain despite unrestricted topology. The crucial area-recovery step is (14)–(22): direct Hausdorff compactness of the hull alone neither controls mass disappearing from its exposed points nor excludes inward parts of the surface. The local estimate and integer-multiplicity compactness resolve both difficulties without assuming a graphical representation or a curvature bound stronger than total absolute curvature. No quantitative power-law modulus for the surface Hausdorff distance is asserted. The negative-curvature and perimeter bounds are simple but useful consequences of the retained source estimate together with convex-hull convergence. The result does not assert convergence of topology, second fundamental forms, or a pointwise curvature bound.

## 8. Complementary sharp stability at the diameter endpoint (including immersions and boundary)

The same recently established mean-width estimates give a compact, optimal result for the *other* endpoint, in which diameter rather than area is normalized and the limiting set is a segment. This is independent of the embedded area-endpoint argument above. Miura, *Topping's diameter conjecture for immersed surfaces*, [arXiv:2611.01589v1](https://arxiv.org/html/2611.01589v1), Theorem 1.1, equation (1.1), extends Topping's estimate to every smooth immersion of a compact connected surface, including nonorientable surfaces and surfaces with boundary. In the following formulas area integrals and boundary lengths count the multiplicities of the immersion. Define
\[
M=f(\Sigma),\quad D=\operatorname{diam}M>0,\quad
J=\int_\Sigma|\mathbf H_f|\,d\mu_f+\frac\pi2\operatorname{Length}(\partial\Sigma),
\qquad X=J/\pi .
\tag{32}
\]
Miura's theorem is exactly \(J\geq W(\operatorname{conv}M)>\pi D\), where \(W\) is in the convention of (8). The diameter conjecture itself and the mean-width estimate are his and Topping's results, not new here.

**Corollary 8.1 (exact segment modulus).** For any pair \(u,v\in M\) with \(|u-v|=D\),
\[
d_H(M,[u,v])\leq
\min\left\{\sqrt{X(X-D)},\frac{\sqrt3}{2}D\right\}.
\tag{33}
\]
In particular if \(X/D=1+\epsilon\), the normalized Hausdorff error is at most \(\sqrt{\epsilon(1+\epsilon)}\). The bound is optimal as a universal envelope: for every \(\lambda>1\), the supremum of \(d_H(M,[u,v])/D\), over the class \(X/D\leq\lambda\) and arbitrary selected diameter pairs, is
\[
\min\left\{\sqrt{\lambda(\lambda-1)},\frac{\sqrt3}{2}\right\}.
\tag{34}
\]
This is already true if the class is restricted to smooth closed positively curved convex surfaces, and also if restricted to smooth embedded convex planar domains, which are minimal surfaces with boundary. For the latter class, and indeed for every compact connected minimal immersion into \(\mathbb R^3\), the budget is \(X/D=\operatorname{Length}(\partial\Sigma)/(2D)\).

*Proof.* Let \(z\in M\), and let \(h=\operatorname{dist}(z,[u,v])\). The orthogonal projection of \(z\) on the line through \(u,v\) lies in the segment, since otherwise one of the two distances to \(u,v\) would exceed \(D\). If its coordinate along the segment is \(t\in[0,D]\), the two endpoint distances are \(\sqrt{t^2+h^2}\) and \(\sqrt{(D-t)^2+h^2}\). As both are at most \(D\), we have \(h\leq\sqrt3 D/2\). Convexity of the Euclidean norm gives
\[
|z-u|+|z-v|\geq\sqrt{D^2+4h^2}.
\tag{35}
\]
The planar triangle \(T=operatorname{conv}\{u,v,z\}\) is contained in \(K=\operatorname{conv}M\). When \(h>0\), formula (8) for planar bodies gives \(W(T)=\pi\operatorname{per}(T)/2\); the degenerate segment case obeys the same inequality below by continuity. Monotonicity of each directional width and Miura's estimate give
\[
J\geq W(K)\geq W(T)\geq\frac\pi2\left(D+\sqrt{D^2+4h^2}\right).
\tag{36}
\]
Since \(X=J/\pi\), solving this inequality gives \(h^2\leq X(X-D)\). This proves the first directed Hausdorff bound. Conversely the connected set \(M\) projects continuously onto the segment with both endpoints attained, so every point of the segment is the orthogonal projection of some point of \(M\); the distance to that point is at most the same bound. This proves (33).

For sharpness, normalize \(D=1\). For \(1<\lambda_0<3/2\), take a planar isosceles triangle with base 1 and height \(h_0=\sqrt{\lambda_0(\lambda_0-1)}\). Its equal sides have length \(\lambda_0-1/2<1\), so the endpoints of the base form its unique unordered diameter pair. The triangle's mean width is exactly \(W(T)=\pi\lambda_0\), by its perimeter. There exist smooth strictly positively curved three-dimensional convex bodies converging in Hausdorff distance to \(T\), for example by adding a small Euclidean ball and then smoothing the support function by a positive approximate identity on rotations, retaining a positive ball summand. Their boundaries converge in Hausdorff distance to \(T\) as well: the bodies lie in shrinking neighbourhoods of \(T\), and every point of \(T\) is within the thickness of these neighbourhoods of a boundary point (use a line orthogonal to the triangle plane for points in the approximating body, and the body Hausdorff bound for other points). The boundary diameter is the body diameter, and the total absolute mean curvature equals \(W(K)\) by the classical Minkowski identity for smooth convex surfaces. Thus the normalized budgets converge to \(\lambda_0\), and the diameter pairs converge to the unique base pair, with normalized Hausdorff error tending to \(h_0\). For smooth convex planar domains, approximate the triangle by smooth positively curved planar convex domains; their boundary length tends to the perimeter, their mean curvature vector as planar immersions vanishes, and the same diameter-pair statement applies.

For \(1<\lambda\leq3/2\), let \(\lambda_0\uparrow\lambda\), always choosing smooth approximations close enough that their normalized budget is at most \(\lambda\). For \(\lambda>3/2\), let \(\lambda_0\uparrow3/2\) instead. This proves the exact supremum (34); for \(\lambda=1\) there is no smooth nondegenerate surface with that budget, by Miura's strict inequality, and the formula is understood as its limiting endpoint. It also proves optimality of the square-root order and constant as \(\epsilon\downarrow0\). The earlier axisymmetric quantitative near-equality work of Miura, cited in his 2026 introduction, is an antecedent; the present argument extracts the universal Euclidean Hausdorff envelope directly from the newly established full mean-width theorem. No higher-codimension diameter assertion is made. \(\square\)
