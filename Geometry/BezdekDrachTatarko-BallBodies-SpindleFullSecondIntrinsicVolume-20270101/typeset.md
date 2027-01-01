# The spindle minimizes the second intrinsic volume at fixed circumradius: a full reverse inequality

Blake Stone — January 1, 2027

## Abstract

We prove the case \(k=2\) of Bezdek's spindle conjecture at every circumradius and in every dimension. Among Euclidean \(r\)-ball bodies of a given circumradius, the \(r\)-spindle uniquely minimizes the second intrinsic volume. This is no longer an endpoint-regime or local restriction. In dimension three it completes all intrinsic-volume cases of the circumradius conjecture, since the first and third cases were previously settled. The proof constructs an auxiliary convex hull of half-spindles inside the body, whose support function is a scalar spindle profile applied to the largest projection of a balanced contact set. The Sobolev identity for \(V_2\) makes the integrand depend only on this scalar projection. Its angular profile need not be monotone, but is first nonincreasing and then nondecreasing, with endpoint value strictly below its spherical mean. This suffices for a sharp integration over spherical Voronoi cells.

## 1. Statement and reduction

Use the conventions for \(r\)-ball bodies, intrinsic volumes and ball duality of Bezdek–Lángi–Naszódi, *Selected topics from the theory of intersections of balls*, Discrete Applied Mathematics 382 (2026), 60–82, [DOI 10.1016/j.dam.2025.11.040](https://doi.org/10.1016/j.dam.2025.11.040), [arXiv:2411.10302v2](https://arxiv.org/html/2411.10302v2), Conjecture 3.15. An \(r\)-spindle is the \(r\)-ball convex hull of two points at distance \(2R\) when its circumradius is \(R\in(0,r)\).

**Theorem.** For every \(d\ge2\), every \(r>0\), and every \(0<R<r\), if \(K\) is a full-dimensional \(r\)-ball body of circumradius \(R\) and \(S\) is the \(r\)-spindle of circumradius \(R\), then
\[
\boxed{V_2(K)\ge V_2(S).} \tag{1}
\]
Equality holds only for \(K\) congruent to \(S\).

For \(d=2\), \(V_2\) is volume and is the classical earlier case. The new conclusion concerns \(d\ge3\), throughout the full parameter interval. In \(d=3\), (1) together with the previously known \(V_1,V_3\) cases settles Conjecture 3.15 for all intrinsic-volume indices in that dimension. No claim is made for its remaining higher intermediate indices in larger dimensions.

Normalize \(r=1\), translate the circumcenter of \(K\) to the origin and write \(a=R\in(0,1)\), \(b=\sqrt{1-a^2}\). The minimum enclosing ball characterization and Carathéodory give a finite contact set \(aP\subseteq K\cap a\mathbb S^{d-1}\), \(2\le|P|\le d+1\), with \(0\in\operatorname{conv}P\). With ball duality \(D^1=\{x:D\subseteq x+B\}\), put \(A=(aP)^1=\bigcap_{p\in P}(a p+B)\) and \(C=A^1\subseteq K\). Here \(B\) is the unit ball. We have \(0\in C\subseteq aB\), \(A\subseteq bB\), and the summand relation \(C+(-A)=B\). The first and second inclusions follow from \(aP\subseteq C\subseteq K\) and balance; the third follows from the classical ball-body duality identity. The bound \(A\subseteq bB\) follows by averaging the squared ball inequalities \(\|x-a p\|^2\le1\) using balanced contact weights.

For each unit axis \(e\), let \(L_{a,e}=(a e+B)\cap(-a e+B)\), and \(S_{a,e}=L_{a,e}^1\). On the unit sphere write
\[
T_P(u)=\max_{p\in P} u\cdot p\ge0,\qquad s_e(u)=|u\cdot e|,\qquad
F_a(t)=\begin{cases}
1-b\sqrt{1-t^2},&0\le t\le a,\\
a t,&a\le t\le1 .
\end{cases}
\tag{2}
\]
The function \(F_a\) is continuously differentiable and strictly increasing on \([0,1]\), with derivative zero at \(0\). The support comparison is
\[
h_{S_{a,e}}(u)=F_a(s_e(u)),\qquad h_C(u)\ge F_a(T_P(u)).
\tag{3}
\]
Here is a direct verification. For each \(u\) take \(p\) with \(u\cdot p=-T_P(-u)=-t\le0\), so \(A\subseteq bB\cap(a p+B)\). The latter intersection has support value \(b\sqrt{1-t^2}\) in direction \(u\) when \(t\le a\), attained in the plane \(x\cdot p=0\); when \(t\ge a\), its support is \(1-at\), attained at \(a p+u\in bB\). To check the first branch, write \(s=x\cdot p\) and maximize the objective over the cross-sections. For \(s\ge0\) the ball \(bB\) bounds the support by \(b\sqrt{1-t^2}\). For \(s\le0\) use the other ball with transverse radius \(\sqrt{1-(s-a)^2}\); its unrestricted maximizing axial coordinate is \(a-t\), so the constrained maximum is at zero if \(t\le a\). If \(t\ge a\) that unrestricted maximizer is nonpositive and satisfies the other ball constraint. These support points are also feasible in the lens for the choice of the antipodal pair \(\pm e\). Using \(h_C(u)+h_A(-u)=1\) gives (3).

## 2. An auxiliary support body

For each \(p\in P\), let \(S_p=S_{a,p}\) and take its positive half-spindle
\[
S_p^+ = S_p\cap\{x:x\cdot p\ge0\}.
\]
Let \(D_p=\operatorname{conv}(S_p^+\cup(1-b)B)\), and \(D=\operatorname{conv}(\bigcup_{p\in P}D_p)\).

**Lemma 2.1.**
\[
h_D(u)=F_a(T_P(u))\quad\text{and}\quad D\subseteq C. \tag{4}
\]

**Proof.** The spindle has equatorial radius \(1-b\), and is invariant under reflection across its equatorial hyperplane. To see the radial bound directly, its sectional radius at axial coordinate \(s\in[-a,a]\) is \(\sqrt{1-s^2}-b\), which follows by the support formula (2), or by intersecting balls centered on the equatorial sphere of radius \(b\). This radius is at most \(1-b\).

If \(u\cdot p\ge0\), a support point of the full spindle can be chosen in the positive half by reflecting any negative axial coordinate. The positive half therefore attains the full support \(F_a(u\cdot p)\), and this is at least \(F_a(0)=1-b\). If \(u\cdot p<0\), the axial contribution of any point of \(S_p^+\) to the support is nonpositive, while the transverse contribution is at most \(1-b\). The ball \((1-b)B\) attains the constant support \(1-b\). Thus
\[
h_{D_p}(u)=F_a((u\cdot p)_+).
\]
Taking the maximum of the support functions under convex hull of the union, and using \(T_P\ge0\), yields (4). The inclusion follows from (3). \(\square\)

The body \(D\) is an ordinary convex body, not asserted to be a ball body. It has nonempty interior since it contains \((1-b)B\). The inclusion and monotonicity reduce the desired inequality to \(V_2(D)\ge V_2(S)\), where \(S\) is the full spindle of parameter \(a\) in any fixed axis.

## 3. The \(V_2\) Sobolev identity and the angular integrand

Let \(d\sigma\) be probability Haar measure on the unit sphere and let \(\nabla_{\mathbb S}\) denote the weak spherical gradient. For every compact convex body \(M\),
\[
V_2(M)=c_d\int_{\mathbb S^{d-1}}\left[h_M^2-\frac{|\nabla_{\mathbb S}h_M|^2}{d-1}\right]d\sigma,
\qquad c_d=V_2(B)>0 .
\tag{5}
\]
Indeed the mixed volume \(V(M,M,B[d-2])\) is \(1/d\) times the support integral against the mixed area measure \(S(M,B[d-2])\), whose density for smooth support is
\((\Delta_{\mathbb S}h_M+(d-1)h_M)/(d-1)\) relative to ordinary spherical surface measure. Integrating by parts and normalizing to the unit ball gives (5); the intrinsic volume is the usual fixed positive dimensional multiple of that mixed volume. For nonsmooth convex bodies, the support function is Lipschitz on the sphere. Convolving it with smooth rotation-group probability approximate identities gives smooth support functions of Minkowski averages of rotations of the body. They converge uniformly and in \(W^{1,2}\) (the rotation action on the Sobolev space is continuous and isometric, so such approximate identities converge strongly there). The bodies converge in Hausdorff distance, hence the left hand side converges by continuity of intrinsic volumes, and the two integrals on the right converge by strong Sobolev convergence. This proves (5) in the exact regularity used here. It is the classical quadratic mixed-volume formula, not a new integral representation.

Partition the sphere into the Voronoi cells \(C_p\) for the maximum of \(u\cdot p\) over \(p\in P\); ties occupy a finite union of great subspheres of spherical measure zero. Every cell is contained in \(u\cdot p\ge0\) by balance. In the interiors of these cells, \(T_P(u)=u\cdot p=t\) is smooth and the weak gradient of \(h_D=F_a(T_P)\) is the ordinary gradient
\[
\nabla_{\mathbb S}h_D=F'_a(t)(p-t u),
\qquad
|\nabla_{\mathbb S}h_D|^2=F'_a(t)^2(1-t^2).
\tag{6}
\]
This also covers the transition \(t=a\) up to null sets; the two derivative formulas agree there. Likewise for the spindle using its two hemispheres with \(t=|u\cdot e|\).

A direct calculation from (2) gives
\[
F_a(t)^2+(1-t^2)F'_a(t)^2=
\begin{cases}
2F_a(t)-a^2,&0\le t\le a,\\
a^2,&a\le t\le1 .
\end{cases}
\tag{7}
\]
Since \(F_a(a)=a^2\) and \(F_a\) is increasing, this is \(\min(a^2,2F_a(t)-a^2)\). Define
\[
\Phi_a(x)=d x^2-\min(a^2,2x-a^2).
\tag{8}
\]
It is a strictly convex continuous function of \(x\), because the subtracted minimum of two affine functions is convex and \(d x^2\) is strictly convex. It decreases until its unique minimum and increases thereafter, with either monotone branch possibly absent on a specified subinterval. Combining (5)–(8) yields
\[
\begin{aligned}
V_2(D)&=\frac{c_d}{d-1}\int\Phi_a(F_a(T_P(u)))\,d\sigma(u),\\
V_2(S)&=\frac{c_d}{d-1}\int\Phi_a(F_a(s_e(u)))\,d\sigma(u).
\end{aligned}\tag{9}
\]
In particular the potentially nonsmooth boundaries between the half-spindle support cells do not create additional terms in (9), because the quadratic mixed-volume representation uses only the weak first gradient and has already been justified at that regularity.

## 4. A sharp truncated-hemisphere comparison

Let
\[
g(\theta)=\Phi_a(F_a(\cos\theta)),\qquad 0\le\theta\le\pi/2,
\]
and let \(w(\theta)=\sin^{d-2}\theta\). Since \(F_a(\cos\theta)\) is strictly decreasing, while \(\Phi_a\) is strictly convex, \(g\) is first strictly decreasing and then strictly increasing, with the possibility that one interval is empty. Let
\[
\bar g=\frac{\int_0^{\pi/2}g(\theta)w(\theta)\,d\theta}
{\int_0^{\pi/2}w(\theta)\,d\theta}.
\]
The full-sphere mean of the spindle integrand in (9) is exactly \(\bar g\) by axial reflection symmetry. The crucial endpoint comparison is
\[
g(\pi/2)=(d-1)(1-b)^2<\bar g. \tag{10}
\]
Indeed \(F_a(0)=1-b\), and \(2(1-b)-a^2=(1-b)^2\). On the other hand the spindle contains the ball \((1-b)B\), since its support function is at least \(1-b\) in all directions. The inclusion is proper, because the axial support is \(a>1-b\) for \(0<a<1\). Strict monotonicity of \(V_2\) therefore gives \(V_2(S)>c_d(1-b)^2\), and (9) yields (10).

It follows that \(g(0)>\bar g\) and \(g-\bar g\) changes sign exactly once, from positive to negative, on \((0,\pi/2)\). To see this, all values of a function that first decreases and then increases are no larger than the maximum of its endpoints. The endpoint (10) is strictly below the mean, so the starting value must be strictly above it. On the final increasing portion all values are still below the mean by (10); on the decreasing portion it crosses the mean once, by strict monotonicity there and continuity. Consequently
\[
\int_0^\ell [g(\theta)-\bar g]w(\theta)\,d\theta\ge0
\quad(0\le\ell\le\pi/2),
\tag{11}
\]
strict for \(0<\ell<\pi/2\). Before the sign change the integral is strictly increasing and positive (except at zero); afterward the integral is strictly decreasing and reaches zero at the full hemisphere, since the weight is positive at every interior angle. This proves the assertion without a monotonicity premise on the whole integrand.

Each spherical Voronoi cell \(C_p\) contains its generator \(p\) and is cut out by the hemispheres \(u\cdot(p-q)\ge0\), \(q\in P\). By balance it is contained in the hemisphere \(u\cdot p\ge0\). In spherical radial coordinates about \(p\), each ray until angle \(\pi/2\) intersects the cell in an initial interval \([0,\ell(\vartheta)]\), because an inequality \(u(\theta)\cdot(p-q)\ge0\) has the form \(A\cos\theta+B\sin\theta\ge0\) with \(A=1-p\cdot q\ge0\). On the front hemisphere such an inequality remains true up to its first boundary, and cannot hold again after a failure, since \(\tan\theta\) increases. Thus the intersection of all these inequalities is an initial interval, with \(0\le\ell\le\pi/2\). The spherical polar area element is \(w(\theta)d\theta\,d\vartheta\).

On \(C_p\) the integrand in the first line of (9) is \(g(\theta)\), where \(\theta\) is the angle to \(p\). Apply (11) to each of these radial initial intervals, then integrate in \(\vartheta\) and sum over cells. The resulting inequality is
\[
\int_{\mathbb S^{d-1}}\Phi_a(F_a(T_P(u)))\,d\sigma(u)
\ge \bar g
=\int_{\mathbb S^{d-1}}\Phi_a(F_a(s_e(u)))\,d\sigma(u).
\tag{12}
\]
Every cell with distinct generator has positive area, and indeed contains a small neighborhood of its generator since there are finitely many distinct points. If there are at least three generators, at least one cell has strictly less than hemispherical measure, as their measures sum to one and each is at most one half. For that cell its initial angular length is strictly between zero and \(\pi/2\) in a positive-measure set of tangential directions: the lower bound away from zero follows from its small contained neighborhood, and strict inequality from \(\pi/2\) on positive measure follows from the strict hemisphere-area deficit. By (11) the integrated inequality on that cell is then strict. A balanced set of exactly two distinct unit vectors is an antipodal pair. Thus (12) is strict unless \(P\) is such a pair.

Combining (9) and (12) gives \(V_2(D)\ge V_2(S)\), with strictness for all nonantipodal contact lists. By (4) and \(C\subseteq K\), monotonicity proves (1). If the contact list is antipodal, the body \(C\) is the spindle itself, so equality for \(K\) forces \(K=C\) by strict monotonicity. For clarity, strict monotonicity of \(V_2\) under proper inclusion of full-dimensional convex bodies follows by Kubota's projection formula: proper inclusion yields a strict support inequality on a nonempty open set of directions, so on an open positive-measure set of 2-planes the projected convex bodies have proper inclusion. Their 2-volumes are strictly different since the larger projection has full interior and the smaller is compact; all other projections satisfy the weak inequality. The integral is therefore strict. This completes the proof after scaling back by \(r\). \(\square\)

## 5. Prior work and exact scope

The all-circumradius statement here is Conjecture 3.15 of Bezdek–Lángi–Naszódi for the index \(k=2\). The earlier volume minimization is their Theorem 3.13, due to Bezdek's preceding work. The case \(k=1\) was settled by K. Drach and K. Tatarko, *A solution to Bezdek's conjecture*, [arXiv:2511.11901v1](https://arxiv.org/html/2511.11901v1), Theorem B; their Theorem A and Lemma 3.1 use a spherical Voronoi radial comparison for the dual mean-width problem, and their Theorem C gives the fixed-inradius result under inball symmetries. We explicitly credit the Voronoi integration idea, the ball-duality and support formulas, and the standard quadratic mixed-volume identity. The new aspect is the auxiliary half-spindle support body, followed by the second-intrinsic-volume angular profile and its one-sign-change truncated-hemisphere comparison using the endpoint mean bound. This handles the full fixed-circumradius interval for \(V_2\), with no symmetry assumption. It is distinct from our earlier all-order endpoint/local results, and is not a claim for the remaining \(3\le k\le d-1\) in dimensions \(d\ge4\).

