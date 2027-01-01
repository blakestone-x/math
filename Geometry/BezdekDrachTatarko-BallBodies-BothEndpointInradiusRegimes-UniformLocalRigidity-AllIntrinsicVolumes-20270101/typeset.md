# Reverse inradius inequalities for ball bodies: both endpoint regimes and uniform local rigidity without symmetry

Blake Stone — January 1, 2027

## Abstract

We establish the reverse inradius inequality for every intrinsic volume of a Euclidean \(r\)-ball body whenever its inradius is sufficiently close either to zero or to the largest possible value \(r\), without symmetry assumptions. The unique maximizer is the \(r\)-lens of the given inradius. We also establish a uniform local rigidity theorem valid at every inradius for contact directions close to an antipodal pair. These are parameter and neighborhood results on Bezdek's intermediate intrinsic-volume conjecture, stated as Conjecture 3.12 in Bezdek–Lángi–Naszódi's survey arXiv:2411.10302v2. Drach and Tatarko previously established the mean-width case for all parameters and the arbitrary intrinsic-volume case under inball symmetries. The new ingredients are a uniform linear mean-support gap over balanced transverse contact clusters, and a stronger weighted gap adapted to the exact mixed area density of a lens. Concavity of the lens support profile converts the weighted gap directly into a last-slot mixed-volume inequality. Compactness of the normalized contact sets controls the remaining configurations in both endpoint regimes. No claim is made for the full intermediate-inradius parameter range outside the local neighborhood.

## 1. Statement, scope, and reduction

An \(r\)-ball body is a nonempty compact set that is the intersection of closed Euclidean balls of radius \(r>0\). We consider the full-dimensional case in \(\mathbb R^d\), \(d\ge2\). The inradius \(\rho(K)\) is the radius of the largest contained Euclidean ball. An \(r\)-lens of inradius \(0<\rho<r\) is the intersection of two \(r\)-balls with centers at distance \(2(r-\rho)\). It is unique up to isometry. Write \(V_j\) for the standard intrinsic volumes, \(1\le j\le d\), and \(B\) for the unit Euclidean ball.

**Theorem A (both endpoint regimes).** For every \(d\ge2\) there exists \(\epsilon_d>0\) such that, if \(K\) is an \(r\)-ball body with
\[
0<\rho(K)/r<\epsilon_d
\quad\text{or}\quad
1-\epsilon_d<\rho(K)/r<1,
\]
and \(L\) is an \(r\)-lens of the same inradius, then
\[
\boxed{V_j(K)\le V_j(L)\quad(1\le j\le d).} \tag{1}
\]
For any one \(j\), equality holds only if \(K\) is a congruent copy of \(L\). The case \(\rho(K)=r\) is trivial, since \(K\) is then an \(r\)-ball.

**Theorem B (uniform local rigidity at every inradius).** For every \(d\ge2\) there is \(\eta_d>0\), independent of the inradius, with the following property. Translate the incenter to the origin and scale \(r=1\), and write \(a=1-\rho(K)\in(0,1)\). Suppose that some finite balanced contact set of the circum-ball of the ball-dual \(K^1\) has the form \(aP\), with \(P\subset\mathbb S^{d-1}\), \(0\in\operatorname{conv}P\), and
\[
\min_{e\in\mathbb S^{d-1}}\max_{p\in P}\operatorname{dist}(p,\{e,-e\})<\eta_d.
\]
Then (1) and its equality classification hold. Thus all inradii are covered for configurations with sufficiently near-antipodal balanced contact directions, without a transitivity or symmetry hypothesis on the contact set or the body.

The new conclusions concern the intermediate intrinsic volumes \(2\le j\le d-2\). For \(j=1,d-1,d\) the reverse inradius result is already known on the full parameter range; these prior cases are not claimed as new. In dimensions two and three there are no new intermediate cases. All fresh arguments below are for \(d\ge4\) and these intermediate indices, except that the near-maximal-inradius argument itself works for all \(1\le j\le d\).

All the arguments are homogeneous, so from now on set \(r=1\), translate the center of a largest inscribed ball to the origin, and put
\[
a=1-\rho(K)\in(0,1),\qquad \rho(K)=1-a.
\]
Use the ball duality \(C^1=\{x:C\subseteq x+B\}\). For a 1-ball body \(K\), the standard duality facts are \(K=(K^1)^1\), \(K+(-K^1)=B\), and the circumradius of \(K^1\) is \(1-\rho(K)\), with circumcenter the incenter of \(K\) (Bezdek–Lángi–Naszódi, Proposition 3.2 in arXiv:2411.10302v2). Thus \(K^1\) has a smallest containing ball \(aB\).

By the elementary characterization of the smallest enclosing ball, there are at most \(d+1\) contact points \(a p_i\in K^1\cap a\mathbb S^{d-1}\) with \(0\in\operatorname{conv}\{p_i\}\): otherwise the center can be displaced by a sufficiently small amount strictly decreasing all active distances; Carathéodory's theorem gives the finite bound. The characterization holds for compact sets as well, since separating the compact convex hull of the contact set strictly from the center yields uniform strict improvement for all contacts and a neighborhood of them, while points outside this neighborhood have a uniform slack. Write \(P\) for the resulting finite set of distinct unit vectors. Consequently
\[
K\subseteq A_{a,P}:=\bigcap_{p\in P}(a p+B),
\qquad 0\in\operatorname{conv}P,\quad 2\le |P|\le d+1. \tag{2}
\]
The body \(A_{a,P}\) has inradius exactly \(1-a\). It contains \((1-a)B\) by the triangle inequality, and an inscribed ball of radius \(\rho'>1-a\) with center \(x\) would require all \(a p\) to be within distance \(1-\rho'<a\) of \(x\), contrary to the contact property \(0\in\operatorname{conv}P\). Indeed, averaging \(\|a p-x\|^2\) with contact weights of mean \(p=0\) gives \(a^2+\|x\|^2\ge a^2\).

It now suffices to prove the comparison for balanced finite \(P\) as in (2), uniformly for the required parameters, strictly unless the bodies coincide up to rotation. In the setting of Theorem B any finite balanced contact set may likewise be reduced by Carathéodory to at most \(d+1\) points, without losing the upper bound on its distance to the antipodal pair. Here
\[
L_{a,e}=(a e+B)\cap(-a e+B),
\]
with \(e\) a unit vector to be chosen. If equality holds for the original \(K\), then strictness implies \(A_{a,P}\) is a lens. Inclusion and equality of the intrinsic volume of two full-dimensional convex bodies then imply \(K=A_{a,P}\); a proof of this strict monotonicity is recalled in §4. We shall use only the finite contact set \(P\) in all subsequent estimates.

Throughout, \(d\sigma\) denotes probability Haar measure on \(\mathbb S^{d-1}\), and \(h_C(u)=\sup_{x\in C}\langle x,u\rangle\) is the support function of a compact convex set.

## 2. Quantitative contact mean-width gap

For a balanced finite \(P\subset\mathbb S^{d-1}\), write
\[
T_P(u)=h_{\operatorname{conv}P}(u)=\max_{p\in P}u\cdot p.
\]
Because \(0\in\operatorname{conv}P\), \(T_P(u)\ge0\). For any fixed unit \(e\), put \(S_e(u)=|u\cdot e|\); its distribution under \(\sigma\) is independent of \(e\).

**Lemma 2.1 (spherical cap comparison).** For every \(t\in[0,1]\),
\[
\sigma\{T_P\ge t\}\ge\sigma\{S_e\ge t\}.
\tag{3}
\]
If \(P\) is not an antipodal pair, the inequality is strict on some nonempty interval of levels \(t<1\), hence
\[
\int T_P\,d\sigma>\int S_e\,d\sigma .
\tag{4}
\]

**Proof.** Partition the sphere into spherical Voronoi cells \(C_p\) determined by the largest projection onto each \(p\in P\); tie sets are contained in a finite union of great subspheres and have measure zero. Each cell is the intersection of hemispheres \(u\cdot(p-q)\ge0\) and is contained in \(u\cdot p\ge0\), since \(T_P\ge0\). Along each radial spherical geodesic issuing from \(p\) it consists of an initial interval of angular length \(\ell\in[0,\pi/2]\). In fact each hemisphere contains \(p\), and its intersection with the radial geodesic over the front hemisphere is an initial interval, by the formula \(u(\theta)=p\cos\theta+v\sin\theta\). Let \(\theta_t=\arccos t\). For the spherical polar element \(w(\theta)=\sin^{d-2}\theta\), the fraction of each differentiable radial interval belonging to the \(\theta_t\)-cap is
\[
\frac{\int_0^{\min(\theta_t,\ell)}w(s)\,ds}{\int_0^\ell w(s)\,ds}
\ge\frac{\int_0^{\theta_t}w(s)\,ds}{\int_0^{\pi/2}w(s)\,ds}.
\]
The inequality in multiplied form also holds when \(\ell=0\). The right side is the fraction of a hemisphere occupied by a cap of angle \(\theta_t\); it is the sphere fraction occupied by two antipodal such caps. Integrating the multiplied inequality in angular directions and summing over cells gives (3), including \(d=2\) where the tangential angular space consists of two directions and the radial weight is one. If \(P\) has at least three distinct vectors, small enough positive \(\theta_t\) makes all their caps disjoint, so their union has strictly larger measure than the two antipodal caps. Any balanced set of exactly two distinct unit vectors is antipodal. Integration of the layer-cake identity for \(T_P,S_e\in[0,1]\) proves (4). \(\square\)

We use the following strengthened estimate. Define the nonnegative antipodal deviation
\[
\delta_*(P)=\min_{\|e\|=1}\max_{p\in P}\operatorname{dist}(p,\{e,-e\}). \tag{5}
\]
The minimum exists by compactness. When \(\delta_*<1/4\), we may choose \(e\in P\) such that
\[
\delta:=\max_{p\in P}\operatorname{dist}(p,\{e,-e\})\le2\delta_*(P).
\tag{6}
\]
Indeed take an optimizing axis in (5), select any point of \(P\), reverse the optimizing axis if needed to place that point near it, and apply the triangle inequality. The chosen \(e\) belongs to \(P\). For this axis let \(\delta\) have the meaning in (6).

**Lemma 2.2 (uniform linear gap near antipodal pairs).** There are constants \(c_d>0,\delta_d>0\) such that, for the choice (6), whenever \(\delta\le\delta_d\),
\[
\int(T_P-S_e)\,d\sigma\ge c_d\delta. \tag{7}
\]

**Proof.** Suppose \(\delta\le1/4\). Split \(P=P_+\cup P_-\) according to the sign of \(p\cdot e\). Both clusters are nonempty by balance, and \(e\in P_+\). Write \(q_p=p-(p\cdot e)e\) for the transverse projection. Then \(\|q_p\|\le\delta\), and \(|p\cdot e|=\sqrt{1-\|q_p\|^2}\ge1-\delta^2\). We use \(D_+\) and \(D_-\) for the Euclidean diameters of the positive and negative clusters, respectively, taking diameter zero for a singleton.

Choose contact weights \(\lambda_p\ge0\), \(\sum\lambda_p=1\), \(\sum\lambda_p p=0\), and let \(\lambda_\pm\) be their total masses in the two clusters. Each total is positive and axial balance gives \(\lambda_+/\lambda_-\le (1-\delta^2)^{-1}\le2\). Every \(q_p\) in the positive cluster has norm at most \(D_+\) since \(e\in P_+\). Its weighted transverse average \(\bar q_+\) therefore has norm at most \(D_+\). Transverse balance gives \(\bar q_- =-(\lambda_+/\lambda_-)\bar q_+\), of norm at most \(2D_+\). Every negative point is within distance \(D_-\), after projection, of every other point in that cluster, hence also within distance \(D_-\) of their weighted average, even if its own contact weight is zero. We obtain
\[
\max_{p\in P}\|q_p\|\le 2D_++D_-.
\]
Also \(\operatorname{dist}(p,\{e,-e\})^2=2(1-|p\cdot e|)\le2\|q_p\|^2\). Consequently
\[
\delta\le\sqrt2(2D_++D_-)\le3(D_++D_-). \tag{8}
\]

For each cluster, its diameter is attained by two points \(p,p'\). In that cluster the axial coordinate is \(\pm\sqrt{1-\|q_p\|^2}\), a function of the transverse vector with Lipschitz constant \(\delta/\sqrt{1-\delta^2}<1\) on the transverse \(\delta\)-ball. Thus
\[
\|q_p-q_{p'}\|\ge D_\pm/\sqrt2. \tag{9}
\]
This assertion includes a singleton by choosing the same point twice.

On the hemisphere \(u\cdot e\ge0\), use such two points from \(P_+\). The maximum of their two projections gives
\[
T_P(u)-|u\cdot e|\ge-\delta^2|u\cdot e|
+\max\{u\cdot q_p,u\cdot q_{p'}\}.
\]
Integrate over that hemisphere, with the original probability measure restricted to the hemisphere. For any transverse vector \(q\in e^\perp\), the integral of \(u\cdot q\) over the hemisphere vanishes by reflection of its transverse component. Expanding \(\max(x,y)=(x+y+|x-y|)/2\), the integral of the maximum is
\[
\frac12\int_{u\cdot e\ge0}|u\cdot(q_p-q_{p'})|\,d\sigma(u)
=\frac14 \|q_p-q_{p'}\|\int_{\mathbb S^{d-1}}|u\cdot e|\,d\sigma(u).
\]
The equality holds because the transverse absolute value is unchanged by reflection exchanging the two hemispheres, and the full-sphere integral is rotationally invariant. The same argument on the other hemisphere uses a diameter pair from \(P_-\), with baseline \(-u\cdot e=|u\cdot e|\). Summing both estimates and using (8)–(9) yields
\[
\int(T_P-S_e)\,d\sigma\ge c'_d(D_++D_-)-\delta^2\ge c''_d\delta-\delta^2,
\]
where \(c'_d,c''_d>0\) depend only on dimension. Taking \(\delta_d\le1/4\) sufficiently small gives (7). \(\square\)

**Lemma 2.3 (uniform gap away from antipodal pairs).** Given any \(\eta>0\), there is \(m(d,\eta)>0\) such that, for all balanced \(P\) with \(2\le |P|\le d+1\) and \(\delta_*(P)\ge\eta\),
\[
\int(T_P-S_e)\,d\sigma\ge m(d,\eta)
\tag{10}
\]
for every unit \(e\), provided such sets exist.

**Proof.** Represent the contact sets by lists of \(d+1\) unit vectors, allowing repetitions. The condition \(0\in\operatorname{conv}P\) is closed, by compactness of the simplex of weights, and \(\delta_*(P)\) is continuous in these lists, by taking the minimum over axes of functions with uniform continuity in the list. Thus the subset with \(\delta_*\ge\eta\) is compact. The integral of \(T_P\) is continuous, since each list perturbation gives uniform perturbation of its maximum support function. Lemma 2.1 gives strict positivity at every point of this compact class, proving a strictly positive uniform minimum. \(\square\)

## 3. Mean support gap controls the uniform support deviation

We now normalize the geometry of \(A=A_{a,P}\) and \(L=L_{a,e}\) more precisely. Put
\[
b=\sqrt{1-a^2},\qquad
H_a(t)=
\begin{cases}
b\sqrt{1-t^2},&0\le t\le a,\\
1-at,&a\le t\le1 .
\end{cases}
\tag{11}
\]
The support function of \(L_{a,e}\) is \(h_L(u)=H_a(|u\cdot e|)\), and
\[
h_A(u)\le H_a(T_P(-u)). \tag{12}
\]
Although the use of \(-u\) rather than \(u\) in (12) will not affect any integrals, we keep it for the geometric inclusion. The exact sign is as follows.

For \(x\in A\), all inequalities \(\|x-a p\|^2\le1\) hold. Averaging using balanced contact weights gives \(\|x\|^2+a^2\le1\), so \(A\subseteq bB\). Given direction \(u\), take \(p\in P\) with \(u\cdot p=-t\), \(t=T_P(-u)\ge0\); then \(A\subseteq bB\cap(a p+B)\). The two bounding spheres meet in the plane \(x\cdot p=0\). In the coordinate \(s=x\cdot p\), if \(s\ge0\), the objective is no greater than
\[
-ts+\sqrt{1-t^2}\sqrt{b^2-s^2}\le b\sqrt{1-t^2}.
\]
For \(s\le0\), the ball \(a p+B\) gives sectional transverse radius \(\sqrt{1-(s-a)^2}\). Its support maximizer over \(\{s\le0\}\) is at \(s=0\) if \(a-t\ge0\), and is the unconstrained ball maximizer \(a p+u\) if \(a-t\le0\). These statements follow directly from maximizing the scalar concave expression \(-ts+\sqrt{1-t^2}\sqrt{1-(s-a)^2}\); at the endpoints \(t=0,1\) the same statements follow from its explicit form or continuity. The boundary \(s=0\) is attained at the intersection of the two spheres, and the unconstrained maximizer has norm squared \(a^2+1-2at\le b^2\) precisely when \(t\ge a\). This proves the value \(H_a(t)\) for the support of \(bB\cap(a p+B)\), and hence (12). For the lens, if \(u\cdot p\le0\) with \(p=e\) or \(-e\), both of these exhibited support maximizers lie in the negative halfspace \(s\le0\) and therefore also in the corresponding other ball \(-a p+B\). This proves the exact identity for the lens.

Set
\[
\Delta=\int(h_L-h_A)\,d\sigma,\qquad M=\|h_L-h_A\|_{L^\infty(\mathbb S^{d-1})}.
\]
The crucial estimate is a constant lower bound for \(\Delta/M\) as \(a\to0\), after a suitable choice of orientation of the lens. We prove that there are constants \(a_d>0,\gamma_d>0\), depending only on \(d\), such that for \(0<a<a_d\) every balanced finite contact set as in (2) admits a unit \(e\) for which
\[
\boxed{\Delta\ge\gamma_d M.} \tag{13}
\]
This compares the deficits, not the intrinsic volumes themselves, and is the step that allows the higher mixed-area density to differ slightly from spherical density.

Let
\[
g_a(t)=1-at-H_a(t).
\]
It vanishes for \(t\ge a\), is nonnegative and nonincreasing on \([0,1]\), and its Lipschitz constant is at most \(a\). Indeed, on \([0,a]\) its derivative equals
\[
-a+\frac{\sqrt{1-a^2}\,t}{\sqrt{1-t^2}}\in[-a,0].
\]
As \(g_a(a)=0\) it also follows that \(0\le g_a\le a^2\).

By (11)–(12) and invariance of \(\sigma\) under \(u\mapsto -u\), we have
\[
\Delta\ge a\int(T_P-S_e)\,d\sigma+
\int (g_a(T_P)-g_a(S_e))\,d\sigma. \tag{14}
\]
For a near-antipodal set choose \(e\in P\) and \(\delta\) as in (6). Both clusters are nonempty, so the Hausdorff distance from \(P\) to \(\{e,-e\}\) is at most \(\delta\), in both directions. In particular \(\|T_P-S_e\|_\infty\le\delta\). By the Lipschitz bound for \(g_a\),
\[
|g_a(T_P)-g_a(S_e)|\le a\delta.
\]
Furthermore, this difference can only be nonzero when at least one of \(T_P,S_e\) is at most \(a\), hence \(S_e\le a+\delta\). Uniform spherical measure satisfies
\(\sigma\{|u\cdot e|\le s\}\le C_d s\) for \(0\le s\le1/2\), for a finite constant depending only on dimension. This follows from the coordinate density proportional to \((1-t^2)^{(d-3)/2}\) on \((-1,1)\), bounded on \([-1/2,1/2]\) for every \(d\ge2\). Therefore if \(a+\delta\le1/2\), the absolute value of the last integral in (14) is at most \(C_d a\delta(a+\delta)\). Together with Lemma 2.2, reducing fixed thresholds for \(\delta\) and \(a\) if necessary, this gives
\[
\Delta\ge \tfrac12 c_d a\delta. \tag{15}
\]

To compare with \(M\), use the common inball and the perturbation of the generating centers. Whenever \(d_H(P,\{e,-e\})\le\delta\), the triangle inequality gives
\[
A\subseteq(a e+(1+a\delta)B)\cap(-a e+(1+a\delta)B)
\]
and likewise \(L\subseteq\bigcap_{p\in P}(a p+(1+a\delta)B)\). With
\[
s=\frac{1-a}{1-a+a\delta},
\]
both inclusions improve to
\[
sA\subseteq L,\qquad sL\subseteq A, \tag{16}
\]
because, for any generating center \(a p\) of norm \(a\), a bound \(\|x-a p\|\le 1+a\delta\) implies
\(\|s x-a p\|\le s(1+a\delta)+(1-s)a=1\).
Both \(A,L\) are contained in \(B\), as seen from the balanced sphere calculation above. Consequently (16) implies \(M\le1-s\le2a\delta\) when \(a\le1/2\). Combining this with (15) proves (13) uniformly for all \(\delta_*\) sufficiently small and \(a\) below a dimension-dependent fixed threshold. When \(\delta=0\), the two bodies coincide and (13) holds as equality.

For the remaining sets choose a fixed small positive \(\eta\) such that \(2\eta\) lies below the threshold just selected for \(\delta\); assume \(\delta_*\ge\eta\). Choose any axis \(e\). Lemma 2.3 and (14) with \(0\le g_a\le a^2\) give \(\Delta\ge a m(d,\eta)-a^2\). For all \(a<m(d,\eta)/2\), this is at least \(a m(d,\eta)/2\). And \(A,L\) both contain \((1-a)B\) and are contained in \(B\), so \(M\le a\). This proves (13) uniformly also in the far case. The constants \(a_d,\gamma_d>0\) are obtained by taking minima of the indicated positive dimension-dependent constants; they do not depend on the number, closeness, or degeneracy of the contact directions within the compact class. \(\square\)

## 4. Mixed area density and the all-order conclusion

Let \(S(L[j-1],B[d-j],\cdot)\) denote the mixed area measure with \(j-1\) copies of \(L\) and \(d-j\) copies of \(B\); the index notation records multiplicities. Let \(\omega_d=\operatorname{vol}(B)\), so the unnormalized surface measure of \(\mathbb S^{d-1}\) is \(d\omega_d\,\sigma\).

We need the following standard density observation for summands of a Euclidean ball, with details given to handle the nonsmooth ridge of a lens.

**Lemma 4.1.** For \(1\le j\le d\), there is a measurable density \(f_{j,L}\) such that
\[
dS(L[j-1],B[d-j],u)=d\omega_d\, f_{j,L}(u)\,d\sigma(u),
\quad 0\le f_{j,L}\le1\quad\text{a.e.},
\tag{17}
\]
and
\[
\int f_{j,L}\,d\sigma\ge(1-a)^{j-1}. \tag{18}
\]

**Proof.** First consider the smooth case. The support function \(h_L\) has spherical curvature-radius matrix \(D^2_{\mathbb S}h_L+h_L I\), a positive semidefinite matrix. The support identity \(L+(-L^1)=B\) implies that the curvature-radius matrices of the two summands add to the identity, so both lie between zero and \(I\). The mixed area density with respect to spherical surface measure is the mixed determinant of \(j-1\) such matrices and \(d-j\) identity matrices, normalized so that the determinant on all identity matrices is one. Nonnegativity and monotonicity of mixed determinants on positive semidefinite matrices give \(0\le f\le1\).

For the nonsmooth case, smooth the summands by convolving their support functions with a nonnegative smooth approximate identity on the rotation group. Each smoothed support function remains a support function, as it represents a Minkowski average of rotations (equivalently, its positively homogeneous extension is sublinear). Because the two original support functions add to one on the sphere, the two smoothed support functions still add exactly to one. The smoothed convex bodies converge in the Hausdorff metric to the original summands. Thus for every smoothed pair the curvature matrices satisfy the same bounds and the mixed area measure density lies between zero and one. By weak continuity of mixed area measures, the limiting mixed measure is also dominated by spherical surface measure and is nonnegative: test the inequalities against each nonnegative continuous function and pass to the limit. This proves (17) without asserting a curvature formula at the ridge itself. The mixed-area representation and weak-continuity facts are classical; see R. Schneider, *Convex Bodies: The Brunn–Minkowski Theory*, 2nd expanded ed. (2014), the mixed volumes and mixed area measures chapters.

Finally, integrating the mixed area measure against the support \(h_B=1\) gives
\[
\int f_{j,L}\,d\sigma
=\frac{V(L[j-1],B[d-j+1])}{V(B[d])}.
\]
Since \(L\supseteq(1-a)B\), monotonicity and homogeneity of mixed volumes give (18). \(\square\)

Choose the orientation of \(L\) supplied by (13). The mixed-volume comparison in the last slot is
\[
\begin{aligned}
V(A,L[j-1],B[d-j])-V(L[j],B[d-j])
&=\frac1d\int (h_A-h_L)\,dS(L[j-1],B[d-j])\\
&=\omega_d\int(h_A-h_L) f_{j,L}\,d\sigma.
\end{aligned}\tag{19}
\]
Indeed mixed volumes are linear with respect to each support function via the mixed area measure of the other \(d-1\) bodies. The support gap has integral \(-\Delta\). Since \(0\le f_{j,L}\le1\), the right-hand integral is bounded above by
\[
-\Delta+M\int(1-f_{j,L})\,d\sigma
\le -\gamma_d M+M[1-(1-a)^{j-1}]
\le [-\gamma_d+(d-1)a]M. \tag{20}
\]
Thus choosing \(\epsilon_d=\min\{a_d,\gamma_d/(2(d-1)),1/2\}>0\) ensures that (19) is strictly negative whenever \(A\ne L\).

By the Alexandrov–Fenchel inequality, with the remaining slots filled by unit balls, the normalized mixed quantities \(W_t=V(A[t],L[j-t],B[d-j])\), \(0\le t\le j\), form a log-concave positive sequence. In particular, each ratio \(W_t/W_{t-1}\) is no larger than \(W_1/W_0\). By (19)–(20), \(W_1<W_0\) unless \(A=L\). Therefore
\[
\frac{V(A[j],B[d-j])}{V(L[j],B[d-j])}
=\frac{W_j}{W_0}
\le (W_1/W_0)^j
<1
\]
when \(A\ne L\), with weak inequality always. The intrinsic volumes \(V_j(A)\) and \(V_j(L)\) are positive dimensional normalization multiples of \(V(A[j],B[d-j])\) and \(V(L[j],B[d-j])\) respectively. This proves the near-maximal-inradius part of Theorem A uniformly for all integers \(1\le j\le d\).

Finally return to the original inclusion \(K\subseteq A\) in (2). If \(A\ne L\), the strict inequality just proved makes equality impossible for \(K\). If \(A=L\), equality forces \(K=A\), by strict monotonicity of intrinsic volumes under proper inclusion of full-dimensional convex bodies. For clarity, this monotonicity can be seen directly by Kubota's formula: if \(K\subsetneq A\), their support functions differ strictly on some nonempty open set of directions. For each \(j\)-plane whose sphere meets this open set, the projected convex bodies have a proper inclusion and nonempty relative interiors, and the \(j\)-dimensional volume is strictly smaller for the proper subset (strict separation of a projected point outside the smaller compact set and approximation by interior points establish positive missing volume). An open positive-Haar-measure set of \(j\)-planes meets the open set of strict support directions. The projections on all other planes have the weak inclusion. Integrating gives \(V_j(K)<V_j(A)\). This also covers \(j=1,d\). This completes the near-maximal-inradius proof, including the unique-maximizer assertion after scaling back by \(r\). We now turn to the local comparison at every inradius, which is the basis for the other endpoint regime.

## 5. Weighted mixed-area comparison: the near-antipodal case for all inradii

The near-maximal-inradius argument above used a uniform support gap and approximation of the mixed area measure by spherical measure. For general \(a\), especially \(a\to1\), that measure can differ substantially from spherical measure. We now exploit its exact axial density to prove Theorem B, uniformly in \(0<a<1\).

Fix \(1\le j\le d-2\), and use \(a=1-\rho\), \(b=\sqrt{1-a^2}\) as in (11). For \(s=|u\cdot e|\), write \(f_{j,L}(u)=f_j(s)\). The exact mixed area density in (17), almost everywhere, is
\[
f_j(s)=
\begin{cases}
\displaystyle\frac{d-j}{d-1}\left(\frac{b}{\sqrt{1-s^2}}\right)^{j-1},&0\le s<a,\\
1,&a<s\le1 .
\end{cases} \tag{21}
\]
Indeed, on the axial caps \(s>a\), the support function \(1-a|u\cdot e|\) is the support of a translated unit ball, so its curvature-radius matrix on the sphere is \(I\). On the open belt \(s<a\), the function \(b\sqrt{1-s^2}\) is the support function of the equatorial \((d-1)\)-dimensional disk of radius \(b\). In the angular coordinate \(\theta\) measured from \(e\) (in either hemisphere), it is \(b\sin\theta\). Its meridional curvature radius is \(h''+h=0\). Its other \(d-2\) curvature radii are \(h'\cot\theta+h=b/\sin\theta\); this follows from the spherical metric \(d\theta^2+\sin^2\theta\,d\vartheta^2\), or by differentiating the support function of the equatorial disk using the spherical Hessian. The formula continues across the equator, where the support function of this disk is smooth. The eigenvalues of the lens curvature matrix in the belt are therefore one zero and \(d-2\) equal numbers \(b/\sqrt{1-s^2}\). The mixed determinant with \(j-1\) copies of this matrix and the other slots identity is the normalized elementary symmetric polynomial of order \(j-1\) in its eigenvalues, giving exactly the first line of (21). At the transition \(s=a\), the support function has matching first derivatives on the two sides, and in any event the mixed area measure is absolutely continuous by Lemma 4.1, so assigning any value on these latitude spheres does not affect the formula. For \(j=1\), (21) reduces to \(f_1=1\).

The function \(H_a\) in (11) is concave on \([0,1]\), with matching derivatives at \(s=a\), because \(b\sqrt{1-s^2}\) is concave and its derivative at \(a\) is \(-a\), the slope of the remaining linear piece. Thus for any \(s,t\in[0,1]\),
\[
H_a(t)-H_a(s)\le H_a'(s)(t-s).
\tag{22}
\]
Use the one-sided derivative at an endpoint. The derivative is nonpositive everywhere. Define the nonnegative axial weight \(w(s)=-H_a'(s)f_j(s)\); by (21),
\[
w(s)=
\begin{cases}
\displaystyle \frac{d-j}{d-1} b^j \frac{s}{(1-s^2)^{j/2}},&0\le s<a,\\
a,&a<s\le1.
\end{cases} \tag{23}
\]
The value at \(s=a\) is immaterial. For \(s=|u\cdot e|\) under \(\sigma\), let \(\nu_d\) be the resulting probability distribution on \([0,1]\), with density a dimensional positive constant times \((1-s^2)^{(d-3)/2}\). Define
\[
C_1(a,j,d)=\int_0^1 w(s)\sqrt{1-s^2}\,d\nu_d(s),
\qquad
C_2(a,j,d)=\int_0^1 w(s)s\,d\nu_d(s).
\]
Here \(C_1>0\) for \(a>0\) and \(1\le j\le d-2\).

**Lemma 5.1 (uniform weight ratio).** For \(d\ge3\) and \(1\le j\le d-2\) there is a finite constant \(C_d\), independent of \(a\) and \(j\), with
\[
C_2(a,j,d)\le C_d\, C_1(a,j,d). \tag{24}
\]

**Proof.** If \(0<a\le1/2\), then \(0\le w(s)\le a\) everywhere, since \(-H'_a\le a\) and \(f_j\le1\). On the fixed interval \((1/2,3/4)\) we have \(w=a\), which gives \(C_1\ge c_d a\), while \(C_2\le a\). If \(1/2\le a<1\), integrate in \(C_1\) over the fixed interval \((1/4,1/2)\), where the first line of (23) gives \(w\ge c_d b^j\), uniformly for the finitely many allowed \(j\). Thus \(C_1\ge c_d' b^j\). In \(C_2\) the contribution from \(s<a\) is bounded by a dimensional constant times
\[
b^j\int_0^1(1-s^2)^{(d-3-j)/2}\,ds.
\]
The integral is finite since \(j\le d-2\), hence its exponent is at least \(-1/2\). On \(s>a\) the contribution is bounded by
\[
C_d\int_a^1(1-s^2)^{(d-3)/2}\,ds\le C'_d\, b^{d-1}\le C'_d b^j .
\]
The middle inequality follows by direct integration near one, using \(1-s^2\le 2(1-s)\) and \(1-a\le b^2\); here \(d\ge3\). This proves (24). \(\square\)

**Lemma 5.2 (weighted, uniform near-antipodal gap).** Choose \(e\in P\), \(\delta\) as in (6). For all sufficiently small \(\delta>0\), with a threshold depending only on \(d\), and every \(a\in(0,1)\), \(1\le j\le d-2\), one has
\[
\int_{\mathbb S^{d-1}}(T_P(u)-S_e(u))\,w(S_e(u))\,d\sigma(u)>0. \tag{25}
\]

**Proof.** We retain the cluster notation and estimates (8)–(9) from Lemma 2.2. On each of the two hemispheres, the same transverse maximum bound used in its proof is
\[
T_P(u)-S_e(u)\ge-\delta^2 s+\max\{u\cdot q_p,u\cdot q_{p'}\},
\]
where \(p,p'\) realize the diameter of the cluster belonging to that hemisphere and \(s=S_e(u)\). The nonnegative weight \(w(s)\) depends only on the axial coordinate, so the transverse linear part of the maximum again has zero integral. Conditionally on \(s\) in either hemisphere, \(u=\pm s e+\sqrt{1-s^2}\,\vartheta\), where \(\vartheta\) is uniform on the unit sphere of \(e^\perp\). Thus the integral of the transverse absolute-value part is a fixed positive dimensional constant times \(\|q_p-q_{p'}\|\int_0^1w(s)\sqrt{1-s^2}\,d\nu_d(s)\). Accounting for the half-sphere weights, and summing the hemispheres, we obtain
\[
\int(T_P-S_e)w(S_e)\,d\sigma
\ge c_d(D_++D_-) C_1-\delta^2 C_2
\ge c'_d \delta C_1-\delta^2 C_2.
\]
The constants are positive dimensional constants; the final inequality uses (8) and (9). By (24), this is strictly positive when \(0<\delta<c'_d/(2C_d)\), uniformly over every \(a\in(0,1)\) and the allowed \(j\). The case \(\delta=0\) is the antipodal pair. \(\square\)

Now apply (12), (22), and symmetry of the axial weight under \(u\mapsto-u\):
\[
\begin{aligned}
\int (h_A-h_L)f_j(S_e)\,d\sigma
&\le\int (H_a(T_P(-u))-H_a(S_e(u))) f_j(S_e(u))\,d\sigma(u)\\
&\le-\int (T_P(u)-S_e(u))w(S_e(u))\,d\sigma(u).
\end{aligned}\tag{26}
\]
Hence (25) proves that the left hand side is negative for all sufficiently small positive \(\delta\), uniformly in the entire parameter interval. No approximation of the density by spherical measure is used in (26). Equation (19) and the Alexandrov–Fenchel comparison in §4 now imply the desired strict inequality \(V_j(A)<V_j(L)\) for each such \(j\). If \(\delta=0\), balance implies \(P=\{e,-e\}\), and \(A=L\). By (6), the required threshold on \(\delta_*(P)\) can be taken to be half the dimensional threshold on \(\delta\), independently of \(a\). The original inclusion and equality argument in §4 then gives Theorem B for the intermediate indices. The already-known volume, surface-area and mean-width cases give the remaining indices of that theorem.

## 6. The small-inradius endpoint regime: compactness away from antipodal contacts

It remains to prove the other endpoint in Theorem A. We have just proved the comparison for all sufficiently near-antipodal balanced contact sets, at all inradii. Fix a dimensional threshold \(\eta_d>0\) as in Theorem B. For contact lists with \(\delta_*(P)\ge\eta_d\), we prove the strict comparison for all sufficiently small \(1-a>0\).

Suppose to the contrary that there exist \(a_m\to1\), balanced contact sets \(P_m\) of cardinality at most \(d+1\) with \(\delta_*(P_m)\ge\eta_d\), and an intermediate index \(j_m\) for which
\[
V_{j_m}(A_{a_m,P_m})\ge V_{j_m}(L_{a_m,e}).
\tag{27}
\]
The right side is independent of the unit orientation \(e\). By passing to a subsequence assume the index \(j_m=j\) is fixed. Represent the \(P_m\) as lists of \(d+1\) points, allowing repeated entries. By compactness pass to \(P_m\to P_\infty\), with its coinciding list entries identified to a set. It is balanced and by continuity \(\delta_*(P_\infty)\ge\eta_d>0\); in particular it is not an antipodal pair.

Put \(b_m=\sqrt{1-a_m^2}\). By the calculation in §3 the normalized bodies
\[
C_m=b_m^{-1}A_{a_m,P_m}
\]
are contained in the unit ball \(B\), are nonempty, and contain the origin. By compactness of the family of nonempty compact convex subsets of \(B\) in the Hausdorff metric, pass to a limit \(C\subseteq B\). The limit need not be full-dimensional. For any \(x\in C\), choose \(x_m\in C_m\) converging to it. Each of the generating-ball inequalities, for every indexed \(p_m\in P_m\), reads
\[
\|b_m x_m-a_m p_m\|^2\le1.
\]
Expanding yields
\[
x_m\cdot p_m\ge \frac{b_m}{2a_m}(\|x_m\|^2-1).
\]
Passing to the limit for each contact list entry gives
\[
x\cdot p\ge0\qquad(x\in C,\ p\in P_\infty). \tag{28}
\]

Choose a subset \(Q\subseteq P_\infty\) with strictly positive weights summing to one and weighted mean zero; such a subset exists by deleting the zero weights from any convex representation of zero. Each term \(x\cdot q\) in the weighted convex combination is nonnegative by (28), and their mean is zero. Thus \(x\cdot q=0\) for every \(q\in Q\), i.e.
\[
C\subseteq (\operatorname{span}Q)^\perp.
\]
If \(\dim\operatorname{span}Q\ge2\), then \(C\) lies in a subspace of dimension at most \(d-2\), and is contained in a \((d-1)\)-dimensional unit disk as a proper convex subset. If \(\dim\operatorname{span}Q=1\), then \(Q\) consists of an antipodal pair \(\{\pm e_0\}\), since its points have unit norm and their convex hull contains zero. Hence \(C\subseteq e_0^\perp\). But \(P_\infty\) is not itself antipodal, so it contains another point \(p\notin\{\pm e_0\}\). Its transverse projection onto \(e_0^\perp\) is nonzero, and (28) imposes the proper halfspace constraint \(x\cdot p\ge0\) on \(e_0^\perp\). Again \(C\) is a proper subset of a \((d-1)\)-dimensional unit disk.

Thus in both cases, by intrinsic-volume embedding invariance and strict monotonicity inside the \((d-1)\)-plane of that disk,
\[
V_j(C)<V_j(B^{d-1})
\quad(1\le j\le d-1). \tag{29}
\]
For the strictness with a possibly lower-dimensional \(C\), use Kubota's formula in the \((d-1)\)-plane: a proper compact convex subset of that disk has a strict support inequality in an open set of directions of the plane; an open positive-measure collection of \(j\)-planes intersects these directions, and the corresponding projections of the disk have full relative interior while the projections of \(C\) are proper subsets. Their \(j\)-volumes are strictly smaller. If the dimension of \(C\) is less than \(j\), its intrinsic volume is zero and the strictness is immediate. This proves (29) in all cases.

On the other hand, the normalized lens \(b_m^{-1}L_{a_m,e}\) is contained in \(B\) and contains the entire equatorial unit disk \(B\cap e^\perp\), since the distance of \(b_m y\) from either generating center \(\pm a_m e\) is at most one for \(y\) in that disk. Its axial extent is at most \((1-a_m)/b_m\to0\), so it converges in the Hausdorff metric to the equatorial disk. Passing to the limit in (27) after rescaling by \(b_m^{-j}\), continuity and homogeneity of intrinsic volumes would give
\[
V_j(C)\ge V_j(B^{d-1}),
\]
contradicting (29). Thus the strict comparison is uniform for all balanced contact lists satisfying \(\delta_*\ge\eta_d\) once \(a\) is sufficiently close to one, without any assumed convergence rate of the contacts. Together with Theorem B and the original inclusion reduction, this proves the small-inradius component of Theorem A. Taking the minimum of the positive dimensional thresholds for both endpoints proves Theorem A in its stated form. \(\square\)

## 7. Source and precise scope

The target is K. Bezdek, Z. Lángi and M. Naszódi, *Selected topics from the theory of intersections of balls*, Discrete Applied Mathematics 382 (2026), 60–82, [DOI 10.1016/j.dam.2025.11.040](https://doi.org/10.1016/j.dam.2025.11.040), [arXiv:2411.10302v2](https://arxiv.org/html/2411.10302v2), Conjecture 3.12. It proposes that an \(r\)-lens uniquely maximizes every intermediate intrinsic volume among all \(r\)-ball bodies of fixed inradius, not merely those with a large inradius. The cases of volume and surface area were already known there (Theorems 3.9 and 3.11).

K. Drach and K. Tatarko, *A solution to Bezdek's conjecture*, [arXiv:2511.11901v1](https://arxiv.org/html/2511.11901v1), Theorem A, proved the mean-width case for every inradius in every dimension, and Theorem B gives the dual spindle case. Their Theorem C establishes all intrinsic-volume cases under inball symmetries, and their Lemma 3.1 uses a spherical-Voronoi cell comparison. These are direct precedents. Our Lemma 2.1 records the distribution comparison behind that mean-width argument, and §4 uses the same classical last mixed-area slot and Alexandrov–Fenchel reduction familiar from their Theorem C. The new ingredients are the uniform linear support-gap estimate (13) and the stronger axial-weighted comparison (25)–(26), obtained by transverse cluster balance and the exact lens mixed-area density. The latter applies uniformly for all parameters, provided the contact directions are close to an antipodal pair. The far-contact compactness argument in §6 extends this to all bodies of sufficiently small inradius and the separate estimate (13) gives the other endpoint. We make no first-mean-width claim, no claim to have solved the full unrestricted-inradius conjecture, and no claim about other fixed-volume or fixed-circumradius intermediate inequalities.

K. Drach and K. Tatarko, *A complete solution to the reverse isoperimetric problem for \(\lambda\)-convex bodies*, [arXiv:2610.40291](https://arxiv.org/abs/2610.40291), establishes the distinct fixed-surface-area volume minimization (equivalently fixed-volume surface-area maximization) theorem in all dimensions. That result and the above symmetry theorem are credited separately from the two endpoint regimes and uniform local rigidity result here.

