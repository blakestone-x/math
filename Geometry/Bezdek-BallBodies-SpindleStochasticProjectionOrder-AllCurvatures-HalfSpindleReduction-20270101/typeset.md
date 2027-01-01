# The reverse stochastic projection-radius order for spindles in three curvatures

Blake Stone — January 1, 2027

## Abstract

We prove the dual of the lens stochastic projection-radius theorem: among ball bodies of fixed circumradius, the spindle minimizes the radial radius of a Haar-random chart projection in first-order stochastic order. The result holds in the Euclidean and hyperbolic spaces and in spherical space for generating balls strictly smaller than a hemisphere. It gives a second, unified proof of the full fixed-circumradius intrinsic-volume/Crofton theorem without a support sweep or curvature measures. The only geometric ingredients are a half-spindle inclusion at each farthest contact, a conditional projection calculation, and the balanced Voronoi comparison. Together with the companion lens theorem this gives exact opposite stochastic orders at the two radius normalizations.

## 1. Statement

Let \(M^d\) be \(\mathbb R^d,\mathbb H^d,\mathbb S^d\), \(d\ge2\), with generating radius \(r>0\) and \(r<\pi/2\) in the spherical case. Let \(K\) be an \(r\)-ball body of circumradius \(0<a<r\). Place a circumcenter \(o\) at the origin in the identity, Klein or gnomonic chart respectively. Write
\[
 A_0=
 \begin{cases}
 a,&\mathbb R^d,\\
 \tanh a,&\mathbb H^d,\\
 \tan a,&\mathbb S^d
 \end{cases}
\]
for the corresponding chart radius. Let \(S\) be the \(r\)-ball convex hull of two points at distance \(2a\), centered at their midpoint. The exact geometric description of \(S\) below proves that \(S\) has circumradius \(a\) and nonempty interior. For a Haar random \(k\)-plane \(E\) in the centered linear chart and a conditionally uniform \(u\in S(E)\), let \(R_D(E,u)\) be the radial radius of the ordinary orthogonal projection \(P_E D\), for \(D\) the chart image of the body.

**Theorem 1.** For every \(1\le k\le d\) and every continuous increasing \(f:[0,A_0]\to\mathbb R\),
\[
           \mathbb E f(R_K(E,u))\ \ge\ \mathbb E f(R_S(E,u)).
\tag{1}
\]
For strictly increasing \(f\), equality holds if and only if \(K\) is congruent to \(S\). Therefore the projection radius of \(K\) stochastically dominates that of \(S\). In particular, for every \(k\), the Euclidean intrinsic volume \(V_k(K)\) is at least \(V_k(S)\), and in the curved spaces the Crofton measure of incident codimension-\(k\) totally geodesic planes is at least that of \(S\), with strict equality classification.

The latter inequalities already follow from our independent [Euclidean support-sweep proof](https://github.com/blakestone-x/math/blob/86a1f8675260f86eb59696f789c71c699cead7ee/Geometry/BezdekDrachTatarko-BallBodies-FullSpindleConjecture-AllIntrinsicVolumes-MonotoneSupportSweep-20270101/paper.md), and the [hyperbolic](https://github.com/blakestone-x/math/blob/93aad222f32180075eeeb010e62f38085cb7da76/Geometry/Bezdek-HyperbolicBallBodies-FullSpindleCroftonQuermassintegrals-FixedCircumradius-20270101/paper.md) and [spherical](https://github.com/blakestone-x/math/blob/93aad222f32180075eeeb010e62f38085cb7da76/Geometry/Bezdek-SphericalBallBodies-FullSpindleCroftonQuermassintegrals-IntegratedSupportSweep-20270101/paper.md) extensions. The additional theorem here is the first-order stochastic order (1), and a new elementary unified proof paired with the [complete lens and primal stochastic-order theorem](https://github.com/blakestone-x/math/blob/239cb632b0b7e51538c5f831ee4b74f7a156d9e7/Geometry/BezdekDrachTatarko-BallBodies-FullLensConjecture-AllIntrinsicVolumes-ThreeCurvatures-ConditionalProjection-20270101/paper.md). The named Euclidean inequality is Bezdek–Lángi–Naszódi Conjecture 3.15, [arXiv:2411.10302v2](https://arxiv.org/html/2411.10302v2), Section 3.2, Equation (22), *Selected topics from the theory of intersections of balls*, Discrete Applied Mathematics 382 (2026), 60–82, DOI 10.1016/j.dam.2025.11.040. Their Theorem 3.13 credits Bezdek for \(V_d\), and Drach–Tatarko [arXiv:2511.11901v1](https://arxiv.org/html/2511.11901v1), Theorem B, prove \(V_1\). The present paper credits these results and the Voronoi method used in Drach–Tatarko's mean-width argument. It does not claim that the curved analogues are literal conjectures in the Euclidean survey.

## 2. A half-spindle at every farthest contact

For compact \(D\) write \(D^r=\{y:d(y,x)\le r\ \forall x\in D\}\). Since \(K\) is an intersection of radius-\(r\) balls, \(K=K^{rr}\). Put \(C=K^r\). Circumradius \(a\) provides a finite set of distinct directions \(P\subset S^{d-1}\) such that the points \(x_p=\exp_o(ap)\) belong to \(K\) and \(0\in\operatorname{conv}P\). To see this, separate zero from the farthest-point direction convex hull if it is not contained there, and move the circumcenter slightly toward all these contact points, using smoothness of distance in a neighborhood of \(o\), uniform compactness and the distance gap to the remaining points. In the sphere all these distances are less than \(\pi/2\). The first variation of distance contradicts minimality of \(a\). Carathéodory makes the balanced selection finite.

Because \(C\subset\bigcap_{p\in P}B(x_p,r)\), contact balance implies
\[
   C\subset B(o,b),\quad
 \begin{cases}
 b^2=r^2-a^2,&\mathbb R^d,\\
 \cosh b=\cosh r/\cosh a,&\mathbb H^d,\\
 \cos b=\cos r/\cos a,&\mathbb S^d.
 \end{cases}
\tag{2}
\]
Indeed, apply the cosine-law inequalities for an arbitrary \(y\in C\), multiply by balancing weights on the contacts and sum, annihilating the spatial inner product. In the spherical model this gives \(Y_0\ge\cos r/\cos a>0\), so \(C\) also lies in the centered hemisphere. In every case \(0<b<r\).

Fix \(p\in P\). Let \(T_p\) be the geodesic radius-\(b\) sphere in the equatorial \((d-1)\)-dimensional totally geodesic subspace through \(o\), perpendicular to \(p\). Its dimension as a sphere is \(d-2\); for \(d=2\) it consists of two points. Put \(S'_p=T_p^r\). We show
\[
        S'_p\cap\{x:x\cdot p\ge0\}\ \subset K
\tag{3}
\]
in the centered linear chart. This is a much stronger local geometric statement than a support-function lower bound.

To describe \(S'_p\), put \(q=|x|^2\) in chart coordinates and let \(x_\perp=x-(p\cdot x)p\). Maximizing the distance to the equatorial sphere by the cosine law gives
\[
              S'_p=\{x:\Psi(|x|^2)+|x_\perp|\le C_1\}
\tag{4}
\]
on the chart domain, with
\[
 (\Psi(q),C_1)=
 \begin{cases}
 (q/(2b),(r^2-b^2)/(2b)),&\mathbb R^d,\\
 (-(\cosh r/\sinh b)\sqrt{1-q},-\cosh b/\sinh b),&\mathbb H^d,\\
 ((\cos r/\sin b)\sqrt{1+q},\cos b/\sin b),&\mathbb S^d .
 \end{cases}
\tag{5}
\]
In the spherical case the description includes all of \(S'_p\), since the antipodal equatorial pair in \(T_p\) yields \(\cos b X_0\ge\cos r>0\) for every point \(X\) of its ball dual. In hyperbolic and spherical charts \(X_{\rm sp}=X_0x\), with \(X_0=(1-|x|^2)^{-1/2}\) or \((1+|x|^2)^{-1/2}\) respectively. Each \(\Psi\) is continuous and strictly increasing on \([0,A_0^2]\), \(\Psi(A_0^2)=C_1\) by (2), and \(\Psi(0)<C_1\). Thus \(S'_p\subset A_0 B_d\), contains an ordinary neighborhood of zero, and contains the two chart endpoints \(\pm A_0p\).

We prove (3) separately in the three models using the same sign argument. Let \(x\in S'_p\) with \(x\cdot p\ge0\), and \(y\in C\). We must prove \(d(x,y)\le r\), since \(K=C^r\).

*Euclidean case.* Write \(x_p=p\cdot x\), \(y_p=p\cdot y\). If \(y_p\ge0\), (2), (4) give
\[
 |x-y|^2\le |x|^2+b^2+2b|x_\perp|\le r^2.
\]
If \(y_p<0\), the contact constraint \(y\in B(ap,r)\) implies \(|y|^2-2ay_p\le b^2\). Hence
\[
 |x-y|^2\le |x|^2+b^2+2(a-x_p)y_p+2b|x_\perp|\le r^2,
\]
because \(0\le x_p\le a\).

*Hyperbolic case.* Use hyperboloid vectors \(X=(X_0,X_{\rm sp})\), \(Y=(Y_0,Y_{\rm sp})\), writing \(X_p=p\cdot X_{\rm sp}\), \(Y_p=p\cdot Y_{\rm sp}\) and \(X_\perp\) for the remaining spatial component. The equatorial condition (4) in these variables reads
\[
              X_0\cosh b+|X_\perp|\sinh b\le\cosh r .
\]
If \(Y_p\ge0\), (2) and \(X_p\ge0\) give \(\cosh d(X,Y)=X_0Y_0-X_pY_p-X_\perp\cdot Y_\perp\le X_0\cosh b+|X_\perp|\sinh b\le\cosh r\).
If \(Y_p<0\), the contact condition is \(\cosh a\,Y_0-\sinh a\,Y_p\le\cosh r\), hence \(Y_0\le\cosh b+(\tanh a)Y_p\). Therefore
\[
 \cosh d(X,Y)\le X_0\cosh b+|X_\perp|\sinh b+
                  (X_0\tanh a-X_p)Y_p\le\cosh r ,
\]
because \(X_p/X_0\le|x|\le\tanh a\).

*Spherical case.* Use the same spatial component notation in \(S^d\). Here (4) reads
\[
              X_0\cos b-|X_\perp|\sin b\ge\cos r .
\]
By (2), \(Y_0\ge\cos b\), \(|Y_\perp|\le\sin b\). If \(Y_p\ge0\), simply \(X\cdot Y\ge X_0\cos b-|X_\perp|\sin b\ge\cos r\).
Otherwise the contact condition is \(\cos a\,Y_0+\sin a\,Y_p\ge\cos r\), so \(Y_0\ge\cos b-(\tan a)Y_p\). We obtain
\[
 X\cdot Y\ge X_0\cos b-|X_\perp|\sin b+
                          (X_p-X_0\tan a)Y_p\ge\cos r ,
\]
since \(X_p/X_0\le\tan a\). Thus \(d(X,Y)\le r\).

All three prove (3). In particular \(S'_p\) has circumradius \(a\) and is the actual spindle \(S_p=\{\exp_o(ap),\exp_o(-ap)\}^{rr}\): by the right-angle cosine law every point of \(T_p\) is at distance \(r\) from both endpoints, so \(S_p\subset T_p^r=S'_p\). For \(K=S_p\), the endpoints are balanced farthest contacts, because \(S_p\subset S'_p\subset B(o,a)\), while the endpoints have distance \(2a\). Apply (3) to both \(p\) and \(-p\), covering the two halves of \(S'_p\) and yielding the other inclusion. Since (3) includes zero in its half-spindle, every body under comparison contains \(o\) and even a neighborhood of \(o\): at least one contact has \(p\cdot u\ge0\) in every direction \(u\), and the shapes \(S'_p\) all contain the same centered small ball.

## 3. Scalar projection formula and its strict monotonicity

Let \(E\) be a \(k\)-plane containing a unit vector \(u\), and choose the contact \(p=p(u)\) maximizing \(t=p\cdot u=h(u)\ge0\). Write \(c=|P_{E^\perp}p|=s\sqrt{1-t^2}\), \(0\le s\le1\). If \(k=d\), set \(s=0\). For a lift \(x=zu+w\), \(z\ge0,\ w\in E^\perp,\ y=|w|\), the smallest possible equatorial norm at fixed \(z,y\) is
\[
                       \sqrt{z^2+y^2-(zt+cy)^2}.
\tag{6}
\]
In fact \(|p\cdot x|\le zt+cy\), with equality of positive sign by taking \(w\) in the same direction as \(P_{E^\perp}p\) if \(c>0\). If \(c=0\), the inner product is \(zt\) for all lifts; the case \(E^\perp=\{0\}\) is handled by minimizing at \(y=0\), since increasing \(y\) only increases (6) and \(\Psi\). This shows every feasible projected radial point of \(S_p\) has a lift in its positive half \(p\cdot x\ge0\). By (3),
\[
                 R_K(E,u)\ge R_S(t,s),
\tag{7}
\]
where \(R_S(t,s)\) is the largest \(0\le z\le A_0\) satisfying
\[
 \min_{0\le y\le \sqrt{A_0^2-z^2}}
  \left\{\Psi(z^2+y^2)+\sqrt{z^2+y^2-(zt+s\sqrt{1-t^2}y)^2}\right\}
 \le C_1 .
\tag{8}
\]
The factor under the square root is always nonnegative by Cauchy–Schwarz because \(t^2+s^2(1-t^2)\le1\). Formula (8) holds exactly also for the comparison lens-axis direction \(e\), with \(t=|e\cdot u|\) after choosing the sign of \(e\).

**Lemma.** For each \(s\in[0,1]\), \(R_S(t,s)\) is continuous and strictly increasing on \(0\le t\le1\).

*Proof.* Compactness of the minimizing pair region and the strict feasibility of every contraction of a nonzero feasible pair toward the origin give continuity, as in the companion lens criterion: \(\Psi\) strictly decreases on contraction, the square root is homogeneous of degree one, and \(z^2+y^2<A_0^2\) after contraction.

For strict monotonicity put \(0\le t_1<t_2\le1\), and take any \(z>0\). If \(t_1=0\), (8) is minimized at \(y=0\), since the square root is \(\sqrt{z^2+(1-s^2)y^2}\ge z\) and \(\Psi(z^2+y^2)\ge\Psi(z^2)\). Using \(y=0\) at \(t_2\) gives a strictly smaller square root. If \(0<t_1<t_2<1\), take a minimizing \(y_1\) at \(t_1\) and write
\[
                y_1=\lambda z\sqrt{1-t_1^2}/t_1,\qquad \lambda\ge0 .
\]
Choose \(y_2=\lambda z\sqrt{1-t_2^2}/t_2\), so \(0\le y_2\le y_1\) and it obeys the same constraint in (8). With this substitution the squared equatorial norm is exactly
\[
 z^2(1-t^2)\left[(1-s\lambda)^2+
                              \frac{\lambda^2(1-s^2)}{t^2}\right].
\tag{9}
\]
It is nonincreasing in \(t\). If the bracket is positive at \(t_1\), its product with the strictly decreasing \(1-t^2\) decreases strictly. If the bracket vanishes, then \(s=\lambda=1\), and \(y_2<y_1\), giving strict decrease of \(\Psi(z^2+y^2)\). Thus every case gives strictly smaller minimized objective at \(t_2\). The case \(t_2=1\) follows by choosing \(y_2=0\) and equatorial norm zero: strict improvement holds because at \(t_1<1\) either the old equatorial norm is positive or the old \(y_1>0\).

Now \(z=R_S(t_1,s)>0\) is attained. This \(z\) is strictly less than \(A_0\), because at \(z=A_0\) the only admissible \(y=0\) gives
\(\Psi(A_0^2)+A_0\sqrt{1-t_1^2}>C_1\).
The preceding strict objective decrease at \(t_2\) gives a strictly feasible pair; if necessary slightly decrease \(y\) to ensure \(z^2+y^2<A_0^2\), keeping the strict objective inequality. By continuity slightly larger \(z\) is feasible at \(t_2\), proving \(R_S(t_2,s)>R_S(t_1,s)\). QED

## 4. Conditional Haar and Voronoi integration

Choose the random \(u\) first, uniformly on \(S^{d-1}\), and then choose the conditional Haar distribution of \(E=\mathbb Ru\oplus F\), \(F\) a \((k-1)\)-plane in \(u^\perp\). For a Borel selected maximizing contact \(p(u)\), the quantity
\[
 s=\left|P_{E^\perp}\frac{p(u)-h(u)u}{\sqrt{1-h(u)^2}}\right|
\]
when \(h(u)<1\) has a universal law \(\nu_{d,k}\) on \([0,1]\) independent of \(u\) and \(p(u)\). When \(h(u)=1\) the value of \(s\) is immaterial. This is simply invariance of the Haar distribution under rotations of \(u^\perp\), and also includes \(k=1,d\) (point masses at \(1,0\) respectively). Put \(G(t)=\int f(R_S(t,s))\,d\nu_{d,k}(s)\). The scalar lemma makes \(G\) continuous nondecreasing, strictly increasing for strictly increasing \(f\).

Balance implies \(h(u)\ge0\). The balanced spherical Voronoi comparison gives
\[
 \int_{S^{d-1}}G(h(u))\,d\sigma(u)
          \ge \int_{S^{d-1}}G(|e\cdot u|)\,d\sigma(u)
\tag{10}
\]
for fixed \(e\), with strict inequality when \(G\) strictly increases and \(P\) is not an antipodal pair. For completeness, the cell \(C_p=\{p\cdot u=h(u)\}\) lies in the hemisphere around \(p\); for each radial direction \(v\perp p\), its angular coordinate \(\theta\in[0,\pi/2]\) is an initial interval because \((1-p\cdot q)\cos\theta\ge(q\cdot v)\sin\theta\) for all \(q\in P\). The function \(G(\cos\theta)\) is nonincreasing, so its average for angular weight \(\sin^{d-2}\theta\) on each such interval is at least the full hemisphere average. Integrate in \(v\), sum cell masses. Strictness holds if some distinct nonantipodal contacts cut an initial interval short on a positive set of transverse directions (choose \(v\) with \(q\cdot v>0\)). This proves (10).

Applying (7), the conditional identity, and (10) proves
\[
 \mathbb E f(R_K)\ \ge\ \int G(h(u))\,d\sigma(u)
       \ \ge\ \int G(|e\cdot u|)\,d\sigma(u)
       \ =\ \mathbb E f(R_{S_e}),
\]
as required. If \(P\) is an antipodal pair, \(K\) contains \(S_p\) by (3) for both signs. Proper inclusion makes the projected radial integral strictly larger for a positive Haar set of planes: a strict supporting-function gap survives along every plane containing a direction in its open patch, and a proper inclusion of convex projected bodies containing a common inball gives an open radial patch of strict inequality. If \(P\) is not an antipodal pair, (10) is strict already. Thus equality for strictly increasing \(f\) is characterized as claimed. Approximation of upper-tail indicators by increasing continuous functions gives first-order stochastic order.

Finally Kubota integrates \(R_D^k\) in the Euclidean chart. In the curved charts each codimension-\(k\) totally geodesic plane corresponds to an affine plane \(z+E^\perp\) (with \(|z|<1\) in the Klein model), and the invariant plane measure in these coordinates has smooth positive density \(w_{d,k}(|z|)\,dE\,dz\) by spatial rotation invariance. Hence the incident Crofton measure is a positive dimensional factor times \(\mathbb E\int_0^{R_D}w_{d,k}(v)v^{k-1}dv\). This is precisely the chart projection formula in the companion full lens theorem, with a strictly increasing radial test. Both intrinsic-volume/Crofton conclusions follow from (1).

## 5. The paired principle

The two reverse-radius theorems now share one mechanism. The primal inradius comparison uses a truncated generating ball, whose positive-ray projection equals that of the matching lens; the scalar lens radius decreases with contact cosine. The dual circumradius comparison uses an actual contained half-spindle, whose positive-ray projection equals that of the full spindle; its scalar radius increases with contact cosine. The same conditional Haar averaging removes the perpendicular contact component, and the same balanced Voronoi rearrangement gives opposite stochastic orders. Both arguments apply all the way to the first and last intrinsic-volume indices, and they are independent of mixed-volume coefficient comparisons. The primal theorem and the independent support-sweep predecessors give the related full radius inequalities; the stronger projection stochastic orders explain their common geometric origin.
