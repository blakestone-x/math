# The three-label isoperimetric profile of every rectangle has an analytic saddle region (3091)

## Abstract

The free-wall three-label perimeter profile of **every** rectangle has an open set of positive area vectors on which it is analytic with indefinite Hessian. We give a common rational midpoint counterexample to joint concavity in short-side units. All three points lie in a strict phase; the failure does not come from switching between geometries.

## 1. Statement and context

Scale the shorter side to one. For \(W\ge1\), \(Q=(0,W)\times(0,1)\) and \(m,n>0,\ m+n<W\), write
\[
 J_W(m,n)=\inf\left\{\tfrac12\sum_{i=1}^3 P(E_i;Q):
              (|E_1|,|E_2|,|E_3|)=(m,n,W-m-n)\right\}.
\]
Take labeled finite-perimeter partitions of \(Q\) modulo null sets, with no connectivity assumption. Interfaces count once and walls are free.

**Theorem.** Throughout the open wedge \(1/\pi<m<n<1/3\), \(J_W\) is real analytic and \(\det D^2 J_W<0\). In particular it is not concave. The rational points
\[
       u_-=(.319,.3249),\qquad u_+=(.327,.3331),\qquad
                 u_0=(u_-+u_+)/2=(.323,.329)
\]
satisfy
\[
                  \tfrac12(J_W(u_-)+J_W(u_+))-J_W(u_0)
                         >2.8\cdot10^{-10}.                         \tag{1}
\]

This is **joint** nonconcavity on the affine space of prescribed areas, equivalently on fractions under the linear rescaling by \(1/W\). It persists under any strictly increasing convex scalar transformation of the profile, in particular every power at least one, by Jensen's inequality in one variable. For a physical shorter side of length \(h\), multiply the three area coordinates by \(h^2\) and the costs and gap by \(h\). No failure of concavity in either variable separately is asserted.

For comparison, [Ritoré and Vernadakis, Corollary 4.2][rv] give concavity results for the ordinary one-volume relative profile in convex bodies. [Hutchings' account of his double-bubble theorem, item 2][hut] describes a joint concavity result for enclosing two prescribed volumes in space without the present walls. The entropy correction in [1775, §1][1775] concerns full-plane clusters with an unbounded exterior. None of these conclusions is contradicted here. The geometric input particular to this proof is the high-mass rectangle branch in [3053]; no unrestricted low-mass classification is required.

## 2. An analytic saddle in the three-wall regime

For \(1/\pi<m<n<1/3\), the third area \(W-m-n>1/3\). Put
\[
     \beta=\pi/6,\quad g=\pi/6+\sqrt3/4,\quad K=\sqrt{4\pi/3-\sqrt3}.
\]
By [3053, §§1,7–8][3053], the three-wall Y is strictly optimal throughout this wedge. Indeed \(m<1/3<\min\{K^{-2},(2-g)/2\}\) and
\[
                  m+n+g<2/3+g<1+K/\sqrt\pi .
\]
In its chart the lower-left and upper-left areas are \(A=n,\ B=m\). Recall the local formulas, writing
\[
\begin{gathered}
 z=1-y,\quad t=2y-1,\quad C_0=\sqrt3+2yz/x,\quad
       \delta=\arctan(t/C_0),\quad v_\pm=\beta\pm\delta,\\
 M(v)=(v-\sin v\cos v)/(2\sin^2v),\qquad D(v)=v/\sin v
\end{gathered}
\]
with removable values at zero. For the junction \((x,y)\) one has \(x>0,\ 1/2<y<3/4\). Then
\[
\begin{aligned}
 A&=xy+y^2M(v_+)-x^2M(\delta),\\
 B&=xz+z^2M(v_-)+x^2M(\delta),\\
 J_W&=xD(\delta)+yD(v_+)+zD(v_-),\\
 dJ_W&=p_A\,dA+p_B\,dB,\qquad
 p_A=\frac{\sin v_+}{y},\qquad p_B=\frac{\sin v_-}{z}.
\end{aligned}                                                        \tag{2}
\]
In particular \(x<m+n-.09<2/3-.09<1/\sqrt3\) by [3053, (7)][3053]. For \(T=A+B,\ \Delta=A-B\) the chart satisfies \(T_x>0,\ (\partial_y\Delta)_T>0\) by [3053, §7][3053]. Hence
\[
       \det\frac{\partial(A,B)}{\partial(x,y)}
                      =-\tfrac12 T_x(\partial_y\Delta)_T<0 .
\]
This proves local analyticity by analytic inversion. Since \(t>0\), also \(\delta_x>0\). At independent coordinates \((\delta,y)\),
\[
       \det\frac{\partial(p_A,p_B)}{\partial(\delta,y)}
                 =\frac{t\sin(2\beta)-\sin(2\delta)}{2y^2 z^2}.
\]
The numerator has the sign of
\[
       \sqrt3(C_0^2+t^2)-4C_0
       =(1-t^2)\left(-\sqrt3+\frac1x+
                               \frac{\sqrt3(1-t^2)}{4x^2}\right)>0 ,
\]
using \(2yz=(1-t^2)/2\) and \(x<1/\sqrt3\). By the chain rule the pressure Jacobian with respect to \((A,B)\) therefore has negative determinant. This is the Hessian determinant, unchanged by exchanging coordinate order from \((n,m)\) to \((m,n)\).

For an explicit midpoint check independent of the determinant calculation, evaluate (2) at rational test junctions in the same wedge:
\[
\begin{array}{c|cc|cc}
 (m,n)&x&y&B&A\\\hline
 u_-&.55329830611&.504053938265& <m&<n\\
 u_0&.56139797452&.504090211342& >m&>n\\
 u_+&.56949764158&.504126225936& <m&<n
\end{array}
\]
These test lengths are the actual values at the corresponding test areas by uniqueness in [3053, §7][3053]. Positivity of both pressures and convexity of the wedge make the test lengths lower bounds at the endpoints and an upper bound at the midpoint. The checker gives (1) from these one-sided bounds by rational arithmetic, rather than by subtracting rounded minimizer costs.

## 3. Reproduction and scope

Run `python3 -IB verify.py | diff -u replay.txt -`. The standard-library checker bounds the constants, the polynomial coefficient identity and all quantities needed for (1) with exact arithmetic. The three sample junctions certify the explicit inequality independently of the determinant calculation; the global value identification at the samples still relies on [3053]. Primary repository references are pinned in [sources.tsv](sources.tsv).

The contrast with earlier work is about the number of labels, boundary conditions and volume variables. This is a counterexample to a general concavity assertion for convex containers, not a claim about a named open conjecture, historical priority, or external peer review. The proof here is confined to three labels in planar rectangles.

[rv]: https://arxiv.org/pdf/1302.4588
[hut]: https://math.berkeley.edu/~hutching/pub/bubbles.html
[1775]: https://github.com/blakestone-x/math/blob/424e4a1f3569fe12f61b80e5e3cf21a0256a3d7a/Square-Partitions/planar-cluster-pressure-and-entropy-profile-1775/theorem.md
[3053]: https://github.com/blakestone-x/math/blob/9206ed30b3565c7377de7b2a47da0c741bbcbe66/equal-area-square-partitions/three-area-phases-above-cut-floor-3053/theorem.md
