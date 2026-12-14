# No mixed exit at a bare edge between a singleton both-leg cut and a full vacancy (2745)

Normalize the largest three distances of a planar set to \(D>1>d\), and put \(p=D^2-1,\ \delta=1-d^2\). Assume \(D\le2/\sqrt3\), \(\delta<p\), and the original cut/active word of [1960][cuts]. Let \(UV\) be a bare diameter component. Suppose its two neighboring jumps, in the actual half-period, are:

* one **fully armed singleton exception** (\(\nu\)): each cut shore has one endpoint, the cut and all four arms are unit, and both crossed active legs are \(d\);
* one **vacancy** whose two crossed active legs are unit (the ordinary selection at that vacancy may or may not be present).

**Local theorem.** At either bare endpoint, neither a selected ordinary double from the vacant jump nor the cut arm from the occupied jump can make a mixed distance-\(d\) exit toward the other jump. The first kind of candidate has length strictly below \(d\), and the second has length strictly below \(\sqrt{1-p}<d\).

This is an original local assertion, with distinct adjacent jumps, not a no-cut claim. In particular the occupied mixed unit of allowance at this bare is unused in the combined low-sum reference of [2702 §4][shoulder]. No \(E\)-only nomination, supported mate pair or ordinary-double referral is included in that refund.

## 1. Actual coordinates and the two centered relations

Take \(U=(0,0)\), \(V=(D,0)\). Let \(T\) be the actual vacant active neighbor of \(U\) above \(UV\), and \(P\) its actual same-shore occupied neighbor below \(UV\). The original convex active/cut order gives these opposite sides after reflection. Put \(s=UT,\ t=UP\). Both \(T,V\) and \(P,V\) are unit pairs (the full vacant leg and an actual occupied arm, respectively). For a neighbor of span \(r\), its coordinates have first coordinate and absolute height
\[
               a(r)=\frac{p+r^2}{2D},\qquad h(r)=\sqrt{r^2-a(r)^2}.
\]
Write its unsigned bearing \(\beta(r)=\arccos(a(r)/r)\). The inward intersection of the two unit circles at \(U\) and at an **upper** neighbor of span \(r\) is below \(UV\) with bearing \(-\rho(r)\), where
\[
       \rho(r)=\arcsin\frac{p+r^2}{2Dr}-\arcsin(r/2)>0.          \tag{1}
\]
Positivity follows from \(p-\sigma r^2>0\), \(\sigma=D-1\), \(r\le1\). For the **lower** neighbor reflect this intersection. The other intersection is inadmissible: its angular distance from \(UV\) is \(\beta(r)+\arccos(r/2)>\pi/2\) in both roles checked below, so its distance from \(V\) exceeds one. This uses the original isolate constraint, not a choice between unoriented circle solutions.

At the vacant two-full-leg jump the ordinary base widths have product \(p\) by the usual centered trapezoid subtraction [2672 §2][trap]. Hence \(p\le s\le1\), since both widths are below one. For this range \(a(s)/s=(p/s+s)/(2D)\le D/2\): the convex function \(p/s+s\) has the same value \(1+p\) at both endpoints \(p,1\). Thus \(\beta(s)\ge\arccos(D/2)>.95\), and \(\arccos(s/2)\ge\pi/3\).

At the occupied \(\nu\) jump let \(x,y\) be its two ordinary base widths, and put \(t'=\sqrt{2-2\sqrt{1-y^2/4}}\) for the other same-shore cut span. The exact centered identities of [2717 v2 §4][one] give
\[
 t=\sqrt{2-2\sqrt{1-x^2/4}},\qquad
 p-\delta=t^2t'^2,\qquad p+\delta=xy,\qquad
 2p=tt'\bigl(\sqrt{(4-t^2)(4-t'^2)}+tt'\bigr).
\]
In particular \(t,t'<\sqrt{2-\sqrt3}<.52\). By Cauchy the parentheses are at most four, so \(p\le2tt'\) and
\[
       p-\delta\ge p^2/4,\qquad
       (25/27)p^2\le t^2\le .27,\qquad p/t\le2t'<1.04 .          \tag{2}
\]
Here \(t'^2<.27\) suffices for the lower bound. Consequently \(a(t)/t<.78\), so \(\beta(t)>.67\) and \(\arccos(t/2)>1.30\). This also checks inadmissibility of the far circle intersection in the occupied role: the actual arm source is the unique near intersection of the unit disks at \(U,P\) because it is unit to \(U\) and to its actual cut partner \(P\).

## 2. Vacant source toward the ν neighbor

On \(s\in[p,1]\), the bearing \(\rho(s)\) in (1) decreases. If \(s^2\le p\), the first arcsine has nonpositive derivative, and the second strictly increases. Otherwise comparison of the squares of the two positive derivative terms gives the nonnegative difference
\[
 D^2-\frac{(p+s^2)^2}{4s^2}
 -\left(1-\frac{p}{s^2}\right)^2(1-s^2/4)
       =\frac{p(2s^2-p)}{s^4}>0,
\]
so the derivative is negative here too. Moreover \(\rho(s)\le\rho(p)\le\arcsin(D/2)<.62<\beta(t)\). As \(s\) increases, the angular separation \(\beta(t)-\rho(s)\) from the source to the actual \(P\)-ray grows. Both radii from \(U\) are fixed at one and \(t\), respectively, so the largest possible squared distance in this comparison is at \(s=1\). This is a bounding position, not another geometric vacancy.

Set \(c=\cos\rho(1)\), \(r=\sin\rho(1)\). The addition formulas give
\[
 1-\frac cD
 =\frac{p}{(1+p)(1+\sqrt{(3-p)/(3(1+p))})}\le p/2,\qquad
 r=\frac{p}{\sqrt3D+\sqrt{3-p}}>6p/11 .
\]
For the first inequality the denominator is \(1+p+\sqrt{(1+p)(1-p/3)}\ge2\); for the second the increasing denominator has value \(2+\sqrt{8/3}<11/3\) at \(p=1/3\). The maximal squared exit is \(1+t^2-2a(t)c-2h(t)r\). Its required comparison with \(d^2\) reduces by (2) to
\[
                \frac6{11}h(t)>p/4+t^2/2 .                    \tag{3}
\]
Indeed \(t^2+\delta-2a(t)c=(p+t^2)(1-c/D)-(p-\delta)\le p(p/4+t^2/2)\).

As a function of \(X=t^2\), the left side minus the right side of (3) is concave on the interval of (2): its radical is the square root of \(X-(p+X)^2/(4D^2)\). The radical is positive at both endpoints below, hence on the interval. At \(X=(25/27)p^2\), division by \(p\) gives \(h(t)^2/p^2=(25/27)-(1+(25/27)p)^2/(4(1+p))>3/5\), since the subtracted term increases for \(0\le p\le1/3\). The right side of (3), divided by \(p\), is at most \(1/4+25/162<.405\), whereas \((6/11)\sqrt{3/5}>.42\). At \(X=.27\) use \(h(t)^2=.27-(p+.27)^2/(4(1+p))>1/5\), and the right side at most \(1/12+.135<.219\). Again \((6/11)\sqrt{1/5}>.24\). This proves the first strict exclusion over the entire interval.

## 3. ν source toward the vacant neighbor

Fix the occupied source with bearing \(+\rho(t)\) and vary the vacant target's span over \([p,1]\). Its squared distance to that source is
\[
     1+X-2a(\sqrt X)\cos\rho(t)-2h(\sqrt X)\sin\rho(t),
            \qquad X=s^2.
\]
This is convex in \(X\): the projection is affine and the height concave, with positive multiplier \(\sin\rho(t)\). The maximum is at \(s=p\) or \(s=1\). At both, \(\beta(s)=\beta_1:=\arccos(D/2)\). We show
\[
                          \cos(\beta_1-\rho(t))>D^2/2.          \tag{4}
\]
At \(s=1\) this makes the squared distance \(<2-D^2=1-p\); at \(s=p\) it is \(<1+p^2-pD^2=1-p\). Thus (4) suffices for both endpoints.

From (1) and the arcsine derivative at least one,
\[
  \rho(t)\ \ge\ \frac{p-\sigma t^2}{2Dt}
        >\frac{1081\sqrt3}{2600}\,p>.72p .
\]
Use \(D\le2/\sqrt3,\ t<13/25,\ \sigma=p/(D+1)\), and \(D+1\ge2\). Also \(\rho(t)<\arcsin(.78)<.92\), while \(\beta_1>.95\). In this range \(2\sin(\rho(t)/2)>.96\rho(t)\) and \(\sin(\beta_1-\rho(t)/2)>.47\) because \(\beta_1-\rho(t)/2>.49\) and the angle is below \(\pi/2\). These rational bounds follow already from the alternating cubic/quintic sine and cosine estimates; the supplemental verifier proves them exactly. Hence the cosine gain over \(\cos\beta_1=D/2\) is
\[
  2\sin(\rho(t)/2)\sin(\beta_1-\rho(t)/2)
       >.96\cdot .47\cdot .72\,p>.27p\ge D\sigma/2.
\]
The last comparison is \(D/[2(D+1)]<.27\) on \(D\le2/\sqrt3\). This proves (4). Reflection across the perpendicular-bisector side convention gives the identical local bounds at the other bare endpoint, exchanging \(t,t'\) and the two vacant widths. Only original near sites have been tested.

## 4. One-bare margin-one application, with explicit remainder

Use the original low-sum, low-ratio weak assumptions \(D+d\le2,\ m\ge w_*,\ 2p/3<\delta<p\), \(\delta/m+m<\sqrt3\) (closed if \(k\ge4\)) and the original palette assumptions of [2717 v2][one]. The precise application is the following **margin-one** cell with exactly one bare. The occupied word is a single nonempty proper block, every occupied jump is \(\nu\), the nonbare component at one endpoint is the affected terminal of the missing-switch or terminal-hidden reading, and the sole bare is the opposite endpoint. There is a single defect. For the missing-switch cell use the actual \(P_5\) with its defective selected-vacant terminus and its other terminus bounding the block as in [2723 v2 §3][switch]. For the terminal-hidden cell use the affected vacant \(O\)-terminus, with the other terminus occupied, in [2730 v2 §4][hidden]. These are statements about the original occupied incidences, not a numerical assumption of a realizable word.

The sole bare now has one \(\nu\) jump and one vacancy with both original legs marked (neither defect is a vacant leg defect). All of its possible mixed payments covered by that allocated occupied incidence are excluded by this local theorem. The reference low-sum accounting of [2702 §4][shoulder] permits deletion of this **one** combined occupied cost without deleting its supported-only vacancy nominee. This is disjoint from the actual missing-mark/selected-special pair in the first cell or the hidden actual-pair net in the second. With the one unit of reference reserve, payment now reaches two, and \(\mu(d)\le n\) in the stated margin-one cells. The diameter is rare by the forest. For exactly one bare and one defect, unit is already rare by the original unit identity, so this is a stronger **third-rank** conclusion, not a newly needed two-rare case. The local argument does not automatically give third-rank rarity for every one-bare defect, any larger defect budget, or the unresolved **all-occupied sole missing-arm** case (which has no neighboring vacancy).

### Reproduction

Run **python3 -IB verify.py** and compare **replay.txt**. The exact scalar checks include the two concave endpoint checks and the directed trigonometric inequalities. An actual nine-site control has three bare diameter components, one singleton \(\nu\) cut, full unit legs at the adjacent vacant jump, and a selected ordinary double there. It measures the two proposed mixed exits as strictly below \(d\); all its labels are actual. This fixture tests the local configuration, not failure or general one-bare population. No originality or external-review claim is made.

[cuts]: https://github.com/blakestone-x/math/blob/c8303516951ceb2230b7bd448097150b82eee3ff/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[shoulder]: https://github.com/blakestone-x/math/blob/8da44738e98e404e23e7244da3e284a3a081e55f/Erdos-132-convex-lattice/saturated-path-forests-low-sum-low-ratio-cut-2702/theorem.md
[trap]: https://github.com/blakestone-x/math/blob/7bda4a2ebe292763bb625b18d3de2240b859cac0/Erdos-132-convex-lattice/low-ratio-p3-one-edge-shoulder-2672/theorem.md
[one]: https://github.com/blakestone-x/math/blob/af2118ff2a5d67416403d3ea6bb61d2c6cf7b711/Erdos-132-convex-lattice/weak-two-bare-low-ratio-single-defect-sum-split-2717/theorem.md
[switch]: https://github.com/blakestone-x/math/blob/2f02345590ba5a0f0b2421f58ea7f20c303a3e9d/Erdos-132-convex-lattice/weak-two-bare-low-sum-empty-leg-switch-2723/theorem.md
[hidden]: https://github.com/blakestone-x/math/blob/58de4740f28d948b11a001ca09ab796cb9b98fad/Erdos-132-convex-lattice/weak-two-bare-low-sum-sole-hidden-2730/theorem.md
