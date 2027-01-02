# Intersection-body convexity is not determined by the convex kernel: exact same-kernel counterexamples, sharp Hölder threshold, and explicit finite-step convexification

January 2, 2027. Exact negative limitations on the kernel-based convexity question of Alfonseca, with a positive local regularity threshold.

## 1. Problem and precise results

Let \(K\subset\mathbb R^n\), \(n\ge3\), be a compact origin-symmetric star body with strictly positive continuous radial function \(\rho_K\). Its intersection body \(IK\) has radial function \(\rho_{IK}(u)=|K\cap u^\perp|_{n-1}\), so if \(R\) denotes normalized equatorial (Funk) averaging,
\[
                    \rho_{IK}=\kappa_{n-1} R(\rho_K^{n-1}),
 \tag{1}
\]
where \(\kappa_j=|B_2^j|\). Recall the standard star-center or visibility kernel
\[
 \ker K=\{p\in K:[p,x]\subset K\text{ for every }x\in K\}.
\]
It is a convex set. The question proposed by Maria Alfonseca at the AIM workshop *Sections of convex bodies* (August 2013), [AIM, §3], asks what conditions on the convex kernel of a symmetric star body imply convexity of its intersection body. The source's displayed kernel description has an apparent notational error in the quantification over convex subsets. We use the standard visibility-kernel meaning expressly, not an intersection of arbitrary convex subsets of \(K\) (which would generally be empty). Busemann's classical theorem gives convexity of \(IK\) when \(K\) itself is origin-symmetric convex. The following results show why replacement by information about its kernel alone cannot give a general characterization.

**Theorem 1 (exact same-kernel obstruction).** For each \(n\ge3\), two origin-symmetric star bodies with exactly the same visibility kernel can have, respectively, convex and nonconvex intersection bodies. In fact one can take the kernel to be the cube \([-1,1]^n\), with that cube itself the convex example and the union of \(n\) elongated orthogonal boxes the nonconvex example. Hence even full shape information of the kernel, without any information about the rest of \(K\), cannot characterize convexity of \(IK\) across all symmetric star bodies.

**Theorem 2 (no kernel-thickness threshold; sharp local Hölder threshold).** For every \(0\le\alpha<1\) and every \(\varepsilon>0\) there exists a smooth origin-symmetric star body, with radial function arbitrarily close to 1 in \(C^{1,\alpha}(S^{n-1})\), such that
\[
                     (1-\varepsilon)B\subset\ker K
                         \subset K\subset(1+\varepsilon)B,
 \tag{2}
\]
but \(IK\) is not convex. The examples can in fact be chosen with \(\ker K\) containing a centered ball of radius \(1-O(\delta^\gamma+\delta^{2\gamma-2})\) and \(K\subset (1+\delta^\gamma)B\), \(1+\alpha<\gamma<2\), while the outward meridional second derivative of the normalized intersection radial function diverges to \(+\infty\) at a pole as \(\delta\downarrow0\). Thus neither a relative kernel inradius/circumradius threshold strictly less than 1 nor a relative kernel-volume ratio threshold strictly less than 1 can guarantee convexity of \(IK\), even for smooth bodies. No fixed small \(C^{1,\alpha}\) neighborhood of the sphere, \(\alpha<1\), suffices.

In contrast, sufficiently small \(C^{1,1}\) radial perturbations of a sphere have strictly convex intersection bodies, without requiring \(K\) itself convex. This is a sharp regularity threshold in the uniform Hölder scale for this local sufficient condition. The endpoint follows directly from the rotation-covariance of the Funk transform; related small-perturbation and large-ball smoothing statements in the literature are credited below.

**Theorem 3 (fixed cusp, failure of arbitrary radial-ball convexification below the endpoint).** For every \(0\le\alpha<1\) there exists an origin-symmetric star body \(K\), arbitrarily close to \(B\) in \(C^{1,\alpha}\) and with the kernel inclusions (2), such that for **every finite** \(t\ge0\) the radial sum \(K\widetilde{+}tB\), defined by \(\rho_{K\widetilde{+}tB}=\rho_K+t\), has a nonconvex intersection body. The radial sum itself also remains nonconvex. Conversely, every fixed star body with a positive \(C^{1,1}\) radial function does become strictly convex by adding a sufficiently large centered ball radially, as does its intersection body. This identifies the sharp Hölder endpoint for the eventual large-radial-ball assertion in this scale, without claiming a contradiction to any earlier smoothness-qualified result.

**Corollary 4 (explicit finite-step convexification).** There is also a positive result under mere uniform radial closeness, if sufficiently many intersection-body iterations are allowed. For every integer
\[
                            m>\frac{n+3}{n-2},                     \tag{3}
\]
there is a dimensional (and \(m\)-dependent) neighborhood of \(B\) in the uniform radial norm such that every symmetric star body in it has a strictly convex \(m\)-th intersection body (and every later iterate is convex). Qualitative finite-step smoothing near the ball is already proved by Fish–Nazarov–Ryabogin–Zvavitch [FNRZ, §6] and implies qualitative convexification; the observation here is the explicit sufficient step count (3) and its short Sobolev proof. We make no first qualitative smoothing claim, and do not claim that (3) is the minimal number of iterations.

These statements do not assert that no meaningful condition on the kernel ever implies convexity: the condition \(\ker K=K\) is Busemann's case. Instead Theorems 1–2 give exact limitations on characterization by kernel shape and on any uniform quantitative kernel-thickness sufficient condition below the convex limit.

## 2. Exact same kernel with different intersection convexity

Let \(C=[-1,1]^n\). For \(L>1\) define
\[
 C_i(L)=[-1,1]^{i-1}\times[-L,L]\times[-1,1]^{n-i},\qquad
 K_L=\bigcup_{i=1}^n C_i(L).
 \tag{4}
\]
Each \(C_i(L)\) is a full-dimensional origin-symmetric convex body, and their union is a star body about the origin with positive continuous radial function (the maximum of their finitely many continuous positive radials). Since \(C\subset C_i(L)\) for every \(i\), every \(p\in C\) sees every \(x\in K_L\) along a segment inside the particular arm \(C_i(L)\) containing \(x\). Therefore \(C\subseteq\ker K_L\).

Conversely let \(p\in K_L\setminus C\). Exactly one coordinate \(p_i\) has absolute value greater than 1, since the arms permit extending only one coordinate at a time. Choose \(j\ne i\) and a point \(q\in C_j(L)\) whose \(i\)-th coordinate is \(\operatorname{sgn}(p_i)\), whose \(j\)-th coordinate is \(L\), and whose other coordinates lie in \([-1,1]\), for example zero. For points of the open segment from \(p\) to \(q\), their \(i\)-th coordinates retain absolute value greater than one until the very endpoint \(q\), while their \(j\)-th coordinate exceeds one for points sufficiently close to \(q\) (since \(L>1\)). Thus some interior segment point has two coordinates outside \([-1,1]\) and belongs to no arm in (4). Consequently \(p\notin\ker K_L\), showing exactly
\[
                              \ker K_L=C.                           \tag{5}
\]
Of course \(\ker C=C\) as well.

For an axis \(u=e_i\), the central section \(K_L\cap e_i^\perp\) consists of the central \((n-1)\)-cube and the \(n-1\) extended arms along its remaining axes. Their added parts are pairwise disjoint; each arm adds volume \(2^{n-1}(L-1)\). Hence
\[
                  \rho_{IK_L}(e_i)= A_L
                       :=2^{n-1}[1+(n-1)(L-1)]                    \tag{6}
\]
for every \(i\). Let \(w=(1,\ldots,1)/\sqrt n\). Every point \(x\) of \(K_L\cap w^\perp\) has all but possibly one coordinate bounded by 1 in absolute value. The exceptional coordinate is the negative sum of the others, so its absolute value is at most \(n-1\). Therefore the entire section is contained in the Euclidean ball of radius \(\sqrt{(n-1)^2+(n-1)}=\sqrt{n(n-1)}\) inside the hyperplane \(w^\perp\), independently of \(L\). In particular
\[
                  \rho_{IK_L}(w)\le
                       \kappa_{n-1}[n(n-1)]^{(n-1)/2}.              \tag{7}
\]
If \(IK_L\) were convex, the average of its \(n\) points \(A_L e_i\) would lie in it. This average is \((A_L/\sqrt n)w\). Equations (6)–(7) exclude that for all sufficiently large \(L\), and give an explicit sufficient choice of \(L\) by the displayed constants. In contrast \(IC\) is convex by Busemann. This proves Theorem 1 for the exact same kernel, not just kernels close in volume. If the malformed kernel definition in [AIM] were instead intended to mean the intersection of all convex **supersets** of K, that is its convex hull, the same negative conclusion about characterization follows simply from the pair \(K_L,\operatorname{conv}K_L\): their convex hulls coincide, the former intersection body fails by (6)–(7), and the latter is convex by Busemann because the hull is convex and symmetric. Our main kernel assertion (5) is for the standard visibility kernel. Invertible linear maps preserve visibility relations and transform intersection bodies contragrediently up to the determinant scalar, so the same counterpair works for any centered parallelepiped kernel, although the cube already suffices.

## 3. Visibility kernels of smooth radial bodies

We record a direct useful inner-kernel bound. For a \(C^1\) positive radial function \(\rho\) on \(S^{n-1}\), the outward unit normal at \(y=\rho(u)u\) is
\[
             N(u)=\frac{\rho(u)u-\nabla_S\rho(u)}
                          {\sqrt{\rho(u)^2+|\nabla_S\rho(u)|^2}}.
\]
Indeed it is perpendicular to each tangential derivative of the radial graph, and points outward because its scalar product with \(u\) is positive. Hence the distance from the origin to the corresponding tangent plane is
\[
                  d(u)=y\cdot N(u)=
                     \frac{\rho(u)^2}{\sqrt{\rho(u)^2+
                                                  |\nabla_S\rho(u)|^2}}>0.
 \tag{8}
\]
In particular, \(r_0=\min_{u}d(u)>0\).

We claim
\[
                              r_0 B\subseteq\ker K.                \tag{9}
\]
Here the tangent planes need not globally support the nonconvex body; their inward sides contain this inner ball. To prove the claim, first take \(|p|<r_0\). For every boundary point \(y\), \((y-p)\cdot N(y)\ge r_0-|p|>0\). Also \(p\) is interior, since \(r_0\le \min\rho\) by (8). For any \(x\in K\) consider the segment \(\gamma(t)=p+t(x-p)\), \(0\le t\le1\). Near any boundary intersection \(y=\gamma(t)\), \(t>0\), a \(C^1\) local defining function of the radial domain has positive derivative along \(\gamma\), because its outward normal is \(N(y)\) and \(x-p=(y-p)/t\). One can use the explicit defining function \(|z|-\rho(z/|z|)\) away from the origin, whose gradient has outward direction \(N\) on the boundary. Thus at each boundary crossing the segment is strictly inside immediately before and strictly outside immediately after, except for a crossing at the final endpoint. It cannot exit then reenter: any component of the outside parameter set away from the end would have a right endpoint crossing in the opposite direction, a contradiction. If \(x\) is a boundary endpoint, the positive derivative there implies the immediately preceding segment points are inside as well, so the same argument applies. Therefore \([p,x]\subset K\) for every \(x\in K\). Let \(|p|\uparrow r_0\), using closure of \(K\), to prove (9). Necessity of lying in inward tangent halfspaces for any visibility point also follows from the local defining function, but we need only (9).

In particular if \(\|\rho-1\|_\infty\le A\) and \(\|\nabla_S\rho\|_\infty\le D\), with \(A,D\) small, then
\[
                       (1-C(A+D^2))B\subset\ker K
                   \subset K\subset(1+A)B .                        \tag{10}
\]
This follows from (8) written as \(\rho/\sqrt{1+|\nabla_S\rho|^2/\rho^2}\) and (9). This precise kernel estimate is why small first derivatives, even with arbitrarily ill-behaved second derivatives, suffice to make the actual visibility kernel almost all of a sphere.

## 4. Smooth bad intersections arbitrarily close in \(C^{1,\alpha}\)

Fix \(0\le\alpha<1\), and choose any \(\gamma\) with \(1+\alpha<\gamma<2\). Choose a smooth even function \(\eta\) on the real line, supported in \([-1,1]\), nonnegative, with \(0\le\eta\le1\), \(\eta(0)=1\), \(\eta''(0)<0\). Such a bump is elementary, for example suitably normalized \(e^{-1/(1-t^2)}\) in \(|t|<1\), zero outside. For small \(\delta>0\) set
\[
                   \rho_\delta(v)=1-\delta^\gamma\eta(v_n/\delta),
                \qquad v\in S^{n-1}.
 \tag{11}
\]
This is a strictly positive smooth even radial function, hence gives an origin-symmetric smooth star body \(K_\delta\).

From the chain rule and scaling, \(\|\rho_\delta-1\|_\infty\le\delta^\gamma\), \(\|\nabla_S\rho_\delta\|_\infty=O(\delta^{\gamma-1})\), and \(\|\nabla^2_S\rho_\delta\|_\infty=O(\delta^{\gamma-2})\). The Hölder seminorm of its gradient is \(O(\delta^{\gamma-1-\alpha})\): when two points are within \(\delta\), use the second derivative bound times their distance and divide by distance to the power \(\alpha\); when farther, use twice the gradient sup bound and divide by at least \(\delta^\alpha\). This reasoning in finite smooth spherical charts, or using parallel transport of gradients along short geodesics, gives the global estimate with fixed dimensional constants. Thus \(\rho_\delta\to1\) in \(C^{1,\alpha}\). For \(\alpha=0\) use the usual \(C^1\) norm. By (10),
\[
    (1-O(\delta^\gamma+\delta^{2\gamma-2}))B
                  \ \subseteq\ \ker K_\delta
                  \ \subseteq K_\delta\subseteq B .                \tag{12}
\]
In particular all these kernels have interior, and their radius and volume ratios relative to the enclosing bodies tend to one.

Normalize the intersection radial function by dividing by \(\kappa_{n-1}\), writing \(r_\delta(\theta)=R(\rho_\delta^{n-1})(u_\theta)\) for \(u_\theta=\cos\theta\,e_n+\sin\theta\,e_1\). The equator \(u_\theta^\perp\) can be parametrized by rotating the fixed equator \(e_n^\perp\). For \(v\) uniform in that fixed equator \(S^{n-2}\), the rotated point has last coordinate \(-v_1\sin\theta\) (with the opposite sign rotation giving the same result). Thus
\[
 r_\delta(\theta)=
     \mathbb E_{v\in S^{n-2}}
       \left(1-\delta^\gamma
                   \eta(v_1\sin\theta/\delta)\right)^{n-1}.
 \tag{13}
\]
This exact formula uses ordinary equatorial probability measure and is valid without an asymptotic approximation. For each fixed \(\delta>0\) differentiation under this compact smooth integral is justified. Since \(\eta\) is even, \(r_\delta\) is even in \(\theta\), \(r_\delta'(0)=0\), and
\[
 \begin{aligned}
 r_\delta(0)&=(1-\delta^\gamma)^{n-1},\\
 r_\delta''(0)&=-(n-1)(1-\delta^\gamma)^{n-2}
            \delta^{\gamma-2}\eta''(0)
                  \mathbb E_{v\in S^{n-2}} v_1^2\\
             &= - (1-\delta^\gamma)^{n-2}
                         \delta^{\gamma-2}\eta''(0).
 \end{aligned}                                                    \tag{14}
\]
The last equality uses \(\mathbb E v_1^2=1/(n-1)\), since the fixed equator is the unit sphere in \(\mathbb R^{n-1}\). The derivative is strictly positive and tends to \(+\infty\) as \(\delta\to0\). In particular for all small \(\delta\),
\[
                            r_\delta''(0)>r_\delta(0).
\]

A direct midpoint test now proves nonconvexity, without appealing to a curvature criterion for a possibly nonconvex body. The two boundary points of the normalized \(IK_\delta\) in directions \(u_{\theta}\) and \(u_{-\theta}\) have equal radii \(r_\delta(\theta)\). Their midpoint lies on the \(e_n\)-ray with distance \(r_\delta(\theta)\cos\theta\) from the origin. Taylor expansion at zero using (14) gives
\[
 r_\delta(\theta)\cos\theta
 = r_\delta(0)+\tfrac12(r_\delta''(0)-r_\delta(0))\theta^2+o_\delta(\theta^2)
 >r_\delta(0)
\]
for sufficiently small nonzero \(\theta\). The midpoint is outside the star body on that ray, so it is not convex. This proves the smooth bad examples in Theorem 2. Equation (12) also proves directly the negative answer to all purely uniform kernel-radius or kernel-volume threshold conditions below one: for every fixed ratio less than one these examples eventually exceed it, yet still fail intersection convexity.

The effect is present in every fixed dimension \(n\ge3\); the factor \(n-1\) in the power in (1) exactly cancels the average equatorial squared coordinate. Thus no increase in dimension makes this particular uniform first-step \(C^{1,\alpha}\) obstruction disappear. This complements, rather than contradicts, the well-known Sobolev smoothing of the Funk transform.

## 5. Positive \(C^{1,1}\) endpoint

We prove explicitly the uniform endpoint used above. The \(C^{1,1}\) norm on the sphere means a bounded \(C^1\) norm and Lipschitz first derivatives in a finite smooth atlas (equivalently bounded weak covariant Hessian plus the \(C^1\) norm). Fix the dimension and any such equivalent norm.

If \(f\in C^{1,1}(S^{n-1})\), then \(Rf\in C^{1,1}\) with
\[
                         \|Rf\|_{C^{1,1}}\le C_n\|f\|_{C^{1,1}}.
 \tag{15}
\]
For a smooth \(f\), view the Funk transform as a rotation-equivariant integral and differentiate it along a rotation \(Q(t)=\exp(tA)\) of bounded generator \(A\). We have
\[
                     (Rf)(Q(t)u)=R(f\circ Q(t))(u).
\]
The first derivative is the Funk average of the directional rotation derivative of \(f\), and the second likewise averages the second rotation derivative. Their sup norms are bounded by \(C(\|f\|_{C^1}+\|\nabla^2 f\|_\infty)\), since the rotation vector fields and first derivatives are uniformly bounded by constants depending only on the generator's norm. For any unit tangent direction \(v\) at \(u\), the generator rotating the \(u,v\) plane yields the corresponding unit-speed geodesic. Thus the resulting bounds control all geodesic first and second derivatives, hence the covariant gradient and Hessian (by polarization for the Hessian). Together with the sup bound of the probability average this proves (15) for smooth \(f\). For \(C^{1,1}\) functions, smooth by rotation convolution with a smooth approximate identity on \(SO(n)\), or by spherical chart mollification. The approximants converge in \(C^1\) with uniformly bounded \(C^{1,1}\) norm; applying the smooth bounds and taking uniform and first-derivative limits proves (15) for \(f\). More explicitly, uniform convergence of \(R f_j\) and equibounded Lipschitz gradients give a \(C^1\) subsequential limit with Lipschitz gradients, which is necessarily \(Rf\); the bounds pass to the limit.

For \(\rho=1+f\) sufficiently close to 1 in \(C^{1,1}\), the chain/product rule gives \(\|\rho^{n-1}-1\|_{C^{1,1}}\le C_n\|f\|_{C^{1,1}}\), and hence \(r=R(\rho^{n-1})\) is close to 1 in that norm by (15). It stays strictly positive. The reciprocal \(h=1/r\) is likewise close to 1 in \(C^{1,1}\). In particular its spherical support curvature matrix satisfies
\[
                            \nabla_S^2 h+hI\ \ge\tfrac12 I           \tag{16}
\]
almost everywhere for sufficiently small perturbations. This holds distributionally too, since a \(C^{1,1}\) function has weak second derivatives in \(L^\infty\), with no singular contributions. A positive spherical function whose distributional curvature matrix is nonnegative is a convex support function: extend it by positive degree-one homogeneity away from zero; the ambient Hessian is nonnegative on tangential directions and zero in the radial direction, so the extension is convex along all segments avoiding zero, and then along all segments by continuity. One may equivalently mollify by rotations to preserve (16) and use the classical smooth support criterion. The resulting body \(L\) contains the origin (its support is bounded below by \(1/2\)). The polar \(L^\circ\) has radial function \(1/h=r\). Therefore the normalized intersection body is convex. In fact uniform positivity of the support curvature matrix asserts strict convexity of the polar radial body as well: the degree-one homogeneous extension \(h\), equal to its gauge, has strictly positive transverse Hessian on compact annuli. Along any segment of two noncollinear vectors away from the origin this gives a strict convexity inequality for the gauge (by smooth approximation or integration of the lower Hessian bound); collinear distinct sphere-boundary vectors of a positive gauge are either opposite or would have unequal gauges. Thus the sublevel \(\{h\le1\}\) has no boundary segment. This proves the positive \(C^{1,1}\) endpoint in Theorem 2, including the strict convexity assertion.

We do not claim a new general support-function criterion or a new mapping theorem for the Funk transform. The utility is the sharp comparison with the explicit smooth bad family in §4: replacing Lipschitz first derivative by any fixed smaller Hölder exponent does not give a \(C^{1,\alpha}\) neighborhood of guaranteed intersection convexity.

## 6. Fixed rough cusp and arbitrary large radial sums

For every \(0\le\alpha<1\) choose \(1+\alpha<\gamma<2\), and take a small fixed \(\varepsilon>0\). Define the symmetric star body \(K\) by
\[
                         \rho(v)=1+\varepsilon |v_n|^\gamma.
 \tag{17}
\]
This function is strictly positive and belongs to \(C^{1,\alpha}\), with \(C^{1,\alpha}\) distance to 1 bounded by \(C_{\gamma,\alpha,n}\varepsilon\). Indeed \(t\mapsto|t|^\gamma\) is \(C^{1,\gamma-1}\) on compact intervals, and composition with the smooth coordinate of the sphere preserves this; \(\gamma-1>\alpha\). Its gradient sup is \(O_\gamma(\varepsilon)\), so by (10) the kernel has the same near-full-radius conclusion as in (2), for arbitrarily small \(\varepsilon\).

For each fixed finite \(t\ge0\), use the exact equator rotation as in (13) for the radial sum whose radial is \(t+1+\varepsilon|v_n|^\gamma\). Its intersection body normalized by \(\kappa_{n-1}\) has meridional radial
\[
 r_t(\theta)=\mathbb E_{v\in S^{n-2}}
     (t+1+\varepsilon|\sin\theta|^\gamma |v_1|^\gamma)^{n-1}.
\]
Expanding the positive integer power at fixed \(t\), as \(\theta\to0\), gives
\[
 r_t(\theta)=(t+1)^{n-1}
     +(n-1)(t+1)^{n-2}\varepsilon\,
       \mathbb E|v_1|^\gamma\,|\theta|^\gamma
     +o_{t,\varepsilon}(|\theta|^\gamma).
 \tag{18}
\]
The coefficient of \(|\theta|^\gamma\) is strictly positive. Since \(\gamma<2\), multiplication by \(\cos\theta=1+O(\theta^2)\) leaves the positive leading increment unchanged. Thus \(r_t(\theta)\cos\theta>r_t(0)\) for sufficiently small nonzero \(\theta\), and the same midpoint argument as in §4 proves that the intersection body is nonconvex for every finite \(t\). The admissible small angular scale can depend on \(t\); the claim is not a uniform fixed angular gap as \(t\to\infty\). This is a single fixed rough body, not a family depending on the added ball.

The radial sum itself is also nonconvex for each finite \(t\), by the analogous midpoint test near the starting equator: in the plane spanned by \(e_1,e_n\), take the directions \(\cos\theta\,e_1\pm\sin\theta\,e_n\). Their equal radial distances are \(t+1+\varepsilon|\sin\theta|^\gamma\), and their midpoint on the \(e_1\)-ray has larger radial distance than \(t+1\) for small \(\theta\), again since \(\gamma<2\).

Conversely for any fixed star body with positive \(C^{1,1}\) radial function \(\rho\), divide its radial ball sum \(\rho+t\) by \(t\) for \(t>0\), getting \(1+\rho/t\to1\) in \(C^{1,1}\). The reciprocal-curvature argument of §5, applied directly to this radial function, makes the large radial sum strictly convex, and (15)–(16) make its intersection body strictly convex as well. Radial dilation does not affect convexity. This gives the claimed sharp eventual radial-ball endpoint within the \(C^{1,\alpha}\) scale.

The nearby work of Sakata [S] studies large radial ball additions and convexity of the resulting intersection bodies. We explicitly credit this theme and its positive results. The mechanism in (17)–(18) concerns rough radial functions with unbounded second derivatives, so it should not be read as a contradiction to a smoothness-qualified theorem. Our proof of the positive \(C^{1,1}\) statement is included independently. The abstract of [S] does not establish its precise radial regularity hypotheses; we do not rely on an inference about those hypotheses.

## 7. Finite explicit smoothing to strict convexity

As already established in [FNRZ, §6], the intersection-body operator has a finite smoothing step in a neighborhood of the ball, and a suitable normalized radial becomes arbitrarily small in a function space embedded into \(C^2\). This qualitatively already implies eventual convexification there. We record here a short way to obtain the explicit sufficient number (3).

Let \(H^s(S^{n-1})\) be the usual \(L^2\)-Sobolev space, defined through the eigenvalues of the spherical Laplacian, and set \(a=(n-2)/2>0\). The exact normalized Funk multipliers on even degree \(2j\) are
\[
 (-1)^j\frac{1\cdot3\cdots(2j-1)}
                 {(n-1)(n+1)\cdots(n+2j-3)},
\]
and odd multipliers vanish. The magnitude is \(O_n((1+j)^{-(n-2)/2})\) by the gamma-function ratio or elementary Stirling bounds. Hence
\[
                         R:H^s\longrightarrow H^{s+a}
 \quad\hbox{boundedly for every }s\ge0.                              \tag{19}
\]
Here the Sobolev exponent is the derivative order, and the estimate follows by multiplying the spectral norm weights \((1+\lambda_k)^{s/2}\) with the displayed decay and using \(\lambda_k=k(k+n-2)\).

We use the usual tame product inequality on a compact smooth manifold,
\[
 \|fg\|_{H^s}\le C_{s,n}
  \bigl(\|f\|_\infty\|g\|_{H^s}+\|g\|_\infty\|f\|_{H^s}\bigr)
 \quad(s>0),                                                       \tag{20}
\]
with its evident \(s=0\) version. It follows from the standard fractional Leibniz or Moser product estimate in coordinate charts with a smooth partition of unity. In particular, for any fixed integer \(n-1\) and uniformly bounded \(f\), \(\|(1+f)^{n-1}-1\|_{H^s}\le C_{s,n,\|f\|_\infty}\|f\|_{H^s}\), by expanding the finite power and applying (20). There is no loss of positive Sobolev order under this power.

Define the normalized radial operator \(f_0=\rho_K\), \(f_{j+1}=R f_j^{n-1}\). It agrees with successive radial functions of \(I^jK\) up to positive dimension-dependent scalar factors, which do not affect convexity. For a fixed number of iterations and \(f_0\) uniformly within \(\eta\) of 1, each \(f_j\) stays uniformly within \(C_{n,j}\eta\) of 1 (for sufficiently small \(\eta\)), because \(R\) is a probability average and the power is Lipschitz on bounded intervals near 1. Write \(g_j=f_j-1\). We start with \(\|g_0\|_{H^0}\le C_n\eta\), and for each fixed step (19)–(20) give
\[
                       \|g_{j+1}\|_{H^{(j+1)a}}
                             \le C_{n,j}\|g_j\|_{H^{ja}}.
\]
Inductively, \(\|g_m\|_{H^{ma}}\le C_{n,m}\eta\). On sphere dimension \(n-1\), Sobolev embedding gives \(H^{ma}\hookrightarrow C^2\) when \(ma>2+(n-1)/2\); this is exactly (3). Therefore \(f_m\) is close to 1 in \(C^2\) when the original uniform radial perturbation is sufficiently small. Its positive reciprocal then obeys the strict support-curvature condition in §5, so \(I^mK\) is strictly convex. Since the initial body is symmetric and each intersection radial is even, Busemann's convexity theorem ensures convexity of all later iterates. This proves the explicit sufficient finite-step count. For example it gives \(m=7\) in \(n=3\); \(m=4\) in \(n=4\); \(m=3\) in \(5\le n\le7\); and \(m=2\) for \(n\ge8\). These are sufficient, not asserted sharp; in every such dimension the smooth counterexample of §4 shows that one iteration is not uniformly sufficient in mere radial Hausdorff distance.

## 8. Sources and exact scope

[AIM] *List of Proposed Problems for August, 2013 A.I.M.*, sections of convex bodies workshop, proposed by Maria Alfonseca, actual https://aimath.org/pastworkshops/sectionsconvexproblems.pdf#page=3 , §3, pp. 2–3. The question concerns convexity of intersection bodies and conditions on the convex kernel of the initial symmetric star body. We use the conventional visibility-kernel definition and address exact limitations and positive regularity/iteration conditions, not a complete characterization of all possible kernels.

[B] Herbert Busemann, *A theorem on convex bodies of the Brunn–Minkowski type*, Proc. Natl. Acad. Sci. U.S.A. 35 (1949), 27–31. The classical symmetry-dependent intersection convexity theorem is imported and credited.

[AK] Maria A. Alfonseca and Jaegil Kim, *On the local convexity of intersection bodies of revolution*, Canadian Journal of Mathematics 67 (2015), 3–35, actual arXiv:1304.3359. They establish quantitative local convexity properties for intersection bodies of revolution (especially at the equator) and high-dimensional results. We do not claim first local curvature analysis of intersection bodies of revolution. Our smooth family violates convexity at the pole of the normalized intersection body of a nonconvex initial star body despite a nearly full visibility kernel; the precise \(C^{1,\alpha}\) sharp threshold is the new local statement here.

[S] Shigehiro Sakata, *Convexity of the radial sum of a star body and a ball*, Canadian Mathematical Bulletin 67 (2024), 289–303, DOI https://doi.org/10.4153/S0008439523000681. The work studies positive large radial-ball convexification and corresponding intersection bodies. We credit that positive large-ball theme; the fixed rough cusp above shows why arbitrary \(C^{1,\alpha}\) below the Lipschitz-gradient endpoint does not suffice. We do not claim a contradiction to any regularity-qualified theorem. The C^{1,1} sufficient condition and the fixed cusp obstruction are proved directly here.

[FNRZ] Alexander Fish, Fedor Nazarov, Dmitry Ryabogin and Artem Zvavitch, *The unit ball is an attractor of the intersection body operator*, Advances in Mathematics 226 (2011), 2629–2642. Actual preprint arXiv:1003.4056, §6 proves a finite smoothing step in the near-ball radial topology, obtaining arbitrarily small normalized perturbations in Uα embedded in C². The qualitative eventual convexification consequence is thus already available; we credit it fully and only record the explicit sufficient iteration count via the direct Sobolev calculation in §7. The ordinary Funk multipliers and tame-product/embedding tools are standard. Our own separate iteration/dynamics work uses the classical attractor, global classifications and affine normalization; it does not supply the kernel-based counterexamples in this note.

Scope: exact identical visibility-kernel counterpair for standard symmetric star bodies, sharp local \(C^{1,\alpha}\) versus \(C^{1,1}\) endpoint for intersection convexity, failure of fixed rough-star radial addition below the endpoint, and explicit nonsharp finite-step near-ball convexification. No exhaustive classification of kernels, global convexification from arbitrary far-away star bodies, or first qualitative smoothing claim is made. Independent exact-current source screen and cold audit receipts appear below.


## Final independent audit and current scope receipt (January 2, 2027)

At 17:10 UTC the independent prior lane screened both the complete fresh 5,406-record AIRR catalogue and the complete cached 14,045-record WRS catalogue under two normalized statement-only rankings; the nearest radial-class density and generic polar-zonoid obstruction records are distinct. Direct primary-source searches retrieved the exact AIM question, the prior local/iteration results expressly credited above, and Sakata's published abstract; the latter's full theorem regularity hypotheses are not accessible in the checked actual source, so this manuscript does not assert a contradiction to an unexamined qualified theorem. The director's exact own-repository gate at canonical main 7672de2 screened the complete recursive Geometry (7,810 paths), Convex-Geometry (191), and Analysis (4,284) trees; no matching kernel obstruction, sharp Holder threshold or explicit near-ball finite-iteration threshold was found. The geometry, combinatorics, discovery and prior lanes independently reconstructed the full mathematical proof (HARD), and at 17:26 UTC the director completed a cold reconstruction (HARD) of all four results: exact same-kernel arms, uniform tangent visibility threshold and smooth dip, fixed finite-dilation cusp and \(C^{1,1}\) sufficiency, and explicit Sobolev convexification threshold. The small source wording clarification concerning Sakata was the only change after the peers' cold manuscript; no mathematical assertion changed. FNRZ qualitative near-ball smoothing is explicitly credited. This is an internal proof audit with scoped current searches, not external peer review or full Lean formalization.
