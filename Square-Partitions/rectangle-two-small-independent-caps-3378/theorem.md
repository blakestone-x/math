# Two independent wall caps: the exact small-area phase in a rectangle

## Abstract

In a rectangle of short side one, prescribe any number \(r\ge2\) of large areas and two small areas \(a,b>0\). If
\[
     K(\sqrt a+\sqrt b)\le1,\qquad K=\sqrt{4\pi/3-\sqrt3},
\]
the exact minimum is \(r-1+K(\sqrt a+\sqrt b)\). Every minimizer has two separate wall caps, even at equality in this hypothesis. They can use opposite walls at the same transverse cut. No connectivity, chamber-count or incidence assumptions are imposed. The proof lets the two masses compete at fixed sum of square roots. A pressure identity and a planar counting argument then force an isolated cap on each occupied half of a cut.

## 1. The theorem and its trials

In the free-wall rectangle \(\Omega=(0,W)\times(0,1)\) prescribe ordinary areas \(b_i\ge166\), \(1\le i\le r\), and two exceptional areas \(a,b>0\), with \(W=\sum_i b_i+a+b\). Minimize
\[
 L=\tfrac12\sum_{E} P(E;\Omega)
\]
over labeled finite-perimeter partitions modulo null sets. Interfaces count once. Set \(s=\sqrt a+\sqrt b\) and \(h=K^{-2}\). The physical version follows by dividing areas by the square of the short side and lengths by the short side.

**Theorem.** If \(Ks\le1\), the minimum is
\[
                       L=r-1+Ks.                                      \tag{1}
\]
Order the ordinary labels in strips. There are \(2(r-1)\) slots: each neighboring cut at either of the two long walls. Assign the two exceptional labels to **distinct slots**. For each assigned area \(v\) increase the two neighboring starting widths by \(v/2\) each, then place the cap from [3352, §1][C] centered at the specified cut on its chosen wall. All other interfaces are the remaining straight transverse cuts. These are exactly all minimizers.

![Two allowed placements and the chamber estimate](caps.svg)

For a cap of area \(v\) the two circular arms have radius \(2\sqrt v/K\), tip offsets \(\sqrt v/K\) and depth \(\sqrt{3v}/K\). They meet the remaining cut at \(120^\circ\), taking equal area from its two sides. Each cap adds \(K\sqrt v\) to the original cut cost. The offsets are at most \(h<.408\); even at a common cut the depth sum is
\[
                   \sqrt3\,s/K\le\sqrt3/K^2<1 .
\]
So all the stated drawings fit, proving the upper bound.

## 2. Optimize over both exceptional areas

Fix \(s\in(0,1/K]\) and \(r\), and now let the exceptional areas range over
\[
                    u^2,\ (s-u)^2,\qquad 0\le u\le s ,
\]
omitting a zero label at an endpoint. For every such pair the minimum is independent of the ordinary areas above \(166\) by [3357][S]. Its infimum over this closed parameter interval is attained. Indeed fix each ordinary area to \(166\), take a minimizing sequence and pass to a subsequence with widths tending to a positive limit. Map the rectangles to the limiting one by horizontal rescalings tending to the identity. Areas change by the scale factor and lengths by factors between the smaller and the larger of that factor and one. BV compactness for the finitely many indicators and lower semicontinuity on the fixed rectangle give a limiting partition attaining the infimum; zero limiting areas cause no problem.

At an endpoint the minimum is \(r-1+Ks\): [3357, §1][S] supplies generic pure transverse cuts for the one-exception problem, and the block bounds and subadditivity of [3352, §2][C] give the lower bound \(r-1+\min(1,K\sqrt{s^2})\); a cap fits. This use of the block bounds does not require the sufficient area condition depending on \(r\) in the statement of [3352].

We show the following for **any** optimizing partition with both exceptional areas positive, denoting them again by \(a,b\):

* its excess \(E=L-(r-1)\) equals \(Ks\);
* it has exactly the prescribed cap geometry.

This will prove (1): a strict improvement over (1) would have an optimizer away from the endpoints. Once the value is proved, every minimizer at its fixed positive pair also optimizes over that root sum.

Choose one generic pure transverse cut per ordinary label by [3357][S]. By [3359, §§1–2][P] the two end blocks and \(r-1\) interior blocks can be coarsened and padded without any loss of length. In the end blocks keep only the one ordinary trace color, in the interior blocks the two distinct ordinary trace colors, absorbing any other ordinary colors into a trace color. The exceptional labels are unchanged. Adjoin matching pure collars to the cut sides. Reassemble with a strip of width \(167\) of the appropriate ordinary label at each seam. The resulting partition still minimizes, all ordinary areas are strictly above \(166\), and every block has open collars wherever it joins its neighbors. Use the regular representative of [2673][R]: finitely many circular or straight arcs or full circles, \(120^\circ\) triples of distinct labels, perpendicular contacts on open walls and no corner contacts. Cuts between the padded blocks are in pure collars.

For a block \(j\) write \(L_j\) for its length and \(e_j=L_j-1\) at an interior block, \(e_j=L_j\) at an end. Merging its exceptional colors of total area \(w_j\), the collar estimates [3352, §2][C] give
\[
       e_j\ge\min(1,K\sqrt{w_j}),\qquad
       0<E=\sum_j e_j\le Ks\le1.                                     \tag{2}
\]

## 3. One-jump tubes, pressures and excess

In every interior block there is an open interval of heights on which the horizontal sections have just one jump, between the two ordinary trace colors. For an end there is such an interval with no jump. To see this, the integral of the horizontal-section jump count is the sum over interfaces of \(\int|\tau_y|\,d\ell\), where \(\tau\) is a unit tangent. In an interior block every generic section has at least one jump; if almost all have at least two, \(L_j\ge2\). At an end, absence of a positive-measure family of jump-free sections gives \(L_j\ge1\).

Either exceptional alternative forces equality in (2): this one block then has all the exceptional mass, and all its interface tangents are vertical almost everywhere. The partition in it consists of full-height strips, since every indicator has zero vertical derivative. Two distinct ordinary trace colors and both positive exceptional areas require at least three cuts in an interior block; one trace color and both exceptional areas require at least two cuts at an end. This is impossible even when \(Ks=1\). Hence the required families have positive measure. Avoiding the finitely many heights of vertices, horizontal tangencies and horizontal arcs gives the asserted open intervals, called tubes.

For smooth wall-tangent variations of the reassembled partition the only area constraint needed for stationarity is the root sum \(s\). In fact each ordinary area can change slightly because of strict slack above \(166\), and saturation identifies all such problems with the same optimization at fixed \(s\). The first variation of \(s\) is nonzero for some variation, by a bump on an exceptional–ordinary interface: the union of the exceptional labels has positive area and complement, hence positive relative perimeter, with regular arcs. The ordinary scalar multiplier rule therefore gives
\[
          \delta L=\lambda\,\delta s
            =p_a\,\delta a+p_b\,\delta b,\qquad
          p_a=\frac{\lambda}{2\sqrt a},\qquad
          p_b=\frac{\lambda}{2\sqrt b}.                                \tag{3}
\]
Explicitly, any flow can be corrected by the bump flow to preserve \(s\) using the implicit function theorem. Thus (3) holds for arbitrary first variations, not just those fixing each mass separately. Give the ordinary labels pressure zero. A regular arc traversed with cell \(i\) on the left has signed curvature \(p_i-p_j\), positive for a convex circular side of \(i\): use an outward normal bump on the arc, whose first length variation is curvature times its area transfer. This fixes signs and applies to every component of each label.

The lone ordinary–ordinary arc in an interior tube is therefore straight. It is vertical. Use a horizontal vector field \((\eta(y),0)\) on the block, tapered to zero in the pure collars, with \(\eta\) rising from zero to one inside the tube and constant elsewhere. There is no exceptional area variation by the divergence formula. The length variation is \(\int\tau_x\tau_y\eta'(y)\,d\ell=\tau_x\), orienting the tube arc upward; hence \(\tau_x=0\).

Now use \((x-x_0,\chi(y))\), again tapered only in the pure collars. At an end take \(x_0\) to be the actual short wall so the field is tangent there. Take \(\chi=y\) below the tube, \(\chi=y-1\) above it, smoothly joining inside. Every exceptional area in block \(j\) has first variation twice that area, since the divergence is two there. Off the tube the length variation is unit rate per length. In an interior tube the vertical arc contributes the correction \(\int(\chi'-1)\,dy=-1\), and at an end there is no interface in the tube. Writing \(a_j,b_j'\) for the exceptional amounts in this block, we get
\[
 e_j=2p_a a_j+2p_b b_j',\qquad
 E=\lambda s,\qquad
 p_a\sqrt a=p_b\sqrt b=\frac{E}{2s}\in(0,K/2].                         \tag{4}
\]
In particular for each connected chamber of exceptional label \(i\), area \(v\), pressure \(p_i\), one has
\[
                         p_i^2v\le K^2/4,                             \tag{5}
\]
with equality only if \(E=Ks\) and that chamber contains the entire mass of its label.

**Both ends are empty of exceptional mass.** By (4), \(L_j\le K(\sqrt{a_j}+\sqrt{b_j'})\) there. For any positive exceptional content the lower bound is strictly larger. With one area \(v>0\) use [3352, §2][C]: \(\min(1,\sqrt{\pi v})>K\sqrt v\) since \(v<s^2\le h\). With two positive amounts \(m\le n\), extend the ordinary collar if necessary and use [3079, §1][Y]. The baseline and three-wall entries both exceed one (for the latter \(D>1+x\)), whereas \(K(\sqrt m+\sqrt n)\le1\). The two-quarter entry is strictly greater than \(K(\sqrt m+\sqrt n)\), as is the adjacent-wall entry by [3079, (6)][Y]. This proves the exclusion. By (4) the two ends have zero length.

## 4. Ordinary components and the half-plane construction

In each interior block the two ordinary colors have only their respective collar components. To prove this, note first an exact contraction operation. Split at a horizontal line in the tube, whose single jump is at \(x=x_0\). For \(0<\rho<1\) shrink the lower piece by similarity about \((x_0,0)\) and the upper about \((x_0,1)\), using the resulting common shrunken horizontal interval. Fill the height gap of size \(1-\rho\) by the two ordinary colors separated at \(x_0\). Matching traces add no seams. Exceptional areas multiply by \(\rho^2\), and the new length is \(\rho L_j+1-\rho\), so excess multiplies by \(\rho\). This operation needs only the one-jump trace. Apply it in every interior block, leaving the monochromatic ends pure and inserting fresh wide ordinary strips as in §2 to ensure the area thresholds. The root sum and total excess both multiply by \(\rho\).

Suppose an ordinary component misses its own collar. It is absent from the tube, since each interval of either ordinary color there connects to its collar. If this component shares positive length with the opposite ordinary color, recolor it into that color, strictly reducing length with unchanged exceptional areas. Otherwise it shares an arc with an exceptional color, because it has positive relative perimeter. Recolor into that color instead. This strictly reduces length and increases the root sum to some \(s'>s\). The tubes remain available, so apply the contraction with \(\rho=s/s'\) and reassemble. Excess before contraction is nonnegative by the collar cuts, hence this yields a strict improvement at the original root sum. Both contradictions are legitimate even if ordinary areas change, by the fresh strips and saturation.

Split each interior block through its tube. Analyze each half separately, reflecting if necessary so the actual long wall is \(y=0\). Extend its two ordinary collars horizontally to infinity and extend the cut trace upward to infinity by the vertical ordinary–ordinary ray. There are only two ordinary chambers, denoted \(U,V\), both unbounded. Indeed any path to the collar in the original block which would cross the split can be diverted through the corresponding interval of the tube to that collar. All exceptional chambers are bounded. The interfaces are a finite network, apart from the single vertical ray, with perpendicular contacts on the free wall and only \(120^\circ\) interior triples. There are no new vertices at the extensions. No global minimizing assertion for a half-plane is used.

## 5. The low-sided chamber estimate

We prove that in such a half-plane, an exceptional chamber away from the wall cannot have at most three triple corners, and one meeting the wall with at most one triple corner must be exactly a cap. We count incidences along the chamber, excluding wall tips. Pressures of the two ordinary colors are zero, and only **two** exceptional labels exist.

First there are no enclosed holes in a chamber and no exceptional chamber with more than one wall interval. Here are the details for the exceptional chambers needed below. A bounded complementary pocket of one, including a pocket cut off against the wall, cannot contain either ordinary color because both ordinary chambers connect to infinity. Inside the pocket and on its separating boundary, apart from the wall, there are only the two exceptional colors. There are no triples there: locally at a putative boundary triple one of the two sectors other than the given chamber would be ordinary, in the pocket. Thus the separating arcs are circles or wall-to-wall semicircles, by regularity and perpendicular contact. Taking an innermost such pocket gives a disk or half-disk chamber. But a circular chamber of radius \(R\) against any other label has \(1/R=p_i-p_j\le p_i\); thus \(p_i^2v\ge\pi/2>K^2/4\), even in the half-disk case. This contradicts (5). A bounded hole would be such a pocket; two separated wall intervals would also cut one off by a simple path in the chamber between the intervals and the wall segment between its endpoints. Equivalently the disjoint regular boundary curves of the chamber consist of closed curves or proper arcs ending perpendicularly on the wall; a second boundary curve of either kind encloses a complementary pocket for a bounded chamber. Distinct label sectors at every triple rule out self-contacts. Consequently an exceptional chamber has a single simple boundary (including its wall interval if present).

For a chamber of pressure \(p_i\), dilate lengths by \(p_i>0\), so its area is now \(p_i^2v\), an ordinary-neighbor side has curvature one, and a side against another exceptional label has curvature \(k=1-p_j/p_i\le1\), possibly negative. Traverse the boundary with the chamber on the left. A triple has exterior turn \(\pi/3\). A chamber without triples would be a disk or half-disk, excluded above. An interior chamber with just one triple is impossible: the remaining single edge cannot have two different neighboring labels at its ends.

### Two triples in the full plane

This includes the reflection of a wall chamber with one triple, since its two sides reflect smoothly across the wall. The resulting two-sided chamber has two distinct neighbors, at least one ordinary. Let its signed arc turns be \(2u\) on the unit-curvature side and \(2w\) on the other. By total turning
\[
 u+w=2\pi/3,\qquad 0<u<\pi,\qquad -\pi/3<w<2\pi/3.
\]
The common chord has length \(2\sin u\), so \(\sin w=k\sin u\), also for a straight side. Since \(k\le1\), the identity \(\sin w-\sin u=2\cos((w+u)/2)\sin((w-u)/2)\) yields \(u\ge\pi/3\). With \(f(v)=v-\sin v\cos v\) the area of the full chamber is the signed sum of circular segments,
\[
            G(u)=f(u)+\sin^2u\ \frac{f(w)}{\sin^2 w},
             \qquad w=2\pi/3-u ,
\]
using continuous limits for \(w=0\). The formula includes a major outer arc and a concave inner arc. For \(w\ne0\),
\[
 G'(u)=2\sin^2u\,(\cot u+\cot w)\frac{f(w)}{\sin^2w}>0,
\]
because \(\cot u+\cot w=\sin(2\pi/3)/(\sin u\sin w)\) and \(f(w)\) has the sign of \(w\). Continuity at zero therefore gives
\[
                 G(u)\ge2f(\pi/3)=K^2/2 ,
\]
with equality only for \(u=w=\pi/3,\ k=1\). This rules out an interior two-sided chamber by (5). A wall chamber with one triple has at least half this area, hence equality is forced. Both neighbors are ordinary, and the chamber is precisely the cap of §1, containing its whole label by (5). Its two equal arcs are centered on the wall, and the third, ordinary–ordinary, arm is normal to the wall by the triple angles.

### Three triples in the interior

The three cyclic neighbors must be distinct, hence exactly \(U,V\) and the other exceptional label. The two outer sides have curvature one. Put their common vertex at the origin and take the outgoing right unit arc to have initial tangent angle \(\pi/6\) in ordinary oriented coordinates. The incoming left unit arc is placed symmetrically at the origin. If the positive turns of the right and left arcs are \(\alpha,\gamma\in(0,2\pi)\), their other endpoints are
\[
 P=\big(\cos(\alpha-\pi/3)-1/2,\ \sqrt3/2+\sin(\alpha-\pi/3)\big),
\quad
 Q=\big(1/2-\cos(\gamma-\pi/3),\ \sqrt3/2+\sin(\gamma-\pi/3)\big).
\]
We justify symmetry, including the possibility of a concave third side. If its curvature \(k\ne0\), its center is both
\[
       P-(\cos\alpha,\sin\alpha)/k
       \quad\text{and}\quad Q+(\cos\gamma,-\sin\gamma)/k
\]
by the two exterior turns \(\pi/3\). With \(u=(\alpha+\gamma)/2,\ w=(\alpha-\gamma)/2\), subtracting the coordinates gives
\[
 2[(1/2-1/k)\cos u+(\sqrt3/2)\sin u]\,(\cos w,\sin w)=(1,0).
\]
Hence \(w=0\). If \(k=0\), total turning gives \(\gamma=\pi-\alpha\); the straight chord then satisfies \((Q-P)\cdot(\cos\alpha,\sin\alpha)=\cos\alpha=0\), again giving \(\alpha=\gamma\).

Simplicity forces \(\alpha<2\pi/3\), since at that turn the two outer arcs meet a second time. Put \(d=\cos(\alpha-\pi/3)-1/2>0\). The curvature balance from the center formula gives \(kd=\cos\alpha\), also valid for \(k=0\). Since \(k\le1\),
\[
              \cos\alpha\le\cos(\alpha-\pi/3)-1/2 ,
\]
so \(\alpha\ge\pi/3\). The third side has signed turn \(\pi-2\alpha\). For \(\pi/3\le\alpha\le\pi/2\) it lies on or above its horizontal chord, whose height is at least \(\sqrt3/2\). For \(\pi/2<\alpha<2\pi/3\) it may bow down, but by at most \(d\tan(\pi/12)<1/2\), while its chord is at height at least \(\sqrt3/2+1/2\). The chamber thus contains the portion of the unit-radius lens between heights zero and \(\sqrt3/2\), of area
\[
 \int_0^{\sqrt3/2} \big(2\sqrt{1-v^2}-1\big)\,dv
       =\pi/3-\sqrt3/4=K^2/4 ,
\]
**and** a positive area beyond it. At \(\alpha=\pi/3\) this extra area follows from the strictly bowed third side. This contradicts (5). The low-sided estimate is proved.

## 6. Counting chambers around one ray

In the half-plane of §4 suppose there are \(N>0\) bounded chambers, all exceptional, of which \(W_0\) meet the wall. Let \(b_0\) be the number of interface tips on that wall and \(v_0\) the number of interior triples. Truncate by a large semicircle crossing just the vertical ray, and include the boundary of the resulting half-disk in the graph. There are \(b_0+1\) boundary vertices (the extra one on the truncation) and \(N+2\) faces inside. With \(d_0\) components of the network disjoint from the boundary, Euler's formula gives
\[
              v_0=2N+1-b_0-2d_0\le2N+1-b_0 .
\]
Indeed the internal edge count is \((3v_0+b_0+1)/2\), the boundary is a cycle, and a vertex inserted on an isolated loop would add one vertex and one edge equally. Thus the inequality also allows disconnected networks. The first and last wall intervals are ordinary, so \(b_0\ge W_0+1\).

Let \(Q_0\) count triple incidences of the bounded chambers. Each triple contributes at most two, since there are only two exceptional labels. If the ray meets a triple, that one contributes just one, as the ray separates \(U,V\). Hence \(Q_0\le2v_0-1<4N-2W_0\). If the ray instead runs to the wall, its ordinary–ordinary tip gives \(b_0\ge W_0+2\) whenever \(W_0>0\): the ordered wall intervals include an adjacent ordinary pair, and the first and last are ordinary, so at least three are ordinary if any is exceptional. Thus \(Q_0\le2v_0<4N-2W_0\). For \(W_0=0\) the same strict bound follows when \(b_0\ge2\); if \(b_0=1\), the bare ray is the entire network incident to the boundary, so \(N>0\) forces \(d_0\ge1\). In all cases
\[
                            Q_0<4N-2W_0 .
\]
Thus some wall chamber has at most one triple or some interior chamber at most three. By §5, the only possibility is a wall cap with ordinary neighbors, containing **all** of that exceptional label, and \(E=Ks\).

Now there can be no contact between the exceptional colors in this half-plane: the one just found is entirely in the cap, whose two sides meet only ordinary neighbors. Every triple therefore has at most one exceptional sector, and the wall tips of different exceptional chambers are distinct. By §5 again,
\[
      4N-3W_0\le Q_0\le v_0\le 2N+1-b_0\le2N+1-2W_0 .
\]
This forces \(2N-W_0\le1\), hence \(N=W_0=1\). There is no additional interface: the cap has one triple, \(b_0\ge2\) and Euler now gives \(v_0\le1\), so the cap joins the unique ray. In an empty half-plane the only interface is the straight ray reaching the wall, since ordinary–ordinary interfaces have zero curvature and there is no third label for a triple.

## 7. Completion

There is positive exceptional mass, so at least one of the half-planes considered is occupied and gives \(E=Ks\). Each occupied one gives exactly one entire exceptional label in a wall cap. There are consequently two occupied halves, necessarily in distinct slots. The two halves of a given block meet at the same vertical ordinary–ordinary cut by construction. Thus only the drawings in §1 arise in the padded blocks.

To recover the original labels, the coarsening in §2 lost no length. On any connected open ordinary carrier after coarsening, the original indicators therefore have zero relative variation and are constant almost everywhere. The actual trace on its collar identifies the original label. In the cap drawings the two ordinary carriers are connected to the two collars, since the arms leave a straight gap and are graphs over their occupied heights. The ends are monochromatic. Removing the padding and joining across the original pure cuts restores the strips with the areas in §1. Each cap takes equal amounts from the two adjacent starting widths. This gives all original minimizers, completing the fixed-root-sum argument of §2 and the theorem.

Run `node verify.js` for the elementary numerical guards in this proof. The chamber, pressure, compactness and topology arguments are analytic. This is a small-area phase theorem, not a claim that its range is maximal. The one-cap construction, regularity, saturation, and two- and three-label rectangle comparisons are prior inputs. No priority or external review is claimed.

[Y]: https://github.com/blakestone-x/math/blob/368474e5ec0504e4ff1d80a3723e693456d6f8fe/equal-area-square-partitions/three-label-rectangle-exact-value-3079/theorem.md
[R]: https://github.com/blakestone-x/math/blob/368474e5ec0504e4ff1d80a3723e693456d6f8fe/Square-Partitions/rectangle-minimizer-regularity-finite-topology-2673/theorem.md
[S]: https://github.com/blakestone-x/math/blob/f6c69ef0660feca9484bfc8307e30b5da6dbf8cf/Square-Partitions/rectangle-multiple-exceptions-saturation-3357/theorem.md
[C]: https://github.com/blakestone-x/math/blob/792753e62ab24002eac681a80ea67d4bf3603ffd/Square-Partitions/rectangle-one-exceptional-area-3352/theorem.md
[P]: https://github.com/blakestone-x/math/blob/267cc2873fadae9c7ca17f0ab6aa72467a9057fd/Square-Partitions/rectangle-annexed-block-profiles-3359/theorem.md
