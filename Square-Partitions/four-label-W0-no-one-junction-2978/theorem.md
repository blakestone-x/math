# No one-junction minimizer at the four-block aspect (2978)

Put \(g=\pi/6+\sqrt3/4\), \(W_0=6-4g\), and \(a=W_0/4\). Partition the open rectangle \((0,W_0)\times(0,1)\) into four labels of area \(a\), allowing any labeled BV partition and fragmented labels. Count each interior interface once and do not charge the walls.

**Theorem.** No global minimizer in this problem has exactly one interior triple junction. This excludes that sector only. It does not decide the sectors with two or three junctions, identify the exact strip onset, or assert connectedness of arbitrary minimizing labels.

## 1. Actual components and the captured-area ledger

A minimizer has \(L\le3\) by the three full-height strip cuts. Use the finite free-wall representative and stationary label pressures of [2673][regular]. Every internal component contacts at least two different sides by [2693][sides]. With precisely one triple, its component is a Y with three distinct perpendicular wall tips: a loop using two of the triple's half-edges would leave at most one wall contact. Every other component is an orthogonal full span or a corner quarter-circle. Indeed, between parallel opposing walls the orthogonal interface is straight; at two perpendicular walls the circle center is their intersection and only the interior quarter-circle lies in the rectangle. These are the same unbranched facts as in [2951 §2][equal]. In particular each quarter-circle has radius \(<1\), since one of its wall rays lies on an original side of length one and its tip lies in that open side.

Spans are disjoint parallel segments and divide the rectangle into slabs. An ordinary corner cap is the disk region cut off by its quarter-circle and the rectangular corner wall intervals. If the Y contacts two adjacent sides only, also use the corner disk bounded by its two-arm path between the farthest tip on each side and the corner wall intervals. Its third arm is on the corner side by proper-crosscut separation. That arm divides the disk into a corner region and a region touching only one side, since its tip is closer than the other tip on that side.

At one corner these disks are nested: their proper crosscuts are disjoint, so the farthest-tip order on both sides agrees by Jordan separation. Disks from different corners cannot overlap: neither wall interval through one corner contains a different corner, and partial overlap of two such wall intervals without containment would give alternating crosscut endpoints. A span cannot cross or lie inside such a disk, because it cannot end on the two adjacent walls bounding the disk. Each disk therefore lies within one slab. Removing the maximal such disks cuts off one Jordan disk at a time, leaving outside one chamber per slab unless the Y reaches opposite walls. Where a quarter-circle encloses another disk, use its own outer arc to charge the shell between its disk and the next disk at that corner; this shell is one actual chamber. A shell of actual area \(u\le a\) has outer arc length at least \(\sqrt{\pi u}\ge\sqrt\pi\,u/\sqrt a\). When that next disk is a Y disk this is the shell outside the whole Y disk, not either inside Y region. If the quarter-circles lie inside an adjacent-wall Y disk, they lie in its corner region: a quarter disk cannot fit in the other region, which touches only one wall. This exhausts the nesting possibilities and uses geometric chambers, not connected labels.

When the Y reaches opposite walls, every corner cap is disjoint from the Y: a connected Y with opposite-wall tips cannot be contained in a corner disk, and cannot cross its proper crosscut. Each cap lies inside one of the regions separated by the Y and any spans. Filling each maximal quarter disk by that region's exterior label leaves the Y and spans unchanged. Denote by \(C\) the total area captured in the maximal disks, and by \(P\) the total original length of all quarter-circle arcs. Their outer charged lengths give
\[
                       P\ge \sqrt{\pi C}.                       \tag{1}
\]
More precisely each maximal disk has area at most \(s_0=\pi/4\) by the radius bound, and its outer arc costs the square root of \(\pi\) times its area. Therefore
\[
 P\ge \pi/2+\sqrt{\pi(C-\pi/4)}\qquad (\pi/4\le C\le\pi/2).      \tag{2}
\]
For this fixed total, the sum of the square roots under the individual cap \(s_0\) is minimized by filling one entry to \(s_0\) and putting the remainder in one entry: transfer from a smaller positive entry to a no-smaller entry until one reaches an endpoint, using concavity at each transfer. A lower bound in (2) at a specified \(C\) also applies to any larger captured total, by decreasing some of the actual disk area values to that specified total before applying the inequality. Nested lengths may only increase \(P\). In particular \(C\) is the area of the disjoint maximal disks, not a sum that includes their descendants again.

## 2. A Y reaching just two adjacent sides

Write \(s\) for the number of spans. If \(s\ge3\) their length and the positive Y length already exceed 3. For \(s\le2\) there are at most \(s+1\) outside chambers, of area at most \(a\) each, so the actual captured regions have combined area at least \((3-s)a\). Let \(A,B\le a\) be the actual areas of the corner and one-wall chambers cut off inside the Y disk, excluding any inner quarter pockets. Fill the inner quarters in the corner chamber for the following reflection bound; its filled mass is at least \(A\), while \(B\) is unchanged. Double reflection for the filled corner region and the entire Y disk, and single reflection for the one-wall region, give
\[
 L_Y\ge \frac{\sqrt\pi}{2}\big(\sqrt A+\sqrt{2B}+\sqrt{A+B}\big)
          \ \ge\ c_0\sqrt\pi\,\frac{A+B}{\sqrt a},\qquad
 c_0=\frac{1+2\sqrt2}{4}.                                      \tag{3}
\]
The perimeter sum of those three regions is twice \(L_Y\); each reflection is across exactly the outer walls belonging to the region. The last inequality follows by subtracting the right side and checking the resulting concave function after \(A/a,B/a\in[0,1]\) is restricted to the four vertices. Charge all inner pockets and other quarter shells to their own arcs as in §1. They pay at least the same coefficient per area, since \(c_0<1\). Hence
\[
                     L\ge s+(3-s)c_0\sqrt{\pi a}>3 .
\]
The arithmetic companion verifies \(c_0\sqrt{\pi a}>1\). This settles every adjacent-only Y without requiring its chamber labels to be unique outside that disk.

## 3. Angular and area formulas for the other Ys

An outgoing wall arm whose entire signed turn is \(\tau\) and length \(\ell\) has positive displacement toward its wall in the outward normal direction, namely \(h=\ell\sin\tau/\tau\), with the usual straight limit. This follows by integrating its angle ending at the outward perpendicular. Simplicity gives \(|\tau|<2\pi\), and \(h>0\) gives \(|\tau|<\pi\). Thus every wall arm here is minor, independently of the magnitude of the pressures.

If the Y reaches only two opposite walls at distance \(H\), use a single bottom tip and two top tips. As in [2951 §3][equal], but without any equal-mass premise, let the initial stem bearing be \(-\pi/2+\delta\), with actual turn \(-\delta\), \(|\delta|<\pi\). The other start bearings are \(\pi/6+\delta,5\pi/6+\delta\), in top tip order by noncrossing. Their turns are congruent to \(\pi/3-\delta,-\pi/3-\delta\). The outgoing curvatures are \(\sin\tau/h\) and sum to zero by the pressure differences. This gives
\(-\sin\delta/(H-y)-\sin\delta/y=0\), hence \(\delta=0\). The stem is vertical in these coordinates, the upper turns are \(\pm\pi/3\), and the cap area \(A_{\rm top}\) and its depth \(h\) satisfy
\[
 A_{\rm top}=(4\pi/9-1/\sqrt3)h^2,\qquad
 L_Y=H+(4\pi/(3\sqrt3)-1)h
       \ge H+\frac75\sqrt{A_{\rm top}/.83}.                      \tag{4}
\]
The area follows by adding the two equal circular segments to the cap triangle, or from the exact calculation in [2951]. These formulas apply to the filled Y because its interfaces and physical tips have not changed.

A Y reaching three sides and containing a path between the two short sides of the original rectangle has \(L_Y\ge W_0\). For a Y reaching the two long sides and one short side, use \(y=0,1\) and stem wall \(x=0\), with triple \((x,y)\). Set \(b_0=\pi/6\). The stem starts at bearing \(\pi+\delta\), with actual turn \(-\delta\), and the upper/lower turns are congruent to \(b_0-\delta,-b_0-\delta\), respectively, by cyclic order. Pressure compatibility as in [2951 §4][equal] gives exactly
\[
            \tan\delta=\frac{2y-1}{\sqrt3+2y(1-y)/x}.
\]
Thus \(|\delta|<\pi/6\) or \(|\delta|>5\pi/6\). The latter is impossible just from the wall positions. If \(\delta>5\pi/6\), the left tip has height \(y-x\tan(\delta/2)>0\). The lower arm then has actual minor turn \(\tau=2\pi-\pi/6-\delta>5\pi/6\), so its bottom tip has abscissa \(x-y\tan(\tau/2)>0\). The two inequalities respectively force \(y>(2+\sqrt3)x\) and \(x>(2+\sqrt3)y\), impossible. The other sign is reflected. This uses only the actual minor turns; both tip formulas are the tangential/normal chord ratios.

Let \(A_B,A_A\) be the filled lower-left and upper-left masses. Put \(T=A_A+A_B\), \(\Delta=A_B-A_A\), \(F(t)=(t-\sin t\cos t)/\sin^2t\) extended oddly with \(F(0)=0\). The actual arc graphs give
\[
 \begin{split}
 A_B&=xy+y^2 F(b_0+\delta)/2-x^2F(\delta)/2,\\
 A_A&=x(1-y)+(1-y)^2 F(b_0-\delta)/2+x^2F(\delta)/2,\\
 L_Y&=x/\operatorname{sinc}\delta
     +(1-y)/\operatorname{sinc}(b_0-\delta)
     +y/\operatorname{sinc}(b_0+\delta).                         \tag{5}
 \end{split}
\]
Here \(\operatorname{sinc}(0)=1\). For a rising circle graph of height \(h\) and positive turn \(b\), integrate the abscissa in excess of its starting abscissa: the integral is \(h^2\int_0^1[\sqrt{1-z^2\sin^2b}-\cos b]/\sin b\,dz=h^2F(b)/2\). Apply this to the arms and to the stem, rotating by a quarter turn and retaining the sign \(-F(\delta)\) for the lower-left stem contribution. This proves (5) for all short-branch signs and through zero angles.

Two length comparisons from (5) will be useful. First,
\[
                               L_Y>T+7/10.                       \tag{6}
\]
Indeed the stem term is at least \(x\). For each arm \(h\le1,\ b\in[0,\pi/3]\), the remaining contribution to \(L_Y-T\) is at least \(h[b/\sin b-F(b)/2]\), continuously at zero. When \(b\le\pi/4\) the bracket is at least \(1-F(\pi/4)/2>7/10\); for larger \(b\) it is at least \(\pi/(2\sqrt2)-F(\pi/3)/2>7/10\), using the increasing \(F\) and \(b/\sin b\). The arm heights sum to one.

A second bound, in the narrower range \(2a-1/\pi\le T\le2a+1/\pi\), is
\[
                              L_Y\ge T+g-|\Delta|.                \tag{7}
\]
To check it, use reflection to take \(y\ge1/2\). For fixed \(T\) solve the sum in (5) for \(x=x(y)>0\) for \(y\) from \(1/2\) through its actual value. At fixed \(y\), the sum increases strictly in \(x\), since \(\delta_x\ge0,\ y\ge1/2\) and \(F'\) is increasing on positive angles. The last fact follows because the numerator of \(F''/2\) is \(t(1+2\cos^2t)-3\sin t\cos t\), whose derivative is \(4\sin t(\sin t-t\cos t)>0\). As \(x\downarrow0\) the sum is at most \(F(\pi/3)/2<T\), and as \(x\to\infty\) it tends to infinity. Also \(T_y\ge0\) at fixed \(x\) for \(y\ge1/2\): the direct term \(yF(b_0+\delta)-(1-y)F(b_0-\delta)\) is nonnegative, as is the coefficient of \(\delta_y>0\). Thus \(x(y)\) is nonincreasing. In this whole family \(x\ge T-F(\pi/3)/2>.35\) and \(x\le T<\sqrt3\). The arms fit a common wider rectangle of height one; the stem's left tip remains inside the wall (for \(y>1/2\), \(x\tan(\delta/2)<y-1/2\) by \(x<\sqrt3\)). They are actual embedded stationary branches: the pressure differences satisfy the sum equation and the normal and triple-angle compatibilities everywhere. There is no assumption about optimality or a competitor being admissible in the original width along this auxiliary family.

The two stem-side mass difference is positive when \(y>1/2\), since subtracting (5) gives
\[
          \Delta>x(2y-1)-x^2F(\delta)
                  >x(2y-1)(1-x/\sqrt3)>0,
\]
using \(F(\delta)<\tan\delta\) and the positive difference of the arm terms. The first inequality here may be equality at the symmetric \(y=1/2\), where \(\Delta=0\). At fixed \(T\) and fixed auxiliary rectangle, first variation gives
\(dL_Y/dy=-u(y)\,d\Delta/dy\), where \(u(y)=\sin\delta/(2x)\). Indeed \(p_A-p_B=\sin\delta/x\) by the same pressure equation, and \(dA_B=-dA_A=d\Delta/2\). This first-variation sign can also be checked by the curvature-normal formula on each arm; the endpoints cancel by wall perpendicularity and triple balance. The function \(u\ge0\) is nondecreasing along this family: at fixed \(x\) the angle increases with \(y\), at fixed \(y\) the quantity \(u\) decreases with \(x\), as seen by writing its denominator as \(2\sqrt{(\sqrt3x+2y(1-y))^2+((2y-1)x)^2}\) with numerator \(2y-1\). Since \(u\le1/(4x)<1\), integration by parts starting at \(y=1/2\), where \(L_Y=T+g\) and \(\Delta=0\), yields (7). Reflection covers negative \(\Delta\).

## 4. Spend every remaining possible component

For a Y reaching opposite walls, \(L_Y>1\) because the path between them has length at least one and the third arm is positive. Two spans plus the Y cost \(>3\); a single horizontal span costs \(W_0>2\) and is also impossible. If there is a span it is one vertical unit segment, and the Y cannot also contact both short sides, because it would cross that span.

With this one span, \(P<1\) and (1) gives \(C<1/\pi<a\). The four remaining exterior chambers then have all four labels distinctly: otherwise an entire label of area \(a\) would be captured. Filling the quarter disks transfers at most \(C\) in total. In particular each filled area is the corresponding \(a\) minus its label's trapped mass plus its filled mass. Both trapped and filled mass vectors have total \(C\). Thus for a three-wall Y, \(2a-C\le T\le2a+C,\ |\Delta|\le2C\), and for a two-opposite-wall Y, \(A_{\rm top}\ge a-C\). In the three-wall case (7) gives
\[
       L\ge1+2a+g-3C+\sqrt{\pi C}\ge1+2a+g=4-g>3
\]
since \(C\le1/\pi\) gives \(\sqrt{\pi C}\ge\pi C\ge3C\). In the two-wall case (4) gives \(L\ge2+(7/5)\sqrt{(a-C)/.83}+\sqrt{\pi C}>3\): the concave function on \(0\le C\le1/\pi\) exceeds 3 at both endpoints.

Without spans, there are at most three exterior chambers, so \(C\ge a\), and (1) and \(L_Y>1\) give \(C\le4/\pi\). If the Y contacts both original short sides it costs at least \(W_0\), and \(W_0+\sqrt{\pi a}>3\). For a three-wall Y with height one, the filled chamber opposite the stem has area \(\le a+C\); thus \(T\ge3a-C\). By (6),
\[
             L>3a-C+.7+\sqrt{\pi C}>3.
\]
The strict last bound follows at both endpoints \(C=a,4/\pi\) and hence throughout by concavity. For a Y reaching only the opposite long sides, the two filled exterior masses other than the cap sum to at most \(2a+C\). Hence \(A_{\rm top}\ge(2a-C)_+\) and (4) gives \(L\ge1+(7/5)\sqrt{(2a-C)_+/.83}+P\). On \([a,\pi/4]\) use (1) and on \([\pi/4,2a]\) use (2): on each interval the resulting lower bound is concave and each endpoint exceeds 3. At \(C=2a\), (2) gives \(1+P>3\), and its same lower value holds for any larger \(C\) by the maximal-disk comparison after (2). This exhausts the possible one-triple minimizers, with all cap and exterior mass charges applied to actual geometric chambers.

The small arithmetic companion checks the strict endpoints, not the graph/geometry argument. This is a single-aspect one-junction exclusion and no historical priority, other junction-count exclusion, or general four-label optimality claim is made.

    sha256sum -c 2978.sha256
    python3 -IB verify.py | diff -u replay.txt -

[regular]: https://github.com/blakestone-x/math/blob/c32173aeb4c5503249be19f01f0e4fd1abed245f/Square-Partitions/rectangle-minimizer-regularity-finite-topology-2673/theorem.md
[sides]: https://github.com/blakestone-x/math/blob/664b3fbefc0f47755ebf591cf1e520d9d1c17d3c/Square-Partitions/rectangle-single-wall-component-sliding-2693/theorem.md
[equal]: https://github.com/blakestone-x/math/blob/024cfa1acadee45f91ca33ffe8a15572b8a87b2e/Square-Partitions/three-equal-rectangle-global-minimum-2951/theorem.md
