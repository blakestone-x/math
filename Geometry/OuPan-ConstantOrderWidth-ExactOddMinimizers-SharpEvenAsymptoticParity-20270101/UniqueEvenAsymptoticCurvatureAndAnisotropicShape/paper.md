# Constant even-order width: rigidity of the sharp anisotropic limiting shape

## Abstract

The sharp large-even-order area law in the companion paper has a unique limiting curvature profile. Every asymptotically minimizing body, rotated to its long-axis frame, has two normal-angle curvature densities which, after rescaling the angles by \(t=2\pi/k\), converge in first-moment weighted \(L^1\) to the middle half of a unit interval and the two outer quarters, in either order. In the corresponding physical coordinates, horizontal scaling by \(t^{-2}\) and vertical scaling by \(t^{-1}\) gives a unique compact convex limiting body, up to a half-turn and translation. Its two sides are parabolas with a middle corner on one side; its area is the exact minimum coefficient \(7/192\). The proof adds equality analysis to the escaped-moment variational bound, rather than assuming uniform integrability of the angular profiles.

## 1. Setup and theorem

Let \(k\) run through even integers tending to infinity, \(t=2\pi/k\), and \(K_t\) be planar bodies satisfying
\[
 \sum_{j=0}^{k-1}h_{K_t}(\theta+jt)=1 .
\]
The companion proves that the exact asymptotic minimum is \(A(K_t)\sim 7t^3/192\), and constructs a three-arc trial family attaining that leading order. We analyze any sequence satisfying
\[
                 A(K_t)/t^3\longrightarrow7/192. \tag{1}
\]
No finite-even-order exact optimizer assumption is required.

Write \(\rho_t(\theta)d\theta\) for its curvature measure, with \(0\le\rho_t\le1\), \(\int\rho_t=t\), and \(\rho_t(\theta)+\rho_t(\theta+\pi)\le1\). Rotate coordinates so some diameter direction of \(K_t\) is vertical. Let \(I=(-\pi/2,\pi/2)\), and set \(f_t^a(\theta)=\rho_t(\theta)\), \(g_t^a(\theta)=\rho_t(\theta+\pi)\) on \(I\), zero off \(I\). Both resultant vectors \(\int_I e^{i\theta} f_t^a(\theta)d\theta\), \(\int_I e^{i\theta}g_t^a(\theta)d\theta\) coincide by closure. For small \(t\) they are nonzero; denote their common argument near zero by \(\theta_t\). Define the rescaled angular densities
\[
 f_t(u)=f_t^a(\theta_t+tu),\quad
 g_t(u)=g_t^a(\theta_t+tu),\qquad u\in\mathbb R.
 \tag{2}
\]
In these definitions a density is zero if its argument is outside \(I\).

Set
\[
 f_*(u)=\mathbf1_{[-1/4,1/4]}(u),\qquad
 g_*(u)=\mathbf1_{[-1/2,-1/4]\cup[1/4,1/2]}(u).
 \tag{3}
\]

**Theorem.** Up to interchanging the two halves, as \(t\to0\) along the sequence (1),
\[
 \int_{\mathbb R}(1+|u|)
       \bigl(|f_t(u)-f_*(u)|+|g_t(u)-g_*(u)|\bigr)du\longrightarrow0.
 \tag{4}
\]
Precisely, the minimum of the two displayed distances corresponding to the two possible orders tends to zero; no fixed choice of ordering along a general sequence is required.

Rotate the physical coordinates through \(-\theta_t\), translate the boundary point with old normal angle \(-\pi/2\) to the origin, and then apply the anisotropic dilation \((x,y)\mapsto(t^{-2}x,t^{-1}y)\). With the ordering in (4), the resulting compact bodies converge in Hausdorff distance to the body \(K_*\) bounded by
\[
 0\le y\le1/2,\qquad
 \frac{\max(y,\,1/2-y)^2-1/4}{2}
      \ \le x\le\ \frac{1/16-(y-1/4)^2}{2}.
 \tag{5}
\]
In the other ordering the limit is the half-turn of this body about \((0,1/4)\). Thus modulo that choice the limiting shape is unique. The left graph in (5) has a corner at \(y=1/4\), while the right graph is a single parabolic arc. This is an anisotropic limit, not a claim about Euclidean Hausdorff distance after arbitrary rotations or exact finite-\(k\) minimizers.

## 2. Equality in the two-density penalty inequality

We first prove the exact equality statement needed from the companion's real-line lemma. For nonnegative densities \(f,g\) of masses \(m=1/2\) satisfying \(f+g\le1\) almost everywhere and finite first absolute moments, let
\[
 U_f(x)=\int|x-y|f(y)dy,\quad B_f=\int x f(x)dx,\quad
 {\cal G}(f)=\int U_f f
\]
(and likewise \(g\)). The companion proves
\[
   {\cal F}(f,g):={\cal G}(f)+{\cal G}(g)+2m(|B_f|+|B_g|)
      \ge7/48. \tag{6}
\]

**Equality lemma.** Equality holds in (6) exactly for the two orders of the pair \((f_*,g_*)\).

We prove first that equality forces both first moments zero. Suppose \(B_f>0\). The adjusted potential
\[
 W_f(x)=U_f(x)+m x
       =B_f+2\int_{y<x}(x-y)f(y)dy
\]
is nondecreasing and tends to \(B_f\) as \(x\to-\infty\). The latter follows by domination by the tail first absolute moment. It is strictly larger than \(B_f\) on a set of positive \(f\)-mass: for any \(x\) with positive \(f\)-mass lying to its left, the integral is strictly positive, and such \(x\) form a set of positive \(f\)-mass because \(f\) is a nonzero density. Thus there exist a bounded measurable set \(E\) of positive \(f\)-mass and a number \(d>0\) such that \(W_f(x)>B_f+2d\) on \(E\). Far enough to the left we instead have \(W_f(x)<B_f+d\). Since \(f+g\) has finite mass, there is a bounded measurable set in that left region where the spare capacity \(1-f-g\) has a positive integral. Choose nonnegative densities \(\psi\le f\mathbf1_E\) and \(\chi\le1-f-g\) supported on that left set, respectively, with the same strictly positive mass (scale down either as necessary).

The perturbation \(f_s=f+s(\chi-\psi)\) for \(0<s<1\) preserves nonnegativity, the joint cap and the mass, and has finite first moment. Its moment remains positive for all sufficiently small \(s\) because the initial moment was positive. The right derivative of the functional (6) at \(s=0\) is
\[
        2\int W_f(x)(\chi(x)-\psi(x))dx<0.
\]
Here the Gini derivative follows by expanding the quadratic form in the bounded-support perturbation, and the derivative of the moment penalty is linear while the moment remains positive. The strict inequality follows from the separated potential bounds and equal masses. This contradicts equality in the already-proved universal inequality (6), which makes the pair a global minimizer. If \(B_f<0\), reflect the line and apply the same argument. The identical proof applies to \(g\). Thus
\[
                   B_f=B_g=0. \tag{7}
\]

Next we show that an equality pair is compactly supported, without presuming compactness of a minimizing family. Fix an arbitrarily large \(R\). Hold both densities unchanged outside \([-R,R]\), and vary them inside, requiring each truncated mass and its truncated first moment to remain fixed. These moment constraints keep (7) unchanged, so an equality pair is a global minimum of the two Gini energies under these variations. Their first variations again give a linear minimization problem with the GLOBAL convex potentials \(U_f,U_g\) restricted to \([-R,R]\).

The four prescribed truncated moment values lie in the interior of the moment set for large \(R\). Indeed if a truncated mass is \(m_R>0\) and a truncated first moment is \(B_R\), the affine density
\[
          \frac{m_R}{2R}+\frac{3B_R}{2R^3}x\quad(-R\le x\le R)
\]
has exactly those moments. For large \(R\), \(m_R\to1/2\) and \(B_R\to0\), so it is strictly positive and each such affine density is uniformly \(O(1/R)\). Their sum is strictly below one. Small separate affine perturbations then vary each pair of moments in an open neighborhood while retaining positivity and capacity slack. As in the companion's compact moment problem (linear cost and four finite moment values form a compact convex image), supporting subgradients of the finite convex optimal value function at this interior vector yield affine adjustments \(\ell_f,\ell_g\) to the global potentials. The minimizing truncated pair obeys the pointwise simplex cost rule for \(U_f+\ell_f,U_g+\ell_g\).

Each adjusted potential is convex and has distributional second derivative twice its corresponding density inside the interval. As in the companion, its own positive density cannot occupy its zero set except on a null set, because any zero intervals have second derivative zero and the remaining zero-set points form a finite set. Positive density thus occurs only in its open negative interval. For sufficiently large \(R\), both truncated densities have mass on either side of zero, since both full moments are zero, the masses positive, and they have no atoms. Therefore each of the two negative intervals (intersected with \([-R,R]\)) contains zero in its interior, and their union is an interval containing zero. The pointwise minimization rule forces \(f+g=1\) almost everywhere on that union and \(f+g=0\) elsewhere within \([-R,R]\). Its length is the truncated combined mass and hence at most one. It lies inside \([-1,1]\). Since this conclusion holds for arbitrarily large \(R\), the full densities are zero almost everywhere outside \([-1,1]\).

We can now apply the exact compact-interval proof in the companion (or the same argument with \(R>1\)). The combined occupied interval has length one, with \(f+g=1\) there. By (7) its center is zero, so it is \([-1/2,1/2]\). Translate the interval temporarily to \([0,1]\), and let \(D=F-G\) be the difference of the cumulative masses there. Recall its identities: \(|D'|\le1\), \(D(0)=D(1)=0\), \(\int_0^1 D=0\), and
\[
           {\cal G}(f)+{\cal G}(g)=1/6-\int_0^1D^2.
\]
The proof of the sharp bridge bound gives, with \(A=\int D_+=\int D_-\), the estimates
\[
 \int D^2\le(4/3)A^{3/2}\le1/48,\qquad
 4\sqrt A\le |\{D>0\}|+|\{D<0\}|\le1.
\]
Equality in (6) and (7) requires equality in both bounds, so \(A=1/16\), and the two positive lengths are exactly \(1/2\). On each sign's open positivity set, the 1-Lipschitz triangular bound on the components gave \(\int D_\pm\le\sum_j l_j^2/4\le (\sum_jl_j)^2/4\), where \(l_j\) are its component lengths. Equality requires exactly one component of positive length for each sign (otherwise the second inequality is strict) and equality with the full triangular distance-to-endpoints envelope on that component. By continuity these identities hold everywhere, and the two sign components, each of length \(1/2\), fill the interval up to their endpoints. Thus \(D\) has exactly two triangular excursions, of opposite signs and height \(1/4\). Since \(F+G=x\), their slopes give one density one on the middle half and the other one on the outside quarters, or the reverse. Undoing the translation proves precisely (3). These pairs indeed attain equality by the companion's bridge computation and have zero moments. This proves the equality lemma.

## 3. Equality forces weighted convergence of the angular densities

The proof of the companion's lower bound applies to any sequence (1), not just exact minimizers. We recall all relevant quantitative facts. Divide physical lengths by \(t\); the normalized bodies have perimeter one and area tending to zero. With the prescribed vertical diameter orientation and after translation they have only vertical segment limits of length \(1/2\). This follows by compactness of bounded-diameter convex bodies and continuity of area and generalized perimeter; orientation follows since the diameter endpoints are vertical and their limiting distance is the diameter of the limit. Their first area measures divided by \(t\) converge to equal atoms at horizontal opposing normals, by the support distribution formula \(h+h''\). Hence the two half-density masses divided by \(t\) tend to \(m=1/2\), and the argument \(\theta_t\to0\). The angular localization estimate from the companion gives
\[
  \int |u|f_t(u)du,\ \int |u|g_t(u)du\le C,\qquad
  \int\sin(tu)f_t(u)du=\int\sin(tu)g_t(u)du=0,
 \tag{8}
\]
with \(C\) uniform along the sequence. Its derivation uses the \(O(t^3)\) area and the positive area sine kernel within each half period. In particular the measures in (2) are tight. Pass along any subsequence to a further weakly convergent pair \((f_t,g_t)\to(f,g)\), which has masses \(m,m\), density sum at most one, and finite first absolute moments.

The exact area formula and the escaped-moment lower limit from the companion are
\[
 \frac{A(K_t)}{t^3}=\frac14\sum_{h_t=f_t,g_t}\iint
       \frac{\sin(t|u-v|)}t h_t(u)h_t(v)\,du\,dv,
 \tag{9}
\]
\[
 \liminf_{t\to0}\iint \frac{\sin(t|u-v|)}t h_t(u)h_t(v)\,du\,dv
       \ \ge {\cal G}(h)+2m|B_h| .
 \tag{10}
\]
All kernels in (9) are nonnegative on the supported pairs. Equations (1), (6), and (9)–(10) give
\[
 7/48\ \ge {\cal F}(f,g)\ \ge 7/48 .
\]
The equality lemma therefore identifies the weak limit as one of the two orders of (3), with no escaped signed moment.

Weak convergence to these indicator densities actually implies ordinary \(L^1\) convergence. For example \(0\le f_t\le1\), the mass of \(f_t\) on the indicator interval of \(f\) tends to the interval's length, since its boundary has limit-measure zero; its total mass also tends to \(m\). Thus \(\int|f_t-f|\to0\), and likewise for \(g\).

We now exclude escape of absolute moments, which was not automatic from (8). Fix any \(R>1/2\). The two bulk double integrals over \([-R,R]^2\) in (9) converge to \({\cal G}(f)+{\cal G}(g)=7/48\), since the kernel converges uniformly on this fixed square and the limit densities are supported inside it. The sum of the full integrals also tends to \(7/48\) by (1). Nonnegativity therefore implies every bulk-tail cross integral tends to zero separately for each half. For \(|u|\le R,|v|>R\), the same sine subtraction inequality used to prove (10) gives
\[
 \frac{\sin(t|u-v|)}t\ge
        \cos(tR)\frac{|\sin(tv)|}t-|u|
\]
on the supported pairs. Integrating over these cross pairs against \(h_t(u)h_t(v)\), the left side tends to zero. On the right, the bulk mass tends to \(m>0\), \(\cos(tR)\to1\), and the subtracted term is at most \(C\int_{|v|>R}h_t(v)dv\to0\), by (8) and weak convergence. Consequently
\[
       \int_{|v|>R}\frac{|\sin(tv)|}t h_t(v)dv\longrightarrow0 .
 \tag{11}
\]
The supported angles satisfy \(|tv|\le\pi/2+|\theta_t|\le3\pi/4\) for all small \(t\), so \(|\sin(tv)|\ge c t|v|\) with universal \(c>0\). Therefore (11) implies
\[
        \int_{|v|>R}|v| h_t(v)dv\longrightarrow0
                     \qquad(R>1/2).
\]
Together with ordinary \(L^1\) convergence on the fixed interval this gives the first-moment weighted \(L^1\) convergence to the limiting pair, ordered accordingly. Finally every subsequence has a further subsequence with one of these two limits. It follows that the minimum distance to the two orders tends to zero along the full sequence, proving (4).

## 4. Recovering the unique anisotropic shape

Use the rotation and translation in the theorem. The derivative of the physical boundary in the positive half normal parameter is \(\rho_t(\theta)(-\sin(\theta-\theta_t),\cos(\theta-\theta_t))\) in the rotated frame; the normal change \(u=(\theta-\theta_t)/t\) contributes a factor \(t\). After anisotropic scaling, the first half of the boundary is therefore the image of
\[
 X_{+,t}(u)=-\int_{-\infty}^u\frac{\sin(ts)}t f_t(s)ds,\qquad
 Y_{+,t}(u)=\int_{-\infty}^u\cos(ts) f_t(s)ds .
 \tag{12}
\]
The formulas with integration over the real line are valid because the densities are zero outside the actual half interval. At the end of the positive half the horizontal displacement is zero exactly by (8), and the vertical displacement is \(H_t=\int\cos(ts)f_t(s)ds\to m=1/2\). The negative half advances with the opposite tangent orientation:
\[
 X_{-,t}(u)=\int_{-\infty}^u\frac{\sin(ts)}t g_t(s)ds,\qquad
 Y_{-,t}(u)=H_t-\int_{-\infty}^u\cos(ts)g_t(s)ds .
 \tag{13}
\]
The two end values agree at the common endpoints by the exact closure identities, also in the rotated coordinates.

Along the ordered convergence in (4), both parametrizations converge uniformly for \(u\in\mathbb R\) to
\[
 X_+(u)=-\int_{-\infty}^u s f_*(s)ds,\quad
 Y_+(u)=\int_{-\infty}^u f_*(s)ds,\qquad
 X_-(u)=\int_{-\infty}^u s g_*(s)ds,\quad
 Y_-(u)=1/2-\int_{-\infty}^u g_*(s)ds .
 \tag{14}
\]
For the horizontal integrals use \(|\sin(ts)/t|\le|s|\), the weighted \(L^1\) convergence, and dominated convergence against the compactly supported limit. For the vertical integrals use \(|\cos(ts)|\le1\) and ordinary \(L^1\) convergence. Indefinite integrals converge uniformly because the differences of their integrands converge in \(L^1\). The boundary curves thus converge in Hausdorff distance (use the same parameter in both directions, including the constant endpoints), and so do their convex hulls, which are the convex bodies. Swapping the two densities in (14) interchanges the sides with the stated half-turn.

The formulas in (14) give exactly (5). On the positive half, for \(u\in[-1/4,1/4]\), \(y=u+1/4\) and \(x=(1/16-u^2)/2\). On the negative half, the first nonconstant parameter interval is \([-1/2,-1/4]\), with \(y=-u\) and \(x=(u^2-1/4)/2\); the middle interval is constant at the corner; on the last interval \([1/4,1/2]\), one has \(y=1/2-u\) and \(x=(u^2-1/4)/2\). Thus both boundary graphs have the claimed parabolic form. Its area equals \(7/192\), either by continuity of area under Hausdorff convergence and the determinant \(t^{-3}\) of the dilation, or by directly integrating the difference of the two graphs in (5).

## 5. Scope and references

The source question is Ke Ou and Shengliang Pan, *Some remarks about closed convex curves*, Pacific J. Math. **248** (2010), 393–401, p. 399, https://msp.org/pjm/2010/248-2/pjm-v248-n2-p08-s.pdf . The companion paper, Blake Stone, *Minimum area of constant-order-width curves: exact odd-order minimizers and a sharp even-order asymptotic*, https://github.com/blakestone-x/math/blob/623a05894f3b9471a8ecf7f413426e1aec8396de/Geometry/OuPan-ConstantOrderWidth-ExactOddMinimizers-SharpEvenAsymptoticParity-20270101/paper.md , supplies the exact odd-order solution, the sharp even limiting area and trial family, and the basic escaped-moment inequality. The present proof adds the equality classification of its penalty variational problem, the exclusion of absolute moment escape for sharp sequences, and the unique anisotropic curvature and physical-body limits. The statement concerns only asymptotic optimizers at large even orders; no exact finite-even minimum or uniqueness is claimed.

The classical weak continuity of planar surface area measures is equivalently the support distribution identity \(h+h''\) with uniform support convergence; the compactness and area/perimeter continuity used in normalizing the shape are standard convex geometry. No quantitative rate of convergence is asserted.
