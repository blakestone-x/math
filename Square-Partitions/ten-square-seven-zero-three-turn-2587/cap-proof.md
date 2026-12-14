# A length-specific reduction of seven-fold contractions in the stationary ten-square Cox incidence

The theorem concerns one labeled incidence with weak wall order, not the optimizer among all partitions. Every labeled face boundary is evaluated by signed Green area; simplicity of a contracted face is not assumed.

**Theorem.** Consider the closed stationary Cox data specified below, with all ten signed areas \(1/10\). A corner with only its \(BD\) interface positive forces all three interfaces of its adjoining \(H\) cap positive. Every \(H\) cap with exactly two positive interfaces has full face perimeter \(>4/3\). In its \(DD=0\) branch its wall span is in \((1/4,7/20)\); in either \(DT=0\) branch its wall span is \(>8/15\). Consequently if both \(H\) caps have two positive interfaces and any other face visits opposite square walls, the total interior interface length \(L\), with each interface counted once, satisfies \(L>319/75>106/25=4.24\).

At exactly seven zero interfaces the exact analytic and discrete filters leave 75 necessary masks without a length bound, and only **54 necessary masks at \(L\le106/25\)**. Those counts do not establish any of their realizations. This does not strengthen “at least twelve positive lengths” to thirteen. The length threshold is larger than the independently certified stationary candidate length in [2544][candidate]; no claim about whether that candidate is the global optimizer is made. The new cap gate also independently excludes the two exceptional eight-zero masks identified by the discrete filters, without any bound on the total length.

## 1. Closed stationary data and conventions

Put \(Q=[-1/2,1/2]^2\). Indices \(s,t\) range over signs \(\{+,-\}\), also used for the numbers \(\pm1\). The named graph has triple vertices \(A_s,B_{st},D_{st}\), side tips \(S_{st}\in\{x=s/2\}\), top/bottom tips \(T_{st}\in\{y=t/2\}\), and square corners \(W_{st}=(s/2,t/2)\). The names may coincide geometrically in this closed setting. The two \(S\) tips on each vertical wall are weakly ordered in the signed second index by their \(y\) coordinates, and the two \(T\) tips on each horizontal wall in the signed first index by their \(x\) coordinates; tips may coincide with each other or with square corners.

The following positively oriented (interior on left) combinatorial cycles and their indicated reflections list all ten faces:
\[
\begin{array}{ll}
I_+: &(A_-,A_+,B_{++},D_{++},D_{-+},B_{-+}),\\
J_+: &(A_+,B_{+-},S_{+-},S_{++},B_{++}),\\
H_+: &(D_{++},T_{++},T_{-+},D_{-+}),\\
K_{++}: &(B_{++},S_{++},W_{++},T_{++},D_{++}).
\end{array}
\]
Reflect \(I_+,H_+\) across the horizontal axis to obtain \(I_-,H_-\), \(J_+\) across the vertical axis to obtain \(J_-\), and \(K_{++}\) by the corresponding sign changes to obtain the other three \(K\)'s. Reverse the traversal after a reflection of determinant \(-1\). This specifies incidence and labels, not any symmetry of a realization.

Orient and index the 19 interfaces in this order: \(A_-\to A_+\); then, in the block order \((++),(+-),(-+),(--)\), the four \(A_s\to B_{st},\,B_{st}\to D_{st},\,B_{st}\to S_{st},\,D_{st}\to T_{st}\); finally \(D_{++}\to D_{-+}\) and \(D_{+-}\to D_{--}\). Wall intervals are the straight oriented parts of the face cycles. Required data are:

* Points are in the closed square. Each positive-length interface is an oriented constant-curvature arc (a segment if straight) in \(Q\), with length \(\ell_e\), continuous signed turn \(\tau_e\), and endpoints as named. Zero-length interfaces have coincident endpoints, \(\tau_e=0\), and an assigned oriented tangent preserved from start to end. Angles of tangent vectors are modulo \(2\pi\); reversal adds \(\pi\). At each triple the three outgoing tangents have the indicated cyclic order from the face cycles and consecutive angles \(2\pi/3\); each edge directed to a wall tip arrives along its outward normal, including if that edge is zero.
* The Green signed area \(\tfrac12\int(x\,dy-y\,dx)\) of each oriented face boundary above is \(1/10\). This requires no Jordan-curve assertion for a contracted face.
* Finite real face pressures \(p_f\) give \(\tau_e=\ell_e(p_{\mathrm{left}}-p_{\mathrm{right}})\) in the oriented convention. Oriented face turn sums prescribe \(b_{I_\pm}=b_{J_\pm}=0\), \(b_{H_\pm}=\pi/3\), \(b_{K_{st}}=-\pi/6\). These are part of the closed equations. For regular stationary solutions they are the usual turning equations: the boundary uses \(6,3,2,2\) triple corners for \(I,J,H,K\), and \(0,2,2,3\) right-angle wall/corner turns. Wall interval curvature is zero.

In particular this includes real zeros of the 19-length stationary residual system whose reconstructed arcs and tips satisfy these wall, incidence and closed-square predicates. An arbitrary residual zero without these predicates is not covered.

For any edge with positive signed turn, take a pressure threshold strictly between its two pressures and sum the face turn equations over the faces above it. Across that cut all outward turns in the face equations are nonnegative, and the chosen turn is one summand. The total positive face defect is \(2\pi/3\); reverse the edge for a negative turn. This proves
\[
|\tau_e|\le 2\pi/3.
\]
The chord of an arc of length \(\ell\), turn \(\tau\), and start tangent \(\theta\) is
\[
\ell\,\operatorname{sinc}(\tau/2)\,(\cos(\theta+\tau/2),\sin(\theta+\tau/2)),
\qquad \operatorname{sinc}v=\sin v/v,\quad\operatorname{sinc}0=1 .
\]
It never vanishes for a positive edge. Its signed segment correction to Green area (arc minus chord) is
\[
\frac{\ell^2(\tau-\sin\tau)}{2\tau^2}=c^2 B(\tau),
\qquad B(q)=\frac{q-\sin q}{4(1-\cos q)},\quad B(0)=0
\]
where \(c\) is chord length. For example this follows by subtracting from the circular sector of radius \(\ell/|\tau|\) its oriented triangle; it is continuous at zero. Thus \(|\text{correction}|\le \ell^2|\tau|/12<c^2\) for \(c>0\): use \(1-\cos v\le v^2/2\) integrated from 0, \(2\pi/3<3\), and \(\operatorname{sinc}(\tau/2)>1/2\). The normalized pressures require no gauge in this argument.

## 2. Exact necessary filters on a zero-edge mask

### Graph and wall filters

The positive edges connect the **dual face graph**. In fact, if a nonempty proper set of faces had only zero-length interfaces across its cut, the sum of its oriented boundary chains would be a closed chain supported entirely on the square wall. After identifying coincident tips and subdividing the wall at the distinct tip positions and corners, each positive elementary wall segment is present with coefficient 0 or 1, directed counterclockwise. A closed chain on this subdivided circle must have all these coefficients equal. Its signed area is therefore 0 or 1, contrary to the sum \(|S|/10\) of the selected face areas. This also shows the positive-support condition follows from the geometric assumptions rather than being an extra length-box hypothesis.

In the primal graph, a zero-edge component is a single point. It cannot contain both endpoints of a positive edge, or wall tips on opposite walls. At each triple, outgoing ray angles differ by fixed integer multiples of \(\pi/6\), and passage along a zero edge reverses the outward angle by \(\pi\). Hence propagation in each zero component must be consistent modulo \(2\pi\). Each marked wall in the component fixes the same propagated phase by its normal. At the component point every surviving initial outward ray must be in the inward **closed** half-plane of each wall it meets; the test excludes strictly outward rays, not tangent ones. A coincident pair of surviving ray directions is only logged; it is not used to exclude a mask.

### Area floors and the interior triangle

An \(I\) cycle needs at least three positive interfaces: one nonzero chord cannot close, and for two the oppositely directed chords have the same length while the signed turns have opposite signs by \(b_I=0\). The chord polygon area and the two segment corrections then cancel. A \(J\) cycle needs at least two, because one surviving arc would be straight by \(b_J=0\) with both ends on its wall. An \(H\) cycle also needs two: a lone positive arc would join its two wall-tip positions after the zero identifications, have \(c\le1\) and oriented turn \(\pi/3\). Its area is at most
\[
B(\pi/3)=(\pi/3-\sqrt3/2)/2<1/10 .
\]
A \(K\) cycle needs at least one, since with no positive interface its closed boundary is supported on its two wall segments and has zero area.

If \(I\) has exactly three surviving edges and its three zero edges are consecutive in its six-cycle, collapse the four corners joined by the three consecutive zeros. The three distinct chord vertices would carry nominal tangent exterior turns \(\pi/3,\pi/3,4\pi/3\) modulo \(2\pi\). At a chord vertex the exterior turn equals the tangent exterior turn plus half the sum of the two adjacent arc turns, modulo \(2\pi\). This equals the tangent exterior turn minus half the opposite turn because \(b_I=0\). Thus the two ordinary exterior chord turns are in \([0,2\pi/3]\) modulo \(2\pi\), and the merged one in \([\pi,5\pi/3]\). A noncollinear chord triangle with these two ordinary turns must be counterclockwise, and then the merged turn must be in \((0,\pi)\), impossible. In the collinear case, the two extremes have angle \(\pi\), so the two ordinary corners cannot both have allowed angles. Distinctness of chord vertices comes from the three positive chords. This is a test of a chord triangle, not an assumption that the contracted \(I\) boundary is a disk.

The two \(AB\) edges in one \(J\) cycle also cannot both be zero. In that event its two positive \(BS\) arms issue from one point and must have equal turns in the orientations toward their wall, by \(b_J=0\). Their arrival normals are the same. A \(BS\) arc of turn \(q\) directed toward its wall has wall-normal displacement \(\ell\operatorname{sinc}q\), with \(\operatorname{sinc}q>0\) on the entire allowed turn interval. This forces the two lengths equal and hence the arms coincide as oriented arcs. Their signed area contributions cancel, and the intervening wall interval is zero. If either arm is also zero the earlier area floor applies.

### Corner cells with only one surviving interface

It suffices to derive the facts for \(K_{++}\); reflecting the points and reversing the orientation-reversed face traversal gives the other cases. If only \(BS\) survives, its turn is \(-\pi/6\) and its chord bearing toward the right wall is \(\pi/12\). But \(B=D=T\) is already on the top wall and this chord has positive \(y\) displacement. If only \(DT\) survives, its turn is \(+\pi/6\) in the orientation toward the top wall, so its chord bearing is \(5\pi/12\), pointing right from \(D=B=S\) on the right wall. Both are impossible. Thus the survivor is \(BD\) and both wall legs are zero. Since the ghost \(BS\) points out along angle 0, the \(BD\) initial angle is \(2\pi/3\); its turn is \(+\pi/6\), and its chord bearing is \(3\pi/4\). Its endpoints are equal distances \(h\) from the shared corner along their respective walls. The corner's signed area is
\[
1/10=h^2\bigl(1/2-2 B(\pi/6)\bigr)<h^2/2 ,
\]
so \(h>2/5\). The same \(h\) is forced for any such corner; the parenthesis must be positive when the data exist. A “lone-\(BD\) corner” means exactly this support pattern.

No two adjacent corners can both be lone-\(BD\). If they lie on one top/bottom wall then the intervening \(H\) face is left with at most its \(DD\) arc. If on a left/right wall then the intervening \(J\) face would have only its two \(AB\) arcs. Its tip order forces \(h\le1/2\), and their wall endpoints are separated by \(d=1-2h<1/5\). The two arcs oriented from \(A\) to their wall endpoints have equal turns by \(b_J=0\). Since their \(BS\) ghosts point in the same outward wall-normal direction, the \(AB\) arrival tangents are at \(+\pi/3\) and \(-\pi/3\) relative to that normal; subtracting their common half-turn shows their chord bearings differ by \(2\pi/3\). The law of cosines gives \(d^2=c_1^2+c_2^2+c_1c_2\), so each chord length is \(\le d\). The absolute polygon area is \(\le d^2/2\), and adding the two segment bounds above gives signed area \(<(1/2+2)d^2\le1/10\), a contradiction. The case of a missing \(AB\) additionally fails the original area floor.

## 3. Classification of a two-interface \(H\) cap

Write \(B(t)=(t-\sin t)/(4(1-\cos t))\), \(B(0)=0\), for the signed segment correction per squared chord. We also use
\[
F(t)=\frac{t-\sin t\cos t}{2\sin^2t},\quad F(0)=0,
\qquad
\tfrac12\tan(t/2)+\frac{t-\sin t}{2\sin^2t}=F(t).
\]
These are the continuous values at zero, not exclusions of zero turns. The analytic expansions in §5 give these limits; oddness follows directly.

It suffices to classify \(H_+\). Reflection in the horizontal wall midline exchanges \(H_+\) and \(H_-\), reversing the boundary traversal; reflection in the vertical axis exchanges the two \(DT\) roles. Each reflection carries pressures along with labels and reverses oriented arcs' signed turns, so the statements apply to arbitrary nonsymmetric data. In all branches angles are bearings of oriented tangents or chords, modulo \(2\pi\), not angles of unoriented lines.

### Both wall legs survive: \(DD=0\)

The two \(D\)'s coincide at \(X\). Let \(k=1/2-X_y\), and orient both \(DT\) arcs from \(X\) toward the top wall. Write \(q_R,q_L\) for the signed turns from \(X\) toward the right and left tips. Their arrival bearing is \(\pi/2\), so their chord bearings are \(\pi/2-q_R/2,\pi/2-q_L/2\). In particular \(k>0\), since each positive arc has \(k=\ell\operatorname{sinc}(q)>0\) on the allowed turn range. The \(H\) boundary uses the right arc positively and the left arc negatively, whence \(q_R-q_L=\pi/3\). Set \(q=(q_R+q_L)/2\), so \(|q|\le\pi/2\). By reflecting in the vertical axis one may take \(0\le q\le\pi/2\) for the width/perimeter computation.

The wall span, full face perimeter (wall segment included), and signed area \(A\) satisfy
\[
\begin{aligned}
d_0:=d/k&=\tan(q_R/2)-\tan(q_L/2)>0,\\
P_0:=P_H/k&=d_0+1/\operatorname{sinc}q_R+1/\operatorname{sinc}q_L,\\
A_0:=A/k^2&=F(q_R)-F(q_L).
\end{aligned}
\]
To verify the last identity, the chord polygon has signed area \(kd/2\). The segment term on an arc of turn \(t\) from \(X\) to its normal wall endpoint, divided by \(k^2\), is \((t-\sin t)/(2\sin^2t)\) from the segment identity in §1 and \(k=\ell\operatorname{sinc}t\). Combine it with the corresponding signed term \(\tfrac12\tan(t/2)\) of the triangle. The formulas apply even if a turn is zero, by continuity. The monotonicity of tangent here also recovers the required order of the two wall positions. As a geometric relation, \(k/d=\cos q+\sqrt3/2\) follows from the difference of tangents.

### One wall leg vanishes: \(DT_R=0\) (and its reflection)

The right \(D\) coincides with its right wall tip. Orient the two surviving arcs from \(X=D_L\) toward the right endpoint \(D_R\) (reverse of the listed \(DD\)) and the left endpoint \(T_L\) respectively. The right ghost \(DT_R\) points along \(\pi/2\), so the initial \(DD\) bearing from \(D_R\) is \(\pi/2+2\pi/3\) by the specified triple order, and the arrival bearing of the reverse \(DD\) at \(D_R\) is \(\pi/6\). The left \(DT_L\) arrives along \(\pi/2\). As the \(H\) cycle traverses the right arc positively and the left negatively, \(q_R-q_L=\pi/3\). With \(v=-q_L/2\), the two chord bearings are thus \(v\) and \(v+\pi/2\). The normal arrival on the positive left arc gives \(k=1/2-X_y>0\) and hence also \(\sin v>0\) for the right chord; \(|q_L|\le2\pi/3\) then implies \(0<v\le\pi/3\). In this interval the left chord also has positive vertical displacement. The endpoints are in right/left order, with span \(d=k(\cot v+\tan v)>0\). Their chord lengths divided by \(d\) are \(\cos v,\sin v\), respectively.

Now normalization by \(d\) gives
\[
\begin{aligned}
P_0:=P_H/d&=1+v+\frac{\cos v}{\operatorname{sinc}(\pi/6-v)},\\
A_0:=A/d^2&=\tfrac12\sin v\cos v+\cos^2v\,B(\pi/3-2v)+\sin^2v\,B(2v).
\end{aligned}
\]
The perimeter follows from the lengths equaling the two chord lengths divided by their half-turn sincs and \(\sin v/\operatorname{sinc}v=v\). The area is the oriented chord triangle \(kd/2\) plus \(c_R^2B(q_R)-c_L^2B(q_L)\). This explicitly accounts for the sign reversal on the left arc; no sign premise is imposed on \(q_R=\pi/3-2v\). At \(v=\pi/6\) its correction is exactly zero. The endpoint \(v=0\) is excluded by the positive vertical displacement, but including it in the numerical interval certificate is safe; the normalized expressions extend there. The endpoint \(v=\pi/3\) is allowed and tested. If the left wall leg is zero, reflect in the vertical axis and apply the same derivation, with endpoint names exchanged and face traversal reversed.

## 4. A length-free adjacent-cap obstruction

At a lone-\(BD\) corner, §2 proves \(A_K=h^2(1/2-2B(\pi/6))=1/10\); here \(h\) is the distance from the corner to either collapsed wall tip along its wall. We have
\[
B(\pi/6)>1/24
\quad\Longleftrightarrow\quad 2\pi+\sqrt3>8.
\]
The implication follows by using \(B(\pi/6)=(\pi/6-1/2)/(4-2\sqrt3)\); for the strict numerical inequality use \(\pi>157/50\), \(\sqrt3>173/100\). Thus \(h^2>6/25>(97/200)^2\).

If the adjacent \(H\) cap had two positive interfaces, the corner-side \(DT\) would be its zero leg. Use the corresponding branch in §3. Its endpoint at the lone-\(BD\) corner can be at most \(1-h<103/200\) away along that wall from the other endpoint, by closed wall membership and the right/left ordering. We show \(A_0<3/8\) for this branch:
* If \(0<v\le\pi/6\), the first term is \(\le\sqrt3/8\); the other two are at most \(B(\pi/3)\) and \(\tfrac14 B(\pi/3)\). Here \(B\) is increasing on \([0,\pi/3]\): away from zero its derivative sign is that of \(2(1-\cos t)-t\sin t>0\), by \(\tan(t/2)>t/2\). The bound \(\sqrt3/8+(5/4)B(\pi/3)<3/8\) follows from \(\sqrt3<7/4,\ B(\pi/3)<1/10\).
* If \(\pi/6\le v\le\pi/3\), the middle correction is nonpositive, including zero at \(\pi/6\). The remaining terms add to \(v/4+\sin(2v)/8\), using \(\sin^2v\,B(2v)=(2v-\sin 2v)/8\). Its derivative is \((1+\cos2v)/4>0\) on this interval, with maximum \(\pi/12+\sqrt3/16<3/8\).
Consequently \(A<\tfrac38(103/200)^2=31827/320000<1/10\), a contradiction. This proof is analytic and does not use the exact interval program.

## 5. Length and width bounds for the two branches

The accompanying script \(\texttt{caps.py}\) proves the normalized inequalities by exact outward interval arithmetic. It works on \(q/\pi\in[0,1/2]\) and \(v/\pi\in[0,1/3]\), respectively, with 2048 equal closed subintervals each. It uses the \(P_0,A_0,d_0\) formulas from §3, taking \(d_0=1\) in the latter branch. Since \(A=1/10\) in either geometry,
\[
P_H=P_0/\sqrt{10A_0},\qquad d=d_0/\sqrt{10A_0}.
\]
Thus the checker compares \(P_0^2\) with \(10(4/3)^2 A_0\); for the two width lower bounds it compares \(d_0^2\) with \(10(1/4)^2A_0\) or \(10(8/15)^2A_0\), and for the upper width in the \(DD=0\) branch reverses the comparison with \(10(7/20)^2 A_0\). All residual lower bounds are strictly positive. The printed minima are further rounded downward to the displayed \(10^{-6}\) grid.

Specifically, endpoints are integers scaled by \(10^{45}\); sums are exact and products, reciprocals with positive denominators, and scalar conversions enclose by floor and ceiling. Both \(\sin t=t\operatorname{sinc}t\) and \(\cos t\) use their Taylor series. Near zero the segment functions are not evaluated as a subtraction of almost-equal quantities. For \(t\ne0\) the analytic formulas, which also give value zero at \(t=0\), are
\[
 B(t)=\frac{t\sum_{j\ge1}(-1)^{j+1}t^{2j-2}/(2j+1)!}{2\operatorname{sinc}^2(t/2)},\quad
 F(t)=\frac{t\sum_{j\ge1}(-1)^{j+1}4^j t^{2j-2}/(2j+1)!}{2\operatorname{sinc}^2t}.
\]
Horner interval evaluation retains terms through degree corresponding to \(j=30\), and twice the first omitted absolute term at \(|t|\le3\) bounds the remaining tail: after that term all successive ratios are at most \(36/((2\cdot30+2)(2\cdot30+3))<1/2\). Every interval division asserts a strictly positive denominator; the \(\pi\) enclosure is from alternating sums in Machin's identity \(\pi=16\arctan(1/5)-4\arctan(1/239)\). The identity follows from the tangent addition formula on the indicated first-quadrant angle. The script confirms that its enclosure gives the rational \(\pi\) bounds used in §4, and uses no floating-point operations.

## 6. The perimeter veto and exact masks

For a closed rectifiable boundary parametrized by arclength on \([0,P]\), subtract its mean point and write \(A=\tfrac12\int\det(x,x')\) for signed area. Periodic Wirtinger (expand the mean-zero function in Fourier modes, whose least nonzero frequency has magnitude \(2\pi/P\)) and Cauchy–Schwarz yield
\[
|A|\le \tfrac12\|x\|_2\|x'\|_2
\le \tfrac P{4\pi}\|x'\|_2^2=\frac{P^2}{4\pi}.
\]
It applies to these piecewise smooth closed walks even with self-intersections, repeated contacts or zero-length steps. In particular every face with signed area \(1/10\) has full perimeter \(P_f\ge 2\sqrt{\pi/10}>28/25\). If a face visits opposite walls, split the closed boundary walk into two subpaths between those two positions; the \(x\) or \(y\) displacement has absolute value one on each, so its perimeter is \(\ge2\). The sum of the full face perimeters is \(4+2L\): each interior interface occurs twice and the straight wall subintervals tile their four respective sides, with no positive backtracking by weak tip order. With two two-interface \(H\) caps and another spanning face this gives
\[
4+2L>2+\frac83+7\frac{28}{25},
\qquad L>\frac{319}{75}>\frac{106}{25}.
\]

The companion \(\texttt{masks.py}\) independently reconstructs the exact cycles, oriented rays, and zero components of the named graph. Bit \(j\) is 1 exactly if the interface of index \(j\) in §1 is zero; numbering starts at 0. It enumerates all \(524287\) nonempty masks. The initial filters are those proved in §2; it then uses the adjacent-\(H\) analytic veto and, under \(L\le106/25\), the two-\(H\) opposite-wall veto. To recognize a *forced* opposite-wall visit, collect the named walls touched by each zero component, including singleton wall tips; for any face take the union of the wall sets of its vertices and its own marked square corners. This does not presume a wall visit not algebraically forced by a zero identification. Testing the two types of opposite wall pairs suffices. It is a necessary test, not an embedding/order solver.

At size seven, the original 257 admissible masks under the first set of necessary filters become 75 under the analytic adjacent-cap veto. Exactly these 75 all have two positive interfaces in each \(H\). Of them, 54 force no opposite-wall \(I\) visit, 20 force one, and one forces both. The full component check finds no opposite wall pair forced in another non-\(H\) face among these 75; it agrees specifically with looking for the two \(BS\) contractions of an \(I\) on opposite sides, but the code tests components and not just that pattern. The two previous size-eight exceptional masks 31110 and 99960 already fail the adjacent-cap veto. Any surviving mask may fail the unsolved continuous constraints; no positive-length or global minimizer conclusion follows from survival.

Run the two scripts separately, without optimization, with Python 3 and compare to their named replays. Neither script imports any other repository file. The geometry proof and exact comparison apply equally to data that are not embedded when the stated signed, closed-square, cyclic incidence and pressure equations hold.

[candidate]: https://github.com/blakestone-x/math/commit/f6fe5f51a93f36440f939bb8e3c7853792a5ead6
