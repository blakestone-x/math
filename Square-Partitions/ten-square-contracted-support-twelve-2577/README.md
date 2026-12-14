# At least twelve positive interfaces in the stationary ten-square Cox closure

A self-contained necessary condition in one specified ten-cell incidence. This is not a classification of stationary networks, a no-contraction result, a perimeter lower bound, or a global optimality proof.

**Theorem.** The geometric stationary closure data defined below have at most seven zero-length interface edges. Consequently there is a uniform \(\delta>0\) such that every realization of these data has at least twelve interface lengths \(\ge\delta\). The argument does not give an explicit value of \(\delta\). It does not exclude individual nonsymmetric zero-length facets, nor assert realizability of the smaller masks left by the finite necessary tests.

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

## 3. Exact finite enumeration

Bit \(j\) is 1 precisely when interface \(j\) in the listed order is zero, starting with bit 0. The standard-library checker reconstructs the oriented graph and does not use any rounded length, trigonometric evaluation or numerical solve. It enumerates all \(2^{19}-1=524287\) nonempty masks and applies only the proved necessary tests. The survivor count **before the final analytic argument** is 5801, including all 19 single-zero masks. No mask of size at least nine survives. At size eight the only two surviving masks are 31110 and 99960; the script checks their exchange under \((s,t)\mapsto(s,-t)\), including the resulting \(DD\) exchange. For 31110 the positive interfaces are:
\[
\begin{split}
AA,\quad &BS_{++},DT_{++},AB_{+-},BD_{+-},AB_{-+},BD_{-+},\\
&BS_{--},DT_{--},DD_+,DD_- .
\end{split}
\]
Here and below, \(AB_{st}\) means \(A_sB_{st}\), and similarly for other types. Reflections are allowed on data even though individual configurations need not be symmetric. No surviving mask count asserts the existence of a realization.

## 4. The remaining size-eight contraction is impossible

Take mask 31110. In the upper right the triple \(X=A_+=B_{++}=D_{++}\) is merged while \(BS_{++},DT_{++}\) survive. The upper-left and lower-right cells are lone-\(BD\) corners, with the same height \(h>2/5\). Set \(e=1-h<3/5\), \(a=h-1/2=1/2-e\). Their fixed wall endpoints are
\[
P=B_{+,-}=(1/2,a),\qquad Q_0=D_{-,+}=(a,1/2).
\]
The named positive interfaces from \(X\) to \(P,Q_0\) are respectively \(AB_{+-}\) and \(DD_+\), with orientation as displayed. Closed wall membership yields \(e\ge0\).

Write \(x=\tau_{DD_+}\) and \(\alpha=-x/2\). In \(H_+,K_{++},J_+\) respectively the signed balances give
\[
\tau_{DT_{++}}-x=\pi/3,\qquad
\tau_{BS_{++}}-\tau_{DT_{++}}=-\pi/6,\qquad
\tau_{AB_{+-}}-\tau_{BS_{++}}=0.
\]
The signs are those of the listed cycle, using that the other nonwall edges in these equations are zero. At \(B_{+-}\) the \(BS_{+-}\) ghost arrives along normal 0, so the \(AB_{+-}\) arrival bearing is \(-\pi/3\); its chord bearing is this minus its half-turn, namely \(\alpha-5\pi/12\). At \(D_{++}\) the \(DT_{++}\) initial bearing is \(\pi/2-\tau_{DT_{++}}\), and the \(DD_+\) initial bearing is that plus \(2\pi/3\); adding \(x/2\) gives its chord bearing \(\alpha+5\pi/6\). All these are oriented ray bearings modulo \(2\pi\), not unoriented lines.

Let \(u,v\) be the resulting unit chord directions for \(X\to P,X\to Q_0\). Their bearing difference is \(5\pi/4\), so \(\det(u,v)=-\sqrt2/2\). Since \(P-Q_0=e(1,-1)\), solve \(P-Q_0=r u-s v\) by determinants:
\[
r=2e\sin(\alpha+\pi/12),\qquad s=2e\sin(\pi/6-\alpha).
\]
Both chords are positive, which first excludes \(e=0\). The turn bounds on \(x\) and \(x+\pi/3\) give \(-\pi/6\le\alpha\le\pi/3\); on this closed interval the two displayed sines are simultaneously positive only for \(-\pi/12<\alpha<\pi/6\). Thus \(\gamma=2\alpha+\pi/6\) lies strictly in \((0,\pi/2)\). Subtracting the first chord from \(P\) gives
\[
X=(a,a)+e(\cos\gamma,\sin\gamma).
\]
In particular \(m=1/2-X_x=e(1-\cos\gamma)\), \(n=1/2-X_y=e(1-\sin\gamma)\). No assumed quadrant position of \(X\) was used.

The \(K_{++}\) cycle is now \(X,S,W,T,X\), where \(S=S_{++},W=W_{++},T=T_{++}\). Put \(q=\tau_{BS_{++}}=\pi/3-\gamma\), \(w=\tau_{DT_{++}}=\pi/2-\gamma\); the arc \(X\to S\) is positively traversed by \(K_{++}\), and \(X\to T\) negatively. As the chords arrive at the respective normals minus half their turns, \(S_y-X_y=-m\tan(q/2)\) and \(T_x-X_x=n\tan(w/2)\). The signed chord polygon area is therefore \(mn+(m^2/2)\tan(q/2)-(n^2/2)\tan(w/2)\). Also the \(BS,DT\) lengths are respectively \(m/\operatorname{sinc}q,n/\operatorname{sinc}w\), by their wall-normal displacements. Combine the two signed segment corrections with that polygon area:
\[
A_{K_{++}}=mn+m^2F(q)-n^2F(w),
\quad
F(t)=\frac{t-\sin t\cos t}{2\sin^2 t},
\quad F(0)=0 .
\]
For example the positive correction factor comes from
\[
\tfrac12\tan(t/2)+\frac{t-\sin t}{2\sin^2t}
=\frac{t-\sin t\cos t}{2\sin^2 t};
\]
the identity extends continuously through \(t=0\), and the negative term is its explicitly reversed traversal. There is no sign assumption about \(q\). The function is odd and increasing on \((-\pi,\pi)\); for \(t\ne0\) its derivative is \(\csc^2t(1-t\cot t)>0\), because \(\sin r-r\cos r>0\) for \(r=|t|\in(0,\pi)\) by differentiating from 0. Its derivative at zero is \(1/3\). The relevant exact reference values are \(F(0)=0\), \(F(\pi/3)=2\pi/9-\sqrt3/6<1/2\), and \(F(\pi/2)=\pi/4>0\). Thus \(w\in(0,\pi/2)\) gives a nonpositive last term. If \(q\le0\) the middle term is nonpositive, including \(q=0\); if \(q>0\) then \(0<\gamma<\pi/3\), \(m<3/10\), and \(F(q)<1/2\). Finally
\[
mn\le e^2(\sqrt2-1)^2/2<36/1000,
\]
using \((1-\cos\gamma)(1-\sin\gamma)=(\cos\gamma+\sin\gamma-1)^2/2\). Rational comparisons in the checker give an upper bound \(36/1000+45/1000=81/1000<1/10\) on the corner area. This contradiction excludes mask 31110 and hence its reflection. Notice that the branch endpoints \(\gamma=0,\pi/2\) were excluded by the positive chords, \(\gamma=\pi/3\) is allowed with \(F(q)=0\), and no division by a vanishing turn was made.

## 5. Uniform twelve-length consequence

For any sequence of admissible data, the chord and turn bounds imply \(\ell_e\le2\sqrt2\). Pass to a subsequence with convergent lengths, signed turns, endpoints, and initial unit tangents. Arc curves parameterized on \([0,1]\) by integrating their rotating tangent times \(\ell_e\) converge uniformly with these parameters and remain in the closed square. The normal, wall order, tangent sector, and Green area conditions pass to the limit, including collapsed arcs. The limit's positive dual support is connected by the wall-chain argument in §2. On the zero-sum pressure subspace the pressure equation is \(M\operatorname{diag}(\ell)M^\top p=b\) with \(M\) the oriented dual incidence matrix. This matrix is invertible on that subspace at the limit, since its quadratic form is the sum of \(\ell_e(p_f-p_g)^2\) over the edges of a connected positive-support graph. The normalized pressures therefore converge to a finite pressure with the required turns. The limit is admissible. If the twelfth-largest interface length had infimum zero, such a sequence would give an admissible limit with at least eight zero lengths, contradicting the theorem.

## Replay and scope boundary

Run from the packet directory with a standard Python 3 installation, without optimization:
```
env -i PATH=/usr/bin:/bin LC_ALL=C python3 -IB verify.py
```
Compare its output byte-for-byte to REPLAY.txt. The code checks incidence, nominal turn identities and every mask, plus rational constant comparisons. The signed-area exclusion of the two exceptional eight-zero masks is analytic (§4), not a numerical claim or undisclosed code assumption. This leaves open single through seven simultaneous nonsymmetric zero edges subject to additional predicates; it also leaves all positive, noncongruent stationary roots and other minimizer topologies unresolved.
