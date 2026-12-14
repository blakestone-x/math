# Pooled pin targets and the strictly sub-third blocker (2631)

Let \(S\) be \(n\) distinct planar sites with three largest distances \(D>1>d\). Assume that, apart from isolates, the diameter graph consists of at least two paths (each on at least two vertices), and that there is a **cut**, a unit pair of diameter isolates. A pin has neither a diameter nor a unit partner. A **single** is a noncut isolate having exactly one unit support, which is active. Here active means a diameter endpoint. Use the cut-open active order of [1960 §§1–2][ledger]. Its ordinary gap pairs are the jumps; at an occupied jump write the opposed closed lists as
\[
                    (W,G,N),\qquad (R,L,S'),\qquad WR=NS'=D .
\]
The nonempty cut lists begin at a paired cell \(G_1L_1=1\) and end at a paired cell \(G_eL_e=1\). Thus the four possible unit arms there are \(WL_1,RG_1,NL_e,S'G_e\). Shorter distances for these pairs are allowed.

Let \(I\) be the set of pins, and \(T\) the set of **distinct singles** \(X\) admitting a pin \(Y\) with \(YX=d\) for which \(X\) inserts in an ordinary side of an **occupied** jump. This insertion means beyond that edge of the active convex polygon with all active vertices still strictly exposed; it is unique. Write \(B_{<d}\) for the collection of occupied arm slots whose endpoint distance is strictly below \(d\).

**Theorem (local pooled charge).** Every \(X\in T\) has an insertion end and blocker arm. For insertion beyond \(WN\) at the first end, \(X\) lies before \(G_1\), has support \(R\), and its blocker is \(WL_1\). At the last end the support is \(S'\) and the blocker \(NL_e\); the other shore is symmetric. The blocker is strictly below \(d\). The target's own arm at that end (respectively \(RG_1\) or \(S'G_e\)) is a **different** missing unit arm, but need not be strictly below \(d\).

Distinct targets have distinct blocker arms, even when more than one pin ties a given target. Thus \(|T|\le |B_{<d}|\), and
\[
   e_d(I,I)+e_d(I,T)+e_d(T,T)
      \ \le\ |I|+|T|
      \ \le\ |I|+|B_{<d}|.
\tag{1}
\]
Here \(e_d\) counts unordered pairs at distance \(d\), internally or between the indicated classes. In a strip budget which already allows each unmarked arm once, every charged blocker allowance is unused, so the \(|T|\) part can be paid from those same allowances. This does not pay one allowance per pin contact. There is no claim here about additional pins' contacts outside this pool, any multiplicity surplus, a higher-deficit layer, or unrestricted Erdős #132.

## 1. Geometry of the insertion and the blocker

Let \(H_0\) be the active convex polygon, and let \(K\) be the intersection of the closed unit disks at its vertices. It has interior: a cut midpoint lies strictly inside every active disk. Each active stays strictly exposed when any point of \(K\) is adjoined, by the diameter disk at one of its mates. There are no strict inner fan mates in a path graph, so [2255 §2][arcs] gives the consecutive positive tight arcs in \(K\), without triple corners. A supporting arc is shorter than a semicircle (intersect the unit circle at its support with any other active unit disk). A noncut single lies in its support arc's relative interior.

If \(YX=d\) with \(Y\) a pin, its radius-\(d\) disk contains all actual sites and strictly exposes \(X\). Hence \(X\) is outside \(H_0\); the disk contains \(H_0\). A point in \(K\) exterior to \(H_0\) lies strictly beyond exactly one side. Indeed from an exterior point the visible sides of a convex polygon are consecutive, and two successive strictly exterior sides would hide their intervening vertex, contrary to the retained strict exposure of every active. Nor can the point lie on the extension of a side: it would make one of its endpoints non-extreme. Thus its unique side is locally constant along any connected arc in \(K\setminus H_0\).

The following crossing fact applies also to virtual points of \(K\). If \(U\in K\setminus H_0\) is unit to an active vertex, that unit segment crosses every diameter disjoint from it. Otherwise the disjoint segments are opposite sides of a strict convex quadrilateral, whose diagonals would have sum greater than \(D+1\) by the strict triangle inequalities at their intersection. One diagonal involves \(U\) and is at most one, and the other is at most \(D\), a contradiction. Now if \(U\) inserts beyond ordinary side \(WN\) of the displayed jump, the crossing tests for \(WR\) and \(NS'\) restrict its supports to \(R,S'\): for a support distinct from the four endpoints, the first test forces it on the open arc from \(R\) toward \(W\) and the second on the open arc from \(N\) to \(S'\). These arcs intersect only in the other ordinary gap \(RS'\), with no active vertex. Support \(W\) would fail the \(NS'\) crossing and support \(N\) would fail the \(WR\) crossing. This argument does not identify two jumps merely because they share a component.

In fact a pin-tied single cannot insert beyond a **seam** side: its inward pivot \(O\) is at distance \(D\) from both ends of that side, \(OX\le1\), and \(OX\) crosses the side properly by the convex order including the exposed \(X\). Taking \(O\) as origin, write \(X=\alpha U+\beta V\) for side ends \(U,V\), with \(\alpha,\beta>0,\alpha+\beta>1\). The pin sees both ends within \(d\), so \(2Y\cdot U,2Y\cdot V\ge |Y|^2+D^2-d^2>0\), which implies \(YX^2<OX^2-D^2+d^2\le d^2\). In a cut-open path word every active side is a seam or ordinary: within a component a one-coordinate step has a shared diameter mate and consecutive moves alternate, while a double advance is a component transition. In particular when all jumps are occupied every pin-tied single is included in \(T\).

Suppose now that \(X\) inserts beyond \(WN\) and is unit to \(R\). It is before every \(G\) endpoint, because its segment to \(R\) must cross every unit cut disjoint from it. For a direct check, if some \(G_j\) preceded \(X\), choose one of its actual cut partners \(L_h\). The order \(W,G_j,X,N,R,L_h,S'\) is incompatible with \(XR\) crossing \(G_jL_h\). Thus \(X\) precedes \(G_1\). The order \(W,X,G_1,L_1\) gives a proper crossing of \(XL_1\) and \(WG_1\). To justify using this convex order even after insertions, \(X\) is strictly exposed by the pin, active \(W\) by a diameter mate, and both cut endpoints by their unit partners in the actual set.

Here is the strict blocker calculation. With \(O=L_1=0\), \(OG_1=1\), \(OX\le d\) (since \(X\) is a noncut inactive site), and
\[
                    X=\alpha W+\beta G_1,\qquad
                    \alpha,\beta>0,\quad\alpha+\beta>1 .
\]
If \(OW\ge d\), the two \(d\)-bounds of the pin give
\[
              2Y\cdot W\ge |Y|^2,\qquad
              2Y\cdot G_1\ge |Y|^2+(1-d^2).
\]
Consequently \(2Y\cdot X>|Y|^2\), making \(|YX|^2<|X|^2\le d^2\), contradiction. So \(WL_1<d\). Reversal or reflection proves the other three end roles, with the matched active vertex on the other shore naming each blocker's allowable support. This argument uses neither a minimum-distance ratio nor a bound on the number of pins.

## 2. The canonical extreme, including tangency and shared support

For a given pin disk at \(Y\), its intersection with the support's unit circle at \(R\) is a closed arc shorter than \(\pi\), possibly a singleton. Indeed for \(P=Y-R\ne0\) a unit direction \(u\) must satisfy \(P\cdot u\ge(1+|P|^2-d^2)/2>0\). The actual \(X\), tied at distance \(d\), lies at an end of this intersection, or is the unique tangent point. On the supporting arc of \(K\) there is therefore a direction from \(X\) toward an endpoint in which every subsequent point, **including that endpoint**, is strictly outside the pin disk: the complementary circular arc is longer than \(\pi\) and the supporting arc itself is shorter than \(\pi\). At tangency either direction initially works.

Every point of this branch belongs to \(K\setminus H_0\), so all insert beyond the same \(WN\) by local constancy. Its endpoint is tight at \(R\) and another active vertex; the crossing test in §1 forces the second support to be \(S'\). The two intersections of the unit circles at \(R,S'\) are on opposite sides of that side of \(H_0\). A point inserting beyond \(WN\), a different side, is on the inner side of \(RS'\), so the endpoint is the uniquely specified inward junction \(J(RS')\). The same reasoning applies to any outside branch if the pin disk is tangent; two distinct endpoints cannot both equal this inward junction, so tangency gives no extra candidate. No actual single can lie strictly between \(X\) and \(J(RS')\) on this arc, since every actual site is in the pin disk. Thus \(X\) is the unique extreme actual \(R\)-single toward this particular junction.

If its own arm \(RG_1\) were present, the actual endpoint \(G_1\) would lie beyond every \(R\)-single toward \(J(RS')\), possibly at the junction. This is the local occupied-arm bracket of [2579 §4][slots] and [2594 §4][antecedent]. For clarity, strict convex order at \(R\) in the sequence \(W,X,G_1,N,R,L_1,S'\) puts the rays from \(R\) to \(L_1,S',X,G_1\) in that order, within an angle shorter than \(\pi\). On the unit circle at \(R\), \(G_1L_1=1\) and \(XL_1<1\) also give \(\angle L_1RX<\arccos(RL_1/2)=\angle L_1RG_1\). The \(X\) and \(G_1\) rays are on the inward side of \(RS'\), and both points lie within one of \(S'\). The upper allowed bearing from \(RS'\) on that side is attained by the unique inward junction \(J(RS')\). Thus \(G_1\) lies strictly beyond \(X\) toward the junction, with equality with the junction itself allowed. A present arm would therefore put \(G_1\) outside the pin disk, a contradiction. This proves the own arm missing at the same end, but not strictly below \(d\).

Any one blocker slot specifies its jump, its insertion end, and the opposite end support (for \(WL_1\) these are first end, support \(R\), and its direction toward \(J(RS')\)). The preceding extreme argument does not depend on the identity of the pin, so two distinct targets cannot use that same slot. If there are targets on opposite shores of one jump, their blockers are different arms, even when both shores are singleton. If a component occurs in two adjacent jumps, their arms have different cut gaps and actual cut endpoints; a shared active label creates no coincidence. Two pins can still see the **same** extreme from distinct directions, as the fixture below shows.

Finally all pairs in \(I\cup T\) are at most \(d\). This is immediate for pairs incident with a pin. For \(T\)–\(T\) pairs, both endpoints are inactive and neither has a cut partner, so the pair is neither diametral nor unit. If the length \(d\) occurs in this union it is its diameter, and the planar diameter multiplicity bound gives at most \(|I|+|T|\) pairs (if absent there is nothing to count). One short proof is to rotate in the strict cyclic order of its diameter endpoints: disjoint diameters cross by the diagonal-sum inequality, so the lifted list of ordered diameter cells is monotone, and each step advances at least one coordinate. A half-period has at most as many cells as endpoint sites, including the two-site case. See [1899, third-rank application][diam]. This proves (1), including all target–target pairs rather than counting pin incidences separately.

The insertion localization and use of pooled diameter pairs have antecedents in [2594 §5][antecedent]; the stricter below-\(d\) blocker bound here lets one pay with previously unused third-distance cells and the fixture identifies the limit of that payment. No novelty priority is claimed.

## 3. Exact fixture: two pins, one blocker, and the own arm at \(d\)

In this fixture \(m\) denotes the minimum distance and \(w=\sqrt{D^2-1/4}-\sqrt3/2\), \(s=(1-d^2)/m\). For rational \(r\) write \(\operatorname{Rot}(r)\) for the rotation with
\(\cos=(1-r^2)/(1+r^2)\), \(\sin=2r/(1+r^2)\). Use the following nine-site configuration (all coordinates rational):
\[
\begin{array}{lll}
 W=(0,0),&N=(4/5,0),&R=(19/25,67/100),\\
 G=(27/100,-19/100),&L=(27/100,81/100),&X=(4/25,-13/100),\\
 S'=N+\operatorname{Rot}(51/50)R,\quad&
 P=X+\operatorname{Rot}(-3/100)(R-G),\quad&
 Q=X+\operatorname{Rot}(7/1000)(P-X).
\end{array}
\]
The exact distance enumeration is in the replay. The only diameter pairs are \(WR,NS'\) with \(D^2=10265/10000\); the only unit pairs are \(RX,GL\); and \(PX,QX,RG\) all have squared length \(9797/10000=d^2\), strictly above every other subunit squared length. The active order is \(W,N,R,S'\), with \(W,X,G,N,R,L,S'\) in strict convex order. Thus \(P,Q\) are both pins, \(X\) is one noncut single with support \(R\), its blocker \(WL\) has squared length \(729/1000<d^2\), and its own arm \(RG\) has exactly length \(d\). This is a marked cut in the lemma's class (two single diameter edges). Here \(13/1000<m=PQ<14/1000<w\), and \(s+m<17/10<\sqrt3\). No selected seam or positive-surplus premise is asserted for the fixture. It shows that two pin incidences can share one blocker, and that the missing **own arm** is not a universally unused \(d\)-cell.

[ledger]: https://github.com/blakestone-x/math/blob/c8303516951ceb2230b7bd448097150b82eee3ff/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[arcs]: https://github.com/blakestone-x/math/blob/542c9be2be40b6f5cb42617bd7848077d201d89b/Erdos-132-convex-lattice/fixed-diameter-polygon-second-rank-optimum-2255/theorem.md
[slots]: https://github.com/blakestone-x/math/blob/56a2da17afb82989e9ee5ea1c0fc913a432a8159/Erdos-132-convex-lattice/bare-path-edge-one-occupied-all-orders-2579/theorem.md
[antecedent]: https://github.com/blakestone-x/math/blob/0cb944c3065cf89875358c0bc211a51baa0b023d/Erdos-132-convex-lattice/many-multiedge-trees-arbitrary-cuts-no-seam-2594/theorem.md
[diam]: https://github.com/blakestone-x/math/blob/36e0ea4b2a04b52efd55cf55ed7f8638dc186e27/Erdos-132-convex-lattice/exposed-targets-pinned-distance-degree-1899/theorem.md

## Reproduction

Run \(\texttt{python3 -IB verify.py}\) and compare stdout to \(\texttt{replay.txt}\). The finite check verifies exact coordinates, all length classes, order and scalar guards of the fixture, plus the abstract injective arm keys; the geometric scope is proved above, not by finite search.
