# Unit rarity in many diameter trees via the eight-low local obstruction

Let there be \(n\ge21\) distinct planar sites, with largest distances \(D>1\) and \(1\) after normalization. Suppose the diameter graph is a forest with \(h\ge3\) components containing edges, and all other sites are diameter isolates. Assume at most eight realized lengths lie below \(1\), and each successive length from the minimum through \(1\) is at most twice its predecessor. The rank-ratio premise is explicit; a ten-length cap by itself is not used as a substitute.

Call an isolate–isolate unit pair a **cut**. A diameter isolate belonging to a cut is a cut endpoint. The remaining isolates with a unit neighbor are of type \(E\); their unit neighbors are active sites, meaning diameter endpoints. An isolate with no unit neighbor is a **pin**. A **double** is a site of \(E\) with two active unit neighbors. A **selected seam** is an isolate unit to two diameter mates of one pivot.

In the diameter list of [1867][marks] and [1964][matching], a **jump** joins the terminal diameter of one nontrivial component to the initial diameter of the next. A jump is **occupied** if a cut runs across its opposed gaps, and **vacant** otherwise, as in [1960][cuts]. At a vacant jump written \((W,R)\to(N,S_0)\), the two candidate unit **legs** are \(WS_0,NR\); its two **ordinary sides** are \(WN,RS_0\). An ordinary side is selected when a double has its ends as supports. Call the vacancy **full** if both legs are unit and both ordinary sides are selected.

**Theorem A (full vacancy).** A vacant jump incident to a component with at least two diameter edges cannot be full. Other occupied jumps and actual selected seams are allowed.

**Theorem B (zero or one single-edge component).** Assume, in addition, that there are no selected seams and at most one nontrivial diameter component is a single edge.
- If every nontrivial component contains at least two edges, the unit length itself occurs on at most \(n\) pairs, regardless of cuts.
- If exactly one nontrivial component is a single edge, the unit length occurs on at most \(n+1\) pairs. If it occurs on \(n+1\), there are no hidden fan mates and no pins, every original switch mark is present, each occupied jump has all four actual arms and one cut component, and every vacant jump has either two unit legs and one selected ordinary side, or one unit leg and two selected ordinary sides. The other diameter trees are paths. For \(n=21\) this saturation has \(h\le5\).

No selected seams is implied by minimum separation
\[
 m\ge w=\sqrt{D^2-1/4}-\sqrt3/2
\]
including equality. No assertion here treats \(h=2\), multiple single-edge components in Theorem B, or later-rank rarity in the one-single-edge saturation.

## 1. Order, visibility and seam equality

The active points are strict convex hull vertices by tangent exposure in the diameter disks, and disjoint diameters cross by strict diagonal sum. In lifted cyclic indices the list of oriented diameters advances by \(X=(1,0),\,Y=(0,1)\) or \(B=(1,1)\), and its half-period sends \((x,y)\) to \((y,x+a)\), with \(a\) original actives; it interchanges \(X,Y\). The \(h\) occurrences of \(B\) separate the diameter components in a half-period. These are the conventions of [1964, §§1,3][matching]. Suppressing strictly intermediate fan mates removes \(u\) actual leaves only from the **description**, not from edge counts. The retained components are paths. Each ordinary side still belongs to its actual jump; every other retained side is a seam, joining extreme mates of one pivot.

The intersection \(K\) of the closed active unit disks has interior even with fewer than two isolates in this theorem. Indeed take one diameter from each of three different components. Their three projective direction gaps sum to \(\pi\), and for a gap \(\theta\), exchange of the heads gives \(2D\cos(\theta/2)\le2\) because both resulting cross lengths are at most one. Thus \(D\le2/\sqrt3\). An active bounding-box center is within \(D/\sqrt2<1\) of all actives. By [2255, §2][visibility], the tight circles are exactly the retained centers, have positive boundary arcs in cyclic order, and each junction has exactly two tight centers. Every isolate lies in \(K\).

Both mates of a pivot lie on the same side of any diameter in a different component, since their two spokes cross that diameter. If their mutual length were at least one, the two noncrossing chords would have diagonals of total length strictly greater than \(D+1\), impossible since both diagonals are cross-component. Thus a seam span \(z\) is strictly below one. In the chord midpoint frame write the mates \((\pm z/2,0)\), pivot at height \(F_D(z)\), \(F_\rho(z)=\sqrt{\rho^2-z^2/4}\). The opposite unit junction misses the pivot unit disk; the inward one is at height \(F_1(z)\). The positive difference \(F_D(z)-F_1(z)\) is strictly increasing for \(z>0\), so the inward junction is strictly closer to the pivot than \(w\) when \(z<1\). An intermediate fan mate cannot be tight by [2255][visibility]. Thus an actual selected seam contradicts \(m\ge w\), including \(m=w\).

## 2. Exact reading of a full vacancy

Suppose an indicated full vacancy touches a multiedge component. Choose that component to be the incoming one, reversing the lifted order if necessary (reversal of cyclic indices sends \((x,y)\) to \((-y,-x)\)). Choose the half-period start at a different jump. The incoming component has a last single step immediately before the test jump; use the half-period exchange so that this step advances its first coordinate. The actual local cells are then
\[
                      (Z,R),\quad (W,R),\quad(N,S_0).
\]
Here \(W\) is a terminal leaf: its own coordinate is introduced by that last single step and advances again at the jump, so it occurs in precisely one cell of the half-list. \(Z\) is the **actual immediately preceding mate**, possibly suppressed in boundary order. \(Z,W,N\) occur in this order in the first coordinate range and \(R,S_0\) in the second, disjoint cyclic range. Thus the strict active order is \(W,N,R,S_0,Z\) up to reflection.

This gives \(WR=RZ=NS_0=D\) and both crossed legs \(WS_0,NR=1\). Ordinary sides \(WN,RS_0\) are consecutive active sides, with ends in different components. A diameter in a third component is disjoint and cannot cross a hull side. If such a side were at least one, the exchange diagonals would have total length \(>D+1\), although both cross components and have length at most one. Thus both ordinary sides are low. The same-pivot comparison in §1 gives \(WZ<1\). The pairs \(ZN,ZS_0\) have length at most one since they cross components.

The full vacancy supplies actual \(X,Y\in E\) unit to \(W,N\) and \(R,S_0\), respectively. Each has exactly these two tight centers in \(K\); they are distinct since otherwise there would be four supports. All their other active distances are low, and \(XY<1\) because two sites of \(E\) cannot be cut partners. We have precisely the seven roles of [2598][F2], with its order, radius list, forest hypothesis, and no additional population deletion. Its ambient \(n\ge21\) local obstruction contradicts the vacancy. This proves Theorem A even in the presence of actual selected seams elsewhere.

## 3. Counting with no seams

Let \(b\) count nontrivial components containing at least two edges, \(q\) the number of occupied jumps, \(v=h-q\) the number vacant, and \(g\) the number of components of the cut graph on its endpoints, with \(q=g=0\) when there are no cuts. Let \(i\) count pins. For each vacant jump write \(x_j\) for the number of unit legs and \(y_j\) for the number of selected ordinary sides. This notation denotes counts, not side lengths.

Let \(e\) count the **actual** active unit pairs. By the active mark rule (a leg or an original switch corner) of [1867, “Where marks can occur”][marks] and [1964, §2][matching],
\[
                     e\le a-u-2h-b+\sum_{j\ {\rm vacant}}x_j.
\]
This active-only statement has the same geometric proof even if fewer than two diameter isolates exist; the latter count in [1867] is needed for its larger inactive-support statement, not for the mark argument as used here. Indeed there are \(a-2h\) single steps, \(b\) immediately after a jump, and \(u\) repetitions, giving \(a-u-2h-b\) possible switches. Occupied legs are impossible by cut crossing [1960, §2][cuts].

There are \(c-g\) cuts on their \(c\) endpoints, and at most \(4q\) active-to-cut arms, with \(g\ge q\) by [1960, §§1–2][cuts] (nothing to check when no cuts). Every double lies at a retained junction; because seams are unselected it must use an ordinary side. If that side is occupied, one of its two unit support segments would fail to cross the cut, since the supports are strictly separated by the cut; this is impossible [1960, §2][cuts]. Thus the number \(j\) of doubles is exactly \(\sum y_j\), counting each selected ordinary junction once. Each member of \(E\) has one or two active supports, so their unit incidences total \(|E|+j\), and pins have none. Since \(n=a+c+|E|+i\),
\[
                   \mu(1)-n\le -u-2h-b-i-g+4q+\sum_{j\ {\rm vacant}}(x_j+y_j).
\]
With zero or one single-edge component, every jump has a multiedge neighbor (there is no pair of adjacent single-edge components). By Theorem A, \(x_j,y_j\le2\) cannot both equal two, so each sum is at most three. Therefore
\[
                         \mu(1)-n\le h-b+q-g-u-i.
\]
If \(b=h\) this is nonpositive; if \(b=h-1\) it is at most one. Equality at one forces \(g=q,u=i=0\), saturation of all original active switch slots and all four arms at every occupied jump, and \(x_j+y_j=3\) at each vacant jump, giving exactly the alternatives stated. Because \(u=0\), each actual multiedge component is its retained path. There are at least \(a\ge3h-1\) actives, \(v\) doubles and \(2q\) cut endpoints in this saturation; hence \(n\ge4h-1+q\), proving \(h\le5\) when \(n=21\). This finishes Theorem B.

For context, [2594][third] guarantees two rare distances in the no-seam all-multiedge regime without a palette bound: when unit is rich it proves the third-largest length rare. The present theorem instead forces the unit length itself to be rare in the explicit eight-low factor-two scope. Its last case is a saturation reduction, not a third-rank claim.

The short [diagnostic](verify.py) reenacts actual W,N,R,S,Z placement in half-period words and checks the finite equality bookkeeping, without claiming geometric realizability of those words. Run **`python3 -IB verify.py`** and compare [replay.txt](replay.txt). The local exclusion itself is the audited computer-assisted input [2598][F2].

[marks]: https://github.com/blakestone-x/math/blob/36e0ea4b2a04b52efd55cf55ed7f8638dc186e27/Erdos-132-convex-lattice/second-distance-occupancy-defect-1867/theorem.md
[matching]: https://github.com/blakestone-x/math/blob/36e0ea4b2a04b52efd55cf55ed7f8638dc186e27/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[cuts]: https://github.com/blakestone-x/math/blob/36e0ea4b2a04b52efd55cf55ed7f8638dc186e27/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[visibility]: https://github.com/blakestone-x/math/blob/36e0ea4b2a04b52efd55cf55ed7f8638dc186e27/Erdos-132-convex-lattice/fixed-diameter-polygon-second-rank-optimum-2255/theorem.md
[F2]: https://github.com/blakestone-x/math/blob/a6b8b6c11d2e30041625cda6e4949c057b4ff156/Erdos-132-convex-lattice/eight-low-f2-obstruction-rank-safe-2598/theorem.md
[third]: https://github.com/blakestone-x/math/blob/0cb944c3065cf89875358c0bc211a51baa0b023d/Erdos-132-convex-lattice/many-multiedge-trees-arbitrary-cuts-no-seam-2594/theorem.md
