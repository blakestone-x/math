# Three-cycle rigidity and an exact local obstruction for analytic-wall fencing

December 18, 2026. Two independent statements: a rigidity theorem at an analytic three-cycle of the fixed-length orthogonal-cap correspondence, and explicit noncircular smooth walls with local fixed-length equal-area stationary caps. Neither asserts unrestricted fence optimality.

## Geometry

On a strictly convex positive-curvature planar wall write the normal parameter \(\theta\), outer normal \(n(\theta)\), positive tangent \(T(\theta)\), support point \(X\), and radius \(R\), so \(X'=RT\). Let a proper orthogonal circular cap have free length \(L>0\), endpoint normals \(\theta_i,\theta_{i+1}\) delimiting its short occupied wall arc, half-turn \(t=(\theta_{i+1}-\theta_i)/2\in(0,\pi/2)\), midpoint \(\beta=(\theta_i+\theta_{i+1})/2\), and free radius \(r=L/(\pi-2t)\). Its chord vector is
\[
X(\theta_{i+1})-X(\theta_i)=2r\cos t\,T(\beta)=A(t)\,[n(\theta_{i+1})-n(\theta_i)],\qquad A(t)=r\cot t .
\]
Indeed its two endpoint corner angles contribute one half-turn together, so the free arc turns through \(\pi-2t\). The chord length and direction follow directly. Let \(B(t)=r_t-r\tan t\). The identity \(B-A=\tan t\,A'(t)\) follows by differentiating; \(A'(t)<0\) because \((\pi-2t)\tan t\) is strictly increasing, its derivative having the sign of \(\pi-2t-\sin(2t)>0\).

For an analytic or differentiable family and any parameter \(u\), abbreviate \(v_i=\theta_i'(u)\). Two components of the differentiated chord condition give
\[
R(\theta_i)v_i=\tfrac12[(A+B)v_i+(A-B)v_{i+1}],\qquad
R(\theta_{i+1})v_{i+1}=\tfrac12[(A-B)v_i+(A+B)v_{i+1}].
\tag{1}
\]
For example the tangent component differentiates the chord length, giving \((R(\theta_{i+1})v_{i+1}-R(\theta_i)v_i)\cos t=(2r\cos t)_t(v_{i+1}-v_i)/2\); the normal component gives \((R(\theta_{i+1})v_{i+1}+R(\theta_i)v_i)\sin t=2r\cos t\,(v_{i+1}+v_i)/2\).

## The analytic three-cycle theorem

Let the wall have real-analytic support function and positive radius on the whole circle. Suppose there are three normal directions \(\theta_0,\theta_1,\theta_2\) in counterclockwise order and local orientation-preserving real-analytic diffeomorphisms of their neighborhoods to the successive neighborhoods, cyclically, parametrizing pairs of endpoint normals of proper orthogonal circular caps all of the same free length \(L\). Assume each of the three occupied wall turns at the marked pairs lies in \((0,\pi)\) and the three turns sum to \(2\pi\) via counterclockwise lifts. Then the wall is a disk. A single local three-cycle of the correspondence suffices; a global successor map is unnecessary.

At the cycle, let \(t_i\in(0,\pi/2)\) be the three half-turns. Their sum is \(\pi\). The chord polygon is a nondegenerate triangle since the wall is strictly convex. From the chord directions, the interior angle opposite chord \(i\) is \(t_i\): at each vertex the signed gap of directions is \(t_i+t_{i+1}\) and the interior angle is the remaining half-turn. The sine law yields \(A(t_i)=|{\rm chord}_i|/(2\sin t_i)\) constant. Strict monotonicity gives all \(t_i=\pi/3\). Thus the three marked normal directions differ by \(2\pi/3\).

Use the local maps and their inverses to define the real-analytic germ \(\theta_i(u)\) for every integer \(i\), with \(\theta_0(u)=\theta_0(0)+u\); choose unwrapped cycle lifts \(\theta_{i+3}(0)=\theta_i(0)+2\pi\). For each fixed \(i\) the germ compositions exist even if no common neighborhood for all integers is assumed. Write \(f_i(u)=\theta_i(u)-\theta_i(0)\) and \(g=f_3\), the germ of the return in this coordinate. Periodic repetition of the same three local maps gives \(f_{i+3}=f_i\circ g\). At \(u=0\), coefficient functions \(A,B\) for every edge agree with the same \(A_0,B_0\). Compare the two expressions for \(R(\theta_i)v_i\) in (1) from its outgoing and incoming edges. Since \(A_0-B_0>0\) it follows that \(f'_{i+1}(0)=f'_{i-1}(0)\) for every \(i\). The positive sequence \(f'_i(0)\) is 2-periodic; also \(f'_{i+3}(0)=g'(0)f'_i(0)\), so by applying this twice \(g'(0)=1\). Hence the sequence is also 3-periodic and all derivatives are 1.

Inductively assume that all \(f_i(u)=u+O(u^m)\) for some \(m\ge2\), as individual germs. Put \(f_i(u)=u+c_i u^m+O(u^{m+1})\). Then \(t_i(u)=\pi/3+O(u^m)\), so all edge coefficient functions \(A,B\) differ from their common marked values only by \(O(u^m)\). Comparing the coefficient of \(u^{m-1}\) in the shared-endpoint identity (1) gives \(c_{i+1}=c_{i-1}\). The composition relation gives \(c_{i+3}=c_i+c_3\). Applying this twice and using 2-periodicity gives \(c_3=0\), whence the sequence is also 3-periodic and is identically zero because \(c_0=0\). This proves the induction. Analyticity now gives \(f_i(u)=u\) near zero. In particular (1) says \(R=A(\pi/3)\) on an open normal arc, hence on the analytic wall globally. A wall with constant positive \(R=h+h''\) is a translated circle.

This theorem does not show that all analytic extrema have any three-cycle, or that their minimizing relation is a locally invertible analytic branch at an arbitrary split. For a nonround analytic possible extremizer it forbids precisely an orientation-preserving analytic proper three-cycle of the minimizing correspondence.

## Local nonrigidity: varying curvature along equal-area, equal-length orthogonal caps

Fix \(t_0\in(0,\pi/2)\), \(L>0\), and a sufficiently short open \(\beta\)-interval \(I\) so that the two endpoint angle intervals \(I-t_0\) and \(I+t_0\) are disjoint. Take arbitrary real-analytic \(t(\beta)\) sufficiently \(C^2\)-close to \(t_0\) on a larger interval; for example \(t_0+\epsilon\beta\) locally with nonzero \(\epsilon\). Let \(r(\beta)=L/(\pi-2t(\beta))\). Define the free center by integrating
\[
C'(\beta)=\frac{r t'}{\cos t}\,n(\beta)+\frac{r}{\sin t}\,T(\beta),
\quad
p=C-r\,T(\beta-t),\qquad q=C+r\,T(\beta+t).
\tag{2}
\]
Fix its integration constant to agree at one \(\beta\) with the round center at \(t=t_0\), namely \(C_0(\beta)=r_0n(\beta)/\sin t_0\) after centering the round wall. The normal projections of \(C'\) at \(\beta\mp t\) are respectively \(-r(1-t')\) and \(r(1+t')\). These cancel the other normal terms in \(p'\) and \(q'\); thus the wall tangents are exactly \(T(\beta-t)\) and \(T(\beta+t)\). The two angle maps are increasing for small perturbation, and their radii are uniformly positive by continuity from the round case, where both are \(r_0\cot t_0\). Equation (2) gives two support germs \(h=p\cdot n\), \(h=q\cdot n\), with \(h'=p\cdot T\), \(h'=q\cdot T\) respectively. These are analytic on the angle images and \(C^2\)-close to the round support on compact subintervals.

Use disjoint fixed smooth cutoffs equal to 1 on the images of a shortened \(I\), supported in larger fixed disjoint angle intervals contained in the images of the original intervals for all sufficiently small perturbations. Interpolate between the two germs and the constant round support via these cutoffs. The resulting global periodic support is \(C^\infty\), and its radius is still positive because its \(C^2\)-distance from the round support is small. Its curve contains exactly the two specified support arcs on the shortened \(I\). The circular arc from \(p\) to \(q\) on the inward side of \(C\) has angle \(\pi-2t\), length \(L\), and meets both wall arcs orthogonally. It remains proper: in the round reference family, compact arc portions away from both endpoints have uniformly positive distance to the wall; near each endpoint transverse intersection and inward orientation persist under small \(C^2\) perturbations in fixed charts. Taking a still smaller \(I\) if needed, these two observations cover the whole arc uniformly. Hence these are actual proper caps, not merely formal orthogonality equations.

Their occupied cap area is constant. The area derivative in this fixed wall is the integral of the normal velocity along the moving free arc: moving endpoints along the stationary wall generate no additional first-order flux (also directly by Green's theorem). The integral of free radial normal on the minor inward arc is \(-2r\cos t\,n(\beta)\); the radial-speed term is \(Lr'\). Therefore the derivative equals \(Lr'-2r\cos t(C'\cdot n)=0\) by (2) and \(r'=2r^2t'/L\). The smaller side remains the same one as at the round base by continuity. If \(t\) varies, the free curvatures \(1/r\) vary; a round wall, which at fixed \(L\) has a unique \(t\) due to the strictly monotone formula above, could not support this family. This is an actual noncircular smooth wall, analytic on the two contact intervals, with fixed area and length over the continuum. We do not assert that the wall is globally analytic, that these caps minimize, or that they cover all wall normals.

## Scope and sources

The standard half-area global theorem is [Esposito–Ferone–Kawohl–Nitsch–Trombetti](https://arxiv.org/abs/1011.6248). [Wang–Wang](https://arxiv.org/abs/2104.04954) concerns the fixed-share convex comparison and restricted classes. [Gutkin’s constant-angle curves](https://link.springer.com/article/10.1007/s00021-012-0111-4) concern a different fixed-angle condition, which is not imposed here on the arbitrary local families. The parent project’s piecewise-algebraic result [3665](https://github.com/blakestone-x/math/blob/d2f24dab3ec1e956f9a71421d45ca07a35937fc5/Square-Partitions/piecewise-algebraic-fence-extremizers-3665/theorem.md) excludes nonround global maximizers in its finite-piece class. Our local nonrigidity need not evade that global exclusion, and the analytic orbit theorem assumes neither algebraicity nor a global variational conclusion. Focused prior-art check only; no priority or peer-review claim.