# Sharp signed-area lower bounds for a dual cut in a square

A standalone analytic result for equal or unequal prescribed signed areas. It applies to signed closed data before any embedding claim. This packet does not assert literature novelty.

## A. Boundary-chain theorem

Fix the counterclockwise orientation of the wall of the unit square. Consider a finite labeled incidence graph specified by finitely many oriented boundary walks grouped by face label. Every edge is a marked wall edge or an interface edge, with the geometric endpoints of its nominal vertices. The data satisfy the following axioms.

* Each interface edge occurs exactly twice in total, once in each of two distinct labels' walks and in opposite directions. It is realized as a rectifiable oriented arc in the closed square. A zero-length edge has coincident physical ends. Nominal graph vertices may coalesce as geometric points.
* The wall portions of all the walks together, counted with occurrence multiplicity, are exactly one complete counterclockwise traversal of the square wall. Explicitly, choose the specified nominal wall vertices in weak counterclockwise cyclic order, including all four corners, and mark one wall edge from each vertex to its cyclic successor. Each marked wall edge is realized as the intervening counterclockwise wall segment, constant when its consecutive endpoint positions coincide. It occurs **exactly once in total** across all boundary walks, in the indicated direction, and there are no additional wall-edge traversals. A nominal vertex incident to such an edge is a wall vertex. An interface arc remains an interface if its geometric image happens to touch or lie on the wall; that arc is included in the cut length whenever its labels are separated.
* For every selected set of labels, the sum of its oriented boundary walks is an abstract closed chain (automatic from having each walk close). Each face area is the signed Green integral \(\tfrac12\int(x\,dy-y\,dx)\) of its own walks.

For a proper subset of labels with total (possibly signed) area \(A\in\mathbb R\), let \(L_{\rm cut}\) be the sum, each counted once, of lengths of its interfaces with the complementary labels. Then
\[
  L_{\rm cut}\ge\min\!\left(1,\sqrt{\pi\,\operatorname{dist}(A,\{0,1\})}\right).
\]
In particular the weaker periodic version with \(\operatorname{dist}(A,\mathbb Z)\) holds for all real \(A\). For \(0<A<1\), where both distances equal \(\min(A,1-A)\), the bound is sharp for every prescribed \(A\) in the general signed-data class. The examples proving this are ordinary embedded two-label partitions. No path noncrossing, disk regularity, or finite-perimeter embedding is required for the lower bound.

**1. Decomposition at abstract vertices.** Cancel the oppositely oriented copies of each interface whose two labels are selected. The remaining interior edges are exactly the cut arcs, directed by the selected labels. At an abstract nonwall vertex their indegree equals their outdegree, because no wall segment ends there and the sum of all the selected walks is closed. Pair each incoming cut edge bijectively with an outgoing one at every such vertex and do not pair at any nominal wall vertex. The result consists of directed cycles plus directed paths between nominal wall vertices; take paths to stop at their first such end. Indeed, following successor/predecessor pairings uses every edge exactly once, and only a nominal wall vertex can lack a predecessor or successor. Everything is formal, so the same geometric point may appear several times, cycles may be retraced, and zero-length edges are retained until this decomposition is made. The lengths of all pieces sum to \(L_{\rm cut}\).

**2. Replace the wall-to-wall paths.** Suppose first \(L_{\rm cut}<1\). Each path's ends are at distance \(<1\), so their specified walls cannot be opposite. For a same-wall path \(P:a\to b\), let \(W:a\to b\) be the straight oriented wall segment. For adjacent walls use the two wall segments through their common corner. These definitions permit an end at the corner and coincident ends; an empty wall path is permitted. In a same-wall case \(\ell(W)\le\ell(P)\), and in an adjacent-wall case \(\ell(W)\le\sqrt2\,\ell(P)\), since the two wall-route coordinates are orthogonal. If an endpoint happens to be on a second wall, its specified one still suffices for this reasoning.

Discard every interior cycle and replace each \(P\) by its \(W\). This preserves the boundary of the sum of walks, so the result is a closed integer chain on the square wall. Refine the boundary circle at all distinct endpoints and corners. Relative to counterclockwise orientation, the signed integer coefficients of consecutive segments must agree by zero boundary at their common endpoint. Thus the resulting chain is \(j\) times the counterclockwise square boundary for an integer \(j\), and its signed area is \(j\). Moreover the original selected wall segments have total signed length in \([0,4]\), and all replacements together have unsigned length at most \(\sqrt2 L_{\rm cut}<\sqrt2\). Hence \(4j\in(-\sqrt2,4+\sqrt2)\), so \(j\) is specifically 0 or 1. This argument takes account of wall paths with opposite direction, repeated wall traversals and geometric coincidences.

**3. Bound each signed area error by reflection.** For any nonconstant closed rectifiable curve \(\eta\) of length \(P_0\), parametrize by arclength, subtract its mean (a closed curve's Green integral is translation invariant), and use Cauchy–Schwarz and periodic Wirtinger:
\[
 \left|\frac12\int_0^{P_0}\det(\eta,\eta')\right|
 \le \tfrac12\|\eta\|_2\|\eta'\|_2
 \le \frac{P_0}{4\pi}\|\eta'\|_2^2
 =\frac{P_0^2}{4\pi}.
\]
Periodic Wirtinger follows by expanding the two mean-zero coordinates in Fourier modes with derivative frequency of magnitude at least \(2\pi/P_0\); take the zero bound if the curve has zero length. No Jordan property is needed.

For a discarded interior cycle of length \(\ell\), this directly bounds its signed area by \(\ell^2/(4\pi)\). For a replaced same-wall path, take its wall as a coordinate axis through the chosen origin. The Green integrals of the wall segment and of all other segments of this axis are zero. Follow the path \(P\) by its reversed reflection in the axis. The resulting closed curve has length \(2\ell\), and both traversals contribute the same Green integral (reflection reverses signed area and reversal reverses it again). Its signed area is therefore twice the signed area of the closed path \(P-W\). This proves
\[
 |\mathrm{Area}(P-W)|\le\frac{\ell^2}{2\pi}.
\]
For adjacent walls, put the common corner at the origin and take the two wall lines as perpendicular coordinate axes. Name the endpoints \(a\) on the first axis and \(b\) on the second, swapping the axis names if necessary to match the direction of \(P\). Join the four traversals \(a\to b\to-a\to-b\to a\): first \(P\), then the reversed reflection in the second axis, then the half-turn image of \(P\), then the reversed reflection in the first axis. Each has the same signed integral, because the half-turn preserves orientation and the other two transformations are reflected **and** reversed. They make a closed path of length \(4\ell\). The wall route through the corner has zero Green integral in these axes, so the reflected closed path's signed area is \(4\,\mathrm{Area}(P-W)\). The same inequality proves
\[
 |\mathrm{Area}(P-W)|\le\frac{\ell^2}{\pi}.
\]
These reflection arguments use the named endpoints and do not require simple reflected paths. If a traversal or route degenerates to a point, its integral is zero and the constructed path remains closed.

It follows that \(|A-j|\le \sum\ell^2/\pi\le L_{\rm cut}^2/\pi\). This proves the bound for \(L_{\rm cut}<1\), and for \(L_{\rm cut}\ge1\) the minimum expression is automatically bounded by \(L_{\rm cut}\). Thus all arc lengths, including zero, are in the scope.

**4. Sharpness for real areas in \((0,1)\).** Write \(\delta=\min(A,1-A)\). If \(0<\delta\le1/\pi\), use a quarter disk of radius \(2\sqrt{\delta/\pi}<1\) at a square corner, with its complement as the other label, choosing the smaller label to be the selected one or its complement according to \(A\). Its only interior interface has length \(\sqrt{\pi\delta}\). If \(1/\pi\le\delta\le1/2\), a straight side-parallel slice at the prescribed area has interior length one. These attain the claimed minimum and no sharpness assertion is made for prescribed signed representatives outside \([0,1]\).

## B. Size-sensitive rational Cox bounds and pressure oscillation

In the fixed ten-label Cox incidence with each signed area \(1/10\), let \(k=\min(|U|,10-|U|)\). The displayed theorem yields the convenient rational cut floors
\[
c_1=14/25,\quad c_2=79/100,\quad c_3=97/100,\quad c_4=c_5=1 .
\]
The first three floors are strict, by \(\pi>157/50\) and squaring the displayed rational values against \(k\pi/10\). The fourth and fifth come from the exact minimum at 1.

Now explicitly assume in addition the Cox pressure/turn equations, including when the data are degenerate; no claim is made that these equations follow from the signed area equations alone. A positive signed boundary face uses continuous turn on arcs and nominal external angles \(\pi/3\) at triples, \(\pi/2\) at wall corners/tips, even when inherited as a closed equation after collapse. In units \(\pi/6\), their turn-sum defects are \(0\) at the two \(I\) and two \(J\) faces, \(+2\) at the two \(H\) faces, and \(-1\) at the four \(K\) faces: the corner counts \((6,0),(3,2),(2,2),(2,3)\) in (triple,right angle) give \(12-2T-3R\). Put \(w_f=6p_f/\pi\) and \(t_e=6\tau_e/\pi=\ell_e(w_{\rm left}-w_{\rm right})\). Sort the ten \(w\)'s nonincreasing; ties may be done arbitrarily. For the first \(i\) labels \(U_i\), summing the signed turn equations gives
\[
b(U_i)=\sum_{e\in\partial U_i}\ell_e(w_{\rm high}-w_{\rm low})
       \ge L_{\rm cut}(U_i)(w_i-w_{i+1}).
\]
Here high is the side in \(U_i\), so no sign cancellation occurs. The prefix defects obey \(b(U_i)\le \min(2i,4,10-i)\): each member contributes at most two, all positive defects sum to four, and each complementary member contributes at least minus one. For \(i=1,\ldots,9\) this is \((2,4,4,4,4,4,3,2,1)\), total 28, without assuming any pressure order by face type. Thus
\[
 w_{\max}-w_{\min}
 \le \sum_{i=1}^9\frac{\min(2i,4,10-i)}{c_{\min(i,10-i)}}
 =\frac3{c_1}+\frac6{c_2}+\frac7{c_3}+\frac8{c_4}+\frac4{c_5}=\frac{3451109}{107282}<33.
\]
The bound is invariant under the pressure gauge. On each arc with positive length, \(|t_e|<33\ell_e\); a zero arc has exactly \(t_e=0\). The estimate therefore yields exact coefficientwise lower bounds for lengths in any interval turn box, and the cut floors give finitely many linear constraints on the lengths independently of them. No assertion is made that a given residual root is geometric or that any Cox partition minimizes.

## Why wall occurrence multiplicity matters

The phrase “occurs in one walk” without a count inside that walk would not suffice. At the square corner \(O=(0,0)\), take the clockwise triangle \(O,(1/10,1/5),(1/10,1/10),O\) and its reverse as the complementary walk. Precede the clockwise triangle by two counterclockwise traversals of the square in the selected walk. This makes selected signed area \(399/200\) and cut length \((\sqrt5+1+\sqrt2)/10<1\), violating the claimed floor with distance to \(\{0,1\}\). It violates the one-total-occurrence wall axiom above and is not a counterexample to the theorem.

## Replay

Run `python3 -IB verify.py` and compare stdout to `replay.txt`. The program checks rational comparisons, the per-face pressure budget, and the wall multiplicity counterexample arithmetic; the closed-chain/reflection/Wirtinger arguments are analytical. Machin's identity with alternating rational arctangent bounds supplies \(\pi>157/50\). This revision is distinct from and supersedes the coarser wall-route estimate; no other partition packet is used.
