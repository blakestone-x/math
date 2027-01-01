# Exponential rational obstruction and local Gevrey regularity for nonsymmetric homogeneous polynomial approximation

## 1. Results and scope

Króo's 2023 survey *Homogeneous polynomial approximation on convex and star like domains*, Dolomites Research Notes on Approximation 16 (2023), 1–9, §5, Problems 7–9 (https://drna.padovauniversitypress.it/system/files/papers/KrooSurvey2023.pdf), asks about uniform approximation on the boundary of convex bodies without origin symmetry by sums of homogeneous polynomials of consecutive degrees. The recent Davis–Claude result of December 27, 2026, actual primary proof https://itsdavis.com/solved-conjectures/results/kroo-nonsymmetric-bodies/proof/ (Theorems 1–3), already settles the basic yes/no questions: it proves quadrics including shifted balls when the origin does not lie on their boundary have the property, proves failure for every origin-interior nonsymmetric convex polytope, and proves that if a body has the property then its boundary is \(C^\infty\) locally on the part farther from the origin than its antipodal boundary. Their final paragraph explicitly leaves smooth nonsymmetric nonellipsoids undecided. We credit these exact results and the two-gauge identity mechanism. Króo's origin-symmetric convex-density conjecture was resolved by M. J. Colbrook, arXiv:2610.38877v1, October 28, 2026, Thm1.1, https://arxiv.org/html/2610.38877v1 . No first claim about either earlier resolution is made.

We prove a strict smoothness refinement and smooth counterexamples. 

Let \(K\subset\mathbb R^d\), \(d\ge2\), be a compact convex body with \(0\in\operatorname{int}K\). Write
\[
 p(x)=\inf\{s>0:x\in sK\},\qquad \check p(x)=p(-x)
\]
for its gauge and reflected gauge, and \(H_n\) for real homogeneous polynomials of degree \(n\), including zero. Assume that even just the constant 1 has consecutive-degree uniform approximation:
\[
 \exists h_n\in H_n,\ g_{n+1}\in H_{n+1}:\quad
 \|(h_n+g_{n+1})-1\|_{C(\partial K)}\longrightarrow0
 \quad(n\to\infty\text{ through all integers}).
\tag{1}
\]
In particular (1) is necessary for Króo's full homogeneous approximation property for every continuous function.

**Theorem A (local Gevrey necessity).** Under (1), \(p\) is locally Gevrey of order 3 at every point of
\[
                 U_{\rm far}=\{x\ne0:p(x)<\check p(x)\}.
\]
Precisely, for every compactly contained open ball in this set, after possibly shrinking it, there are constants \(C,A>0\) such that
\[
 \sup_x |\partial^\beta p(x)|
       \le C A^{|\beta|} (|\beta|!)^3
       \quad\text{for every multi-index }\beta .
\tag{2}
\]
In particular an asymmetric body satisfying (1) has substantially higher local regularity than arbitrary \(C^\infty\). We do not claim order 3 is optimal, or that the gauge must be analytic.

**Theorem B (smooth nonsymmetric counterexamples).** For every \(d\ge2\) there are origin-interior nonsymmetric convex bodies of class \(C^\infty_+\) (smooth boundaries and strictly positive principal curvatures everywhere), arbitrarily close to the Euclidean ball even in \(C^\infty\) radial/gauge topology, for which (1) fails. In fact one may approximate any fixed member of the shifted-ellipsoid family \(\{|x|-a x_1\le1\}\), \(0<a<1\), by such counterexamples. More generally, in the space of smooth positively curved nonsymmetric convex bodies containing the origin, counterexamples to (1) form a residual subset in the smooth gauge topology (in particular they are dense). This leaves open the existence of analytic nonsymmetric nonquadratic examples with the approximation property, and does not characterize the possible smooth successes.

The proof upgrades Davis's real polynomial derivative argument by controlling the complex continuation of the neighboring rational approximants on a shrinking but explicit complex polydisk. This provides factorial derivative control of the limiting gauge, sufficient to obstruct a smooth flat bump with a slower-than-Gevrey-3 decay rate.

## 2. The gauge identities and uniform rational approximation

The gauges \(p,\check p\) are positive off the origin, continuous and globally Lipschitz (a convex compact body containing an inner Euclidean ball has a finite sublinear gauge, with \(|p(x)-p(y)|\le\max(p(x-y),p(y-x))\le C|x-y|\)). They are positively homogeneous of degree one, and \(p=1\) on \(\partial K\). Set
\[
                  F_n=(h_n+g_{n+1})|_{\partial K}.
\]
By homogeneity, evaluation at \(x/p(x)\) for \(x\ne0\) gives
\[
        g_{n+1}(x)+p(x)h_n(x)=p(x)^{n+1}F_n(x/p(x)).
\tag{3}
\]
Apply the same identity at \(-x\): \(h_n(-x)=(-1)^n h_n(x)\) and \(g_{n+1}(-x)=(-1)^{n+1}g_{n+1}(x)\), hence
\[
  g_{n+1}(x)-\check p(x)h_n(x)
      =(-1)^{n+1}\check p(x)^{n+1}F_n(-x/\check p(x)).
\tag{4}
\]
Subtracting (4) from (3),
\[
 (p+\check p)h_n
   =p^{n+1}F_n(x/p)+(-1)^n\check p^{n+1}F_n(-x/\check p).
\tag{5}
\]
These are exactly the two-gauge identities of the Davis prior, with both parity signs included.

Fix a point \(x_0\) with \(0<p(x_0)<\check p(x_0)\). Choose a real open ball \(U\ni x_0\) with compact closure in \(U_{\rm far}\), and \(\theta<1\) such that \(p/\check p\le\theta\) on its closure. All gauges are bounded above and bounded away from zero there. By (1), for all sufficiently large \(n\), \(1/2\le F_n\le3/2\) on the full boundary. In (5) the second term then dominates in absolute value, for either parity: the reverse triangle inequality gives
\[
 \left|p^{n+1}F_n(x/p)+(-1)^n\check p^{n+1}F_n(-x/\check p)\right|
 \ge \check p^{n+1}(1/2-3\theta^{n+1}/2).
\]
For all sufficiently large \(n\), the parenthesis is at least \(1/4\); the upper bound is \(3\check p^{n+1}\). Also \(\check p\le p+\check p\le2\check p\). There exist fixed positive \(c_0,C_0\) such that on \(U\), uniformly for all large \(n\),
\[
          c_0\check p(x)^n\le|h_n(x)|\le C_0\check p(x)^n.
\tag{6}
\]
Thus the real rational function \(R_n=-g_{n+1}/h_n\) is well-defined on \(U\). Equation (3), (6), and boundedness of \(p\) give
\[
                       |p(x)-R_n(x)|\le C\theta^n.
\tag{7}
\]
Consequently their differences \(D_n=R_{n+1}-R_n\) satisfy \(|D_n|\le C\theta^n\) on \(U\). Define the real polynomial
\[
 W_n=g_{n+1}h_{n+1}-g_{n+2}h_n,\qquad
 D_n=\frac{W_n}{h_nh_{n+1}}.
\tag{8}
\]
Here \(W_n\) has total degree at most \(2n+2\) (indeed homogeneous of that degree or zero), since both products have that degree. By (6)–(8),
\[
                 |W_n(x)|\le C\theta^n\check p(x)^{2n+1}.
\tag{9}
\]

The only approximation property used in the rest of the proof is the geometric error (7) for consecutive rational functions with denominators satisfying (6). No quantitative rate for the original uniform approximation in (1), other than eventually being within a fixed positive tolerance, is required.

## 3. Interior complex extension of a polynomial on a shrinking real box

We state the elementary estimate used to upgrade real derivatives to Gevrey bounds. Let a polynomial \(P\) in \(d\) variables have total degree at most \(N\ge1\) and \(|P|\le M\) on the real box \(x+[-r,r]^d\), \(r>0\). Then on the complex polydisk
\[
          |z_j-x_j|\le r/N\quad(1\le j\le d)
\]
one has \(|P(z)|\le e^{2d}M\).

To prove it, first use the classical univariate Bernstein–Walsh estimate for the interval \([-1,1]\):
\[
 |Q(\zeta)|\le \|Q\|_{[-1,1]}
               \left|\zeta+\sqrt{\zeta^2-1}\right|^N
\]
off the interval, with the branch whose modulus of the sum is at least 1. On the interval the bound is simply the hypothesis. The elementary bound
\[
 \left|\zeta\pm\sqrt{\zeta^2-1}\right|
 \le|\zeta|+\sqrt{1+|\zeta|^2}
 \le1+2|\zeta|\le e^{2|\zeta|}\qquad(|\zeta|\le1)
\]
holds for either branch (the middle inequality uses \(\sqrt{1+s^2}\le1+s\) for \(s\ge0\)). Hence throughout the complex disk \(|\zeta|\le1/N\), \(|Q(\zeta)|\le e^2 M\). This estimate applies to complex-coefficient polynomials too; it follows either from the standard complex Bernstein–Walsh theorem, or directly under the substitution \(\zeta=(w+w^{-1})/2\): on \(|w|=1\) the absolute value of \(w^{-N}Q((w+w^{-1})/2)\) is at most \(M\), the Laurent polynomial is analytic on \(|w|>1\) and bounded at infinity, so the maximum principle gives the bound for \(|w|\ge1\). Scale the interval by \(r\) and translate by \(x_j\). Apply this estimate successively in each coordinate, holding the others real until they are individually extended. At each step the remaining polynomial's degree in that coordinate is at most \(N\), and the previous estimate is uniform over the remaining real coordinates. This proves the multivariate assertion.

We apply it with a real box centered at any \(x\) in a smaller concentric ball \(U'\) of half the radius of \(U\), with \(r=1/n\) for all sufficiently large \(n\). The box lies in \(U\). Since \(\check p\) is Lipschitz and is bounded away from zero on \(U\),
\[
 \frac{\check p(y)}{\check p(x)}\le1+\frac{C}{n},
       \qquad y\in x+[-1/n,1/n]^d .
\tag{10}
\]
Raising this ratio to any integer \(j\le2n+2\) gives a bounded factor independent of \(n,x\). Thus (6),(9) imply on this box uniform real bounds
\[
 |h_n(y)|\le C\check p(x)^n,\quad
 |h_{n+1}(y)|\le C\check p(x)^{n+1},\quad
 |W_n(y)|\le C\theta^n\check p(x)^{2n+1}.
\tag{11}
\]
Apply the just-proved complex estimate using the larger degree bound \(N=2n+2\) for all three polynomials. Its extension radius \(r/N=1/[n(2n+2)]\) is at least \(1/(4n^2)\) for \(n\ge1\). Consequently the same three bounds (11), with another fixed constant \(C\), hold on the common complex polydisk \(|z_j-x_j|\le r_n=1/(4n^2)\).

## 4. Uniform complex nonvanishing, Cauchy bounds and the Gevrey conclusion

From (6) the real center value of \(h_n\) is at least \(c_0\check p(x)^n\) in modulus. We just obtained \(|h_n|\le C\check p(x)^n\) on the full complex polydisk of radius \(r_n\). On the concentric polydisk of radius \(r_n/2\), the Cauchy formula in any one complex coordinate gives
\[
       |\partial_j h_n(z)|\le 2C\check p(x)^n/r_n.
\]
For a smaller concentric polydisk of radius \(\lambda r_n\), \(\lambda\le1/2\), join \(x\) to \(z\) by the complex straight segment (inside that half-radius polydisk). Integrating the coordinate derivative bound along it,
\[
           |h_n(z)-h_n(x)|
              \le 2d C\lambda\,\check p(x)^n .
\]
Take a fixed \(\lambda>0\) so small that \(2dC\lambda\le c_0/2\), and also \(\lambda\le1/2\). The same construction, uniformly with the same constants increased if necessary, applies to \(h_{n+1}\). We conclude that on the smaller common polydisk
\[
 |h_n(z)|\ge(c_0/2)\check p(x)^n,\qquad
 |h_{n+1}(z)|\ge(c_0/2)\check p(x)^{n+1}.
\tag{12}
\]
Thus neither denominator vanishes, and (8),(11),(12) give a holomorphic extension of \(D_n\) on a polydisk of radius \(\lambda/(4n^2)\) with uniform supremum
\[
                              |D_n(z)|\le C\theta^n .
\tag{13}
\]
For safety apply the multivariate Cauchy formula on the concentric polydisk of half this radius. At its real center \(x\), for any multi-index \(\beta\), writing \(k=|\beta|\) and \(\beta!=\prod_j\beta_j!\), this yields
\[
 |\partial^\beta D_n(x)|
     \le C\theta^n\beta! (C_1 n^2)^k .
\tag{14}
\]
All constants are fixed independently of \(x\in U'\), of \(n\) sufficiently large, and of \(\beta\); \(C_1=8/\lambda\) suffices. The estimate includes derivatives of every order because complex analyticity of the rational difference was verified on the full polydisk.

Let \(N_0\) be one fixed index large enough for all estimates. On \(U'\), the rational function \(R_{N_0}=-g_{N_0+1}/h_{N_0}\) itself has a complex extension on a uniform radius \(r_*>0\) at every real center, with a bounded supremum uniform in the centers. Indeed (12) applies at that fixed index; the numerator polynomial is bounded on the compact union of the corresponding finite-radius complex polydisks, and the denominator bound is uniformly positive since \(\check p\) has a positive minimum. Hence
\[
              |\partial^\beta R_{N_0}(x)|\le C_2 A_2^k\beta!
\tag{15}
\]
by Cauchy on a smaller common radius. Telescoping (8) and (7) gives uniformly on \(U'\)
\[
                  p=R_{N_0}+\sum_{n=N_0}^{\infty}D_n .
\tag{16}
\]
For each fixed derivative order, (14) ensures uniform absolute convergence of the derivative series. Applying the standard uniform derivative convergence theorem on the convex ball (or integrating along coordinate segments on smaller rectangles, inductively) identifies each derivative of \(p\) with the derivative of the sum (16).

It remains to track the constants uniformly in derivative order. Put \(a=-\log\theta>0\). Since \(e^{an/2}\ge (an/2)^{2k}/(2k)!\), for \(n\ge1\)
\[
 \sum_{n\ge1}\theta^n n^{2k}
     \le (2k)!(2/a)^{2k}\sum_{n\ge1} e^{-an/2}
     \le C_3 A_3^k(2k)! .
\tag{17}
\]
Also \(\beta!\le k!\) and \((2k)!\le 4^k(k!)^2\) by the central binomial coefficient bound. Summing (14), adding (15), and absorbing dimension- and neighborhood-dependent constants gives
\[
               \sup_{x\in U'}|\partial^\beta p(x)|
                         \le C_4 A_4^k(k!)^3 .
\tag{18}
\]
This is exactly (2), proving Theorem A. The proof improves the qualitative \(C^\infty\) conclusion of the Davis prior by an explicit derivative factorial order; it uses the same rational approximant identity but the new uniform interior complex extension on radius \(c/n^2\).

## 5. A flat function incompatible with Gevrey order 3

Define the smooth one-sided flat function
\[
 \phi(t)=
 \begin{cases}
   \exp(-t^{-1/3}),&t>0,\\
   0,&t\le0 .
 \end{cases}
\tag{19}
\]
It is \(C^\infty\) on \(\mathbb R\); differentiating on \(t>0\) produces \(\exp(-t^{-1/3})\) times finite sums of powers of \(t^{-1/3}\) and \(t^{-1}\), all tending to zero faster than any positive power of \(t\). Thus each derivative extends continuously by zero, inductively, and \(\phi^{(j)}(0)=0\) for all \(j\).

It is not Gevrey-3 on any neighborhood of zero. Suppose on a fixed interval about zero there were \(C,A>0\) with \(|\phi^{(k)}(t)|\le C A^k(k!)^3\) for all \(k\). Taylor's theorem with all derivatives at zero vanishing gives, for small \(t>0\) and any \(k\ge1\),
\[
              |\phi(t)|\le C A^k(k!)^2 t^k\le C(At k^2)^k .
\]
Choose \(k=\lfloor(4At)^{-1/2}\rfloor\), positive and at least \(c t^{-1/2}\) for sufficiently small \(t\). Then \(At k^2\le1/4\), so
\[
                |\phi(t)|\le C\exp(-c't^{-1/2}).
\tag{20}
\]
But the ratio of its actual value \(\exp(-t^{-1/3})\) to this exponential bound grows to infinity as \(t\downarrow0\). Contradiction. Multiplying by a fixed nonzero scalar does not change this obstruction.

## 6. Smooth convex gauges which violate the necessary regularity

Use orthonormal coordinates \(x=(x_1,\dots,x_d)\) and fix any \(0<a<1\). Start with the smooth asymmetric gauge
\[
                        p_0(x)=|x|-a x_1 .
\tag{21}
\]
This is positive off the origin, positively homogeneous, convex, \(C^\infty\) off zero, and has strictly positive tangent Hessian on the unit sphere: for \(v\perp x\) and \(|x|=1\), \(v^TD^2p_0(x)v=|v|^2\), since the linear term has no Hessian and this is the Euclidean norm Hessian. Its unit boundary is a smooth nonsymmetric ellipsoid: \(|x|=1+a x_1\) implies the quadratic relation \(|x|^2=(1+a x_1)^2\). Conversely that ellipsoid relation has \(1+a x_1>0\), because on the ellipsoid \(1+2a x_1+a^2x_1^2=|x|^2\ge x_1^2\), yielding \(x_1\ge -1/(1+a)\); thus no false sheet is included. This ellipsoid has the positive approximation property by the Davis degree-raising argument.

Choose \(\chi\in C_c^\infty(\mathbb R^{d-1})\) with \(\chi=1\) in a neighborhood of zero. Define a positively homogeneous perturbation off zero by
\[
 B(x)=
 \begin{cases}
   x_1\,\chi(x_2/x_1,\dots,x_d/x_1)\,\phi(x_2/x_1),
      &x_1>0,\\
   0,&x_1\le0 .
 \end{cases}
\tag{22}
\]
Set \(B(0)=0\). Its support on the unit sphere lies in a fixed cone bounded away from \(x_1=0\), because the ratios belong to the compact support of \(\chi\); thus \(B\) is smooth across the apparent chart boundary away from the origin. It is \(C^\infty\) on \(\mathbb R^d\setminus\{0\}\) and positively homogeneous of degree one.

For sufficiently small \(\eta>0\), put
\[
                 p_\eta(x)=p_0(x)+\eta B(x).
\tag{23}
\]
We verify this is the gauge of a \(C^\infty_+\) convex body. On the unit sphere \(p_0\ge1-a>0\); \(B\) is bounded, so \(p_\eta>0\) there and hence everywhere off zero when \(\eta\) is small. The tangent Hessian of \(B\) is bounded in norm on the sphere, so by choosing \(\eta\) smaller we ensure
\(v^TD^2p_\eta(x)v\ge|v|^2/2\) there for \(v\perp x\). Homogeneity gives \(D^2p_\eta(x)x=0\) by differentiating Euler's identity, so the full Hessian is positive semidefinite (with exactly radial kernel) off zero by homogeneity and the tangent inequality. On any affine line not meeting zero this gives convexity by the one-variable second derivative. On a line through zero, the homogeneous function is piecewise linear in signed distance, with left slope \(-p_\eta(-v)<0\) and right slope \(p_\eta(v)>0\) for a unit ray direction \(v\). It is therefore convex on that line as well. These line restrictions prove global convexity. 

The set \(K_\eta=\{x:p_\eta(x)\le1\}\) is consequently convex, compact with nonempty interior, since the positive continuous gauge is bounded above and below by positive multiples of \(|x|\). It has gauge exactly \(p_\eta\) by positive homogeneity. Its boundary is regular since \(x\cdot\nabla p_\eta(x)=p_\eta(x)=1\) there rules out a zero gradient. The second fundamental form with the outward normal is the tangent Hessian of \(p_\eta\) divided by the gradient norm. A nonzero tangent vector to this boundary cannot be radial because the radial vector has nonzero gradient scalar product 1; the positive semidefinite Hessian has only radial kernel, hence the restricted form is positive definite. So \(K_\eta\) is \(C^\infty_+\).

At \(x=e_1\) the bump is zero by (19); at \(-e_1\) it is zero by the support convention. Thus
\[
               p_\eta(e_1)=1-a<1+a=\check p_\eta(e_1).
\tag{24}
\]
In particular \(K_\eta\) is nonsymmetric and \(e_1\) lies in its open far-gauge set. If (1) held, Theorem A would imply that \(p_\eta\) is Gevrey-3 on an open ball about \(e_1\), and therefore the one-dimensional restriction \(t\mapsto p_\eta(e_1+t e_2)\) would have Gevrey-3 derivative bounds on an interval about zero. But in that interval the cutoff in (22) equals one, and
\[
                   p_\eta(e_1+t e_2)=\sqrt{1+t^2}-a+\eta\phi(t).
\tag{25}
\]
The first two terms form a real analytic function near zero, so their derivatives have bounds \(C A^k k!\) on a smaller interval (use complex Cauchy estimates on a fixed disk avoiding the square-root branch points). Subtracting an analytic function from a Gevrey-3 function preserves the derivative bound of order 3 (increase \(C,A\)). Dividing by \(\eta\ne0\) would make \(\phi\) Gevrey-3 near zero, contradicting (20). Thus the constant 1 already fails (1) on the smooth positively curved nonsymmetric body \(K_\eta\).

For fixed \(a\in(0,1)\), as \(\eta\downarrow0\) the gauges converge to \(p_0\) in \(C^\infty\) on the sphere, because every derivative of the fixed smooth bump is multiplied by \(\eta\). Their radial functions \(1/p_\eta(u)\) converge likewise since \(p_0\) is bounded away from zero. This yields counterexamples arbitrarily smoothly close to each of the indicated shifted ellipsoids. Taking both \(a,\eta\downarrow0\) yields counterexamples arbitrarily smoothly close to the round unit ball while retaining \(a>0,\eta>0\) and the necessary strict convexity. To see convergence in the Fréchet \(C^\infty\) topology, fix any finite derivative order and use the fixed smooth perturbation and linear term; the parameters vanish scalarwise. This proves the first two assertions of Theorem B.

## 7. Dense smooth counterexamples among nonsymmetric bodies

Let \(K\) be any origin-interior nonsymmetric \(C^\infty_+\) convex body, with smooth positive gauge \(p\) off zero. The gauge has positive tangent Hessian on the sphere: it follows from the level-set curvature formula and homogeneity that the Hessian is positive semidefinite with exactly radial kernel, since the boundary tangent hyperplane carries a positive definite restriction and the radial vector supplies an independent kernel direction. Suppose first that \(K\) satisfies (1). Then by Theorem A, \(p\) is Gevrey-3 near each point with \(p<\check p\). Such a point exists because \(p\ne\check p\) for a nonsymmetric body, and interchanging a point with its negative reverses the strict inequality. Choose a unit vector \(v\) with \(p(v)<\check p(v)\), and any perpendicular unit direction \(w\). After an orthogonal coordinate change taking \(v,w\) to \(e_1,e_2\), make the localized homogeneous perturbation (22), supported near \(v\), not near \(-v\). The perturbed gauge \(p+\eta B\) with \(0<\eta\) sufficiently small remains positive and \(C^\infty_+\) by the same compact tangent-Hessian argument used in Section 6, and preserves the strict asymmetry at \(v\) because \(B(v)=B(-v)=0\). If the perturbed body satisfied (1), its gauge as well as the original gauge would be Gevrey-3 on a common smaller interval along \(v+tw\), by Theorem A and the strict inequalities. Subtracting those two restrictions gives \(\eta\phi(t)\) Gevrey-3, impossible. Thus every successful nonsymmetric positively curved smooth body has arbitrarily nearby nonsymmetric positively curved smooth bodies that fail (1). A body already failing (1) belongs itself to the failure set. This proves density of failure in the specified smooth topology.

In fact the failure set is residual. Let \(\mathcal G\) be the space of smooth positively homogeneous convex gauges of origin-interior nonsymmetric \(C^\infty_+\) bodies, with the topology of \(C^\infty\) restrictions to the unit sphere. This space is an open subset of the Fréchet space \(C^\infty(\mathbb S^{d-1})\) under the homogeneous extension: positivity and positive tangent Hessian are open conditions by strict uniform bounds on the compact sphere and the \(C^2\) seminorm, and nonsymmetry is open because origin symmetry specifies a closed linear subspace. The homogeneous convexity and curvature equivalence was verified in Section 6. In particular \(\mathcal G\) is a Baire space.

Consider the countable family of closed Euclidean balls \(B\) of positive rational radii and rational centers with \(0\notin B\). For positive integers \(C,A\), let
\[
 \mathcal G_{B,C,A}=\{p\in\mathcal G:
       \sup_{x\in B}|\partial^\beta p(x)|\le C A^{|\beta|}(|\beta|!)^3
       \text{ for all }\beta\}.
\tag{26}
\]
Each such set is relatively closed: \(C^\infty\) convergence on the sphere implies convergence of the homogeneous extensions with every derivative uniformly on compact subsets of \(\mathbb R^d\setminus\{0\}\), by smooth polar coordinates and the chain rule. The displayed conditions are a countable intersection of closed inequalities. Each has empty interior. Indeed, for a member \(p\) and any interior point \(x\) of \(B\), put \(v=x/|x|\) and pick a perpendicular unit direction \(w\). Use the homogeneous perturbation (22) in orthogonal coordinates \(v,w\) with arbitrarily small amplitude, preserving positivity, strict tangent Hessian and nonsymmetry as before. On the line \(x+t w\) in the interior of \(B\) the bump is a positive constant multiple of \(\phi(t/|x|)\) near zero, hence is not Gevrey-3 by the same flat-decay argument after this fixed scalar change of variable. The original \(p\) has the Gevrey-3 bound on that ball by assumption, so the perturbed gauge cannot be Gevrey-3 on its interior (otherwise their difference would be), and in particular leaves (26). It can be made arbitrarily close to \(p\) in any specified \(C^\infty\) neighborhood by taking the amplitude small. Thus all the relatively closed sets (26) are nowhere dense.

Every successful nonsymmetric \(p\) satisfying (1) has a nonempty open far set and a local Gevrey-3 bound there by Theorem A, so lies in at least one of the sets (26), taking a rational ball compactly contained in the local neighborhood and larger integer constants. The success set is contained in a countable union of nowhere dense sets, hence is meagre in \(\mathcal G\). Its complement, the failure set, is residual. This is a topological genericity statement in the smooth strictly positive-curvature class only, not in a space of analytic gauges or arbitrary Hausdorff-convex bodies.

## 8. Priority, exact dependencies and boundaries

The antecedent of Davis–Claude (December 27, 2026) already proved the nonsymmetric polytope obstruction, shifted-ball and ellipsoid positive examples (unless the origin lies on their boundary), and local \(C^\infty\) necessity on the far side, directly inspected. Its proof supplies (3)–(9) and a real Markov argument with unspecified constants at each fixed derivative order. We do not present those as new. Our new step is the explicit complex polydisk bound for the ratio **differences** (12)–(14), yielding controlled factorial rates and the Gevrey-3 necessity (18). That is sufficient for a \(C^\infty_+\) asymmetric counterexample (23), which the previous theorem's qualitative smoothness could not preclude. We do not assert that the original approximation property implies analyticity or any optimal Gevrey order; the estimate derived here is deliberately conservative. We use consecutive approximants for all sufficiently large integer degrees as in the original Króo property, not arbitrary lacunary subsequences. The standard Bernstein–Walsh estimate was proved directly in Section 3 to avoid a new analytic dependence. Source-current/raw and own prior checks and independent cold audits pending.


## Final independent verification receipt (Jan 1, 2027)
Root, prior, comb and discovery independently cold reconstructed the core; root, prior and discovery independently reconstructed the residual delta. All report HARD. Fresh live WRS 14,045 / AIRR 5,298 broad Kroó/homogeneous polynomial/Gevrey aliases yielded zero. Root fresh canonical 72cb5ab4 path screen no matching result. Direct Davis Dec 27 prior establishes only C-infinity necessity on the far side and explicitly leaves smooth nonsymmetric nonellipsoids unresolved; this note claims the stronger Gevrey obstruction, examples and residual failure only.

