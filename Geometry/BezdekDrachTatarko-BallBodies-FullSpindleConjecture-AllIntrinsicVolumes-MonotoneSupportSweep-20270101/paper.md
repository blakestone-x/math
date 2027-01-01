# The full spindle conjecture: every intrinsic volume at every circumradius

Blake Stone — January 1, 2027

## Abstract

We prove the full circumradius conjecture for Euclidean intersections of equal balls (Bezdek–Lángi–Naszódi, Conjecture 3.15): at a prescribed circumradius, the spindle uniquely minimizes every intrinsic volume. The argument is a monotone support-function sweep of rounded dilates of the convex hull of a balanced set of contact points. The first variation of the \(j\)-th intrinsic volume is localized to normals where the swept support equals the current rounded dilate. Its mixed area measure expands with nonnegative coefficients. All terms involving the contact hull itself vanish for the antipodal two-point comparison, leaving an ordinary spherical integral. A sharp Voronoi-cell comparison then proves the result simultaneously for every intrinsic-volume index and every parameter value. This replaces intermediate-index endpoint restrictions by a full theorem. The mean-width and ordinary-volume cases were known previously; we do not claim those as new.

## 1. Statement and antecedents

We use the conventions of K. Bezdek, Z. Lángi and M. Naszódi, *Selected topics from the theory of intersections of balls*, Discrete Applied Mathematics 382 (2026), 60–82, [DOI 10.1016/j.dam.2025.11.040](https://doi.org/10.1016/j.dam.2025.11.040), [arXiv:2411.10302v2](https://arxiv.org/html/2411.10302v2), Conjecture 3.15. An \(r\)-ball body is a compact intersection of closed balls of radius \(r\); an \(r\)-spindle is the \(r\)-ball convex hull of two points. As in that source, \(V_j\) denotes the usual \(j\)-th intrinsic volume.

**Theorem 1.** Let \(d\ge2\), \(r>0\), \(0<R<r\), and \(1\le j\le d\). If \(K\subset\mathbb R^d\) is an \(r\)-ball body of circumradius \(R\), and \(S\) is the \(r\)-spindle of circumradius \(R\), then
\[
                         V_j(K)\ge V_j(S).
\tag{1}
\]
Equality holds if and only if \(K\) is congruent to \(S\).

For \(R=r\) the endpoint is also immediate: if \(K\) is contained in an \(r\)-ball with center zero and has circumradius \(r\), then \(K\) contains a balanced finite set of contacts \(rp\) on its outer sphere. Any center \(x\) of an \(r\)-ball containing these contacts has \(||x||^2\le0\), by averaging the squared constraints. Thus \(K=rB\), which is the corresponding spindle. The endpoint \(R=0\) consists only of a point; the inequality is trivial. It therefore suffices to prove (1) in the stated nondegenerate range.

The full mean-width case is known from K. Drach and K. Tatarko, *A solution to Bezdek's conjecture*, [arXiv:2511.11901v1](https://arxiv.org/html/2511.11901v1), Theorem B. We credit in particular their spherical cap/Voronoi-cell comparison: the balanced contact set has at least the spherical cap-union measure of an antipodal pair, for the relevant cap radii. The ordinary-volume case is [Bezdek–Lángi–Naszódi, Theorem 3.13, Eq. (21)](https://arxiv.org/html/2411.10302v2); the literal open Conjecture 3.15, Eq. (22), asks the same inequality for the ball-convex hull of a finite point set with given circumradius and (0<j<d). Our theorem applies to that hull: its radius equals the radius of the finite point set, because the hull contains the set and is contained in its smallest enclosing ball, which is itself an (r)-ball body when its radius is at most (r). Indeed a ball of radius (R<r) is the intersection of the radius-(r) balls centered at (-(r-R)u), over all unit (u). Neither of those endpoints is a novelty claim here. The independent earlier manuscript on \(V_2\) used a Sobolev identity specifically for second intrinsic volume, and the companion endpoint-regime manuscript covered all intermediate indices only near the two circumradius endpoints or locally near an antipodal contact set. The present sweep is a different route that treats all the intermediate indices globally. It does not address the separate fixed-inradius lens-maximization conjecture.

We will in fact prove the following comparison for ordinary convex bodies built from any balanced finite spherical set. This is the geometric content of the argument.

## 2. A support-function sweep and its antipodal comparison

Write \(B=B_2^d\). For \(a\in(0,1)\), put \(b=\sqrt{1-a^2}\) and
\[
        r(v)=1-\sqrt{b^2+v^2},\qquad 0\le v\le a.
\tag{2}
\]
Thus \(r(0)=1-b>0\), \(r(a)=0\), \(r(v)\ge0\), and
\[
        -r'(v)=t_v=\frac{v}{\sqrt{b^2+v^2}}\in[0,a].
\tag{3}
\]
The function \(r\) is strictly concave. Let \(P\) be a finite subset of the unit sphere, with distinct points and \(0\in Q=\operatorname{conv}P\). Put
\[
 D_\lambda(Q)=\operatorname{conv}\!\bigcup_{0\le v\le\lambda}
               \left(vQ+r(v)B\right),\quad 0\le\lambda\le a.
\tag{4}
\]
The union is compact. In fact it is convex, since the Minkowski interpolation of two terms is contained in the term for the interpolated \(v\), by concavity of \(r\); the convex hull notation makes the support formula transparent. All \(D_\lambda\) are full-dimensional (they contain the ball \(r(0)B\)), all are nested in \(\lambda\), and their support functions are
\[
 h_\lambda(u)=\max_{0\le v\le\lambda}\big(v h_Q(u)+r(v)\big),
 \qquad u\in\mathbb S^{d-1}.
\tag{5}
\]
In particular \(D_0(Q)=r(0)B\), independent of \(Q\).

For comparison let \(I=[-e,e]\), where \(e\) is any fixed unit vector. Its support function is \(h_I(u)=|e\cdot u|\).

**Proposition 2.** For every \(j=1,\ldots,d\) and every \(0<\lambda\le a\),
\[
                 V_j(D_\lambda(Q))\ge V_j(D_\lambda(I)).
\tag{6}
\]
The inequality is strict if \(P\) has at least three points. If \(P\) consists of two points, balance forces them to be antipodal and equality holds.

We give all details because the localization of the first variation and the degeneracy of the segment comparison are decisive.

### 2.1. Uniform derivative and locality

Fix \(u\), set \(z=h_Q(u)\in[0,1]\), and use strict concavity of \(v z+r(v)\). Its derivative is \(z-t_v\), nonincreasing in \(v\). Consequently the derivative of (5) in \(\lambda\) exists, including at the switch where the maximizing \(v\) becomes interior, and is
\[
         \partial_\lambda h_\lambda(u)=(h_Q(u)-t_\lambda)_+.
\tag{7}
\]
This is a uniform derivative in \(u\) for \(0<\lambda<a\): indeed \((h_Q(u)-t_\lambda)_+\) is jointly continuous on the compact cylinder \(\mathbb S^{d-1}\times[0,a]\), so the scalar fundamental theorem of calculus gives the uniform difference quotient. It also gives one-sided derivatives at the endpoints. In particular \(\lambda\mapsto h_\lambda\) is Lipschitz in the supremum norm and \(\lambda\mapsto D_\lambda\) is Hausdorff-continuous.

Define the open set of normals
\[
               U_\lambda=\{u:h_Q(u)>t_\lambda\}.
\tag{8}
\]
For \(u\in U_\lambda\), strict concavity shows that the maximizing parameter in (5) is \(v=\lambda\), and the strict inequality persists in a neighborhood of \(u\). Hence on \(U_\lambda\) the support function \(h_\lambda\) agrees with that of
\[
                          M_\lambda=\lambda Q+r(\lambda)B .
\tag{9}
\]
For \(0<\lambda<a\), both bodies are full-dimensional and have strictly positive inradius.

We use the following elementary locality fact about mixed area measures (in this special repeated-body form there is no regularity assumption).

**Lemma 2.1.** If full-dimensional compact convex bodies \(E,F\) have equal support functions on an open subset \(U\) of the sphere, then for \(0\le k\le d-1\),
\[
         S(E[k],B[d-1-k])|_U
              =S(F[k],B[d-1-k])|_U .
\tag{10}
\]
Here \(S\) denotes the mixed area measure, with repeated arguments indicated by brackets.

**Proof.** Extend the support functions homogeneously from the sphere; they then coincide on the corresponding open cone. An exposed face with normal \(u\in U\) is the subdifferential of the homogeneous support function at \(u\). For convex functions on \(\mathbb R^d\), this subdifferential is determined by the function on any neighborhood of the point (the local subgradient inequality extends globally by convexity). Thus the exposed faces \(E^u,F^u\) are identical for \(u\in U\).

For every \(t>0\) the same applies to \(E+tB,F+tB\), since the extra support \(t\|u\|\) is the same. These two parallel bodies have \(C^1\) boundaries and a unique outer normal at each boundary point: the nearest-point projection onto a closed convex set is unique, and the gradient of its squared distance determines the normal to its positive level surface. For \(u\in U\), the identical exposed faces imply that the boundary sets with normals in any Borel subset of \(U\) are identical, with the same normals. The ordinary surface area measures restricted to \(U\) therefore coincide. Equivalently, these measures are the pushforwards of boundary \((d-1)\)-area under the outer normal maps.

The Steiner polynomial for ordinary area measures is
\[
 S_{d-1}(E+tB,\cdot)=
  \sum_{k=0}^{d-1}{d-1\choose k}\,t^{\,d-1-k}
                   S(E[k],B[d-1-k],\cdot).
\tag{11}
\]
Evaluate this polynomial on each Borel subset of \(U\), and compare the coefficients in \(t>0\). This gives (10). \(\square\)

### 2.2. Intrinsic-volume first variation

Write the classical mixed-volume normalization
\[
   V_j(L)=\frac{\binom dj}{\kappa_{d-j}}V(L[j],B[d-j]),\qquad
   \kappa_m=\operatorname{vol}_m(B_2^m),\quad \kappa_0=1.
\tag{12}
\]
For a Hausdorff-continuous path of full-dimensional compact convex bodies with support function uniformly differentiable, multilinearity gives
\[
 \frac{d}{d\lambda}V_j(D_\lambda)
   =c_{d,j}\int \partial_\lambda h_\lambda(u)\,
                   S(D_\lambda[j-1],B[d-j],du),
 \quad c_{d,j}=\frac{j}{d}\frac{\binom dj}{\kappa_{d-j}}>0.
\tag{13}
\]
For completeness no smoothness or formal subtraction of bodies is needed. For two convex bodies \(L_1,L_0\), telescope the \(j\) repeated slots of the mixed volume in (12), replacing \(L_0\) by \(L_1\) one at a time. The difference in each slot is
\[
 \frac1d\int (h_{L_1}-h_{L_0})\,dS(L_1[k],L_0[j-1-k],B[d-j])
\]
for one \(k=0,\ldots,j-1\). Divide by the parameter increment. Weak continuity of mixed area measures under Hausdorff convergence, uniform convergence of the support difference quotient, and bounded total masses on a compact parameter interval give (13). The same argument shows the derivative is continuous, with one-sided derivatives at the endpoints.

Apply (13) to (4). By (7), the factor being integrated is zero outside \(U_\lambda\). By (9)–(10), on this open set the area measure can be replaced by the one for \(M_\lambda\); no assertion about its restriction to the switching set is necessary. By multilinearity and positivity of mixed area measures, for \(0<\lambda<a\),
\[
\begin{split}
 \frac{1}{c_{d,j}}\frac{d}{d\lambda}V_j(D_\lambda(Q))
 &=\int (h_Q-t_\lambda)_+\,
                dS(M_\lambda[j-1],B[d-j])\\
 &=\sum_{k=0}^{j-1}\binom{j-1}{k}
          \lambda^k r(\lambda)^{j-1-k}
          \int (h_Q-t_\lambda)_+\,
                dS(Q[k],B[d-1-k])\\
 &\ge r(\lambda)^{j-1}
           \int (h_Q-t_\lambda)_+\,dS_{d-1}(B).
\end{split}
\tag{14}
\]
Here, as usual, mixed area measures are defined also for lower-dimensional convex sets by continuity; positivity and multilinearity remain true. In the first line, the replacement by \(M_\lambda\) is valid on the entire integral because the integrand vanishes on the complement of \(U_\lambda\), including its boundary.

The crucial point is that in the antipodal segment case **the last inequality is an equality**. To see this directly, let \(I=[-e,e]\). The boundary of \(B+tI\) consists of two spherical hemispheres of radius 1 and a lateral circular cylinder of length \(2t\) and radius 1, with overlapping seams of surface measure zero. Its ordinary area measure is
\[
              S_{d-1}(B+tI)=S_{d-1}(B)
                               +2t\,\sigma_{e^\perp},
\tag{15}
\]
where \(\sigma_{e^\perp}\) is ordinary surface measure of the unit sphere in \(e^\perp\), including the two-point counting measure if \(d=2\), viewed as a measure on \(\mathbb S^{d-1}\). Indeed the hemispheres cover all spherical normals except the equator and the lateral cylinder normals are exactly that equator. Compare coefficients of the positive parameter \(t\) in (15):
\[
 S(I[k],B[d-1-k])=0\quad(k\ge2),\qquad
 S(I,B[d-2])=\frac{2}{d-1}\sigma_{e^\perp}.
\tag{16}
\]
On the support of the latter measure, \(h_I=|u\cdot e|=0\), and \((h_I-t_\lambda)_+=0\). Thus all the terms with \(k\ge1\) in (14) vanish identically for \(I\), and
\[
 \frac{1}{c_{d,j}}\frac{d}{d\lambda}V_j(D_\lambda(I))
     = r(\lambda)^{j-1}\int (|u\cdot e|-t_\lambda)_+\,
                                   dS_{d-1}(B).
\tag{17}
\]
For \(j=1\) this is automatic as the sum has only its \(k=0\) term.

### 2.3. Sharp balanced spherical comparison

We reproduce the elementary spherical comparison used in the earlier mean-width work.

**Lemma 2.2.** For \(P\subset\mathbb S^{d-1}\) finite and balanced with distinct points, and \(Q=\operatorname{conv}P\),
\[
 \sigma\{u:h_Q(u)>t\}\ge
             \sigma\{u:|u\cdot e|>t\},
                   \qquad 0<t<1,
\tag{18}
\]
where \(\sigma=S_{d-1}(B)\) is the usual ordinary surface measure. If \(|P|\ge3\), then the inequality is strict for every such \(t\).

**Proof.** For each \(p\in P\) let its spherical Voronoi cell be
\[
          C_p=\{u\in\mathbb S^{d-1}:u\cdot p
                            \ge u\cdot q\ \forall q\in P\}.
\]
These cells partition the sphere up to tie sets of surface measure zero, by distinctness of the points. On \(C_p\), \(h_Q(u)=u\cdot p\). Since \(0\in Q\), \(h_Q\ge0\), so \(C_p\) is contained in the closed hemisphere with pole \(p\).

Parametrize this hemisphere by \(u=\cos\theta\,p+\sin\theta\,w\), where \(w\) runs over the unit sphere in \(p^\perp\) and \(0\le\theta\le \pi/2\). The intersection of each radial meridian with \(C_p\) is an initial interval \(0\le\theta\le\ell_p(w)\): the defining inequalities are
\[
    (1-p\cdot q)\cos\theta - (w\cdot q)\sin\theta\ge0.
\]
If \(w\cdot q\le0\), the inequality holds throughout; otherwise it is exactly the initial interval with \(\tan\theta\le(1-p\cdot q)/(w\cdot q)\). The numerator is positive for \(q\ne p\), so each \(\ell_p(w)>0\); these endpoints are measurable. Set \(G(\alpha)=\int_0^\alpha(\sin\theta)^{d-2}d\theta\), and \(\alpha=\arccos t\in(0,\pi/2)\). On such an initial interval the fraction of spherical radial measure where \(h_Q(u)>t\) is
\[
 \frac{G(\min\{\alpha,\ell_p(w)\})}{G(\ell_p(w))}
                  \ge \frac{G(\alpha)}{G(\pi/2)}.
\]
The inequality is strict whenever \(\ell_p(w)<\pi/2\), because \(G\) is strictly increasing. Multiply by the radial interval's mass, integrate over \(w\), and sum over the cells. An antipodal pair partitions the sphere into two full hemispheres and gives exactly the fraction on the right, proving (18).

If \(|P|\ge3\), not all cells can be full hemispheres up to measure zero, since they are disjoint up to null sets and cover the sphere. There is therefore at least one cell with a positive-measure set of radial directions of length strictly less than \(\pi/2\); all those lengths are positive. The preceding strict inequality then gives strictness in (18). This argument also covers \(d=2\), with the two meridian directions in a zero-dimensional sphere and the ordinary weight \((\sin\theta)^0=1\). \(\square\)

By layer cake, (18) gives for every \(0\le t<1\)
\[
       \int (h_Q-t)_+\,d\sigma
               \ge\int (|u\cdot e|-t)_+\,d\sigma,
\tag{19}
\]
and strictness if \(|P|\ge3\). Indeed the integrands are the integrals of the superlevel indicators over threshold \(v\in(t,1)\), and the strict comparison holds for every \(v\) in this positive-length interval.

Combining (14), (17) and (19) yields
\[
 \frac{d}{d\lambda}V_j(D_\lambda(Q))
 \ \ge\ \frac{d}{d\lambda}V_j(D_\lambda(I))
                       \quad (0<\lambda<a).
\tag{20}
\]
For \(|P|\ge3\) it is strict, since \(t_\lambda\le a<1\) and \(r(\lambda)>0\) on that open interval. Both paths start from the same body \(r(0)B\); integrating (20) proves Proposition 2, including \(\lambda=a\) by continuity. Notice that the proof has no approximation in the parameter \(a\) and no restriction on \(j\).

## 3. Transfer to the ball-body conjecture

By scaling and translating, assume \(r=1\), the smallest enclosing ball of \(K\) is \(aB\) with \(a\in(0,1)\), and \(b=\sqrt{1-a^2}\) as above. The enclosing-ball contact characterization and finite-dimensional Carathéodory theorem yield a finite set of distinct unit vectors \(P\) with \(aP\subset K\) and \(0\in\operatorname{conv}P\). There are at least two contacts, and they may be chosen with cardinality at most \(d+1\). For a direct verification of balance, if the origin were outside the convex hull of all contact points, a separating direction would allow the enclosing-ball center to move slightly towards all contacts and decrease its radius, using compactness to handle the noncontact points. This contradicts minimality.

Use unit-ball duality \(E^1=\{x:E\subset x+B\}\) and put \(A=(aP)^1\), \(C=A^1\), the unit-ball convex hull of \(aP\). Since \(K\) is a unit-ball body containing \(aP\), \(C\subseteq K\). Both \(A,C\) are full-dimensional: \(A\) contains \((1-a)B\), and the bound below gives \(C\supseteq(1-b)B\). The classical ball-body summand identity ([Drach–Tatarko, Eq. (2.8)](https://arxiv.org/html/2511.11901v1)) is \(C+(-A)=B\); equivalently \(h_C(u)=1-h_A(-u)\) on the unit sphere. This is the standard equal-radius ball-duality identity used in the survey and in the prior endpoint and second-intrinsic-volume manuscripts.

By choosing balanced weights on \(P\) and averaging the constraints \(\|x-ap\|^2\le1\) for \(x\in A\), we have \(A\subseteq bB\). For each unit \(u\), choose \(p\in P\) with \((-u)\cdot p=-h_Q(u)=-z\). This is possible by the definition of \(h_Q\), and \(0\le z\le1\). Since \(A\subset bB\cap(ap+B)\), its support at \(-u\) is at most
\[
 H_a(z)=
 \begin{cases}
 b\sqrt{1-z^2},&0\le z\le a,\\
 1-az,&a\le z\le1.
 \end{cases}
\tag{21}
\]
For clarity, this support formula is obtained by axial slicing about \(p\). Write \(w=x\cdot p\). For \(w\ge0\), the ball \(bB\) gives the objective bound \(b\sqrt{1-z^2}\). For \(w\le0\), the ball \(ap+B\) gives the transverse radius \(\sqrt{1-(w-a)^2}\); its unrestricted support maximizer has axial coordinate \(w=a-z\). When \(z\le a\) the maximizer on the \(w\le0\) side is at \(w=0\), yielding the first bound, which is attained in the equatorial disk. When \(z\ge a\) the unrestricted maximizer is feasible in the \(bB\) constraint because \(\|ap-u\|^2=1+a^2-2az\le b^2\), and its support value is \(1-az\). This gives (21).

It follows that
\[
 h_C(u)\ge F_a(h_Q(u)),\qquad
 F_a(z)=1-H_a(z)=
 \begin{cases}
 1-b\sqrt{1-z^2},&0\le z\le a,\\
 az,&a\le z\le1.
 \end{cases}
\tag{22}
\]
The scalar maximization in (5) at \(\lambda=a\) is exactly (22). In fact the unconstrained critical point of \(v z+r(v)\) is \(v=bz/\sqrt{1-z^2}\), which lies in \([0,a]\) precisely when \(z\le a\); for those \(z\) its value is \(1-b\sqrt{1-z^2}\). For \(z\ge a\) the maximum is at \(v=a\) where \(r(a)=0\), and its value is \(az\). The zero and unit endpoints follow directly. Thus
\[
                         h_{D_a(Q)}(u)=F_a(h_Q(u)).
\tag{23}
\]
By (22) this implies \(D_a(Q)\subseteq C\subseteq K\).

For the antipodal segment \(I=[-e,e]\), the lens
\(L=(ae+B)\cap(-ae+B)\) has the support \(H_a(|u\cdot e|)\) in (21): the equatorial disk gives the first branch and the unrestricted support point of the appropriate opposite-center ball gives the second branch, exactly as in the preceding calculation. The relevant support points are feasible in both defining balls. Accordingly its ball-dual spindle \(S=L^1\) has support \(F_a(|u\cdot e|)\); (23) identifies it with \(D_a(I)\). It is a unit-ball spindle of circumradius \(a\), since it contains the two opposite points \(\pm ae\) and is contained in \(aB\).

Use monotonicity of intrinsic volumes and Proposition 2:
\[
       V_j(K)\ \ge\ V_j(C)\ \ge\ V_j(D_a(Q))\
                \ge V_j(D_a(I))=V_j(S).
\tag{24}
\]
If \(|P|\ge3\), the last inequality is strict. If \(|P|=2\), balance makes it an antipodal pair, and \(C\) is a rotated spindle of circumradius \(a\). Then \(K\) contains that spindle; equality in any positive intrinsic volume forces equality of the bodies. Indeed for full-dimensional convex bodies \(E\subsetneq F\), the support difference is positive in some open set of normals. On every positive-dimensional projection subspace containing a direction from this open set, the projected convex bodies are properly nested and have positive-dimensional interiors, so their projected volumes are strictly ordered. The set of such subspaces has positive Grassmann measure. The Kubota projection formula yields \(V_j(E)<V_j(F)\) for every \(1\le j\le d\) (and for \(j=d\) strictness is simply strict ordinary volume). Thus equality in (24) iff \(K=C=S\) up to rotation. Scaling back proves Theorem 1. \(\square\)

## 4. Why this is stronger than the previous methods

The sweep isolates the only term needed for the antipodal comparison. The local first variation is supported where the current parameter has not saturated the scalar support maximum. There it is a polynomial in ordinary mixed area measures of the contact hull and the ball. For a segment all positive-index contact-hull terms are either zero by dimension, or are supported on its equator where the derivative vanishes. Thus the spherical comparison from the known first-intrinsic-volume case becomes sufficient for every intrinsic volume, not just for one angular integrand. No assertion that the comparison support body is itself an intersection of balls is needed.

In particular the earlier full \(V_2\) result is subsumed, as are the two endpoint-regime and local-comparison results for \(V_3,\ldots,V_{d-1}\). The proof does not establish fixed-inradius lens maximality in the remaining middle parameter range; the reversal under ball-duality changes mixed-volume signs, so that separate conjecture is not a formal implication of this theorem.

## References and scope

- Bezdek–Lángi–Naszódi, *Selected topics from the theory of intersections of balls*, Discrete Applied Mathematics 382 (2026), 60–82, DOI 10.1016/j.dam.2025.11.040, arXiv:2411.10302v2, Conjecture 3.15 (full spindle statement and earlier known endpoint indices).
- Drach–Tatarko, arXiv:2511.11901v1, Theorem B (mean-width result and the balanced spherical Voronoi comparison); their Theorem C treats additional symmetry hypotheses in the fixed-inradius problem.
- Drach–Tatarko, arXiv:2610.40291v1, *A complete solution to the reverse isoperimetric problem for lambda-convex bodies* (fixed-surface-area problem, distinct normalization).
- R. Schneider, *Convex Bodies: The Brunn–Minkowski Theory*, second expanded edition (Cambridge, 2014), standard mixed-volume support integral, multilinearity, weak continuity, area-measure Steiner coefficients and Kubota formula.
- Prior manuscript in this family on both endpoint circumradius regimes and local rigidity; prior manuscript on exact \(V_2\) for all fixed circumradii. The present support-sweep theorem replaces those restricted circumradius statements. The earlier [endpoint/local manuscript](https://github.com/blakestone-x/math/blob/ef69a4aa50d8d5df55b0aafabd2545ce3d04843a/Geometry/BezdekDrachTatarko-BallBodies-SpindleBothEndpointCircumradiusRegimes-LocalRigidity-AllIntrinsicVolumes-20270101/paper.md) and [exact second-intrinsic-volume manuscript](https://github.com/blakestone-x/math/blob/ef69a4aa50d8d5df55b0aafabd2545ce3d04843a/Geometry/BezdekDrachTatarko-BallBodies-SpindleFullSecondIntrinsicVolume-20270101/paper.md) are linked for the distinction of scope and independent earlier methods.

The separate fixed-inradius lens conjecture remains unresolved by the present argument.
