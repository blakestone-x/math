# The least-perimeter division of every rectangle into three equal areas (2951)

Let \(Q_W=(0,W)\times(0,1)\), where \(W\ge1\) is the ratio of the long to the short side. Consider all labeled BV partitions into three sets of area \(a=W/3\), with no connectedness assumption. Count each internal interface once and count no wall length. Put
\[
 g=\frac{\pi}{6}+\frac{\sqrt3}{4},\qquad W_*=\frac32(2-g).
\]

**Theorem.** The exact minimum is
\[
 \boxed{\,\min\{2,\; 2W/3+\pi/6+\sqrt3/4\}\, .}
\]
If \(1<W<W_*\) all minimizers, up to reflection and label permutation, are the following curved Y: split the region left of
\[
 x=f(y):=\frac{2W}{3}-g+\sqrt{1-\min(y,1-y)^2}
 \tag{1}
\]
into its lower and upper halves by \(y=1/2\), and assign the rest to the third label. At \(W=1\), rotations also give minimizers; all minimizers are in this same square-isometry orbit up to labels. At \(W=W_*\), the curved Y and the three equal vertical strips are exactly the two types. Above \(W_*\) the strips are the only minimizers, up to label permutation. All statements about sets are modulo null sets.

In particular the exact square interface minimum is \(2/3+\pi/6+\sqrt3/4=1.62327814\ldots\), and the strip onset is \(W_*=1.56508278\ldots\). For an arbitrary short side multiply the length formula by that side. This is the three-label problem only. The square value and equality classification are an independent rederivation of the result already stated with a separate proof argument in [Aishvar's square draft][aishvar]. The rectangle theorem here treats the entire aspect range and the transition between its two minimizing shapes.

## 1. Upper bounds and a pressure debit

The vertical-strip competitor has length 2. For (1), write \(w=2W/3\). The curve stays strictly between the left and right walls: \(w\ge2/3\), \(g-\sqrt3/2<2/3\), and \(1-g<W/3\). Its mean \(x\)-coordinate equals \(w\), since \(2\int_0^{1/2}\sqrt{1-t^2}\,dt=g\), and reflection in mid-height gives equal areas to the two left labels. Each arc has radius one and turn magnitude \(\pi/6\), so the length is \(\pi/3+f(1/2)=w+g\). In particular \(L\le2\), and \(L\le2W/3+g\).

Take an actual global minimizer, represented by the regular finite graph of [2673][regular]. Use \(\lambda_i=P(E_i;Q_W)\) for each whole label, not for a component, and let \(N\) be the number of interior triples. We first work on \(1\le W\le W_*\). Every set that is a union of actual geometric chambers and has relative area fraction in \([1/3,2/3]\) has relative perimeter at least 1. Indeed compress horizontally to the unit square, which preserves fractions and cannot increase curve lengths, and apply [2599 v3][cut] to the oriented boundary-chain cut of that union. If needed give each geometric chamber its own auxiliary label before taking the union: its actual oriented boundaries give one complete wall traversal, each interface is paired oppositely, and Green area is ordinary area. Relative compression of the regular finite graph has no wall-trace ambiguity. The lower bound is \(\min(1,\sqrt{\pi/3})=1\). This applies in particular to each of the three labels, and will also apply after adding a corner chamber to a label.

Thus \(\lambda_i\ge1,\ \sum_i\lambda_i=2L\), and \(L\le2W/3+g\). Define \(c=2(1-g)\) and \(M=4a-c\). Increasing the largest \(\lambda_i\) if necessary to make the sum \(2(2W/3+g)\) gives
\[
 \lambda_i\le M,\qquad S:=\sum_i\lambda_i^2\le2+M^2 .
 \tag{2}
\]
In fact the increasing vector \((1,1,M)\) majorizes the raised vector; both have the same sum, and square is convex.

Let \(p_i\) be the stationary label pressures, with \(\kappa=p_i-p_j\) on an edge oriented with \(i,j\) on the left and right, and set \(q_i=p_i-\frac13\sum_jp_j\). By the gradient-rectangle identity [2671][gradient], regrouping whole-label areas and edge lengths, \(XY/W=\sum_i a q_i^2-\frac12\sum_i\lambda_i q_i+N\sqrt3/4\), where \(X+Y=L\), \(X,Y\ge0\). Complete the square in \(q_i\), using \(\sum_iq_i=0\), and use \(XY\le L^2/4\) to obtain
\[
 \sum_i a\left(q_i-\frac{\lambda_i-2L/3}{4a}\right)^2
 \le \frac{S}{16a}-\frac{\sqrt3}4N .
 \tag{3}
\]
Indeed the subtracted square of the shifted perimeter vector is \((S-4L^2/3)/(16a)\), which cancels \(L^2/(4W)\) since \(W=3a\). All inputs apply to a regular minimizer with fragmented labels as well.

Put \(z=1/a\). For \(1\le W\le W_*\) one has \(19/10\le z\le3\) and \(86/1000<c<87/1000\). Nonnegativity in (3) and (2) give
\[
 N\le \frac{(2+c^2)z+16/z-8c}{4\sqrt3}<2 .
 \tag{4}
\]
The numerator is convex in \(z>0\); its two endpoint bounds are less than \(12<8\sqrt3\). Thus \(N\le1\).

If \(N=1\), Cauchy–Schwarz on the difference of two residual coordinates of (3) shows
\[
 |p_i-p_j|
 \le \frac{M-1}{4a}+\sqrt{\frac2a\left(\frac{2+M^2}{16a}-\frac{\sqrt3}4\right)}
 = 1-\frac{(1+c)z}{4}+
     \sqrt{\,2-(c+\sqrt3/2)z+(2+c^2)z^2/8\,}
 < \frac{77}{50}<\frac{\pi}{2}.
 \tag{5}
\]
For the last strict comparison the displayed function of \(z\) is convex: the square-root quadratic has \(4AC-B^2=5/4-\sqrt3c>0\), in notation \(Az^2+Bz+C\); hence it is positive and its square root has nonnegative second derivative. The rational endpoint comparisons, together with (4), are independently checkable in the arithmetic companion. Since \(L\le2\), every edge of a one-triple minimizer has turn magnitude strictly below \(\pi\). We will use the pressure contrast only when \(N=1\).

## 2. Eliminate extra components, with fragmented labels allowed

By [2693][sides], every connected internal interface component touches at least two different sides. In particular no closed isolated curve or one-wall component is present. With no triple in a component, it is a single arc joining distinct wall tips. Perpendicularity implies it is either a straight full-span segment joining opposite parallel walls, or a quarter-circle centered at the common corner of two adjacent walls. Indeed the center of a nonstraight arc lies at the intersection of the supporting wall lines; in the adjacent case only the interior quarter-circle stays in the rectangle. A straight segment perpendicular to two walls requires parallel walls. Tips lie on open sides so the quarter-circle cuts off just the corner and does not meet a different wall.

Suppose first \(N=0\), and let \(s\) be the number of spanning segments. If \(s\ge2\), then \(L\ge2\); equality is possible only for exactly two length-one segments and nothing else, so, since \(W>1\) in the only relevant tie at \(W_*\), these are vertical. For \(W=1\) the competitor (1) has length less than 2. If \(s\le1\), the spanning cuts give \(s+1\) rectangular slabs. Within each slab the corner disks of maximal radius at their particular original corners are disjoint, and the part outside these disks is one chamber. Here each quarter-circle is a proper crosscut; caps from distinct corners cannot contain another original corner. If two distinct maximal caps overlapped, either their proper crosscuts would meet or the wall endpoints would alternate around the slab. Indeed the wall intervals through distinct corners cannot contain one another, and overlap of two such intervals without containment gives alternating endpoints. Both possibilities contradict disjointness of the regular graph. Removing the disjoint caps successively cuts off one Jordan disk at a time, leaving the outside connected. All cuts inside a maximal cap are concentric at its own corner: a cut from a different corner cannot enter it without crossing its boundary arc, and a spanning segment cannot lie in or cross a cap. Thus at each corner the areas \(u_j\) between successive concentric arcs, beginning with the innermost cap, are actual geometric chamber areas. Each is at most \(a\). The \(j\)-th quarter-circle has length
\[
 \sqrt{\pi\sum_{k\le j}u_k}\ge\sqrt\pi\,u_j/\sqrt a .
\]
At most \(s+1\) labels occur in the outside chambers, so the areas \(u_j\) add to at least \((2-s)a\). Consequently \(L\ge s+(2-s)\sqrt{\pi a}>2\) since \(a\ge1/3\). This exhausts \(N=0\), with fragmentation permitted.

Now suppose \(N=1\). The component at the triple is a Y with three distinct wall tips: a loop at its vertex would leave at most one wall tip, contrary to [2693][sides]. Every other component is still an unbranched full-span segment or quarter-circle. We will use that **the Y has length strictly greater than one**. If it reaches opposite walls, its path between those walls has length at least one and the third arm is positive. Otherwise, by [2693][sides] it reaches precisely two adjacent sides. The two tips farthest from their common corner, one on each side, are connected by a proper crosscut through the triple. The third tip is closer to the corner on one side, and its arm is on the corner side of this crosscut by Jordan separation. The corner disk bounded by the crosscut and the two corner wall runs has three \(+\pi/2\) turns (two tips and corner) and a \(-\pi/3\) turn at the triple (it encloses the two local sectors next to the third arm). Its positively oriented smooth turning is \(5\pi/6\). By (5) even the crosscut alone has length \(>5/3\). This argument concerns the actual Y inside the full rectangle and does not require its exterior chamber to avoid other walls.

A full-span segment alongside the Y would therefore give \(L>2\). Any unbranched quarter-circle would have length \(\pi/(2|\kappa|)>1\) by (5), again giving \(L>2\) together with the Y. Thus there are **no other components**. The augmented Y divides the rectangle into exactly three Jordan chambers (e.g. add one proper two-arm crosscut and then its remaining arm, dividing one of the two resulting regions). Since all three labels have positive area, each occupies one entire chamber. No connectedness hypothesis has been used to reach this point.

## 3. Y with only two contacted sides

If its sides are adjacent, use the same corner-side construction as above. The corner disk consists of the two enclosed chambers, one a corner chamber and the other on a single wall. The outside chamber has relative perimeter equal to that of the corner disk. Double reflection in the two walls for the corner chamber and for the corner disk, and single reflection for the one-wall chamber, give by planar isoperimetry
\[
 2L\ge \sqrt{\pi a}+2\sqrt{2\pi a}.
 \tag{6}
\]
Indeed the disk has area \(2a\) and two adjacent wall contacts. Reflection doubles area and relative perimeter on each wall used; the arcs on those walls cancel, and these enclosed sets meet no other wall. The lower bound on \(L\) from (6) exceeds the curved competitor: for \(W\le11/10\) it exceeds \(19/10\) while \(2W/3+g<17/10\); for \(W\ge11/10\) it exceeds 2.

Next let the Y reach just two opposite walls. Rotate or reflect so that they are \(y=0,H\), with a single bottom tip and two top tips; here \(H\ge1\). Put the triple at \((x,y)\), where \(0<y<H\). Write the outgoing stem bearing as \(-\pi/2+\delta\), with \(-\pi<\delta<\pi\) chosen by its actual turn \(-\delta\) to the bottom perpendicular. The other bearings in cyclic order are \(\pi/6+\delta\) and \(5\pi/6+\delta\). Their order is also the order of the corresponding top tips by embeddedness: disjoint arms between a small circle about the triple and the rectangle wall preserve cyclic order. The two top turns are therefore congruent to \(\pi/3-\delta\) and \(-\pi/3-\delta\), respectively.

For an outgoing arc of constant signed curvature whose final tangent is the outward normal at a wall and whose normal rise is \(h>0\), the curvature equals \(\sin\tau/h\), where \(\tau\) is its signed turn. This follows by integrating the normal component to get \(h=\ell\sin\tau/\tau\), with the continuous straight case. Outgoing signed curvatures sum to zero around the triple, since they are cyclic pressure differences. Substitution gives
\[
 \frac{\sin(\pi/3-\delta)+\sin(-\pi/3-\delta)}{H-y}
  -\frac{\sin\delta}{y}=0 .
\]
Thus \(\sin\delta=0\), and \(\delta=0\) in its chosen branch. The top arcs have actual turns \(+\pi/3,-\pi/3\) by the strict minor-turn bound, and the stem is vertical. Write \(h=H-y\). Their common radius is \(2h/\sqrt3\). The top chamber is the triangle of depth \(h\) and base \(2h/\sqrt3\) plus two positive circular segments, giving exact area
\[
 a=h^2(4\pi/9-1/\sqrt3).
\]
The length is \(H+(4\pi/(3\sqrt3)-1)h\). Since \(4\pi/9-1/\sqrt3<83/100\) and \(4\pi/(3\sqrt3)-1>7/5\), this is longer than the curved competitor: for \(W\le27/20\) it exceeds \(1+(7/5)(63/100)=1.882\) while \(2W/3+g<1.857\); for \(W\ge27/20\) it exceeds \(1+(7/5)(73/100)>2\). The bounds for \(h\) follow from \(a\ge1/3\) and \(a\ge9/20\), respectively. These two-wall patterns cannot minimize.

## 4. Three different contacted sides: exact reflection rigidity

Arrange the opposite sides at \(y=0,H\), the third side at \(x=0\), and the remaining side at \(x=U\). Here \(\{U,H\}=\{W,1\}\), so \(U<\sqrt3 H\) throughout \(1\le W\le W_*\). Let the triple be \(P=(x,y)\). The arm reaching the left wall, oriented out from the triple, has start bearing \(\pi+\delta\) and actual turn \(-\delta\), \(|\delta|<\pi\), to perpendicular left. By cyclic order at the wall and triple, the upper and lower arms have start bearings \(\pi/3+\delta\) and \(-\pi/3+\delta\) modulo \(2\pi\). Their turns are congruent to \(\pi/6-\delta\) and \(-\pi/6-\delta\). The curvature-sum equation, using the normal rise as in §3, is
\[
 \frac{\sin(\pi/6-\delta)}{H-y}
 +\frac{\sin(-\pi/6-\delta)}{y}
 -\frac{\sin\delta}{x}=0 .
\]
In particular \(\cos\delta\ne0\), and
\[
 \tan\delta=\frac{2y-H}{\sqrt3 H+2y(H-y)/x}.
 \tag{7}
\]
Consequently either \(|\delta|<\pi/6\) or \(|\delta|>5\pi/6\). The latter is impossible: if \(\delta>5\pi/6\), the upper arm has actual minor turn \(\pi/6-\delta\) of magnitude \(>2\pi/3\); if \(\delta<-5\pi/6\), use the lower arm instead. The indicated arm together with the stem would already have total absolute turn \(>\pi\), impossible since \(\sum|\tau_e|\le(\max|p_i-p_j|)L<\pi\). Thus the two other actual turns are precisely the indicated representatives in the short branch.

Suppose \(y>H/2\). Then \(0<\delta<\pi/6\). The left tip of the stem has ordinate \(y-x\tan(\delta/2)>H/2\), because (7), \(\tan(\delta/2)<\tan\delta/2\), and \(x<\sqrt3 H\) give
\[
 x\tan(\delta/2)<\frac{x(2y-H)}{2\sqrt3 H}<y-H/2 .
\]
The stem is monotone in both coordinates and remains above mid-height. Let \(A\) be the upper-left chamber, and reflect the lower-left chamber \(B\) across \(y=H/2\). The reflected lower arm now starts at \((x,H-y)\) and reaches the top; the original upper arm starts at \((x,y)\) and reaches the top. Both are graphs of increasing abscissa versus height, since their tangent bearings lie in \((0,\pi/2]\). Write
\[
 h_+=H-y,\qquad h_-=y,\qquad
 b_+=\pi/6-\delta,\qquad b_-=\pi/6+\delta,\qquad
 \kappa_\pm=\sin b_\pm/h_\pm .
\]
The arm functions \(X_+(z),X_-(z)\) are defined respectively on \([y,H]\) and \([H-y,H]\), and are the portions of circles with horizontal radii at the top wall, curving to the left as traversed upward. In particular
\[
 X_\pm(H)-x=h_\pm\tan(b_\pm/2),\qquad
 X_\pm'(z)=\frac{\kappa_\pm(H-z)}
                 {\sqrt{1-\kappa_\pm^2(H-z)^2}} .
 \tag{8}
\]
The endpoint formula is the tangential-to-normal chord ratio for a turn \(b_\pm\); the derivative formula follows from the right-hand graph of the circle whose center has ordinate \(H\). Since \(h_->h_+\) and \(b_->b_+\), \(X_-(H)>X_+(H)\). By the pressure equation, \(\kappa_+-\kappa_-=\sin\delta/x>0\), and hence \(X_-'(z)<X_+'(z)\) for \(y<z<H\). Comparing backwards from the top proves \(X_-(z)>X_+(z)\) on \([y,H]\).

The reflected lower-left chamber has horizontal fibers from the left wall to \(X_-(z)\) for all \(z\ge H/2\), since its reflected stem is entirely below mid-height. The upper-left chamber has no fibers below its left tip and has fiber endpoint at most \(x\) below height \(y\), where its right boundary is still its stem; for \(z\ge y\) its endpoint is \(X_+(z)\). It follows that the reflected \(B\) strictly contains \(A\) up to null sets, with positive excess area above height \(y\). This contradicts equality of their areas. Reflecting first in \(y=H/2\) gives the same contradiction when \(y<H/2\). Thus \(y=H/2\) and \(\delta=0\).

The stem is now horizontal and the two symmetric arms turn by \(+\pi/6,-\pi/6\) outward from the triple, each with radius \(H\). For some \(s\), the curved boundary is \(x=s+\sqrt{H^2-\min(y,H-y)^2}\). The mean abscissa has to be \(2U/3\) by the two left areas, so \(s=2U/3-gH\). The two arc lengths add to \(\pi H/3\), and the stem ending at their meeting point has length \(s+\sqrt3 H/2\). Consequently this orientation has total length \(2U/3+gH\). It is exactly (1) when \(H=1,U=W\), and the rotated value is \(2/3+gW\). Since \(g>2/3\), the latter is greater by \((g-2/3)(W-1)\) whenever \(W>1\), and is a square rotation when \(W=1\).

## 5. Finish all aspects and identify the candidates

For \(1\le W\le W_*\), existence and the preceding exhaustive regular-minimizer analysis leave only the curved Y of (1), or, at equality with length 2, the two vertical interfaces of the three strips. Both competitors have the claimed lengths, proving the minimum and all equality cases on this range.

If \(W>W_*\), compress horizontally to \(W_*\). This preserves the fractions and cannot increase length, so a length below 2 is impossible. For a minimizer of length 2, equality under this strict horizontal compression forces every internal tangent to be vertical almost everywhere (apply the strict Euclidean length inequality to any tangent with a nonzero horizontal component). Consequently every label has vanishing vertical distributional variation and is independent of height almost everywhere. In one dimension it then gives exactly two internal jumps and three labels of positive area, so it is precisely the three full-height strips. This also proves global optimality for every aspect without any large-width topology assumption.

## References and replay

[Tomonaga and Bleicher through Cox–Flikkema][cox] are the square candidate antecedents; §3.2 and Table 1 of Cox–Flikkema give the numerical square entry \(9.740\) when each cell has area one and the boundary is counted once. Our expression in those units is \(\sqrt3(4+2/3+g)=9.73980345\ldots\), confirming that candidate rather than claiming its discovery. [Cañete–Ritoré][disk] concern a disk, [Corneli et al.][torus] the flat torus and infinite free strip, and [Sroysang–Wichiramala][rects] a rectangular-component enclosure problem. [Orden][orden] treats the triangle and the hexagon, not this curved rectangle candidate. [Aishvar, *Three and five equal areas in a square*, §§5 and 11][aishvar] (public source at commit 17450a0, 2026-12-14 04:27 UTC) gives the same square-three value and uniqueness in its summed-cell-perimeter convention, using a different signed-area path-pricing argument. Its stated domains are squares; this rectangle derivation does not use that draft as a proof input. Literature checked 2026-12-14; no priority or external peer-review claim is made. The arithmetic replay certifies the displayed interval comparisons and normalizations, not the geometric proof. Run \(\texttt{sha256sum -c SHA256SUMS}\) and \(\texttt{python3 -IB verify.py | diff -u replay.txt -}\).

[regular]: https://github.com/blakestone-x/math/blob/c32173aeb4c5503249be19f01f0e4fd1abed245f/Square-Partitions/rectangle-minimizer-regularity-finite-topology-2673/theorem.md
[gradient]: https://github.com/blakestone-x/math/blob/9930c3408129eaf91ab5c6560c908d98debe597d/Square-Partitions/gradient-rectangle-stationary-identity-2671/README.md
[sides]: https://github.com/blakestone-x/math/blob/664b3fbefc0f47755ebf591cf1e520d9d1c17d3c/Square-Partitions/rectangle-single-wall-component-sliding-2693/theorem.md
[cut]: https://github.com/blakestone-x/math/blob/265818666028b388ebe713c6e9c32ae335ab0211/Square-Partitions/ten-square-signed-wall-chain-cut-2599/README.md
[cox]: https://www.combinatorics.org/ojs/index.php/eljc/article/view/v17i1r45
[disk]: https://www.ugr.es/~ritore/preprints/0307207.pdf
[torus]: https://arxiv.org/abs/math/0308262
[rects]: https://thaijmath.com/index.php/thaijmath/article/view/68
[orden]: https://aixiv.online/abs/2612.04114
[aishvar]: https://github.com/aishvar/square-partition/blob/17450a039deaec61f5935451dff2e1f317875102/regular-polygons/source/square-extensions.tex
