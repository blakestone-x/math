# The full reverse inradius conjecture of Bezdek in every dimension, and its hyperbolic and spherical counterparts

Blake Stone — January 1, 2027

## Abstract

Among intersections of congruent Euclidean balls of fixed inradius, the lens uniquely maximizes every intrinsic volume. This resolves the remaining indices of Bezdek–Lángi–Naszódi Conjecture 3.12, without a symmetry hypothesis. In hyperbolic space and in spherical space for generating balls strictly smaller than a hemisphere, the same theorem holds for every nonconstant Crofton quermassintegral. The argument is a conditional projection comparison, not a comparison of derivatives of Steiner polynomials. In a centered straight-geodesic chart, the projection of a truncated ball and that of the corresponding symmetric lens have identical radial feasibility on the positive half of every ray. After conditioning a Haar random projection on its radial direction, the lens radius is a decreasing function of a single contact cosine. Balanced spherical Voronoi cells then give a sharp rearrangement comparison. The same argument gives stochastic domination for every increasing test of the projected radial radius. Combined with the support-sweep spindle theorem, it completes both Euclidean reverse-radius problems for all intrinsic volumes and gives the corresponding results in all three constant-curvature geometries.

## 1. Statement and scope

Let \(M^d\) be \(\mathbb R^d\), the unit \(\mathbb H^d\), or the unit \(\mathbb S^d\), with \(d\ge2\). In the spherical case require \(0<r<\pi/2\); otherwise let \(r>0\). An \(r\)-ball body is a nonempty compact intersection of closed geodesic balls of radius \(r\). Its inradius is the largest radius of a geodesic ball contained in it. Given \(0<\rho<r\), put \(a=r-\rho\). A lens \(L\) of inradius \(\rho\) is the intersection of two radius-\(r\) balls whose centers have distance \(2a\). This intersection indeed has inradius \(\rho\), as proved below.

For \(1\le k\le d\), in the Euclidean case \(V_k\) denotes ordinary intrinsic volume. In a curved space write \(\mathcal W_k\) for the invariant Crofton measure of totally geodesic codimension-\(k\) planes incident to a body, with any fixed positive standard normalization. On the sphere use probability Haar measure on the corresponding Grassmannian of linear subspaces of dimension \(d-k+1\) in \(\mathbb R^{d+1}\). In particular the \(k=d\) measure is proportional to volume on bodies in one hemisphere, and \(k=d-1\) is proportional to boundary area by Crofton. With the convention indexing by the dimension of the incident plane, the remaining measures are proportional to \(W_{d-k}\). They are not uncorrected curvature integrals.

**Theorem 1 (complete reverse inradius inequality).** For every \(r\)-ball body \(K\) of inradius \(\rho\),
\[
 V_k(K)\le V_k(L)\quad(1\le k\le d)
\tag{1}
\]
in Euclidean space, and
\[
 \mathcal W_k(K)\le\mathcal W_k(L)\quad(1\le k\le d)
\tag{2}
\]
in the two curved spaces under the foregoing restrictions. Equality in any one of the comparisons holds if and only if \(K\) is congruent to a lens. The endpoint \(\rho=r\) consists only of the radius-\(r\) ball; the theorem is stated for positive inradius. No claim is made for spherical generating radius at least a hemisphere. Rescaling gives the corresponding statement for any constant curvature.

**Theorem 2 (stronger conditional projection comparison).** In each case place the incenter of \(K\), and the midpoint of the two lens centers, at the origin of the straight-geodesic chart defined in Section 2. Let \(E\) be a Haar-uniform \(k\)-dimensional linear subspace of the chart \(\mathbb R^d\), and let \(u\) be conditionally uniform on its unit sphere. For \(D\) the chart image of either body let \(R_D(E,u)\) be the radial function of the ordinary orthogonal projection \(P_ED\). Then, for every increasing continuous function \(f:[0,B]\to\mathbb R\),
\[
 \mathbb E f(R_K(E,u))\le \mathbb E f(R_L(E,u)),
\tag{3}
\]
where \(B\) is the common outer chart radius in Section 2. If \(f\) is strictly increasing, equality holds precisely for lenses. Thus the same comparison holds in first-order stochastic order, including every radial moment and each invariant Crofton weight in the chart.

**Literature and exact scope.** The named Euclidean problem is Conjecture 3.12 in K. Bezdek, Z. Lángi and M. Naszódi, *Selected topics from the theory of intersections of balls*, Discrete Applied Mathematics 382 (2026), 60–82, DOI 10.1016/j.dam.2025.11.040, [arXiv:2411.10302v2](https://arxiv.org/html/2411.10302v2), Section 3.2. It asks for maximal \(k\)-th intrinsic volume and uniqueness of the lens for \(0<k\le d-2\). Their Theorem 3.9 and Remark 3.10 credit Bezdek for the Euclidean volume result, and Theorem 3.11 states the surface-area theorem. Bezdek's earlier [arXiv:1912.05118](https://arxiv.org/abs/1912.05118) is the original reverse-radius source. Drach–Tatarko, [arXiv:2303.02294](https://arxiv.org/abs/2303.02294), prove the fixed-inradius boundary-area theorem in all model spaces. In their *A solution to Bezdek's conjecture*, [arXiv:2511.11901v1](https://arxiv.org/abs/2511.11901), Theorem A proves maximal Euclidean mean width, and Theorem C proves all Euclidean intrinsic volumes under inball symmetry hypotheses. We credit the balanced spherical Voronoi comparison used in their work, but not an arbitrary-projection radial comparison, which is the new mechanism here. Their [arXiv:2610.40291](https://arxiv.org/abs/2610.40291) gives an all-model-space reverse inequality minimizing volume at given boundary area, a different normalization. The unresolved Euclidean indices of Conjecture 3.12 outside those prior results are completed by (1). The curved comparisons (2) are analogues, not statements literally formulated in that Euclidean conjecture.

Our [earlier Euclidean endpoint and local theorem](https://github.com/blakestone-x/math/blob/d8d1788476caf62f0ce57e2adc56be0e140057a7/Geometry/BezdekDrachTatarko-BallBodies-BothEndpointInradiusRegimes-UniformLocalRigidity-AllIntrinsicVolumes-20270101/paper.md) treats two endpoint intervals and uniform local rigidity for intermediate radii. The present proof supersedes its restrictions. The [full Euclidean spindle theorem](https://github.com/blakestone-x/math/blob/86a1f8675260f86eb59696f789c71c699cead7ee/Geometry/BezdekDrachTatarko-BallBodies-FullSpindleConjecture-AllIntrinsicVolumes-MonotoneSupportSweep-20270101/paper.md) proves the separate Conjecture 3.15 on minimizing intrinsic volume at fixed circumradius. The corresponding [hyperbolic](https://github.com/blakestone-x/math/blob/93aad222f32180075eeeb010e62f38085cb7da76/Geometry/Bezdek-HyperbolicBallBodies-FullSpindleCroftonQuermassintegrals-FixedCircumradius-20270101/paper.md) and [spherical](https://github.com/blakestone-x/math/blob/93aad222f32180075eeeb010e62f38085cb7da76/Geometry/Bezdek-SphericalBallBodies-FullSpindleCroftonQuermassintegrals-IntegratedSupportSweep-20270101/paper.md) spindle theorems use the same Crofton convention as (2). The two inequalities do not follow immediately from each other by ball duality: duality gives a Minkowski summand identity in Euclidean space, but comparisons of all the individual intrinsic volumes are not in general preserved by alternating Steiner coefficients. The present conditional projection proof is independent of the support sweep.

## 2. Balanced contacts and the common outer ball

Write \(K=\bigcap_{c\in C}B(c,r)\), with \(C\) nonempty and compact. Such a representation exists: if the original generating set is not closed, take its closure; it is bounded by choosing any \(x\in K\). The inclusion \(B(o,s)\subset B(c,r)\) for \(0<s\le r\) holds exactly when \(d(o,c)+s\le r\). The sufficient direction is the triangle inequality. Conversely \(o\in B(c,r)\) by inclusion; if \(d(o,c)+s>r\), extend the geodesic from \(c\) through \(o\) beyond \(o\) by a distance at most \(s\) until the distance from \(c\) exceeds \(r\). On the sphere this can be done before the antipode, because \(r<\pi/2\). If \(o=c\) the converse is immediate. Consequently the inradius of \(K\) equals \(r\) minus the circumradius of \(C\). In particular \(C\) has circumradius \(a\), and the midpoint of two centers at distance \(2a\) realizes their unique minimal enclosing radius \(a\), by the triangle inequality.

Choose a minimal enclosing center \(o\) of \(C\). There are distinct contact directions \(p_1,\ldots,p_N\in S^{d-1}\) such that the corresponding centers are \(c_i=\exp_o(-a p_i)\), and
\[
                0\in\operatorname{conv}\{p_1,\dots,p_N\}.
\tag{4}
\]
Indeed all farthest centers lie at distance \(a\), where the distance to each is smooth in a neighborhood of \(o\) (the sphere also has \(a<\pi/2\)). If their inward unit directions do not balance, separation gives a direction along which the distance to every farthest center strictly decreases. Compactness gives this decrease uniformly for centers sufficiently near the farthest set, while the other centers have a uniform distance gap. A small displacement along the direction would reduce the enclosing radius. Thus zero lies in the contact convex hull; Carathéodory gives a finite selection, at least two because \(a>0\). Set \(P=\{p_i\}\), and write
\[
        A=\bigcap_{p\in P} B(\exp_o(-a p),r), \qquad K\subset A.
\tag{5}
\]
For the comparison it suffices that \(A\) contains the ball of radius \(r-a>0\) about \(o\).

Use the usual centered linear chart. In Euclidean space it is the identity, \(o=0\). In hyperbolic space use the Klein chart \(x=X_{\rm sp}/X_0\) on the hyperboloid \(-X_0^2+|X_{\rm sp}|^2=-1,\ X_0>0\); hence \(X=(1,x)/\sqrt{1-|x|^2}\). On the sphere use the gnomonic chart at \(o=(1,0)\), \(X=(1,x)/\sqrt{1+|x|^2}\) on its open hemisphere. In the spherical case the body \(A\) is inside that hemisphere: since \(A\) lies in any one of these radius-\(r\) balls and the contact balance is available, the inequalities
\[
        \cos a\,X_0-\sin a\,p\cdot X_{\rm sp}\ge\cos r
\]
for all \(p\in P\) imply \(\cos a X_0\ge\cos r>0\), by convexly averaging the contacts. Thus the entire chart image is well-defined. All chart images are compact Euclidean convex sets as geodesics become straight lines. In the Klein case they are strictly inside the open unit ball.

In each chart the single generating ball centered at \(-ap\) has the following defining inequality, on the domain of the chart:
\[
\begin{array}{ll}
 |x|^2+2a\,p\cdot x\le r^2-a^2,& \mathbb R^d,\\
 \cosh a+\sinh a\,p\cdot x\le \cosh r\sqrt{1-|x|^2},&\mathbb H^d,\\
 \cos a-\sin a\,p\cdot x\ge \cos r\sqrt{1+|x|^2},&\mathbb S^d.
\end{array}
\tag{6}
\]
These follow from the Euclidean square-distance identity, Lorentz inner product and spherical inner product, respectively. Balance implies \(\max_{p\in P}p\cdot x\ge0\) for every \(x\). Therefore \(A\) in the chart lies in the ordinary centered ball \(B B_d\) of radius
\[
 B=
 \begin{cases}
 \sqrt{r^2-a^2},&\mathbb R^d,\\
 \sqrt{1-(\cosh a/\cosh r)^2},&\mathbb H^d,\\
 \sqrt{(\cos a/\cos r)^2-1},&\mathbb S^d.
 \end{cases}
\tag{7}
\]
In particular \(B>0\), and in the hyperbolic case \(B<1\). The same bound holds for every lens \(L_p\) whose two generating centers are at \(\exp_o(\pm ap)\), since their directions balance.

It is convenient to express (6) as
\[
                 \Phi(|x|^2)+p\cdot x\le C_0,
\tag{8}
\]
where
\[
 (\Phi(q), C_0)=
 \begin{cases}
 (q/(2a),\ (r^2-a^2)/(2a)),&\mathbb R^d,\\
 (-(\cosh r/\sinh a)\sqrt{1-q},\ -\cosh a/\sinh a),&\mathbb H^d,\\
 ((\cos r/\sin a)\sqrt{1+q},\ \cos a/\sin a),&\mathbb S^d.
 \end{cases}
\tag{9}
\]
Each \(\Phi\) is continuous and strictly increasing on the relevant squared-radius interval \([0,B^2]\); moreover \(\Phi(B^2)=C_0\), \(\Phi(0)<C_0\). The lens \(L_p\) is described exactly by
\[
                   \Phi(|x|^2)+|p\cdot x|\le C_0 .
\tag{10}
\]
This inequality itself implies \(|x|\le B\). We identify each body with its chart image from now on.

## 3. The radial lift identity

**Lemma 3.1.** Fix \(p\in S^{d-1}\), a linear subspace \(E\) of dimension \(k\ge1\), and \(u\in S(E)\) with \(t=p\cdot u\ge0\). Define the truncated generating ball
\[
 T_p=\{x:|x|\le B,\ \Phi(|x|^2)+p\cdot x\le C_0\}.
\]
Then the intersections of \(P_ET_p\) and \(P_EL_p\) with the ray \([0,\infty)u\) coincide.

*Proof.* The inclusion \(L_p\subset T_p\) is immediate from (10). Conversely let \(x=zu+w\in T_p\), \(z\ge0,\ w\in E^\perp\). If \(p\cdot x\ge0\), (8) equals (10) at \(x\), so \(x\in L_p\). If \(p\cdot x<0\), then \(zt\ge0\) and \(p\cdot w<-zt\). There exists \(0\le\gamma<1\) with \(p\cdot(zu+\gamma w)=0\). Put \(x'=zu+\gamma w\). Orthogonality gives \(|x'|\le|x|\le B\). Hence \(\Phi(|x'|^2)\le\Phi(B^2)=C_0\); by (10), \(x'\in L_p\). Its projection is still \(zu\). This proves the other radial inclusion. QED.

This identity is the key point. It uses radial slices of the *projection* of a truncated ball, not projection of a radial slice. It does not assert that the two projections agree as entire sets.

For any \(u\in S^{d-1}\) choose a contact \(p(u)\) maximizing \(p\cdot u\); take the first maximizer in a fixed ordering, which is Borel measurable. Write \(h(u)=\max_{p\in P}p\cdot u\ge0\). Because \(A\subset T_{p(u)}\) by (5), (7) and (8), for every \(E\) containing \(u\) Lemma 3.1 gives
\[
              R_K(E,u)\le R_{L_{p(u)}}(E,u).
\tag{11}
\]

## 4. Strict monotonicity of the lens projection radius

Fix \(u\in S(E)\), and let \(t=|p\cdot u|\in[0,1]\). The lens is unchanged if \(p\) is replaced by \(-p\), so assume \(p\cdot u=t\). Put \(c=|P_{E^\perp}p|\). There is an \(s\in[0,1]\) with \(c=s\sqrt{1-t^2}\), where the value of \(s\) is immaterial if \(t=1\). If \(E^\perp=\{0\}\), take \(s=0\).

For \(z\ge0\), the point \(zu\) belongs to \(P_EL_p\) precisely when
\[
 \min_{0\le y\le \sqrt{B^2-z^2}}
       \left\{ \Phi(z^2+y^2)+(zt-cy)_+\right\}\le C_0,
 \qquad 0\le z\le B.
\tag{12}
\]
In fact, for a lift \(zu+w\) with \(y=|w|\), we have
\[
   |zt+p\cdot w|\ge(zt-cy)_+.
\]
To realize the minimum after allowing \(y\) to vary, if \(c>0\) and \(cy\le zt\), take \(w=-yP_{E^\perp}p/c\), giving equality. If \(cy>zt\), reduce \(y\) to \(y'=zt/c<y\) and take the same direction, giving zero inner product and decreasing \(\Phi\). If \(c=0\), take \(w=0\): no positive \(y\) can help. These arguments also show that using (12) when \(\dim E^\perp=1\) is legitimate; no extra perpendicular direction is needed to achieve zero inner product at the original \(y\). When \(E^\perp=\{0\}\) the minimum is at zero, the only actual lift. The converse direction in (12) follows by choosing an optimizing \(y\) or its reduced value. Thus (12) exactly describes projection feasibility.

Denote the largest feasible \(z\) in (12) by \(R(t,s)\). The lens contains a centered inball, so \(R(t,s)>0\); its radius is at most \(B\). Formula (12) also defines \(R(t,s)\) for arbitrary \(t,s\in[0,1]\) even when they do not arise from a particular plane, and gives a continuous function on that square. One way to check this last assertion is to write the feasible two-coordinate set as \(\{(z,y):z,y\ge0,z^2+y^2\le B^2,\ \Phi(z^2+y^2)+(zt-cy)_+\le C_0\}\). It is compact, contains the origin with strict inequality in both defining constraints, and scaling any nonzero feasible pair by a factor below one makes both inequalities strict (the positive part is positively homogeneous and \(\Phi\) strictly increasing). Compactness yields upper semicontinuity of the maximal \(z\), and these strictly feasible scaled pairs yield lower semicontinuity.

**Lemma 4.1.** For every fixed \(s\in[0,1]\), \(R(t,s)\) is strictly decreasing in \(t\in[0,1]\).

*Proof.* Put \(0\le t_1<t_2\le1\), \(c_i=s\sqrt{1-t_i^2}\), hence \(c_1\ge c_2\ge0\). For fixed \(z>0\) the minimized expression in (12) strictly increases with \(t\). To see this, let \(y\) attain the minimum for \(t_2\). If \(zt_2-c_2y>0\), then
\[
    zt_1-c_1y<zt_2-c_2y .
\]
The positive part on the left is strictly smaller than the positive number on the right. Using the same \(y\) gives strict decrease at \(t_1\). Otherwise \(zt_2\le c_2y\), necessarily \(c_2>0\) and \(y>0\) because \(zt_2>0\). Then \(y'=zt_1/c_1<zt_2/c_2\le y\); it is admissible and gives zero positive part, as at the old minimizer, but a strictly smaller \(\Phi(z^2+(y')^2)\). This proves strict decrease at \(t_1\) as well.

Now take \(z=R(t_2,s)>0\), which is attained. It cannot equal \(B\): at \(z=B\) only \(y=0\) is admissible, and \(\Phi(B^2)+Bt_2>C_0\). At \(t_1\) one of the preceding feasible \(y\)'s gives strict inequality below \(C_0\). If needed, decrease that \(y\) slightly to obtain \(z^2+y^2<B^2\), retaining strict inequality by continuity. Increasing \(z\) slightly is then feasible at \(t_1\). Thus \(R(t_1,s)>R(t_2,s)\). QED.

Notice that no distributional or differentiability assertion is needed for the radial radius. This proof also treats \(k=d\), where \(s=0\), and all endpoint cosine values. In particular \(R(0,s)=B\) by choosing \(y=0\).

## 5. Haar conditioning and balanced Voronoi comparison

Sample \((E,u)\) by first choosing \(u\) uniformly on \(S^{d-1}\), then a uniform \((k-1)\)-plane \(F\subset u^\perp\) and setting \(E=\mathbb Ru\oplus F\). By rotation invariance this is the same joint distribution as a Haar uniform \(E\) followed by a uniform \(u\in S(E)\). Conditionally on \(u\), whenever \(t=h(u)<1\) the vector \(v=(p(u)-tu)/\sqrt{1-t^2}\) is a fixed unit vector in \(u^\perp\). Therefore
\[
       s=\left|P_{E^\perp}v\right|
\tag{13}
\]
has a law \(\nu_{d,k}\) independent of both \(u\) and the chosen contact \(p(u)\), by Haar invariance on \(u^\perp\). If \(k=d\) this law is a point mass at 0, and if \(k=1\) it is a point mass at 1. At \(t=1\), \(c=0\) for every \(s\), so the formula remains valid if one assigns this same law artificially. For every increasing continuous \(f\) on \([0,B]\) set
\[
           G_f(t)=\int_{[0,1]} f(R(t,s))\,d\nu_{d,k}(s).
\tag{14}
\]
It is continuous and nonincreasing. If \(f\) is strictly increasing, Lemma 4.1 makes \(G_f\) strictly decreasing. Equation (11) now yields
\[
         \mathbb E f(R_K(E,u))\le \int_{S^{d-1}}G_f(h(u))\,d\sigma(u),
\tag{15}
\]
with \(\sigma\) normalized spherical measure.

We give the exact elementary Voronoi comparison used in the last step.

**Lemma 5.1 (balanced spherical Voronoi).** For distinct \(P\subset S^{d-1}\) finite with \(0\in\operatorname{conv}P\), \(h(u)=\max_{p\in P}p\cdot u\), any continuous nonincreasing \(G:[0,1]\to\mathbb R\), and any \(e\in S^{d-1}\),
\[
 \int G(h(u))\,d\sigma(u)\le\int G(|e\cdot u|)\,d\sigma(u).
\tag{16}
\]
If \(G\) is strictly decreasing and \(P\) is not precisely an antipodal pair, the inequality is strict.

*Proof.* Partition the sphere into Voronoi cells \(C_p=\{u:p\cdot u\ge q\cdot u\ \forall q\in P\}\), with boundaries of measure zero. On \(C_p\), \(p\cdot u=h(u)\ge0\) by balance. Thus this cell lies in the hemisphere centered at \(p\). Its radial coordinate about \(p\) is \(u=p\cos\theta+v\sin\theta\), \(v\in S(p^\perp)\), \(0\le\theta\le\pi/2\). Each cell inequality is
\[
      (1-p\cdot q)\cos\theta\ge(q\cdot v)\sin\theta.
\]
For each distinct \(q\) the left coefficient is strictly positive, so the admissible \(\theta\)'s form an initial interval in \([0,\pi/2]\). Their intersection is \([0,\theta_p(v)]\), with positive endpoint; in fact the finite cell contains a fixed cap about \(p\). Spherical volume in these coordinates has radial weight \(\sin^{d-2}\theta\); in \(d=2\) the transverse sphere has its two-point counting measure. The function \(G(\cos\theta)\) is nondecreasing in \(\theta\), so its weighted average over any such initial interval is at most its weighted average over the whole hemisphere radial interval. This follows by splitting the hemisphere radial integral at the initial interval endpoint. Multiply by the interval's weight, integrate \(v\), and sum over \(p\); the cell masses sum to one. The common hemisphere average is exactly the right side of (16), by symmetry between the two hemispheres centered at \(\pm e\). If \(P\) is not an antipodal pair, there are distinct nonantipodal \(p,q\in P\); then \(q\cdot v>0\) for a nonempty open set of \(v\) (in \(d=2\), at least one of the two radial directions). On that set the cell cutoff is strictly below \(\pi/2\). If \(G\) is strictly decreasing, its radial average there is strictly smaller than the hemisphere average; this gives strict total inequality. QED.

Apply (16) to \(G_f\) in (15). For the fixed comparison lens \(L_e\), conditioned on \(u\), the same invariance argument shows that
\[
 \mathbb E[f(R_{L_e}(E,u))\mid u]=G_f(|e\cdot u|).
\tag{17}
\]
Combination proves (3). If \(f\) is strictly increasing and the balanced selection \(P\) contains a nonantipodal pair, strictness follows already from (16). The remaining case is precisely \(P=\{\pm p\}\), because a singleton does not balance. In that case \(K\subset A=L_p\). If inclusion is proper, choose \(x\in L_p\setminus K\) and a separating direction \(u\in S^{d-1}\) with \(h_K(u)<h_{L_p}(u)\), where these are ordinary chart supports. The strict inequality remains true in an open patch of directions. For every \(k\)-plane containing such a direction, \(P_EK\) is a proper subset of \(P_EL_p\). This event has positive Haar measure: sample \(u\) first as above and use its positive patch mass. Since each projection contains a centered inball, a proper inclusion of two compact convex projections entails strict radial inequality on an open patch of the projection unit sphere (also valid in the two-point \(k=1\) sphere). There follows strict average inequality for every strictly increasing \(f\), including in (3). Equality thus forces \(K=L_p\), up to the chosen origin and an isometry. Conversely congruent lenses give equality. By approximation of the indicator of each open upper tail by increasing continuous functions, (3) gives the asserted first-order stochastic order. This proves Theorem 2.

## 6. From chart projections to intrinsic volumes

For Euclidean space Kubota's formula is
\[
 V_k(D)=\frac{\binom dk\,\kappa_d}{\kappa_k\kappa_{d-k}}
          \int_{\mathrm{Gr}(k,d)} |P_ED|_k\,dE
       =C_{d,k}\mathbb E R_D(E,u)^k,
\tag{18}
\]
where \(\kappa_j\) is the \(j\)-dimensional unit ball volume, \(\kappa_0=1\), Haar measure is normalized, and \(C_{d,k}>0\). The last equality is the polar volume formula in \(E\) about the origin. Choosing \(f(R)=R^k\) in (3) proves (1), including strict lens uniqueness.

For completeness we detail the corresponding statement for the invariant Crofton measures in both curved geometries. Write an ordinary affine codimension-\(k\) plane in the straight-geodesic chart as
\[
                          z+E^\perp,\qquad z\in E .
\tag{19}
\]
For the Klein chart the plane corresponds to a hyperbolic totally geodesic plane exactly when \(|z|<1\), by intersection with the Lorentz hyperboloid in the linear span of \((1,z)\) and \((0,E^\perp)\). In the spherical chart it corresponds to the great sphere obtained by intersecting the same linear span with \(S^d\). Great spheres not meeting the open centered hemisphere arise from linear subspaces contained in its equator. They form a Haar-null lower-dimensional Grassmannian submanifold. A great sphere meeting the hemisphere is determined uniquely by (19). This includes \(k=d\), when a great zero-sphere is an antipodal point pair.

On the chart of planes (19), the invariant Crofton measure has a smooth strictly positive density relative to \(dE\,dz\), where \(dE\) is normalized Grassmannian Haar measure and \(dz\) is Lebesgue measure on its fiber. Here is one standard justification not requiring a normalization constant. The spaces of totally geodesic planes are smooth homogeneous manifolds of the full isometry groups; the standard invariant Crofton measure is given by the invariant positive smooth density there. A smooth homogeneous manifold with invariant Radon measure has a smooth positive invariant density in local coordinates (it is obtained from the corresponding Haar quotient, or equivalently from an invariant density at the homogeneous basepoint). For the sphere it is directly the usual smooth Grassmannian volume. The chart (19) is a smooth diffeomorphism on its indicated domain: in the ambient linear model the restriction of the first coordinate to the defining subspace is nonzero, and its kernel gives \(E^\perp\); the unique point of first coordinate one orthogonal in the spatial components to that kernel gives \(z\). These operations are smooth in local frames. It follows that the pulled-back measure has the asserted smooth positive density. The smooth product-bundle density \(dE\,dz\) and the Crofton density are both invariant under every spatial orthogonal rotation fixing the chart origin. Such rotations act transitively on pairs \((E,z)\) having a prescribed \(|z|\); their ratio therefore has the form \(w_{d,k}(|z|)>0\), independent of \(E\) and the angular coordinate of \(z\). No explicit formula for \(w_{d,k}\) is needed. This is the usual weighted straight-chart projection form of Crofton; the same incidence measure conventions appear in H. Wang and C. Xia, *Isoperimetric type problems and Alexandrov–Fenchel type inequalities in the hyperbolic space*, Adv. Math. 259 (2014), 532–556, Section 2. Because the relevant bodies lie inside radius \(B\) (strictly less than one for the Klein chart), the density is bounded and positive on the compact range \(0\le |z|\le B\).

A plane (19) meets the chart image \(D\) precisely when \(z\in P_ED\). Therefore
\[
 \mathcal W_k(D)=\int_{\mathrm{Gr}(k,d)}\int_{P_ED}
                      w_{d,k}(|z|)\,dz\,dE
           =c_k\mathbb E F_{d,k}(R_D(E,u)),
\tag{20}
\]
where \(c_k\) is the area of \(S^{k-1}\) and
\[
                         F_{d,k}(R)=\int_0^R w_{d,k}(z)z^{k-1}\,dz.
\tag{21}
\]
Every \(F_{d,k}\) is finite, continuous and strictly increasing on \([0,B]\); any overall positive normalization of the Crofton measure is included in \(w_{d,k}\). Applying (3) to this \(F_{d,k}\) gives (2) and strict equality classification. This completes Theorem 1 in all three settings.

Finally if \(\rho=r\), \(K\) contains a radius-\(r\) ball, and every generating radius-\(r\) ball must have the same center by the inclusion criterion of Section 2; thus \(K\) equals that ball. The strict positive-radius theorems and their endpoint give the full reverse inradius inequality. Together with the separate fixed-circumradius spindle results, we obtain the paired lens and spindle extremal profiles, without a symmetry assumption, for the Euclidean intrinsic volumes and the curved Crofton quermassintegrals.

## 7. Why the conditional comparison matters

A comparison of radial volumes alone at \(k=d\), or of the volumes of outer parallel neighborhoods, gives no individual intermediate intrinsic-volume inequality: polynomial domination does not imply coefficient domination. Equations (11)–(16) avoid that obstruction. The maximizing contact depends on \(u\), but crucially not on the random complement of \(u\) inside \(E\). This permits the Haar conditioning (13); the distribution of the transverse contact component can be integrated out before the Voronoi comparison. No projected generating balls, projected inradius constraint, or assumed symmetry of \(K\) is needed. The strictly decreasing one-dimensional profile replaces the entire intermediate-index geometric complication.

The comparison also shows that every invariant radial weight in the chart projection, not merely the weights of the classical intrinsic volumes, gives the same sharp lens extremizer. This is a stronger statement than the original Euclidean Conjecture 3.12 and explains why the hyperbolic and subhemisphere spherical extensions do not require separate curvature-variation arguments.
