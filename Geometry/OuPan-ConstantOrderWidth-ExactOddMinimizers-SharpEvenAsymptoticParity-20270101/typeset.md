# Minimum area of constant-order-width curves: exact odd-order minimizers and a sharp even-order asymptotic

## Abstract

We answer the minimum-area question of Ou and Pan (Pacific J. Math. 248, 2010, p. 399) for every odd order: the unique minimizer is a circular lens, not a Reuleaux polygon. The reverse isoperimetric theorem for curvature-bounded-below curves supplies the extremal inequality, and an exact rotation-orbit condition supplies the missing feasibility. For even orders that lens is impossible. We prove the sharp large-even-order minimum, with a constant larger by precisely \(7/4\) than the odd-order limit. The proof reduces the thin-body area to a two-density Gini-energy problem under a common density cap and equal centering, and solves it exactly by a variational occupation argument. A limiting first-moment loss is handled by an explicit tail completion, so no unproved tightness of first moments is needed. An explicit three-arc family realizes the even asymptotic and is the Reuleaux triangle at order two.

## 1. The exact question and statements

Let \(k\ge2\) be an integer, \(h_K(\theta)\) the support function of a planar convex body \(K\), and \(R_\theta\) rotation by angle \(\theta\). Ou–Pan's constant-order-width constraint is
\[
 w_k(\theta)=\sum_{j=0}^{k-1}h_K(\theta+2\pi j/k)=\Lambda>0
        \quad(\theta\in\mathbb R).
 \tag{1}
\]
The condition is translation invariant for \(k\ge2\). Equivalently the Minkowski sum of the \(k\) rotated copies is the disk of radius \(\Lambda\). Denote by \(a_k(\Lambda)\) the minimum area among such planar convex bodies. We allow nonsmooth bodies, as is classical in the Blaschke–Lebesgue case. The infimum in the \(C^\infty\) strictly convex subclass is the same, by the approximation below.

**Theorem 1 (all odd orders, and the even obstruction).** For every odd \(k\ge3\),
\[
 a_k(\Lambda)=\Lambda^2\left(\frac{\pi}{k}-\sin\frac{\pi}{k}\right). \tag{2}
\]
The unique minimizers, up to translations and rotations, are intersections of two disks of radius \(\Lambda\) whose two boundary arcs each have central angle \(\pi/k\). For every even \(k\ge2\),
\[
 a_k(\Lambda)>\Lambda^2\left(\frac{\pi}{k}-\sin\frac{\pi}{k}\right). \tag{3}
\]
The order-two case is, of course, the classical Reuleaux triangle theorem; we do not claim a new solution there.

**Theorem 2 (sharp large-order parity).** The exact asymptotic values are
\[
 \lim_{\substack{k\to\infty\\ k\ \mathrm{odd}}}
 \frac{k^3 a_k(\Lambda)}{\Lambda^2}=\frac{\pi^3}{6},\qquad
 \lim_{\substack{k\to\infty\\ k\ \mathrm{even}}}
 \frac{k^3 a_k(\Lambda)}{\Lambda^2}=\frac{7\pi^3}{24}. \tag{4}
\]
Thus the even-order sharp minimum is asymptotically \(7/4\) times the odd-order one. We give explicit feasible three-arc bodies for every even order and compute their areas. We do NOT assert their exact finite-order optimality for even \(k\ge4\).

The source question is Ke Ou and Shengliang Pan, *Some remarks about closed convex curves*, Pacific Journal of Mathematics **248** (2010), 393–401, p. 399, just before Theorem 3.3. Their Theorem 3.2 proves the perimeter identity, and Theorem 3.3 characterizes the Fourier frequencies excluded by (1). The literal Question asks which closed convex curve minimizes area at fixed \(w_k=\Lambda\).

## 2. Curvature measure and the exact odd-order solution

The planar surface area measure in the outward normal parameter is the nonnegative distribution
\[
 \mu_K=(h_K+h_K'')\,d\theta
\]
in measure notation (for a nonsmooth support function this denotes the distribution, not a presumed density). Its total mass is the perimeter, and its first complex moment is zero:
\[
 \int d\mu_K=P(K),\qquad \int e^{i\theta}\,d\mu_K(\theta)=0.
 \tag{5}
\]
These are standard planar Minkowski identities; the second also follows by integration by parts in distributions. Applying \(1+\partial_\theta^2\) to (1) gives the equality of nonnegative measures
\[
 \sum_{j=0}^{k-1}\mu_K(\theta+2\pi j/k)=\Lambda\,d\theta. \tag{6}
\]
Each summand is absolutely continuous and bounded above by the right-hand measure. Thus
\[
 d\mu_K=\rho(\theta)d\theta,\qquad
 0\le\rho\le\Lambda,\qquad
 \sum_{j=0}^{k-1}\rho(\theta+2\pi j/k)=\Lambda\quad\text{a.e.}
 \tag{7}
\]
Integrating gives \(P(K)=2\pi\Lambda/k\), the Ou–Pan perimeter identity. In the converse direction, (7) together with the first-moment closure (5) determines a convex body up to translation by the classical planar Minkowski existence theorem, provided the measure is not supported on a pair of antipodal points. Here every nonzero density is absolutely continuous, so that exceptional case cannot occur. The rotated support sum then has \(1+\partial_\theta^2\) equal to \(\Lambda\); its first Fourier modes vanish because the rotation sum has period \(2\pi/k\) with \(k\ge2\). It is therefore the constant \(\Lambda\), proving (1).

The inequality \(\rho\le\Lambda\) implies that \(h_L=\Lambda-h_K\) is the support function of a (possibly degenerate) compact convex set \(L\), since \(h_L+h_L''\ge0\) distributionally. Hence \(K+L=\Lambda B_2^2\) and
\[
 K=\bigcap_{y\in L}(\Lambda B_2^2-y).
 \tag{8}
\]
Indeed \(K\) is contained in the intersection. Any \(x\notin K\) has some separating unit normal \(u\) with \(x\cdot u>h_K(u)\); choose \(y\in L\) attaining \(h_L(u)\), so \((x+y)\cdot u>\Lambda\), and \(x\) fails membership in that disk. Thus \(K\) is a \((1/\Lambda)\)-convex body in the standard curvature-lower-bound sense. This argument avoids imposing smoothness or using any unproved rolling-ball equivalence.

The exact planar reverse isoperimetric theorem of Borisenko–Drach states that among \(\lambda\)-convex bodies of given perimeter, the lens consisting of two circular arcs of radius \(1/\lambda\) is the unique area minimizer up to Euclidean isometry. Apply it with perimeter \(2\pi\Lambda/k\). Each of the lens arcs has length \(\pi\Lambda/k\) and central angle \(\alpha=\pi/k\); each circular segment has area \(\frac12\Lambda^2(\alpha-\sin\alpha)\). Hence the full lens area is the right-hand side of (2). This gives the lower bound for every \(k\), and equality there forces that lens.

The curvature density of a lens, up to rotation, is \(\Lambda\) on two antipodal normal intervals each of length \(\pi/k\), and zero elsewhere. The rotation-orbit condition (7) is satisfied exactly when these intervals project to a partition of the circle of length \(2\pi/k\). If \(k\) is odd, the antipodal shift \(\pi\) is congruent to \(\pi/k\) modulo \(2\pi/k\), so indeed the two projected intervals are complementary halves of the base circle. If \(k\) is even, that shift is congruent to zero, so the intervals project to the same half, giving density orbit sum \(2\Lambda\) on half of the base and zero on the other half. The lens is then infeasible. This proves (2) and its uniqueness, and excludes equality for even orders.

For strictness in (3), the feasible bodies have fixed perimeter and hence uniformly bounded diameter (a convex boundary's two arcs between diameter endpoints each have length at least the diameter). Translate each to contain zero, and use Blaschke selection. The support constraint (1), perimeter and area pass continuously to a Hausdorff limit, also for lower-dimensional compact convex sets. No such limit can be lower dimensional, since a nontrivial segment has an atomic first area measure while (6) forces absolute continuity, and a point has zero perimeter. Thus the minimum exists, is a genuine body, and cannot be the lens for even orders. The strict inequality follows.

For smooth approximation at any order, convolve the support function with nonnegative smooth approximate identities on the rotation circle. This is a Minkowski average and preserves (1); it preserves nonnegative curvature measure. Mix the result with any positive weight tending to zero of the centered disk of radius \(\Lambda/k\), preserving (1) and giving positive smooth curvature density. The approximating support functions converge uniformly. Hence the smooth class has the same area infimum, and the odd lens equality is interpreted in the full convex class (there is no smooth strictly convex attainment of that lens value).

## 3. A three-arc family feasible for every even order

Scale \(\Lambda=1\) henceforth; areas for general \(\Lambda\) follow by multiplication by \(\Lambda^2\). Put \(t=2\pi/k\), and for even \(k\) define
\[
 a=\arcsin\left(\tfrac12\sin(t/2)\right),\qquad
 b=t/2-a .
 \tag{9}
\]
Here \(0<a<t/2\) since \(0<t\le\pi\). Choose the curvature density one on the interval \([-a,a]\) and on the two intervals
\[
 \pi+[-t/2,-a],\qquad \pi+[a,t/2]
 \tag{10}
\]
on the normal circle, and zero elsewhere. These sets are physically disjoint up to endpoints, and modulo \(t\) partition the base period \([-t/2,t/2]\), since \(k\) is even and \(\pi\) is an integer multiple of \(t\). Thus (7) holds. The imaginary part of the first moment vanishes by reflection symmetry. Its real part is
\[
 2\sin a-2(\sin(t/2)-\sin a)=0
\]
by (9). The converse in Section 2 therefore proves feasibility. The curve has exactly three circular arcs of radius one, with central angles \(2a,b,b\), and their endpoints are joined at the three zero-radius normal intervals (corners).

The two arcs of length \(b\) have chords of length \(2\sin(b/2)\); their tangent chord directions have angle difference \(a+t/2\). The three chords close by the first-moment identity. They bound a triangle of area
\[
 2\sin^2(b/2)\sin(a+t/2).
\]
The three circular segments attached to it are convex outward, of areas \((2a-\sin2a)/2\), \((b-\sin b)/2\), and \((b-\sin b)/2\). Thus this body's exact area is
\[
 A_{\rm trial}(t)
 =2\sin^2(b/2)\sin(a+t/2)
    +\tfrac12[2a-\sin(2a)+2(b-\sin b)].
 \tag{11}
\]
For \(k=2\), \(t=\pi\), \(a=\pi/6\), \(b=\pi/3\), all three chords and arcs agree with the classical Reuleaux triangle of width one. For small \(t\), \(a=t/4+O(t^3)\), \(b=t/4+O(t^3)\). Taylor expansion in (11) gives
\[
 A_{\rm trial}(t)
 =\frac{3t^3}{128}+\frac{5t^3}{384}+O(t^5)
 =\frac{7t^3}{192}+O(t^5). \tag{12}
\]
For example the triangle term is \(2(t/8)^2(3t/4)+O(t^5)\). The segment term is \(\tfrac1{12}[(t/2)^3+2(t/4)^3]+O(t^5)\). Consequently
\[
 \limsup_{k\to\infty,\ k\ {\rm even}}a_k(1)/t^3\le7/192 .
 \tag{13}
\]

## 4. The exact limiting two-density problem

For an integrable nonnegative density \(f\) on \(\mathbb R\), define its unnormalized first moment \(B_f=\int x f(x)\,dx\) when absolutely convergent, and its energy
\[
 {\cal G}(f)=\iint_{\mathbb R^2}|x-y|f(x)f(y)\,dx\,dy.
\]

**Lemma 1.** If \(f,g\ge0\), \(f+g\le1\) a.e., both masses are \(m=1/2\), both first absolute moments are finite, and both first moments are zero, then
\[
 {\cal G}(f)+{\cal G}(g)\ge7/48. \tag{14}
\]
In the compact-support class equality is attained by the central interval density of length \(1/2\) in \([-1/2,1/2]\) and its complement there. More generally, without either zero-moment condition but with the same masses and moment finiteness,
\[
 {\cal G}(f)+{\cal G}(g)+2m(|B_f|+|B_g|)\ge7/48. \tag{15}
\]

### 4.1 Compact-support minimization and the occupied interval

First minimize the sum of the energies with zero first moments among all such \(f,g\) supported in \([-R,R]\), \(R>1\). The feasible set is weak-star compact in \(L^\infty\) and the constraints are continuous. The energy is continuous under weak convergence of the finite measures because its kernel is continuous bounded on the compact square, and products converge on that square. A minimizer exists.

Define for this minimizer the convex potentials \(U_f(x)=\int|x-y|f(y)\,dy\) and \(U_g\) similarly. First variation along a segment to any other feasible pair shows that the minimizer also minimizes the linear functional
\[
     \int(U_f(x)f_1(x)+U_g(x)g_1(x))dx
\]
over the same feasible pairs \((f_1,g_1)\). The omitted common derivative factor two does not affect this conclusion.

We justify the finite moment Lagrange multipliers for this linear problem. Remove the four moment constraints but retain the pointwise simplex constraint \(f_1,g_1\ge0,\ f_1+g_1\le1\) on the compact interval. The set of its four moment values and its linear cost is compact convex in \(\mathbb R^5\), by weak-star compactness. The desired moment vector \((m,0,m,0)\) lies in the interior of the attainable four-dimensional moment set: the constant functions \(f_1=g_1=1/(4R)\) have strictly positive slack in all three inequalities, and each can be independently perturbed by small linear combinations of 1 and \(x\), changing its mass and its first moment invertibly. The optimal linear cost as a function of those four moments is finite convex on the moment set. A finite convex function has a supporting subgradient at an interior point of its domain. Its supporting inequality yields four real multipliers for which the original minimizing pair also minimizes the unconstrained moment-adjusted linear cost over the pointwise simplex. Equivalently there are affine functions \(\ell_f,\ell_g\) such that, almost everywhere, the pair \((f(x),g(x))\) minimizes
\[
 (U_f(x)+\ell_f(x))u+(U_g(x)+\ell_g(x))v,\quad
        u,v\ge0,\quad u+v\le1 .
 \tag{16}
\]
The pointwise conclusion follows, for example, by choosing measurably the least of the three continuous costs at the simplex vertices and comparing the integrated cost. This argument also handles possible ties.

Let \(V_f=U_f+\ell_f\) and \(V_g=U_g+\ell_g\); each is convex, with distributional second derivative \(2f\) or \(2g\). Where \(f>0\), (16) implies \(V_f\le0\). Moreover \(f=0\) almost everywhere on the zero set of \(V_f\): the zero set of a one-dimensional convex function consists of at most two points and/or intervals, and on any interval on which it is constant zero its second derivative vanishes. This reasoning is also immediate by considering the boundary and interior of its sublevel interval. Thus \(f>0\) occurs only in the open negative interval of \(V_f\), up to a null set. The same holds for \(g\). Intersect those intervals with \([-R,R]\) if necessary. Each contains points on both sides of zero because its density has mass \(m>0\), first moment zero, and no atoms. Each interval therefore contains zero in its interior. They overlap, and their union is a single interval \(I\). At every point of this union where (16) holds, at least one adjusted cost is strictly negative, so \(f+g=1\). Outside the union, \(f=g=0\) almost everywhere by the earlier zero-set argument. As their total mass is one, \(|I|=1\).

### 4.2 A sharp bridge inequality

Translate the occupied interval to \([0,1]\). Let \(F(x)=\int_0^x f,\ G(x)=\int_0^x g,\ D=F-G\) there. Then \(F+G=x\), \(D(0)=D(1)=0\), \(|D'|=|f-g|\le1\) almost everywhere, and \(\int_0^1D(x)dx=0\) because the two masses and first moments agree. By Fubini (the standard Gini expression for a finite measure),
\[
 \begin{split}
 {\cal G}(f)+{\cal G}(g)
  &=2\int_0^1[F(m-F)+G(m-G)]dx\\
  &=\int_0^1[x(1-x)-D(x)^2]dx.
 \end{split} \tag{17}
\]

We claim that every such Lipschitz bridge satisfies \(\int_0^1D^2\le1/48\). To prove it, let \(A=\int D_+=\int D_-\). If \(A=0\) the claim is immediate. A nonnegative 1-Lipschitz function \(H\) vanishing at both endpoints satisfies
\[
       \int H^2\le \tfrac23(\int H)^{3/2}. \tag{18}
\]
Here is a direct proof. Let \(h=\max H>0\) and \(w(t)=|\{H>t\}|-2(h-t)\) for \(0<t<h\). The 1-Lipschitz property and the two zero endpoints imply \(w\ge0\) and \(w\) is nonincreasing. In fact for \(0<t<s<h\), take a point of maximum, travel to either endpoint, and use the level crossings on each side: there are two disjoint segments within \(\{t<H\le s\}\) of length at least \(s-t\). This gives
\(|\{H>t\}|-|\{H>s\}|\ge2(s-t)\), and the claim follows also by taking \(s\uparrow h\). Layer cake gives \(A_H=\int H=h^2+\int_0^h w(t)dt\), so \(h\le\sqrt{A_H}\). Since \(w\) is nonincreasing,
\(\int_0^h t w(t)dt\le(h/2)\int_0^h w(t)dt\) (pair \(t\) with \(h-t\)). Therefore
\[
 \int H^2
 =\frac23h^3+2\int_0^h t w(t)dt
 \le hA_H-\frac13h^3
 \le\frac23A_H^{3/2},
\]
the last function being increasing for \(0\le h\le\sqrt{A_H}\). This proves (18).

Also the total length \(L_H\) of \(\{H>0\}\) satisfies \(A_H\le L_H^2/4\): on each component of length \(\ell\), \(H\) is bounded by the triangular distance to its endpoints, of area \(\ell^2/4\); sum and use \(\sum\ell^2\le(\sum\ell)^2\). Apply this to \(H=D_+\) and \(H=D_-\). Their disjoint positive sets have total length at most one, so \(4\sqrt A\le1\), namely \(A\le1/16\). Applying (18) twice gives \(\int D^2\le(4/3)A^{3/2}\le1/48\), as claimed. Equality occurs for a negative triangular excursion on \([0,1/2]\) and a positive triangular excursion on \([1/2,1]\), each of height \(1/4\) (or reversed). This corresponds to one density equal to one on the middle half and the other on the two outside quarters. They have the same center and can be placed on \([-1/2,1/2]\).

Equation (17) now gives \(1/6-1/48=7/48\). Since the minimizer in every compact interval containing the origin obeys this inequality, all compactly supported feasible densities with zero first moments obey (14).

### 4.3 Tail completion and the penalty inequality

We prove (15) directly, which also extends (14) to all finite-first-moment densities. The following construction makes the cost of escaping first moments exact.

For \(R\to\infty\), truncate \(f,g\) to \([-R,R]\). Their lost masses are \(o(1/R)\) because their absolute first moments are finite. Choose numbers \(\eta_f,\eta_g>0\) tending to zero, each at least its lost mass, with \(R\eta_f,R\eta_g\to0\). For instance if \(d_R\) is the maximum lost mass, take \(\eta_f=\eta_g=(Rd_R+R^{-1})^{1/2}/R\) for large \(R\). Scale each truncated density down proportionally (factor at most one) to make its mass exactly \(m-\eta_f\) or \(m-\eta_g\). The new core densities \(f_R,g_R\) retain the density cap and have first moments \(B_{f,R},B_{g,R}\) converging to the original first moments, and energies converging to the original energies. The assertions follow by convergence of the first absolute moment integrals, the proportional factors tending to one, and the bound \(|x-y|\le|x|+|y|\).

For either core, abbreviate its missing mass by \(\eta\) and moment by \(B_R\). Choose a radius \(L_R\ge2R\) with \(\eta L_R\ge |B_R|\) and \(\eta L_R\to|B|\), for example \(\max(2R,|B_R|/\eta)\); increasing it by a bounded quantity does not change the limiting product. Choose the two radii for \(f,g\) separated by at least two by such a bounded increase of one if necessary. At positions \(+L_R\) and \(-L_R\) put intervals, with density one, of lengths \(\beta_+,\beta_-\) satisfying
\[
     \beta_++\beta_-=\eta,\qquad
     L_R(\beta_+-\beta_-)=-B_R .
\]
These lengths exist nonnegative by the choice of \(L_R\), and intervals of length zero are omitted. Centering the intervals at the stated positions gives exactly the needed correction to the first moment. Their supports lie outside the core and are disjoint across the two colors, by the separation and the vanishing lengths. The corrected pair is compactly supported, obeys the density cap, has masses \(m,m\) and moments zero.

For each color, the ordered double cross-term energy between the core and the distant intervals is exactly
\[
 2\big[(m-\eta)\eta L_R-(\beta_+-\beta_-)B_R\big]
   \ \longrightarrow\ 2m|B|.
\]
Indeed \(|x-y|=|y|-\operatorname{sgn}(y)x\) for a core point and an interval point; also \(\int_{\rm intervals}|y|dy=\eta L_R\). The second term in the bracket is \(B_R^2/L_R\to0\). The tail-tail energy is at most \(2\eta^2(L_R+\eta)\to0\). Applying the compact-support inequality to the corrected pair and taking the limit proves (15). This includes the zero-moment case and proves the lemma.

## 5. Sharp even-order lower bound

Let even \(k\to\infty\), \(t=2\pi/k\), and take area minimizers \(K_t\) of constant order width one. It suffices to treat a subsequence attaining a finite liminf of \(A(K_t)/t^3\); (12) guarantees boundedness, and any sequence realizing the liminf has this property. By Section 2 their perimeter is \(t\), and by (12) their area is \(O(t^3)\).

### 5.1 Thin-body angular localization from the area itself

Translate \(K_t/t\) to contain zero; it has perimeter one, bounded diameter and area \(O(t)\). Pass to a Hausdorff-convergent subsequence. Perimeter and area are continuous, including degenerate limits, so the limit is a nontrivial segment of length \(1/2\) (the generalized perimeter of a segment equals twice its length, by Cauchy's perimeter formula). Rotate the common coordinates so its normals are at angles 0 and \(\pi\). Weak continuity of the first area measure of planar convex bodies implies that the probability measures \(\rho_t(\theta)d\theta/t\) converge weakly to half the mass at each of 0 and \(\pi\). This standard continuity also follows directly from the distribution identity \(h+h''\) and uniform support-function convergence.

Write \(J_0=(-\pi/2,\pi/2)\) and define angular densities \(f_t^a(\theta)=\rho_t(\theta)\), \(g_t^a(\theta)=\rho_t(\theta+\pi)\) on \(J_0\), zero elsewhere. Their masses \(m_{f,t}^a,m_{g,t}^a\) satisfy \(m_{f,t}^a/t,m_{g,t}^a/t\to1/2\). Evenness of \(k\) makes the antipodal index appear in the same rotation orbit, so (7) implies
\[
     f_t^a+g_t^a\le1 . \tag{21}
\]
By closure (5), their resultant vectors agree:
\[
 V_t=\int_{J_0}e^{i\theta}f_t^a(\theta)d\theta
    =\int_{J_0}e^{i\theta}g_t^a(\theta)d\theta .
 \tag{22}
\]
They are nonzero for small \(t\), with magnitude comparable to \(t\), since the mass concentrates near zero in these reparametrized halves.

We record the exact split area identity
\[
 A(K_t)=\frac14\sum_{h=f_t^a,g_t^a}
     \iint_{J_0^2}\sin|\theta-\phi|\,h(\theta)h(\phi)d\theta d\phi .
 \tag{23}
\]
To see it, parameterize the positively oriented boundary by its normal: its derivative almost everywhere is \(\rho_t(\theta)(-\sin\theta,\cos\theta)\), and integration gives the boundary up to translation. This follows from \(h_K+h_K''=\rho_t\), since \(h_K\in W^{2,\infty}\) in the present setting and the classical boundary formula \(h_K u+h_K'u'\) differentiates accordingly. The area formula \(\frac12\int\det(x,x')d\theta\) gives \(\frac12\int_{\theta<\phi}\rho_t(\theta)\rho_t(\phi)\sin(\phi-\theta)d\theta d\phi\) over a full period starting at \(-\pi/2\). It remains valid with constant pieces at corner normal intervals. The cross term of the two half-periods is a determinant (up to sign) of the two resultant vectors in (22), hence zero. In each half-period the sine of the absolute difference is nonnegative, yielding (23).

Let \(J=[-\pi/8,\pi/8]\). Each angular half-density has mass at least \(ct\) on \(J\) for small \(t\). For \(\theta\in J_0,\phi\in J\), the difference is at most \(5\pi/8\), so \(\sin|\theta-\phi|\ge c'|\theta-\phi|\) for a fixed positive \(c'\). The area bound and nonnegativity in (23) imply for each half-density \(h\)
\[
 \int_{J}\int_{J_0}|\theta-\phi|h(\theta)h(\phi)d\theta d\phi
      \le C t^3 .
\]
Divide by its mass on \(J\) and choose some \(\phi_h\in J\) for which \(\int|\theta-\phi_h|h(\theta)d\theta\le C t^2\). Its resultant vector \(V_t\) satisfies
\[
 |V_t-m_h^a e^{i\phi_h}|\le\int|\theta-\phi_h|h(\theta)d\theta\le C t^2.
\]
Since \(m_h^a\ge ct\), the common resultant argument \(\theta_t=\arg V_t\), taken near zero, is within \(O(t)\) of each \(\phi_h\). Consequently
\[
 \int_{J_0}|\theta-\theta_t|h(\theta)d\theta\le C t^2
             \quad(h=f_t^a,g_t^a). \tag{24}
\]
We have not assumed any stronger moment convergence.

### 5.2 Rescaling and the exact escaped-moment cost

In the common coordinates define densities on the real line, extended by zero off the transformed half interval,
\[
       f_t(u)=f_t^a(\theta_t+t u),\qquad
       g_t(u)=g_t^a(\theta_t+t u).
\]
They obey \(f_t+g_t\le1\); their masses tend to \(m=1/2\); and (24) implies
\[
           \int |u|f_t(u)du,\quad\int |u|g_t(u)du\le C. \tag{25}
\]
In particular they are tight. Pass to a further subsequence so they converge weakly as finite measures to densities \(f,g\) with \(f+g\le1\), masses \(m,m\), and finite first absolute moments by lower semicontinuity. Absolute continuity and the cap pass to the limit by testing nonnegative continuous compactly supported functions. We must not presume preservation of their first signed moments solely from (25).

Rescaling (22) around its argument gives the exact individual centering identities
\[
       \int \sin(tu)f_t(u)du=0,\qquad
       \int \sin(tu)g_t(u)du=0. \tag{26}
\]
The area identity becomes
\[
 \frac{A(K_t)}{t^3}
   =\frac14\sum_{h=f_t,g_t}
       \iint \frac{\sin(t|u-v|)}t h(u)h(v)\,du\,dv. \tag{27}
\]
The integrands are nonnegative on each supported pair because their angular range has length \(\pi\).

We claim that for either half \(h_t\to h\) the liminf of its unscaled double integral in (27) (before factor \(1/4\)) is at least
\[
              {\cal G}(h)+2m|B_h|. \tag{28}
\]
Fix \(R>0\). On \([-R,R]^2\) the kernel tends uniformly to \(|u-v|\), so that contribution converges to the truncated energy (the limit measures have no atoms at the endpoints). Drop the nonnegative contribution with both variables outside \([-R,R]\). For a cross pair \(|u|\le R<|v|\) on the support we have, for small \(t\),
\[
 \frac{\sin(t|u-v|)}t
   =\frac{|\sin(t(u-v))|}t
   \ge \cos(tR)\frac{|\sin(tv)|}t-|u|.
\]
This is the angle subtraction identity, using \(\cos(tu)\ge\cos(tR)>0\) and \(|\sin(tu)|\le t|u|\). By (26),
\[
 \int_{|v|>R}\frac{|\sin(tv)|}t h_t(v)dv
  \ge\left|\int_{|v|\le R}\frac{\sin(tv)}t h_t(v)dv\right|.
\]
Multiply by the bulk mass. The integrated error from \(-|u|\) in the cross bound is at most \(C^2/R\), by (25) and the tail mass bound \(C/R\). Both cross orders appear in the double integral. Sending \(t\to0\) for fixed \(R\) thus gives the lower bound
\[
 \iint_{[-R,R]^2}|u-v|h(u)h(v)dudv
   +2\left(\int_{[-R,R]}h\right)
           \left|\int_{[-R,R]}v h(v)dv\right|
   -2C^2/R .
\]
Send \(R\to\infty\). Finite first absolute moments justify convergence of the first moments and of the energy (by monotone convergence for the nonnegative kernel). This proves (28). In particular no escaped first moment was silently discarded.

Apply (28) to both halves in (27), then apply the penalty inequality (15):
\[
 \liminf_{k\to\infty,\ k\ {\rm even}}\frac{a_k(1)}{t^3}
 \ge \frac14[{\cal G}(f)+{\cal G}(g)+2m(|B_f|+|B_g|)]
 \ge \frac{7}{192}. \tag{29}
\]
Together with (13) this proves the sharp even-order limit. Since \(t^3=(2\pi)^3/k^3\), it is \(7\pi^3/24\) in the normalization (4). The odd-order formula (2) yields the other limit by \(\alpha-\sin\alpha\sim\alpha^3/6\). This completes both theorems.

## 6. Primary sources and exact scope

Ke Ou and Shengliang Pan, *Some remarks about closed convex curves*, Pacific Journal of Mathematics **248** (2010), 393–401, DOI 10.2140/PJM.2010.248.393, https://msp.org/pjm/2010/248-2/pjm-v248-n2-p08-s.pdf . The actual Question on p. 399 asks the fixed-constant-\(w_k\) minimum-area shape. Their perimeter theorem and Fourier characterization are antecedents, not new. The present exact answer is all odd orders; the large-even asymptotic and strict even lens obstruction give additional new information but do not solve every finite even order.

The planar reverse isoperimetric theorem is the established curvature-lower-bound result of A. A. Borisenko and K. Drach, *Isoperimetric inequality for curves with curvature bounded below*, Mathematical Notes **95** (2014), 590–598, DOI 10.1134/S0001434614050034, Russian primary https://www.mathnet.ru/eng/mzm9678 . Actual Theorem 1, printed p. 657, Eq. (1.1), states \(S\ge L/(2\lambda)-\lambda^{-2}\sin(\lambda L/2)\), equality exactly for the regular curvilinear digon (lens). Section 2, Eq. (2.6), treats bounded measurable curvature radius; hence the nonsmooth lens case is included. This is the unique area minimizer at prescribed perimeter among \(\lambda\)-convex curves. This is the direct geometric input in Section 2. The recently posted Drach–Tatarko manuscript *A complete solution to the reverse isoperimetric problem for \(\lambda\)-convex bodies*, arXiv:2610.40291, https://arxiv.org/abs/2610.40291 , addresses arbitrary dimensions, and must not be confused with the already-established planar result used here. We claim the exact orbit compatibility and the new constrained minimum, not an independent proof of the reverse isoperimetric inequality.

The standard planar Minkowski measure identities, perimeter formula, continuity of first area measures, and support-function criterion used above are classical (see Rolf Schneider, *Convex Bodies: the Brunn–Minkowski Theory*, 2nd ed., Cambridge 2014, planar surface area measures and Minkowski existence). The Gini identity is elementary by Fubini. The exact two-density energy minimization, the escaped-moment correction and its transfer to the even-order limit are proved in the paper.

Higher-order width Fourier averaging and Chernoff-type upper inequalities are also studied in *A unified approach to higher order discrete and smooth isoperimetric inequalities*, DOI 10.1112/mtk.12238, Section 7. That is an upper-area inequality, not this minimum-area question. For comparison the problem of area minimization among group-invariant bodies of ordinary constant width is distinct: arXiv:2608.05125 classifies finite rotation/reflection symmetry constraints on ordinary constant width, not the Minkowski sum of rotated copies being a disk as in (1). Here the optimizer for odd order is a lens and is not of ordinary constant positive width unless it degenerates to the disk case not considered.

The finite even-order minimum for \(k\ge4\) is not identified here; (4) is a sharp asymptotic, while (3) is strict at each finite even order.
