# A negative retained-surplus profile for a bare diameter path

Suppose the nontrivial diameter graph of \(n\) distinct plane sites is a bare path \(P_1,\ldots,P_t\) on \(t\ge5\) vertices and a separate edge \(AB\). Normalize the largest two lengths to \(D>1\) and \(1\); write \(d\) for the third, \(m\) for the minimum, \(p=D^2-1\), \(\delta=1-d^2\), and \(\lambda=\mu(1)-n\). A cut is a unit pair of diameter isolates. A jump is an opposed pair of gaps between the path and the separate edge, and is occupied if joined by at least one cut. A selected seam is an isolate at unit distance from both diameter mates of a path pivot, and a pin has neither a diameter nor a unit partner. Let \(j_s\) count selected seams. At the vacant jump an inward unit-circle junction supported by both ends of an ordinary gap is called a vacant double if it is a site.

**Theorem.** Suppose exactly one jump is occupied, there is a pin, no vacant double is selected, \(\lambda=j_s-1>0\), and \(\delta/m+m\le\sqrt3\). Then \(\mu(d)\le n\). The diameter and the third distinct length are therefore both rare. There is no order or palette restriction.

The profile is equivalently \(j=0\) and \(h=-(\lambda-j_s)=1\) in the seam-deletion ledger below. We do not claim general other negative retained-surplus profiles or the no-cut case. The proof is analytic and invokes only the two immutable public dependencies cited below.

## 1. Retained census and a local minimum consequence

Orient the path from the occupied to the vacant jump. Write \(W=P_t,\ R=P_{t-1},\ Z=P_{t-2},\ V=P_{t-3}\). The strict polygon \(H\) of active and cut sites has the two parity rows given by [2579 (1)][path]; in particular its ordinary vacant sides are \(WA,RB\) and the four vacant centers occur in cyclic order \(W,A,R,B\).
The vacant legs are \(WB,RA\); the geometric inward junctions on the two vacant ordinary sides are \(J=J(W,A)\) and \(K=J(R,B)\), both absent here. The last cut sites on the two shores are \(G_e,L_e\), and the first are \(G_1,L_1\).

We use only local inputs from [2597 §1][deletion] on the original set. They give \(D\le2/\sqrt3\), \(D\le\sqrt2 d\), and
\[
 w=\sqrt{D^2-1/4}-\sqrt3/2>m,\qquad \delta\le p-2w^2<p.
\]
Each geometric seam is less than \(w\) from its pivot, in the direction of the midpoint of its two mates. Each selected one has exactly the stated two unit supports, no cut partner, and any original \(d\)-neighbor of it is unit to the pivot. Also, at any original active vertex \(U\) the unit-neighbor set has strict diameter below one. For a site \(T\) with \(UT\in[m,1]\), at most one of these unit neighbors is at \(d\) from \(T\): the two intersections of the unit circle at \(U\) with the \(d\)-circle at \(T\), if both exist, have separation at least one by \(\delta/m+m\le\sqrt3\) and the concave endpoint comparison of [2597 §1][deletion]. None of these local facts requires a nonnegative retained surplus. They are applied with the original minimum \(m\).

Delete all \(j_s\) selected seams, keeping \(n'=n-j_s\) sites. The graph, cuts, pins and marks are unchanged, and the new unit surplus is \(\lambda-j_s=-1\), since exactly two unit pairs were removed per seam. If \(d\) disappears, its original multiplicity was at most \(j_s\) and there is nothing to prove. Otherwise let \(s\) count the retained singles and \(c_H\) the cut sites. The exact occupied-jump ledger of [2579 §1][path], with no retained doubles, says
\[
 -1=-\ell-b-k_0-(g-1)-i,
\]
where \(i\ge1\) counts pins, and \(\ell,b,k_0,g-1\) count missing vacant legs, missing switches, missing arms, and breaks in the occupied staircase. Hence \(i=1\) and all these other terms are zero. In particular \(n'=t+2+c_H+s+1\).

The strip bound is \(c_H-1\), since the singleton bonus is excluded by the original low-ratio comparison of [2597 §2][deletion]: every such bonus would have full arms and contradict the original \(m<w\) bound. The joint bound for all remaining retained \(H\)-to-\(H\) and supported-to-\(H\) contacts is \(t+2+s\), from the six slots of [2579 §2][path]. In that count each active column at \(U\) has capacity \(1+s_U\), where \(s_U\) counts singles supported at \(U\), and two actual neighbor slots. The six preset opportunities are distinct for every \(t\ge5\). No switch or leg is missing; a potential five-step pair is excluded by \(D+d>2\), from [2597 §1][deletion] on the original set: its two outer marked switch diagonals sum to two and the middle diameter and proposed contact are opposite sides of a strict quadrilateral. An **unsaturated column** is one not achieving \(1+s_U\); it saves at least one contact. In particular the otherwise unassigned ordinary slots
\[
 A\to W,\quad W\to A,\quad R\to B,\quad B\to R
\]
can only be filled by respective singles from their own columns, and none of the interior columns \(P_3,\ldots,P_{t-2}\) has a preset slot.

The pin has at most two \(H\) contacts by the local proof of [2579 §5][path], with its hypotheses checked in [2597 §2][deletion]: \(D\le\sqrt2d,\delta\le p\), actual cut mates, and the cross-component unit matching consisting of the two legs. It has no supported contact. Indeed the virtual full-leg comparison of [2597 §2][deletion] puts both \(J,K\) strictly within \(d\) of the pin. The seam brackets are strict for a pin by the height comparison and the occupied brackets are actual arms. Thus each single is strictly inside \(d\) by the short-arc comparison of [2579 §4][path]. No retained minimum hypothesis is used.

Before counting supported-to-supported ties, the baseline is therefore
\[
 (c_H-1)+(t+2+s)+2=n',
\]
with one credit for each unsaturated column.

## 2. The four supported-pair types and their debits

All supported noncut sites are singles. Call \(W,A,R,B\) the open supports. For a single at either open side its own absent geometric bracket is good against every single on that same side, by the absent-bound comparison [2579 (11)][path], which uses just the full-leg trapezoid and the unit support of the tested single, not actual presence of the other junction. Its other bracket is the actual occupied arm or a geometric seam whose pivot is not an open support on the same side. Thus no same-side single pair can tie. A non-open single can tie another single only if its dangerous geometric seam bracket has the latter's support as pivot. If both supports are non-open, each must therefore be a genuine pivot adjacent to the other; an endpoint leaf never serves as such a pivot. If one support is open, its only possible pivot is \(R\) and its only non-open adjacent support is \(Z\), itself a genuine pivot. In either situation [2579 §4, test 1][path] excludes the tie between adjacent supported pivots. The same-support case has both brackets good. This verifies all pairs involving a non-open support.

The only remaining support pairs for a \(d\)-tie are \(WR,AB,AR,WB\). Each type supplies at most one tie. Indeed the occupied-arm bracket at \(A\) or \(B\) is good against any other retained single; the seam bracket at \(R\) has pivot \(Z\), so is good against both opposite open supports. At \(W\) its seam bracket has pivot \(R\), hence it is good against the \(B\)-single. These comparisons give at most one permitted extreme single at each endpoint concerned. For a \(W,R\) tie, use the permitted extreme at \(R\); the one-per-unit-neighborhood bound at \(W\) permits it to tie at most one \(W\)-single. The short-arc extreme rule applies even when the other bracket is only virtual, since every actual single-to-target distance here is at most \(d\).

**Same-component types \(WR,AB\).** A \(WR\) tie forces both columns \(W,R\) unsaturated. If \(W\) saturated it would have just the participating single and both slots would be occupied, so that single would tie \(A\). But \(A\) and the \(R\)-single are both unit to \(R\), forbidden as two targets by the original one-per-unit-neighborhood bound. The \(R\to B\) slot gives the symmetric contradiction. For an \(AB\) tie, the \(A\to W\) and \(B\to R\) slots give the same contradicting pairs, since \(WB=RA=1\). Distances from a single to any original active support other than its own are in \([m,1]\), as needed for these tests.

**Cross-leg types \(AR,WB\).** An \(AR\) tie forces at least one of \(A,R\) unsaturated. Otherwise each has exactly the participating single, the ordinary slots force the single at \(A\) to tie \(W\) and that at \(R\) to tie \(B\). In the full-leg trapezoid write
\[
 W,A=(\mp x/2,0),\quad R,B=(\pm y/2,H_0),\quad
 xy=p,\quad H_0=\sqrt{1-(x-y)^2/4},\quad k=\delta/p.
\]
Here \(0<x,y<1\), \(0<k<1\). The forced singles are
\[
 (-ky/2,F_x),\quad(-kx/2,H_0-F_y),\qquad
 F_x=\sqrt{1-(x+ky)^2/4},\quad F_y=\sqrt{1-(y+kx)^2/4}.
\]
Subtracting their unit and \(d\)-square equations fixes the first coordinates. The indicated inward signs are forced by the exterior-side bound in [2579 §2][path]: an exterior point cannot be unit to an end of a subunit side.

Their squared separation \(L_*^2\) satisfies
\[
 L_*^2-d^2=-\frac{(1+k^2)p}{2}+2(F_x-H_0)(F_y-H_0).
\]
To verify this, the horizontal square is \(k^2(x-y)^2/4\); expanding the vertical square gives \(F_x^2+F_y^2-H_0^2+2(F_x-H_0)(F_y-H_0)\). If the product is positive, rationalizing gives numerator
\[
 \frac{(1+k)^2p}{16}\,[2x-(1-k)y][2y-(1-k)x].
\]
Both bracket factors must then be positive, since both cannot be negative. Their product is at most \((1+k)^2p\) by \(x^2+y^2\ge2xy\); the numerator is thus at most \(p^2\). Since \(x+y<1+p\le4/3\) and \(H_0>\sqrt3/2\), the denominator \((F_x+H_0)(F_y+H_0)\) exceeds \(9/4\). Thus twice the product is \(<8p^2/9\le8p/27<(1+k^2)p/2\). If the product is nonpositive the desired inequality is immediate. In both cases \(L_*^2<d^2\), contradiction. Reflection gives the \(WB\) debit.

## 3. Crossing rules finish the ledger

The two possible cross-leg ties \(AR\) and \(WB\) cannot coexist. Their four singles would be on the boundary of the intersection \(\mathcal K\) of the active unit disks, each on the open supporting arc of a different center; these arcs follow cyclic center order ([2579 §1][path]). In order \(W,A,R,B\), the proposed \(AR,WB\) ties are noncrossing opposite sides of a strict convex quadrilateral. To see strictness, each point is on its unit support circle, whose strictly convex disk contains the whole of \(\mathcal K\), so no such boundary site can lie in a segment between the others. The two crossing diagonals have sum strictly larger than the two opposite sides, contradicting the fact that every pair of these noncut isolates has length at most \(d\).

There is therefore at most one cross-leg tie. If neither same-component type occurs, its own debit pays for it. If exactly one same-component type occurs, its two debits pay both it and any cross-leg tie. If both same-component types occur, their four endpoints are distinct columns and supply four debits for at most three ties. In every case the supported-to-supported contacts are covered by unsaturated columns, giving at most \(n'\) retained \(d\)-pairs.

The original-set seam bound sufficient for restoring the \(j_s\) removed sites remains to be checked under this profile, without a further condition on \(m\). Every original \(d\)-neighbor of a selected seam \(Y\) at pivot \(U\) is unit to \(U\), and \(UY\in[m,1]\). The original low-ratio one-per-unit-neighborhood bound from §1, used at \(U\) with \(T=Y\), gives at most one such neighbor. Thus at most \(j_s\) pairs at \(d\) are restored and \(\mu(d)\le n'+j_s=n\). The distinct diameter has \(t\) occurrences and so is rare.

[path]: https://github.com/blakestone-x/math/blob/56a2da17afb82989e9ee5ea1c0fc913a432a8159/Erdos-132-convex-lattice/bare-path-edge-one-occupied-all-orders-2579/theorem.md
[deletion]: https://github.com/blakestone-x/math/blob/16272f5fbd0f0cc9cb2674e95f70a389c41fad43/Erdos-132-convex-lattice/seam-deletion-zero-surplus-2597/theorem.md
