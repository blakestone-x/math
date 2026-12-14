# No same-wall terminal pair in a three-label two-junction tree (3070)

## 1. Result and proof strategy

Let \(Q=(0,W)\times(0,1)\), \(W\ge1\). Prescribe three positive label areas \(m\le n\le l\) summing to \(W\). Minimize \(L=\frac12\sum_i P(E_i;Q)\) over labeled finite-perimeter partitions modulo null sets, allowing disconnected labels. Walls cost nothing and true interfaces count once.

**Theorem.** In any minimizer with two interior triples, at each triple the two arms that end directly on walls must end on **different** walls. This includes the possibility of other components and imposes no minimum area threshold.

By [3058] and [3062], the two-triple case has a five-edge tree, possibly with separate quarters. The theorem concerns its terminal wall incidences; it does not exclude the two-triple case in general. It is stronger here than the exclusion of *two* matching one-wall terminal wedges in [3065]. We use [2799] to delete one such wedge. The result of that deletion is a stationary Y geometry, **not assumed minimizing**, and the volumes change. We keep track of those changes explicitly.

Use the regular representative [2673] with \(120^\circ\) triples of three different labels, open-side perpendicular tips and signed curvature \(p_{\rm left}-p_{\rm right}\) from pressures common to all chambers of a label. Recall two global comparisons,
\[
 K=\sqrt{4\pi/3-\sqrt3},\qquad
       L\le1+K\sqrt m,\qquad L\le\sqrt\pi(\sqrt m+\sqrt n),\qquad L\le2 . \tag{1}
\]
These follow from [3062, §5][3062] and [3058, §2][3058]; the middle one uses the capped individual floors there, so does not require two large quarter-circles to fit.

## 2. Exact deletion, angles and pressures

Suppose the tree has triples \(P,R\), with two arms of \(P\) ending on one wall \(S\). The leaf wedges at \(P,R\) opposite their connecting arc have the same label, say \(X\): the arc separates the other two labels \(Y,Z\) along its whole length. By [3065, §6][3065] the paired leaves at \(R\) cannot also go to a single wall. We will use another consequence of that section:
\[
  2p_X\ge p_Y+p_Z\quad\Longrightarrow\quad
                \text{there is no separate component}.             \tag{2}
\]
This implication concerns the **original** minimizing tree: its two end traces then have positive loads, leaving no further independent column in the two-dimensional area plane.

The arms at \(P\) and the wall interval between their tips enclose the one-wall cap with label \(X\). The connecting arc is outside it by [2693] and crosscut separation. No other component can be inside, since it would contact at most one side. Thus the hypotheses of [2799] hold for the actual cap chamber, irrespective of any quarters elsewhere. Write \(D>0\) for its physical area. Replacing those two arms by the smooth continuation of \(RP\) through the cap to \(S\) gives a simple arc from \(R\) to \(S\) ending perpendicularly between the old tips, with \(P\) a strict interior point. The two other arms at \(R\) are unchanged. This Y uses the original pressures; the deleted area is reassigned only to \(Y,Z\). The length loss from the tree is at least \(K\sqrt D\), since the coefficient in [2799, (1)][2799] simplifies to
\[
       \frac{4\pi/(3\sqrt3)-1}{\sqrt{4\pi/9-\sqrt3/3}}=K.
\]
No perimeter comparison at equal volumes is inferred from deletion itself.

For later use orient the cap boundary positively, with \(X\) on the left. If its two signed turns are \(\theta_i\) on the sides shared with labels \(i=Y,Z\), its height above \(S\) is \(d\), and \(\kappa_i=p_X-p_i\), then
\[
 \begin{aligned}
  -\pi<\theta_i<\pi,\qquad
      &\theta_Y+\theta_Z=2\pi/3,\qquad \sin\theta_i=d\kappa_i,\\
      &\cos\theta_Y=d(2\kappa_Z-\kappa_Y)/\sqrt3,\\
      &d=\frac{\sqrt3}{2\sqrt{\kappa_Y^2-\kappa_Y\kappa_Z+\kappa_Z^2}} .
 \end{aligned}                                                       \tag{3}
\]
These are the turning formula of [3065, (3)][3065], its paired cosine identity and the unit-circle equation. In particular \(p_X\) exceeds at least one of the other two pressures. With
\[
 M(v)=\frac{v-\sin v\cos v}{2\sin^2v},\qquad J(v)=v/\sin v,\qquad
 M(0)=0,\quad J(0)=1 ,
\]
the cap has area
\[
                          D=d^2(M(\theta_Y)+M(\theta_Z)).           \tag{4}
\]
This is the signed chord-and-segment calculation of [3062, §2][3062], valid also when one arm has negative turn or a turn exceeding \(\pi/2\). The function \(M\) is odd and increasing on \((-\pi,\pi)\), convex on the positive interval by [3062, §3][3062].

The **reduced Y** in the following means the three arms incident at \(R\), including the extension. To describe its geometry one may ignore quarters, keeping the incident labels; no areas are then treated as whole-label areas until (2) has ruled out quarters. The label \(X\) is in the sector between the two unextended arms. There are three wall possibilities:

* On just two opposite walls the reduced Y has a one-wall cap at higher pressure and two exterior labels of equal lower pressure, by [3046, §4][3046]. Since the unextended arms hit different walls, \(X\) is an exterior label, impossible by (3).
* A Y using three distinct walls is treated in §3.
* A Y using two adjacent walls is treated in §4.

A Y with all tips on one wall is already excluded by the distinct unextended walls. We use only local pressure equations and arc geometry on this auxiliary drawing.

## 3. Reduced Y on three walls

Rotate if necessary and divide both coordinates by the separation \(H\in\{1,W\}\) of the opposite walls. The contacted walls now have equations \(y=0,1\) and \(x=0\); let \((x,y)\) denote \(R\), reflecting to have \(y\ge1/2\). Put
\[
    z=1-y,\quad t=2y-1,\quad \beta=\pi/6,\quad
    \delta=\arctan\frac{t}{\sqrt3+2yz/x}\in[0,\beta).
\]
We use [3046, §5.1][3046] and [3062, §6][3062] for these local formulas. Relative to right pressure zero, the scaled lower-left and upper-left pressures are
\[
           p=\frac{\sin(\beta+\delta)}y,\qquad
           q=\frac{\sin(\beta-\delta)}z,\qquad q-p=\frac{\sin\delta}{x}.
\]
Thus \(q\ge p>0\); physical pressure differences are these scaled differences divided by \(H\). The scaled length \(D_Y\) and upper-left area \(B\) of the reduced Y satisfy
\[
 \begin{aligned}
             D_Y&=xJ(\delta)+yJ(\beta+\delta)+zJ(\beta-\delta),\\
               B&=xz+z^2M(\beta-\delta)+x^2M(\delta).               \tag{5}
 \end{aligned}
\]
We have \(HD_Y<L\le2\), so \(x<1\) by \(D_Y\ge x+1\). Moreover
\[
       q=\frac{\sqrt3 x+y}{\sqrt{(\sqrt3 x+2yz)^2+x^2t^2}}\ge1 .
\]
Indeed subtracting the squared denominator from the squared numerator gives
\(2yt(\sqrt3 x+2yz)+t^2(y^2-x^2)\ge tx(2\sqrt3\,y-tx)\ge0\).

By (3), \(X\) is not the right label. Write \(d'=d/H,\ D'=D/H^2\). In either left-label case (3) implies
\[
          d'q=\frac{\sqrt3}{2\sqrt{1-p/q+(p/q)^2}}\ge\sqrt3/2 .     \tag{6}
\]
If \(X\) is the lower-left label, the extended arc is the upper arm separating the upper-left and right labels. Its turn magnitude \(\beta-\delta<\pi/2\) makes height strictly monotone along it. Since \(P\) lies strictly between \(R\) and the top tip, \(d'<z\), giving \(d'q<zq\le1/2\) in contradiction to (6).

Therefore \(X\) is the upper-left label. It is then of maximal pressure, so **(2) rules out all other components**. Deletion does not transfer area to the surviving \(X\) wedge. The original full \(X\) area is exactly \(H^2 B+D\), whence \(m\le H^2(B+D')\). Both cap turns are nonnegative by (3), and their sum is \(2\pi/3\). By convexity in (4),
\[
               D'\ge2(d')^2 M(\pi/3)=(d')^2 K^2/3 .
\]
Consequently \(Q_0:=K q\sqrt{D'}\ge K^2/2\) by (6). Put \(u=xq>0\). As \(zq\le1/2,\ M(\beta)<.182\), (5) yields
\[
                       q^2 B\le u/2+.182(1/4+u^2).                  \tag{7}
\]
Also \(D_Y\ge x+J(\beta)=x+\pi/3\). In fact \(J\) is increasing and convex on \([0,\pi/3]\) since \(J'=\sin v\,M'(v)\) with both factors increasing and nonnegative there. The weighted mean of the two nonstem angles is \(\beta+t\delta\ge\beta\). Combining the length lost in deletion with (1) gives
\[
 H(x+\pi/3)+K\sqrt D\le L\le1+K\sqrt m
                  \le 1+HK\sqrt{B+D'} .
\]
Divide by \(H\), subtract \(1/H\), multiply by \(q\), and use \(H,q\ge1,\ \pi/3-1>.047\). We obtain
\[
             (u+.047+Q_0)^2\le K^2\big(u/2+.182(1/4+u^2)\big)+Q_0^2 .
\]
This is impossible. The difference of the left and right sides has positive quadratic coefficient \(1-.182K^2\), positive linear coefficient \(2(.047+Q_0)-K^2/2\), and positive constant term since
\(2(.047)Q_0\ge .047 K^2>.182K^2/4\).

## 4. Reduced Y on adjacent walls

Use physical coordinates. Put the wall with two tips at the bottom and the wall with one tip on the left. The extended arm must be one of the two bottom arms because the other two tips lie on different walls. Use [3062, §2][3062] with
\[
 R=r(\cos\theta,\sin\theta)=r(c,s),\quad
 0<\theta<\pi/2,\qquad
 h=\pi/3-\theta,\quad j=\pi/3+\theta .
\]
The outgoing turns to the left wall, nearer bottom tip and farther bottom tip are \(\pi/2-\theta,h,-j\), respectively. Relative to exterior pressure zero the corner and one-wall pressures are \(1/r\) and \(v/r\), with \(v=(1+\sqrt3\cot\theta)/2>0\).

If the extended arm is the nearer bottom arm, the wedge at \(R\) opposite it is the exterior, impossible for \(X\) by (3). Thus the extended arm is the farther bottom arm. The surviving \(X\) wedge is the corner, of pressure \(1/r\). Call the exterior label \(Y\) and the one-wall label \(Z\). Then \(\kappa_Y=1/r,\ \kappa_Z=(1-v)/r\). By (3),
\[
   d=\frac{\sqrt3\,r}{2\sqrt{1-v+v^2}}=rs,\qquad
   \sin\theta_Y=s,\quad \cos\theta_Y=-c .
\]
We used \(1-v+v^2=3/(4s^2)\). In particular \(P\) and \(R\) have the **same** height. Since \(P\) is strictly internal to the extended arm, its turn magnitude \(j\) must be greater than \(\pi/2\): for a turn of at most \(\pi/2\) height is strictly monotone, including when the starting tangent alone is horizontal. Thus \(\theta>\pi/6\) and \(v<2\). This gives
\[
                         2p_X>p_Y+p_Z .
\]
By (2), **no quarter is present**, not even one enclosing the entire tree. All subsequent area statements now concern the tree alone.

The turns of the deleted cap are \(\theta_Y=\pi-\theta\) and \(\theta_Z=\theta-\pi/3=-h\). Its area from (4) is
\[
       D=r^2\left(\frac{\pi-\theta+sc}{2}-s^2M(h)\right).
\]
The surviving corner area \(A\) of \(X\) is unchanged by deletion, and [3062, (2)][3062] gives
\[
       A=r^2\left(\frac{\pi/2-\theta+sc}{2}-s^2M(h)\right),\qquad
                         D=A+\pi r^2/4>A .                          \tag{8}
\]

Write \(U=A+D\) and let \(V>0\) be the area of label \(Z\) in the **original** partition. It remains a one-wall region: deletion enlarges it to the one-wall region of the reduced Y. The two \(X\) chambers are precisely the corner of area \(A\) and the one-wall cap of area \(D\). The union of \(X,Z\) meets only the two adjacent walls, since the two corner-side regions in the reduced drawing and the added cap all avoid the other walls. These descriptions also follow by successive crosscuts of the five-edge tree.

Reflecting a region meeting only one wall across it gives relative perimeter at least \(\sqrt{2\pi}\) times the square root of its area; for two adjacent walls double reflection gives the factor \(\sqrt\pi\). These are ordinary planar isoperimetry applied to the reflected unions, with any coincident wall boundary canceled. Apply these bounds to the two \(X\) chambers separately, to \(Z\), and to the union \(X\cup Z\) whose relative perimeter equals that of \(Y\). Then
\[
 2L\ \ge\ \sqrt\pi\big(\sqrt A+\sqrt{2D}+\sqrt{2V}+\sqrt{U+V}\big)
    \ \ge\ \sqrt\pi\left(\sqrt2+\frac1{\sqrt2}\right)(\sqrt U+\sqrt V).
\]
For the last step use \(\sqrt A+\sqrt{2D}\ge\sqrt{2U}\), since \(D>A\), and \(\sqrt{U+V}\ge(\sqrt U+\sqrt V)/\sqrt2\). The coefficient exceeds two. Thus \(L>\sqrt\pi(\sqrt U+\sqrt V)\ge\sqrt\pi(\sqrt m+\sqrt n)\), contradicting (1).

## 5. Checks and limits

The argument uses the exact deletion of a one-wall cap and the auxiliary Y formulas, not a conjectural classification of stationary drawings, a fixed symmetry, or persistence of global optimality after a volume change. It leaves trees with **two distinct walls at each paired end** to be studied. No novelty, external review, or full three-area classification is claimed.

Run `python3 -IB verify.py | diff -u replay.txt -` for exact arithmetic checks of the constants. They do not replace the geometric arguments. The pinned repository results and their roles are in [sources.tsv](sources.tsv).

[2673]: https://github.com/blakestone-x/math/blob/c32173aeb4c5503249be19f01f0e4fd1abed245f/Square-Partitions/rectangle-minimizer-regularity-finite-topology-2673/theorem.md
[2693]: https://github.com/blakestone-x/math/blob/664b3fbefc0f47755ebf591cf1e520d9d1c17d3c/Square-Partitions/rectangle-single-wall-component-sliding-2693/theorem.md
[2799]: https://github.com/blakestone-x/math/blob/aa2b60ae55a91951c5ad57cbb51182698158da1b/Square-Partitions/rectangle-single-wall-two-arc-cap-deletion-2799/theorem.md
[3046]: https://github.com/blakestone-x/math/blob/daf6a0e45ce4b2111a7a370e748e08b4a39a7a62/equal-area-square-partitions/three-prescribed-area-strip-onset-3046/theorem.md
[3058]: https://github.com/blakestone-x/math/blob/aa2b60ae55a91951c5ad57cbb51182698158da1b/equal-area-square-partitions/three-label-two-triple-bound-3058/theorem.md
[3062]: https://github.com/blakestone-x/math/blob/6c2f4ae613e87e02b7390b95d023c4128074c814/equal-area-square-partitions/isolated-y-three-label-3062/theorem.md
[3065]: https://github.com/blakestone-x/math/blob/d7b25b76531c4f8d07ef9340d9eb3289793538c6/equal-area-square-partitions/pressure-trace-component-independence-3065/theorem.md
