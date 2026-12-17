# Generic uniqueness and the coexistence curve of small surface double bubbles

## Abstract

On an open dense set of smooth metrics on each closed connected surface, every fixed unequal ratio has a unique minimizing double bubble for all sufficiently small total areas. Yet if the ratio varies, a curve with two distinct minimizers can persist to zero area. We give a test on two third derivatives of scalar curvature distinguishing the single-curve and no-curve regimes on compact ranges away from a vanishing chamber. The coexistence curve generically moves at nonzero speed in total area. We also identify a square-root bifurcation at equal shares and construct metrics displaying both sides of that bifurcation. The argument uses an exact finite-dimensional reduction, the sharp range of a Euclidean third-moment quotient, and triangular control by conformal jets.

## 1. Problem and results

Let \(M\) be a smooth closed connected surface with metric \(g\). Write \(I_g(V,p)\) for the minimum length of a finite-perimeter partition with chamber areas \((1-p)V,pV\) and the remaining exterior. All three interfaces have unit tension and are counted once. We keep the labels, count up to null sets, and do not quotient by isometries. Take \(V=r^2>0\) small, \(0<p\le1/2\). Interchanging labels handles \(p>1/2\). Our uniform assertions concern each closed share interval \([\delta,1/2]\) with \(0<\delta<1/2\) separately.

Suppose the scalar curvature \(S\) has a unique maximum \(o\), and \(-\nabla^2S(o)\) has eigenvalues \(0<h_1<h_2\). Let \(X,Z\) be corresponding orthonormal eigenvectors and put
\[
 a=(\nabla^3 S)_o[X,X,X],\qquad b=(\nabla^3 S)_o[X,Z,Z].
\]
When \(a\ne0\), \(\chi=3b/a\) is independent of the signs of the eigenvectors. Define
\[
 R_*=\frac{134400\pi^2+751680\sqrt3\,\pi+1712421}
            {89600\pi^2+108000\sqrt3\,\pi+69984}
      \in(4.623357647,4.623357648).
\]
As in [Q], \(\mathcal R\) denotes the strictly increasing third-moment quotient on \(0<p<1/2\) with range \((3,R_*)\).

**Theorem 1 (generic phase diagram).** In the smooth topology there is an open dense class of metrics on \(M\), open and dense also relative to each conformal class, satisfying the maximum hypotheses and
\[
                        a\ne0,\qquad \chi\notin\{3,R_*\}.
\]
For these metrics the following conclusions hold.

* Every fixed unequal positive ratio gives exactly one minimizing partition for all sufficiently small total areas. At equal areas there is one unlabeled minimizer, or two with labels.
* If \(\chi\notin[3,R_*]\), there is only one minimizer throughout \(\delta\le p<1/2\) for all sufficiently small \(V\).
* If \(3<\chi<R_*\), there is a smooth curve \(p=P(V)\) with
  \[
           P(0)=p_0=\mathcal R^{-1}(\chi),\qquad P'(0)\ne0 .
  \]
  For sufficiently small \(V>0\), throughout \(\delta\le p<1/2\) there are exactly two minimizing partitions on that curve when present and exactly one elsewhere. The curve separates opposite axial signs, defined in §2. The minimum as a function of \(p\) has a genuine corner there. The two partitions are not related by any ambient isometry.

The threshold on \(V\) may depend on \(\delta\). There is **no assertion** excluding additional behavior as \(p\to0\) simultaneously with \(V\). Smoothness at \(V=0\) here and below means smoothness up to the endpoint.

For the geometric test, as distinct from the generic assertion, the zero or one curve count holds whenever the maximum hypotheses and the displayed exclusions on \(a,\chi\) hold. Only nonzero speed and the resulting uniqueness at the fixed share \(p_0\) require the further generic test in §4.

**Theorem 2 (the upper endpoint).** Suppose \(a\ne0,\ \chi=R_*\). Under a nonvanishing next-order test given in §5 there are two possibilities near equal areas. Either no unequal share is a coexistence point, or there is exactly one unequal coexistence curve on the smaller-share side and it satisfies
   \[
                        1/2-P(V)=c\sqrt V+O(V^{3/2}),\qquad c>0 .
   \]
   Both possibilities occur in every conformal class. The same one-versus-two count as in Theorem 1 holds on the unequal side; every fixed unequal ratio is eventually unique in either case.

Theorem 2 retains the maximum hypotheses. Neither theorem asserts a classification when the relevant leading tests all vanish.

## 2. Reduction to an odd energy difference

We recall the geometry and justify the needed parameter dependence. Let \(B=B(p)\) be the standard Euclidean double bubble with areas \(1-p,p\), normalized as in [R] with vertices \(0,L_0e_1\) and unit vector \(e_2\) directed from the first outer center toward the second. Write \(c_i,R_i\) for these centers and radii,
\[
 f_p(y)=\min\left(0,\frac{|y-c_1|^2-R_1^2}{2R_1},
                    \frac{|y-c_2|^2-R_2^2}{2R_2}\right),
 \qquad \beta=-\tfrac12\int f_p\,dy>0 .
\]
Expectation uses the probability density \(-f_p/(2\beta)\), and
\[
 Y=\mathbb E y,\qquad x=(y-Y)\cdot e_2,\quad z=(y-Y)\cdot e_1,\quad
 T_{2m}(p)=\mathbb E[x z^{2m}]\quad(m\ge1).
\]
For \(p<1/2\), [Q] gives \(T_2<0\) and
\(\mathcal R(p)=-\mathbb E[x^3]/T_2(p)\).

Use both orientations of orthonormal frames. Let \(\widehat F(b',U,p,r)\) denote the smooth normalized length of [S, (13)], with base point denoted by \(b'\) to distinguish it from the cubic component \(b\). The starting vertex frame \((y_0,L)\) of [R] is recentered by \(b'=\exp_{y_0}(rLY)\) and parallel transport of \(L\) to \(U\). This is a smooth change of variables, inverted by reversing \(r\).

For \(\sigma,\tau\in\{+1,-1\}\), let \(F_{\sigma,\tau}(p,r)\) be the critical branch value near
\[
                  b'=o,\qquad Ue_2=\sigma X,\quad Ue_1=\tau Z.
\]
The critical branches are the unique local solutions in [S, (14)] of
\[
         r^{-2}\partial_{b'}\widehat F=0,\qquad
         r^{-4}\partial_\theta\widehat F=0,                       \tag{1}
\]
in a local frame trivialization with angle \(\theta\). They have \(b'=o+O(r^2)\) in coordinates and frame drift \(O(r)\). The divided system extends smoothly with invertible Jacobian at \(r=0\): its diagonal blocks are \(-\beta\partial^2 S(o)\) and \(\beta(\lambda_\parallel-\lambda_\perp)(h_2-h_1)>0\), with zero upper-right block. Here \(\lambda_\parallel,\lambda_\perp\) are the axial and transverse variances in [S].

These statements and the exact reduction are uniform on compact intervals of \(0<p<1\), including across \(1/2\). Indeed the Euclidean arcs, pressures, moments and normalizations vary smoothly by the score description and positive derivative of area share in [Q, §2]. In the proof of [R, §§2–3], any putative exceptional sequence \(r_j\downarrow0,\ p_j\to p_*\in(0,1)\) has the same uniform localization and length limit by [L, Theorems A–B]. The limiting standard figure has both areas positive. The pressure-control fields are chosen on its two nondegenerate outer arcs; their area Jacobian stays invertible by convergence. The density and vertex-exclusion argument applies without change, giving convergence of the three arcs to that figure and thus to the moving reference as well. The two shooting Jacobians of [R, §4] are invertible at the limit, so the implicit function theorem with parameter \(p\) gives the smooth family including these minimizers. The weak and strict selections of [S, §§4–5] then use a smooth Taylor expansion with parameter \(p\), and all their limiting-frame and local-root arguments apply by compactness. In particular every minimizing frame belongs to one of the four branches.

Put
\[
         E_\sigma=\tfrac12(F_{\sigma,+}+F_{\sigma,-}),\qquad
         D(p,r)=E_+-E_- .
\]
A labeled minimizer has exactly two minimizing frames by [R]. They have the same axial sign \(\sigma\) and opposite transverse signs: interchanging the initial vertex in the rescaled limit reverses the vertex chord and preserves the ordered outer centers. The two associated recenterings transport over \(O(r)\) distances. Hence the same sign statement holds for the two local branch boxes for small \(r\), uniformly by compactness. Thus if one frame minimizes, both branches of that sign give the minimum; each minimizing sign represents exactly one labeled partition. We get
\[
           I_g(r^2,p)/r=\min(E_+,E_-),                           \tag{2}
\]
and there are two minimizing partitions exactly when \(D=0\). The sign \(+\) wins for \(D<0\). The argument does not assert equality of the two losing frame values.

Two symmetries of the **comparison family** will matter:
\[
                  D(p,-r)=-D(p,r),\qquad
                  D(1-p,r)=-D(p,r).                            \tag{3}
\]
For the first, simultaneous reversal of \(r\) and the whole frame leaves the scaled normal coordinates and all shooting equations unchanged, including the recentering; the two frame signs reverse. For the second reflect the reference plane by \(H=\operatorname{diag}(1,-1)\) and interchange the chamber names. This is precisely the normalized model at \(1-p\), with center \(HY\). Starting in the frame \(LH\) gives reflected coordinate data for the same physical arcs, with shooting angles and signed curvatures reversed, and leaves the physical recentering point unchanged. Local uniqueness in [R, §4] and (1) therefore interchanges the axial signs only. Both arguments use exact equivariance, not a postulated symmetry of \(M\).

By [S, (13)–(14)] and (3), locally uniformly with parameter derivatives,
\[
 \begin{aligned}
    D(p,r)&=r^5 d_5(p)+r^7 d_7(p)+O(r^9),\\
    d_5(p)&=-\tfrac{\beta}{3}\,T_2(p)(3b-a\mathcal R(p))
                                   \qquad(0<p<1/2).             \tag{4}
 \end{aligned}
\]
Indeed the branch drift affects the length only at order six or higher. The fifth-order coefficient at the limiting frame is \(-\beta/6\) times the centered cubic contraction, giving (4) by subtraction. All even powers cancel in \(D\). We denote further odd coefficients by \(d_k\), the \(k\)-th derivative at zero divided by \(k!\). They are smooth in \(p\) and depend continuously on the metric in the smooth topology, using continuous choices of the local eigenvector signs. To see this, the nonsingular equations for the peak and simple eigendirections, the geodesic and transport equations and the two shooting systems have continuous smooth dependence on local smooth data. Differentiation at zero of (1) then determines each coefficient from finitely many metric derivatives at the peak. The divisions require only finitely many additional derivatives at each order.

## 3. Controlling higher coefficients

### Mixed moments

For every \(m\ge1\), \(T_{2m}(p)<0\) when \(p<1/2\). Moreover
\[
                           T_{2m}'(1/2)>0.                       \tag{5}
\]
The strict sign follows from [S, §2]: after normalizing the larger outer radius to 1, the conditional axial mean \(M(t)\) at squared transverse coordinate \(t\) is nonincreasing, strictly decreasing on an interval of positive slice mass. Taking covariance with \(t^m\) gives the claim by the ordered-differences identity. We give the uniform part near equality for the derivative.

Write \(h<1\) for the smaller radius in this normalization. On \(1/8\le t\le1/4\) and \(h\) close to 1 the two slice parabolas overlap strictly with a unique transverse switch. In the notation of the overlap calculation of [S, §2] the positive comparison for \(-M'(t)\), after multiplication by positive factors bounded above and below, is
\[
       (q-\eta)(1-q)(1+q)^2+\eta(1-h)(1+2q^2+3q).
\]
Here \(q=R/L\) is the ratio of right to left support lengths measured from the switch and \(\eta\) is the tie parameter there divided by \(L^2\). One has \(0<\eta<q<1\). At \(h=1\) the switch is at the midpoint of centers separated by 1, \(L=R=\sqrt{1-t}+1/2\), and \(\eta=(1-t-1/4)/L^2\) stays positive. The slice mass and all comparison factors in [S] stay bounded away from zero and infinity on this compact interval. Thus \(-M'(t)\ge c(1-h)\) there. Two separated closed subintervals of positive length inside that interval have probabilities uniformly bounded below. In the covariance identity their cross contribution gives \(-T_{2m}\ge c_m(1-h)\), since \(t^m\) has a fixed positive separation there and all other terms have the same weak sign. The positive smooth scaling to area one is bounded above and below. By [Q, §2] the share derivative at \(h=1\) is finite and positive. Smoothness and the vanishing by reflection now give (5).

### A triangular variation formula

Use local coordinates \((\xi,\zeta)\) centered at \(o\) with coordinate directions \(X,Z\) orthonormal there. For \(m\ge1\), set \(k=2m+3\) and take a smooth function \(P\) equal to \(\xi\zeta^{2m+2}\) near \(o\). Consider \(g_u=e^{2uP}g\) for \(u\) in a bounded interval containing 0 on which the maximum hypotheses persist with the same peak. The derivatives of the metric through order four at the peak are unchanged, so the frame and Hessian there are fixed. Then
\[
 \begin{aligned}
  d_j(g_u,p)&=d_j(g,p) &&(j<k),\\
  d_k(g_u,p)-d_k(g,p)
       &=4u\beta(2m+2)(2m+1)T_{2m}(p).                          \tag{6}
 \end{aligned}
\]

Here is a direct verification, including for a branch that need not give a stationary physical network. Differentiate its value at fixed \(r>0\) with respect to \(u\). Because the branch solves (1), its parameter-motion terms vanish. Thus one holds fixed the current base coordinates and angle of the recentered frame, using a common frame trivialization by orthonormalization. Zoom the coordinates by \((\xi,\zeta)=r v\), with lengths divided by \(r\). On a fixed bounded disk the scaled metric coefficients are \(g_u(rv)\) and
\[
               \partial_u g_u(rv)=2r^k v_1v_2^{2m+2} g_u(rv).
\]
Write \(P_k(v)=v_1v_2^{2m+2}\). The center in the zoomed chart is \(O(r)\) and the frame approaches its signed limit with error \(O(r)\). At the fixed frame parameters the induced \(u\)-derivatives of the three arc parametrizations in this chart are \(O(r^k)\) in \(C^1\). Indeed the metric derivative is \(O(r^k)\) with all fixed coordinate derivatives. This order passes to the orthonormalization at the center, the reverse transport for distance \(|Y|\), the normal-coordinate exponential and the geodesic-curvature equations on bounded intervals. This follows by the linearized ordinary differential equations with uniformly bounded coefficients, also for the spatial derivatives needed in the normal-coordinate metric. The two implicit solving steps in [R] preserve the order by their uniformly invertible Jacobians. All differentiations here are of the local shots at fixed frame parameters, before substituting the particular critical frame.

In these coordinates the reference at zero is \(B\) mapped by \(y\mapsto(\sigma x,\tau z)\). Its Euclidean length minus \(\sum_i R_i^{-1}\) times the respective chamber areas has zero first variation among arcs with common endpoints, by the circle pressures and triple angles. Subtract this same linear combination of **scaled metric** areas in differentiating the branch value: the areas are fixed exactly. At the current arcs the shape derivative of this functional is \(O(r)\) in the dual \(C^1\) norm because the arcs and metric are \(O(r)\) from the Euclidean reference in these coordinates. This follows by differentiating the length integrals and area primitives, with speeds uniformly bounded below. Thus the shape-motion contribution is \(O(r^{k+1})\). The direct metric variation contributes, to order \(r^k\),
\[
      \int P_k\,d\mu -2\sum_i R_i^{-1}\int_{B_i'}P_k\,dv,
\]
with \(\mu\) length on the mapped reference and \(B_i'\) its cells. By [C, (13)], the distributional Laplacian of its potential is \(2\sum_i R_i^{-1}1_{B_i'}-\mu\). Integrating by parts, the last display equals
\[
      2\beta\,\mathbb E(\Delta P_k)(\sigma x,\tau z)
       =2\beta(2m+2)(2m+1)\sigma T_{2m}(p).
\]
A cutoff equal to one on the compact reference suffices. Subtract the averaged axial branches and integrate in \(u\) to conclude (6) by smooth Taylor expansion. In particular this variation formula does not assume stationarity of a losing shot.

## 4. Interior curve and generic metrics

Define \(L(p,r)=D(p,r)/r^5\) by smooth extension at zero. It is even in \(r\), odd about \(p=1/2\), and
\[
                         L(p,r)=d_5(p)+r^2 d_7(p)+O(r^4).
\]
In particular \(L(1/2,r)=0\) identically. For \(a\ne0,\ \chi\notin\{3,R_*\}\), (4), (5) and the endpoint value in [Q] give \(d_5'(1/2)\ne0\). Thus near equality the only zero is equality itself. For unequal shares the zeros of \(d_5\) are exactly the solutions of \(\mathcal R(p)=\chi\). There is no such share if \(\chi\notin[3,R_*]\), and precisely one, \(p_0\), if \(3<\chi<R_*\). In the latter case \(d_5'(p_0)\ne0\) by [Q]. The implicit function theorem gives the unique nearby zero of \(L\):
\[
         p=P(r^2)=p_0-\frac{d_7(p_0)}{d_5'(p_0)}r^2+O(r^4).
                                                                    \tag{7}
\]
It is even and smooth in \(r\), hence smooth up to zero in \(r^2\): for a smooth even function \(f\), \(f'(r)/(2r)\) extends smoothly and evenly, and iteration gives all the right derivatives in the squared variable. For each fixed \(\delta>0\) as in §1 there are no other zeros on \([\delta,1/2]\) for sufficiently small \(r\), by compactness off these neighborhoods. This argument also covers \(p_0=\delta\), since the local implicit argument is taken on an open interval before restricting the answer.

The additional generic test when \(3<\chi<R_*\) is
\[
                             d_7(p_0)\ne0.                       \tag{8}
\]
It gives \(P'(0)\ne0\), in particular \(P(V)\ne p_0\) for all sufficiently small \(V>0\). Every fixed unequal share therefore eventually avoids the coexistence curve. At a point of the unequal curve, \(\partial_pD=r^5\partial_p L\ne0\); taking the minimum of the two smooth branches in (2) gives different one-sided derivatives in \(p\). The sign changes across the curve and the two partitions are distinct by §2.

No ambient isometry exchanges the two signs at small scales. Indeed any isometry fixes the unique peak and its derivative there is diagonal in \(X,Z\) with signs as entries. Preservation of \(a\ne0\) forces it to fix \(X\). There are at most four isometries since value and differential at one point determine an isometry of a connected manifold. If exchanges occurred at arbitrarily small scales in our compact share interval, pass to a subsequence with fixed isometry and convergent share. The rescaled action on the limiting ordered figure is by that differential, incompatible with reversing the axial direction. Even if the share tends to \(1/2\), before passing to the limit it is unequal, so the two labels are identified by area and cannot be exchanged. This proves the assertion for unequal coexistence.

### Openness and density

The condition of a unique nondegenerate maximum of simple Hessian is open by compactness and persistence of a strictly concave maximum chart. All the displayed strict tests, including (8) when applicable, are open by continuity of the local data, since the threshold values of \(\chi\) are excluded. The exclusions and nonvanishing tests are invariant under the choice of eigenvector signs.

We prove density using conformal perturbations throughout. Recall the scalar curvature formula
\[
               S_{e^{2w}g}=e^{-2w}(S_g-2\Delta_g w),
\]
where the Euclidean Laplacian is the sum of pure second derivatives. One can first make \(S\) Morse by an arbitrarily small perturbation. At each point take two local cubic monomials in orthonormal coordinates, the cubes of the two coordinates, cut off away from the point. The derivative with respect to their two coefficients of the differential of the scalar curvature at that point has rank two, since it gives \(-12\) times the two coordinate covectors. A finite collection of such functions suffices by compactness; the rank persists at each point for all small parameters. The zero set of the parameterized scalar differential is therefore a smooth finite-dimensional submanifold. At a regular value of its projection to parameter space, every scalar critical point has invertible Hessian: the surjective parameter derivative of the scalar differential must be cancelable by the point derivative. Sard's theorem supplies such values arbitrarily close to zero.

The resulting critical points are finite. Use disjoint bumps equal to one squared coordinate near each critical point, with coordinates orthonormal at the point. The derivative of each continued critical value with respect to its own coefficient is \(-4\), and the cross derivatives vanish. Thus an arbitrarily small further perturbation separates the critical values. No other critical points appear, by the implicit function theorem and compactness away from the original ones. If needed, a small fourth-power coordinate bump at the peak changes one diagonal Hessian component without changing the peak value, gradient or metric there, splitting repeated eigenvalues.

In orthonormal coordinates \(\xi,\zeta\) at the peak as above, conformal exponents that equal \(u\xi^5+v\xi\zeta^4\) near zero change the scalar cubic by
\[
                       -40u\,\xi^3-24v\,\xi\zeta^2 .
\]
Indeed only the Euclidean part of the Laplacian contributes at that degree. The lower jets of the scalar curvature and the connection at the peak are unchanged, so the changes of \(a,b\) are \(-240u,-48v\), respectively. One can impose all the strict third-derivative exclusions by arbitrarily small changes. Finally in the interior-curve regime, (6) with \(m=2\) gives a variation of \(d_7(p_0)\) with nonzero slope \(120\beta T_4(p_0)\), while \(p_0,a,b\) stay fixed. This gives (8) by an arbitrarily small perturbation. All these perturbations can be made in any prescribed smooth neighborhood. This proves Theorem 1.

## 5. Birth of an unequal coexistence curve at equal shares

Assume \(a\ne0,\ \chi=R_*\) and put \(q=1/2-p\). Near zero define the smooth function
\[
                  H(q,r)=\frac{D(1/2-q,r)}{q r^5},
\]
where both divisions are by smooth extension. It is even in each argument. The endpoint part of [Q] gives
\[
                  \mathcal R(1/2-q)=R_*-\kappa q^2+O(q^4)
                         \qquad(\kappa>0).                       \tag{9}
\]
For clarity, in the coordinate \(s\) of [Q, (3)] the quotient extends smoothly across 1, the denominator \(D_{\rm Q}\) in [Q, (6)] has a simple zero, and the Wronskian satisfies \(W(1)=W'(1)=W''(1)=0\). The **strict** right-endpoint box test in [Q, §5] gives \(W'''(1)<0\). Consequently the second \(s\)-derivative of the quotient at 1 is \(W'''(1)/(6D_{\rm Q}'(1)^2)<0\). The share derivative in \(s\) is nonzero. Smooth evenness in \(q\) follows by reflection and exchange of the two radii: under this operation both centered third components reverse sign, and both vanish simply at equality. This proves (9).

Writing \(\tau=T_2'(1/2)>0\), (4) gives
\[
 \begin{aligned}
 H(q,r)&=c_0 q^2+c_1 r^2+O((q^2+r^2)^2),\\
 c_0&=\tfrac13\beta(1/2)\tau a\kappa\ne0,\qquad
 c_1=-d_7'(1/2).
 \end{aligned}                                                   \tag{10}
\]
Our next-order test is \(c_1\ne0\). When \(c_0c_1>0\) there are no unequal zeros nearby for small \(r>0\). When \(c_0c_1<0\), put \(q=rw\) and divide by \(r^2\). The equation extends smoothly with limiting value \(c_0w^2+c_1\) and has a unique positive solution near \(\sqrt{-c_1/c_0}\), smoothly and evenly depending on \(r\). There are no other positive \(q\) zeros near zero since \(\partial_q H/q=2c_0+O(q^2+r^2)\) by smooth evenness. Thus the curve has the stated form with \(c=\sqrt{-c_1/c_0}\). It is a simple zero in \(p\) at every small \(r>0\). Away from equality the limiting coefficient has no zeros on compact unequal intervals, so (2) gives the claimed counts and eventual fixed-share uniqueness.

To realize both signs, start in the prescribed conformal class with the maximum hypotheses as in §4. Choose the two fifth-order terms to give \(a\ne0,\ 3b=aR_*\), then adjust \(d_7'(1/2)\) by (6) with \(m=2\). The slope of this last adjustment is \(120\beta(1/2)T_4'(1/2)\ne0\) by (5). Even finite prescribed coefficients are allowed: a homogeneous polynomial of degree \(k\ge5\) cut off at radius \(\eta\) with a fixed rescaled smooth cutoff has \(C^4\) norm bounded by a constant times \(\eta^{k-4}\). Thus the changes can preserve the unique maximum and simple Hessian, throughout the parameter intervals, while assigning the required jets exactly. This proves Theorem 2.

## Dependencies and scope

* [Q] [A sharp third-moment ratio for planar double bubbles](https://github.com/blakestone-x/math/blob/4a8ce14d2d5f433ec4e02b22c560cca034015af5/Square-Partitions/sharp-planar-double-bubble-moment-ratio-3450/theorem.md), SHA-256 c7ba16bff7c351d343b56e6b225fc2f108bce93e2eaee7f0c6987c3a7b9ad7d7; accompanying [exact interval checker](https://github.com/blakestone-x/math/blob/4a8ce14d2d5f433ec4e02b22c560cca034015af5/Square-Partitions/sharp-planar-double-bubble-moment-ratio-3450/verify.js) SHA-256 8e6a85411b393affc018824f7746b57bad0150ada1b6860aafa7ed3c56fcc418. This is an essential computer-assisted dependency for the **global** one-or-no transition test and strict endpoint derivative. No numerical interpolation of the ratio is used.
* [R] [Small double bubbles on closed surfaces: an exact frame-bundle reduction](https://github.com/blakestone-x/math/blob/158c520dbd4c83eedffb03cec2d0f73974c22d51/Square-Partitions/small-surface-double-bubble-frame-reduction-3438/theorem.md), §§2–5.
* [S] [Curvature jets select the axis and the labeled sides of small double bubbles](https://github.com/blakestone-x/math/blob/5835518f3ef024990e4efd7af9e845e47a5a4401/Square-Partitions/curvature-axis-selection-small-double-bubbles-3441/theorem.md), §§2, 4–5.
* [L] [Small clusters with metric surface tensions: a uniform Euclidean comparison and a sharp connectedness criterion](https://github.com/blakestone-x/math/blob/2c18d4d12a5afd7d79abdada9567d704daf0f5d4/Square-Partitions/small-metric-cluster-localization-and-connectedness-3415/theorem.md), Theorems A–B.
* [C] [Curvature selection for small clusters and the scalar stress of quadratic diagrams](https://github.com/blakestone-x/math/blob/ab698fab9151abbc47b2887cc9fcad672b1b0531/Square-Partitions/metric-cluster-curvature-selection-3419/theorem.md), §4, equation (13).

These are statements about global minimizers at two prescribed small areas. A local stationary construction alone would not supply (2). The literature screen on December 17, 2026 covered double bubbles on surfaces, curvature selection, small-volume profile expansions and transitions. No bibliographic priority, external peer review or formal verification is claimed.
