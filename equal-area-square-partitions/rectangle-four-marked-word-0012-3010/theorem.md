# A bottom-cap debit excludes marked word 0012 for unequal rectangle areas (3010)

Let \(r=13/24\). In \((0,W)\times(0,1)\) prescribe four label areas summing to \(W\), **each at least \(r\)**. They need not be equal. Count the internal length once and omit the walls. This includes all four-equal-area rectangles with \(W\ge13/6\), in particular \(W_0=6-2\pi/3-\sqrt3\).

**Theorem.** No global BV minimizer with exactly two interior triples has the following tree: a connector from \(U\) to \(V\), two arms from \(U\) to the bottom, and one arm each from \(V\) to the right and top. This is the marked word **0012**: in counterclockwise boundary order the tips are bottom \(U\), bottom \(U\), right \(V\), top \(V\), with walls numbered bottom, right, top, left. Reflections of this incidence are equivalent. Arbitrary disconnected labels and all additional components are allowed. This excludes only the specified marked incidence, not the unrestricted two-triple sector or any other wall word.

The argument first extends the connector algebraically to a bottom contact. It then charges the additional length of the two lower arms against the square root of their enclosed area. The extension need not be a competing partition.

## 1. Filled faces and auxiliary components

By [2673] take the finite regular representative, with label pressures shared across disconnected chambers, curvature \(p_i-p_j\) when \(i\) is on the left and \(j\) on the right, perpendicular wall tips off the corners and \(120^\circ\) triples. Three vertical cuts at successive partial sums of the prescribed areas give \(L\le3\).

For the tree alone start with the crosscut from its left bottom tip through \(U,V\) to its top tip. The two remaining arms are crosscuts on its right by boundary order. There are four Jordan faces: \(A\) on the left (both left corners), \(B\) on the lower right (bottom-right corner), \(C\) between the two bottom arms (no rectangle corner), and \(D\) between the right and top arms (top-right corner). Thus \(A,B\) share the connector. Write \(T\) for the tree length, \(c=|C|\) and \(S=|B|+|C|+|D|\), using filled areas of the tree alone.

Every other component is unbranched. By [2693] it meets distinct sides. A straight component is a perpendicular span; for a circular one the center must be on both supporting walls, forcing an interior quarter-circle at their common corner, of radius less than one. No horizontal span can cross the bottom-to-top tree. As \(T>1\) (that crosscut plus two positive arms), there is at most one extra vertical span. Write \(s\in\{0,1\}\) for its count. It must be entirely to the left of the tree by disjointness, connectedness and the tree's right tip. Thus it splits \(A\) alone.

As in [2997] §1, quarter disks at a common corner nest, and maximal disks at different corners have disjoint interiors: their wall routes cannot be nested or cover the entire boundary, and partial overlap would alternate the endpoints of disjoint proper crosscuts. No such disk contains any part of the tree or span: neither can be wholly within a disk based at two adjacent walls, and partial entry would cross the arc. Removing each maximal disk cuts off a corner of a single remaining Jordan face by a proper crosscut without disconnecting the rest. In particular there is one actual main chamber in each filled face after accounting for the possible span, with the pressure of its label on its tree or span arcs. Use \(p_A\) for the chamber on the tree side of the span if present; the chamber on the other side then also has pressure \(p_A\), by zero curvature. The four tree-face names need not a priori represent distinct labels.

Let \(Q\) be the union area of maximal disks and \(P\) the length of all quarter arcs including nested ones. The outer arcs alone give \(P\ge\sqrt{\pi Q}\) by summing square roots of the disk areas. The cap \(C\) remains untouched: its only wall interval is between the bottom tips. Thus \(c>0\) is all in one actual label. At most \(1+s\) labels occur in \(A\) outside the disks; each other label must fit entirely in the union of the remaining three faces and the disks. Consequently
\[
 L=T+s+P,\qquad Q<(2-s)^2/\pi,\qquad S\ge(3-s)r-Q.                    \tag{1}
\]
If \(s=0\), at most three labels occur in \(A,B,D\) outside the disks, so a label absent from those main chambers gives \(c+Q\ge r\). We also have
\[
                     S\ge c+(2-s)r-Q.                              \tag{1a}
\]
Indeed at most \(2+s\) labels occur in the main chambers of \(A,C\) combined; each remaining label must fit outside those chambers, hence in \(B,D\) and the disks. These are upper bounds on the number of labels, not assumptions of label connectedness.

## 2. Tilt and signed areas

Set \(\alpha=\pi/3,\ h=y_U,\ v=y_V,\ t=1-v,\ b=W-x_V\). Around each filled face with that face on the left, subtract the corner turns from \(2\pi\). Each triple contributes \(\pi/3\), each tip and rectangle corner \(\pi/2\). The signed smooth turns on \(A,B,C,D\) are respectively
\[
 -2\pi/3,\quad -\pi/6,\quad 2\pi/3,\quad \pi/6.
\]
Summing these defects above a strict pressure threshold cancels internal arcs; each crossing contributes its positive pressure drop times length. A threshold including \(A\) and excluding \(C\), or including \(A\) and excluding \(D\), or including \(B\) and excluding \(C\), would have nonpositive sum despite a positive crossing. Consequently
\[
 p_C\ge\max(p_A,p_B),\qquad p_D\ge p_A.                              \tag{2}
\]
An arm oriented toward a wall has signed turn \(\tau\in(-\pi,\pi)\): simplicity gives \(|\tau|<2\pi\) and the positive normal displacement is \(\ell\sin\tau/\tau\), with the straight limit. Its signed curvature is therefore \(\sin\tau\) divided by this displacement.

Orient the connector \(U\to V\), with \(A\) on the left. Measure its tangent clockwise from vertical up, so the tangent at tilt \(q\) is \((\sin q,\cos q)\). At \(U\) the two turns taken with \(C\) on the left are nonnegative by (2) and sum to \(2\alpha\). Write them \(\alpha+z,\alpha-z\), in left and right arm order, so \(-\alpha\le z\le\alpha\). At \(V\) the turns with \(D\) on the left are \(\alpha-\beta,\beta-\pi/6\), upper and right arm respectively, by the sum \(\pi/6\); since the first is nonnegative and below \(\pi\), \(-2\pi/3<\beta\le\alpha\). These choices make \(z,\beta\) the respective connector tilts modulo \(2\pi\): the left bottom arm directed out of \(U\) starts at bearing \(7\pi/6-z\), and the upper arm out of \(V\) starts at \(5\pi/6-\beta\), by their perpendicular final tangents and the stated turns (bearings counterclockwise from positive horizontal). The \(120^\circ\) cyclic orders then give the claim.

Put \(\lambda=p_B-p_A\). The pressure differences at \(U\) and \(V\) give
\[
 \lambda=\frac{\sin(\alpha+z)-\sin(\alpha-z)}h=\frac{\sin z}h
         =\frac{\sin(\alpha-\beta)}t-\frac{\sin(\beta-\pi/6)}b.    \tag{3}
\]
The connector has curvature \(-\lambda\), hence along it \(dq/d\ell=\lambda\), \(d(\sin q)/d\ell=\lambda\,dy/d\ell\). Thus \(\sin\beta=\lambda v\) without any monotonicity assumption. If \(\beta\le0\), the last expression of (3) is positive whereas \(\sin\beta\le0\). If \(\beta=\alpha\) the signs are again incompatible. Therefore \(0<\beta<\alpha,\ \lambda>0,\ z>0\). A threshold strictly between \(p_A,p_B\) contains \(B,C\), possibly \(D\), so the absolute connector turn is below \(2\pi/3\): the sum is at most \(2\pi/3\) and the \(AC\) crossing is also positive. Hence the lifts match with no extra turn and
\[
                0<z<\beta<\alpha,\qquad 0<h<v<1.                   \tag{4}
\]
In particular, when writing \(\sin z/h=\sin\beta/v\), the connector is the subarc between parameters \(z,\beta\) of the circle \(x=x_*+(1-\cos q)/\lambda,\ y=\sin q/\lambda\) for a suitable \(x_*\).

Define
\[
 J(u)=u/\sin u,\qquad M(u)=\frac{u-\sin u\cos u}{2\sin^2u},
 \qquad J(0)=1,\quad M(0)=0.
\]
A circular arc starting normally at a horizontal wall and turning by \(u>0\) toward the right, over normal rise \(d\), has length \(dJ(u)\). Its integral of \(W-x\) against the signed differential of normal displacement (\(dy\) from the bottom, \(-dy\) from the top) is
\[
                 (W-x_{\rm end})d+d^2 M(u).
\]
Indeed \(x=x_{\rm start}+R(1-\cos q)\), normal displacement \(R\sin q\), \(0\le q\le u\), \(R=d/\sin u\). The sign of the additional term reverses on leftward turning. This is a signed line integral even if the arc goes beyond a quarter turn.

Put
\[
 K(z)=M(\alpha+z)+M(\alpha-z),\quad
 F(z)=J(\alpha+z)+J(\alpha-z)-J(z).
\]
Subtract the two bottom integrals to obtain \(c=h^2K(z)\). The signed integral \(\int(W-x)\,dy\) along the left-bottom-tip to top crosscut equals \(S\) by Green's theorem (return along the right boundary route, giving clockwise orientation and zero added integral). For the connector subtract the bottom-to-\(U\) part of the algebraic circular extension from its bottom-to-\(V\) part. The \(U\) endpoint terms cancel. Adding the upper arm and writing lengths in the same variables gives
\[
\begin{aligned}
 S&= b+v^2M(\beta)+t^2M(\alpha-\beta)+h^2[M(\alpha+z)-M(z)],\\
 T&= bJ(\beta-\pi/6)+vJ(\beta)+tJ(\alpha-\beta)+hF(z).
\end{aligned}                                                       \tag{5}
\]
This subtraction uses no assertion of geometric feasibility for the extended arc.

## 3. A uniform cap debit

We show
\[
                         T-S\ge \pi/4+1.54\sqrt c-c.                \tag{6}
\]
First \(M'(u)=(\sin u-u\cos u)/\sin^3u\) is positive and increasing on \(0<u<\pi\), with limit \(1/3\) at zero. In fact the numerator of \(M''\) over \(\sin^4u\) is \(u(1+2\cos^2u)-3\sin u\cos u\); it vanishes at zero and has derivative \(4\sin u(\sin u-u\cos u)>0\). Also \(J'(u)=\sin u\,M'(u)\). Thus for \(0\le d\le1,\ 0\le u\le\pi/2\), minimizing at \(u=\arcsin d\) gives
\[
 dJ(u)-d^2M(u)\ \ge\ \int_0^d\sqrt{1-r^2}\,dr.
\]
The integrals for \(d=v,t\) sum to at least \(\pi/4\) by concavity and \(v+t=1\).

Next \(K(z)\ge K(0)=4\pi/9-1/\sqrt3>.8\), and on \([0,\alpha]\)
\[
 F'(z)=\sin(\alpha+z)K'(z)+\sin z\,\{M'(\alpha-z)-M'(z)\}.
\]
We have \(F'\ge .72K'\) throughout. For \(0\le z\le\pi/6\) the braces are nonnegative and \(\sin(\alpha+z)\ge\sqrt3/2\). For \(\pi/6\le z\le\pi/4\) use \(\sin(\alpha+z)>.96,\ K'\ge1-M'(\pi/6)>.62\); the negative contribution has magnitude at most \(.71(.43-1/3)\) since \(M'(\pi/4)<.43\). This is smaller than \((.96-.72).62\). For \(\pi/4\le z\le\pi/3\), \(\sin(\alpha+z)>.866,\ K'\ge M'(7\pi/12)-M'(\pi/6)>1.58-.38=1.20\); the negative contribution has magnitude at most \(.867(.53-1/3)<(.866-.72)1.20\), using \(M'(\pi/3)<.53\). These strict bounds use only elementary special angles. Consequently
\[
 F(z)\ge .72 K(z)+F(0)-.72 K(0)>.72K(z)+.828>1.54\sqrt{K(z)}
\]
by \(F(0)=4\pi/(3\sqrt3)-1\) and AM-GM. In (5) use \(J(\beta-\pi/6)\ge1\) and \(M(\alpha+z)-M(z)\le K(z)\). This proves (6).

## 4. Area accounting and the small-cap exception

Use \(\pi/4>.785\) and \(\sqrt r>.7359\). From (1) and (6),
\[
 L\ge s+(3-s)r+\pi/4+1.54\sqrt c-c+\sqrt{\pi Q}-Q.                 \tag{7}
\]
If \(c\ge r\), use (1a) instead of (1); the \(c\) terms cancel. Since \(Q<4/\pi<\pi\), this gives
\[
 L\ge s+(2-s)r+\pi/4+1.54\sqrt r\ge 2r+\pi/4+1.54\sqrt r>3.
\]
Henceforth \(c<r\).

**No span.** Here \(c+Q\ge r\). If \(Q\le r\), \(1.54\sqrt c-c\) is increasing on \([0,r]\), so replacing \(c\) by \(r-Q\) in (7) and using \(\sqrt\pi>1.54\) gives
\[
 L\ge 2r+\pi/4+1.54\sqrt r>3.
\]
If \(r\le Q<4/\pi\), then \(\sqrt{\pi Q}-Q>.7\) by concavity and the two endpoints, and \(1.54\sqrt c-c\ge0\), again giving \(L>3\).

**One span.** Write \(m=c+Q\), so \(m<r+1/\pi<.87\). If \(m\ge .02\), the terms after \(\pi/4\) in (7) sum to at least \(1.54\sqrt m-m>.19\) by concavity and the endpoints \(.02,.87\). Therefore \(L>3\).

Suppose finally \(m<.02\). Since \(K>.8\), \(h<.16\). The label in \(C\) cannot be either adjacent label \(A,B\), nor the label on the far side of the span: the latter has pressure \(p_A\), strictly below \(p_C\) by \(\sin(\alpha+z)/h>0\). Since its total area is at least \(r>c+Q\), that label must also occupy the main chamber of \(D\). Then
\[
 p_C-p_A=p_D-p_A,\qquad
 \frac{\sin(\alpha+z)}h=\frac{\sin(\alpha-\beta)}t.
\]
By (4) the first sine is at least \(\sqrt3/2\) and the second at most \(\sqrt3/2\); hence \(t\le h<.16\).

The right arm alone has length at least \(b\); the path from a bottom tip through \(U,V\) to the top is disjoint from its interior and costs at least one. Thus \(b\le1\) as \(T\le2\). The upper arm from \(V\) runs monotonically up and left, with setback \(t\tan((\alpha-\beta)/2)\). The right arm runs monotonically right with vertical displacement in magnitude \(b|\tan((\beta-\pi/6)/2)|\), since the respective turns are less than \(\pi/3,\pi/6\) in magnitude. The chord formulas follow from the half-angle of the circular turn and include the straight limit. Consequently the entire top-right face lies in a corner rectangle of width at most \(b+t/\sqrt3<1.10\) and height at most \(t+b\tan(\pi/12)<.43\). Even giving its entire filled area and all disks to the label in \(C\) yields
\[
                     r\le c+|D|+Q<.02+1.10(.43)<r,
\]
a contradiction. This exhausts both span statuses and proves the theorem.

## Scope and replay

[2997] supplies the larger two-triple setting at the equal-area comparison width; [3003] treats the distinct bottom-bottom/top-top word and is only methodological context here. The proof does not assume that any other marked word has been excluded. Run **python3 -IB verify.py** and compare [replay.txt](replay.txt) for the strict numerical comparisons by rational arithmetic. The proof of the inequalities over continuous ranges and the geometric reductions are analytic, not delegated to a numerical search. Public pins and byte hashes are recorded in [sources.tsv](sources.tsv).

[2673]: https://github.com/blakestone-x/math/blob/c32173aeb4c5503249be19f01f0e4fd1abed245f/Square-Partitions/rectangle-minimizer-regularity-finite-topology-2673/theorem.md
[2693]: https://github.com/blakestone-x/math/blob/664b3fbefc0f47755ebf591cf1e520d9d1c17d3c/Square-Partitions/rectangle-single-wall-component-sliding-2693/theorem.md
[2997]: https://github.com/blakestone-x/math/blob/42e33be43d52490e02663c878acc71ba22ba9fc5/Square-Partitions/four-label-W0-two-junction-spanning-tree-2997/theorem.md
[3003]: https://github.com/blakestone-x/math/blob/af2f12d9071940db9da2973678d6885c293f9dc9/Square-Partitions/four-label-W0-marked-word-0022-3003/theorem.md
