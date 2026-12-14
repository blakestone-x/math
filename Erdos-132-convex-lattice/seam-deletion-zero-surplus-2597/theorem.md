# Removing selected seams without losing rare-distance control

Let the nontrivial diameter graph of \(n\) distinct planar sites consist of a bare path \(P_1,\ldots,P_t\) on \(t\ge5\) **vertices** and a separate edge. Normalize the largest two distinct distances to \(D>1\) and one; write \(d\) for the third, \(m\) for the minimum, \(\mu\) for unordered multiplicity, and
\[
 p=D^2-1,\quad \delta=1-d^2,\quad
 w=\sqrt{D^2-1/4}-\sqrt3/2,\quad \lambda=\mu(1)-n.
\]
A cut is a unit pair between diameter isolates; assume at least one cut, so \(d\) exists. A pin has neither a diameter nor a unit partner. A **selected seam** is an isolate unit to two distinct diameter mates of a path pivot. Write \(j_s\) for the number of selected seam sites.

**Theorem.** Suppose there is a pin, \(j_s\ge1\), \(\delta/m+m\le\sqrt3\), and \(\lambda\ge j_s\). Then \(\mu(d)\le n\) in either of the following cases:

* \(t\ge6\), with either number of occupied jumps;
* \(t=5\), with both jumps occupied.

More strongly, \(\mu(d)\le n-1\) if \(\lambda>j_s\) (for every \(t\ge5\)) or both jumps are occupied under the stated pin hypothesis. The diameter is a distinct rare length. There is no bound on order or the total number of lengths. We do not treat negative retained unit surplus \(\lambda-j_s<0\), or the general \(t=5\) one-occupied case at zero retained surplus.

## 1. The original geometry and the deletion

Use the active/cut slots of [1960][ledger]. A cut opens the active polygon into two ordered rows; the path vertices follow their two parity rows and the separate edge supplies one endpoint on each row. All active and cut sites are strictly exposed, giving a polygon \(H\). Same-side pairs in the cut lens are below one, so the path's two-step chords establish \(d\). At an occupied jump, the terminal path diameter and the separate edge have all four cross lengths at most \(d\): two ordinary sides are not mark slots and the crossed legs there are blocked by the cut. Any vacant jump has different terminal path endpoints, since \(t\ge5\). Expansion at the two midpoints gives \(D\le\sqrt2\,d\); in particular \(D^2<1+d^2\). The two terminal path edges and the separate edge are three disjoint induced diameters. Exchanging heads in each of their three projective direction gaps gives \(2D\cos(\theta/2)\le2\), hence \(D\le2/\sqrt3\).

All active centers have positive arcs in the intersection of their unit disks by [2255 §2][arcs], since there are no intermediate fan mates and a cut midpoint is strictly interior. A tight pair of active supports of any isolate is consecutive in the active order, as reversal of each tight outward normal strictly exposes its center. Every consecutive active distance is below one by the cut-open word: these are same-row seams or ordinary jump sides, not crossed legs. A selected seam \(Y\) at \(U\), with its two mates on a chord of span \(x<1\), lies at the inward unit intersection. Set \(F(x)=\sqrt{1-x^2/4}\). The pivot and seam heights are \(\sqrt{D^2-x^2/4}\) and \(F(x)\), so
\[
              r_Y=UY=\sqrt{D^2-x^2/4}-F(x)\in[m,w).
\]
There is no third active support. Also \(Y\) is not a cut endpoint: if a cut endpoint had two active arms, those supports would be the two ordinary ends opposite its own occupied shore, in distinct diameter components. Thus \(Y\) is unit to exactly its two active supports.

We record the needed degree observation in full. Every \(d\)-neighbor \(T\) of \(Y\) is unit to \(U\). For an inactive \(T\), it lies in both support disks. More generally any point in those two disks has height at most \(F(x)\) and is therefore strictly closer to \(Y\) than to \(U\). For an active \(T\) at \(d\), use the visible flank rule of [2579 §2][path], before any richness or missing-slot case split: a target must flank \(Y\)'s consecutive support pair in \(H\). To recall its geometric inputs, every vertex of \(H\) has a unit witness seeing the whole set: the cut mate, a unit step toward the mate of a separate-edge endpoint, or an incident geometric seam corner of a path vertex. The last witness sees all isolates by the height comparison just given. For a source in the exterior of a side of \(H\), both side endpoints are strictly closer than the side itself by [1963, (1)][exterior] (for an ordinary active side use the two different-component mates; for cut sides use the corresponding cut and/or active partners; with a common mate use the equal-height subtraction). Thus near-side endpoints cannot intervene and the far-chain ray order is the polygon order. A \(d\)-target is acute from a unit support because \(D^2<1+d^2\). An intervening low visible vertex contradicts [1899][visible], the strict acute angular scan. The two flanks of a seam's support pair are same-row path vertices, separate-edge endpoints, or cut sites; none is a diameter mate of either support (those path mates lie on the opposite row, which cannot directly neighbor the seam pair across a row end). Thus the active target too lies in the two support disks. It is strictly farther from \(U\) than from \(Y\), so it is unit to \(U\), not a diameter mate \(L,R\) already at unit distance from \(Y\).

For any active \(U\), its whole unit-neighbor set has diameter strictly below one. Two active neighbors lie on the opposite side of a cut from \(U\) and are strictly below one. If a mixed pair in the set were unit, the inactive one (even if it is a cut endpoint) would have two consecutive active supports at unit separation, impossible. If two inactive neighbors were unit apart they would form a cut on opposite shores, while \(U\) can supply arms only to the opposite shore of its own active gap. This proves the strict claim independently of a full mark inventory. For any point \(T\) with \(v=UT\in[m,1]\), at most one point of this unit-neighbor set is at \(d\) from \(T\): two unit-circle intersections with the \(d\)-circle would have separation \(2\sin\theta\ge1\), since
\[
 2\cos\theta=\delta/v+v\le\sqrt3.
\]
Indeed \(v(\sqrt3-v)\) has its minimum on \([m,1]\) at an endpoint, \(\delta\le m(\sqrt3-m)\), and \(\delta\le p\le1/3<\sqrt3-1\) as shown next. This proves that every selected seam has \(d\)-degree at most one (take \(T=Y\)).

Delete all selected seam sites, obtaining \(n'=n-j_s\). This leaves the diameter graph, all cuts, every mark and arm, and the pins unchanged. It removes exactly \(2j_s\) unit pairs, so the retained surplus is \(\lambda'=\lambda-j_s\). At most \(j_s\) pairs of original length \(d\) have been removed. If \(d\) no longer occurs its original multiplicity is already at most \(j_s\le n-1\). Otherwise \(D,1,d\) retain their rank names. Since \(m<w\) and \(\delta/m+m\le\sqrt3\), with \(s(\sqrt3-s)\) increasing up to \(w\),
\[
            \delta\le p-2w^2<p-2(D-1)^2< p,\qquad D+d>2.       \tag{1}
\]
Here \(w>D-1\), and the middle bound on \(\delta\) is \(1-(2-D)^2\). For \(\lambda'>0\) the retained set cannot have both jumps occupied: its no-seam ledger would give \(\lambda'\le1-i\le0\), where \(i\) counts pins. For one occupied jump [2579, Theorem part 2][path] applies to the retained no-seam pin set and gives \(\mu_{\rm ret}(d)\le n'-1\). Restoring seams gives the stronger claimed bound. It remains to consider \(\lambda'=0\).

## 2. Shared refinements of the retained contact counts

We use local counts on the retained set, not the global richness hypotheses of their source theorems. For an occupied jump a singleton bonus means that both shores are singleton and both crossed legs have length \(d\). Such a bonus is impossible here. If any required arm is missing, the associated crossed leg fails the mutual flank test. Otherwise the two cut endpoints are the inward unit junctions of opposite active bases of spans \(x,y<1\) and are at distance one. The equal-diagonal comparison in [2579 §3][path] gives \(xy=p+\delta\) and
\[
      p-\delta=4(1-F(x))(1-F(y))<(p+\delta)^2/9\le4p^2/9,
\]
using \(1-F(x)<x^2/6\). But (1) gives \(p-\delta\ge2w^2=2p^2/(w+\sqrt3)^2>p^2/2\): \(w+\sqrt3=\sqrt{D^2-1/4}+\sqrt3/2<11/10+9/10\) from \(D\le2/\sqrt3\). Thus all occupied jumps have zero bonus.

Besides pins, outside \(H\) there are just noncut singles and at most the two actual doubles at the unique vacant jump. The usual short-unit-arc bracketing of a single by its two neighbors in \(H\) is [2579 §4][path]. A pin sees each geometric seam bound strictly within \(d\), by the height comparison with its pivot, and each actual cut arm bound within \(d\). Whenever both vacant legs are unit, the pin also sees either vacant junction strictly within \(d\), even a virtual one. To verify the extension of [2579 (10)][path], the full unit legs give a trapezoid of bases \(x,y\), \(xy=p\), height \(H_0=F(x-y)\); opposite junction separation is \(z=F(x)+F(y)-H_0\). Equation (8) there gives
\[
 1-z^2=p/2-2(H_0-F(x))(H_0-F(y))>p/2-p^2/24>0.
\]
For a positive product the numerator of the subtracted term is \(xy(2x-y)(2y-x)\le p^2\) with denominator \(8(H_0+F(x))(H_0+F(y))>24\); a nonpositive product only helps. If \(F(x)\le H_0\) the lower junction is strictly closer to the pin than the upper-base mean squared distance, by the height bound from the lower disks and the term \(y^2/4\) in that mean. Otherwise place the opposite junction at zero, with its base centered at height \(F(y)\), so the tested junction is at height \(z>F(y)\). For a pin at \((u,v)\) the upper-base mean bound gives \(2F(y)v\ge u^2+v^2+1-d^2>0\). Replacing \(F(y)\) by \(z>F(y)\) and 1 by \(z^2<1\) gives a strict distance bound \(d\) to the junction. Nothing requires that either geometric junction occur as a site.

If there are **two actual vacant doubles**, there is another pin comparison that does not need either leg to be unit. If a pin saw a double \(J\) at \(d\), its radius-\(d\) disk would strictly expose \(J\). By the inactive strict-hull gap rule of [1867][word], \(J\)'s two supports force it into the *opposite* vacant active gap \(RB\). It is strictly exterior to \(RB\): a collinear insertion on the side is not strict, and an extension would destroy endpoint exposure. Set \(R,B=(\pm y/2,0)\), with the other actual double \(K=(0,-F(y))\) inward (the outer unit intersection is forbidden by the ordinary-side exterior comparison). Because both are noncut, \(JK\le d\). The point \(C=(0,-\sqrt{d^2-y^2/4})\) is strictly closer to the exterior \(J\) than \(K\) is. Every radius-\(d\) disk containing \(R,B\) contains their short upper circle arc about \(C\), since an equal-radius disk at a different center clips that circle in an arc of width less than \(\pi\). Thus each contains its convex upper cap. The point \(J\) lies in the cap's interior, forcing strict distance below \(d\) from the pin, a contradiction. The argument is symmetric in the two doubles. In particular, with all arms marked a pin sees all singles strictly within \(d\) also, by short-arc bracketing. In all cases we use the local comparison of [2579 §5][path] to bound a pin by at most two contacts in \(H\). The cut-neighbor argument needs only its actual cut mate. The active-neighbor cap proof uses \(D\le\sqrt2\,d,\delta\le p\) and that the cross-component unit graph is a matching (the two possible vacant legs); both checks hold here. Neither local proof uses unit richness or the minimum hypothesis.

The joint flank/capacity estimate outside the internal jump strips has one bound \(1+s_U\) per active column \(U\) with \(s_U\) singles, or two combined columns at the separate edge for the both-occupied proof. At an interior path vertex \(P_h,\ 3\le h\le t-2\), there is no preset external assignment. With all internal switches marked, saturation there means a unique single tying both row neighbors. Write its central half-turn \(\alpha\) and adjacent half-turns \(\beta,\beta\); the latter agree by strict monotonicity of the marked three-edge identity
\[
 p=8D^2\sin\alpha\sin\beta\cos(\alpha+\beta).
\]
The coordinate calculation of [2579 §2][path] gives
\[
 \delta=4D\sin\beta(\sin(\alpha+\beta)-D\sin\beta),\qquad
                     \delta/p<8/11 .
\]
These inputs concern only the two adjacent marked switches and one interior single, not the number of doubles, pins, or occupied jumps.

There is a useful stronger restoration bound if **every** interior column saturates with \(t\ge6\). The marked-switch identities alternate two half-turns. Both parities occur among the central columns, so equating the two displayed \(\delta\) formulas forces \(\alpha=\beta\): after factoring their sine difference the other factor is \(\sin(\alpha+\beta)-D(\sin\alpha+\sin\beta)<0\). Put \(s_0=\sin^2\alpha,\ c_0=\cos\alpha\). The marked identity yields \(D=1/(1-4s_0)\) and
\[
 1/2-\delta/p=\frac{c_0(c_0-1/D)}{1-2s_0}\ge 3c_0s_0>p/6,
\]
using \(p=8D^2s_0(1-2s_0),\ D^2\le4/3\). In this case every **original** selected seam has \(d\)-degree zero. In fact any would-be \(d\)-neighbor \(T\) was unit to its pivot \(U\), and within one of each of its diameter mates (if active, all these sites are on the opposite side of a cut from \(U\); if inactive this is automatic). Put \(U=0\), mates \(D(c_0,\pm\sin\alpha)\) and \(Y=r_Y(1,0)\). Adding the two disk inequalities \(T\cdot M_\pm\ge D^2/2\) makes the first coordinate of \(T\) at least \(D/(2c_0)\ge D/2\). Thus
\[
 1-YT^2\ge D r_Y-r_Y^2\ge p/2-r_Y^2/2
                         >p/2-p^2/6>\delta .
\]
Here \(p=2D c_0r_Y-r_Y^2\) and \(r_Y<p/\sqrt3\) follow from the seam-height formula. This proves the stronger bound without assuming that a deleted seam's distance to its pivot is the minimum.

## 3. Zero surplus with two occupied jumps

There are no doubles after deletion. The original-site ledger gives \(\lambda'=3-g-i-k\), with \(g\ge2\) cut components and \(k\) missing arms and switches. Since a pin remains and \(\lambda'=0\), \(i=1,g=2,k=0\): both staircases are connected and all arms and switches occur. These are the precise hypotheses of the **local** contact counts in [2566 §4][short] for \(t=5\) or [2278 §§2–4][long] for \(t\ge6\), without their separate no-pin or minimum assumption. In each source the weak minimum was used to exclude seam selections; none remain here. The internal count is at most \(c-2\) by the zero bonus, with \(c\) cut sites. The joint external/mixed count is at most \(a+s\), with \(a=t+2\) actives and \(s\) singles. There are no contacts among the singles, by their actual arm and geometric seam brackets and the local adjacent-pivot test. The pin has at most two contacts, all in \(H\), by the comparisons above. Therefore \(\mu_{\rm ret}(d)\le a+c+s=n'-1\). Restore at most \(j_s\) pairs to give the stronger bound.

## 4. Zero surplus with one occupied jump, \(t\ge6\)

Write \(j\) for the retained vacant doubles, \(l\) for missing vacant legs, \(b_0\) for missing switches, \(k\) for missing arms, and \(g\) for cut components. The exact original-site count is
\[
 \lambda'=j-l-b_0-k-(g-1)-i=0,\quad 0\le j\le2,\quad i\ge1.
\]
We use the strip and six-slot count of [2579 §§2,4][path]. The strip is bounded by \(c-1+k\) (zero singleton bonus). The joint external and mixed count is bounded by \(a+s+l+2b_0\); the five-step component of a switch omission is actually zero here by \(D+d>2\). Indeed its two outer switch diagonals would sum to two, while the opposite sides given by its middle diameter and the proposed five-step contact sum to \(D+d>2\). The count and all indicated slots are local to these actual marks.

**One double.** Here \(i=1\) and every other debit is zero. The pin has at most two contacts in \(H\), none to the supported sites by the virtual full-leg comparison and their brackets. Among supported noncut sites [2579 §4][path] gives the same candidate ties as before its final simultaneous-tie estimate. With \(J\) absent there are already at most two. With \(K\) absent, the possibly troublesome simultaneous pair is an \(R\)-single tying both actual \(J\) and a \(W\)-single; they share unit support \(W\), so our one-per-unit-neighborhood bound rules it out. Thus there are at most two supported–supported contacts and
\[
                     \mu_{\rm ret}(d)\le a+c+s+3=n'+1 .
\]
If any interior column does not saturate, save one and restore at most \(j_s\). If all interior columns saturate, restore zero by Section 2 and use \(n'+1\le n\).

**Two doubles, two pins.** All other debits vanish. The actual-double comparison rules out pin contacts to singles and doubles, but we also need to exclude a mutual \(d\)-pair of the pins. Such a pair strictly exposes both pins by their radius-\(d\) disks. Its chord crosses all original diameters and unit pairs, by the strict same-side \(d\)-lens calculation, hence must occupy a jump in the diameter cell order. The vacant jump has intact crossed legs, which would fail to cross it. At the occupied one, the first and last intact arms force each pin strictly between cut sites on its shore. Cuts crossing the pin chord must have their two indices both before the respective pin thresholds, or both after. The connected single-step staircase starts first-first and ends last-last and cannot jump both thresholds simultaneously. Contradiction. Thus the pins give at most four contacts, all to \(H\). The strip and mixed bounds and the one supported–supported contact from [2579 §4][path] give
\[
                      \mu_{\rm ret}(d)\le c-1+a+s+1+4=n'.
\]

**Two doubles, one pin.** Exactly one of \(l,b_0,k,g-1\) equals one. With an absent leg or a missing switch, the pin sees no supported site at \(d\), since the two actual doubles and all arms are good bounds. There is at most one supported–supported pair (the full-arm branch of [2579 §4][path], independent of leg status). The single leg debit or single switch debit thus gives
\[
                      \mu_{\rm ret}(d)\le c-1+a+s+1+1+2=n'.
\]
A single break gives the same estimate without that extra leg/switch debit. For \(k=1\) both legs are full and there are at most two supported–supported contacts (the missing-arm branch of [2579 §4][path]). To count pins we still must rule out a single supported by the unique active vertex \(U\) losing its arm; all other single bounds and the doubles are good.

If that single were at \(d\) from the pin it would be strictly exposed. Then [1867][word] puts it in a gap for which \(U\) is an allowed opposite unit support. In the opposite occupied gap, say \(U\) is at the starting end, it lies before the first cut site because its unit edge crosses every cut. The other intact first arm and first-first cut give two unit endpoints from the first cut site on the opposite shore, with this exposed single between the rays. The two bounding rays make angle less than \(\pi/3\), as the targets are on one shore. The single is low from that cut site, so the strict acute scan of [1899][visible] rules it out. Reverse for the ending arm.

If \(U\) is a path pivot there is also its opposite seam gap. A strict insertion there is exterior to the chord of the two mates. Its unit ray at \(U\) is strictly between the radial unit steps toward those mates: with chord height \(H_D\) from \(U\) it makes angle at most \(\arccos(H_D)\) with the chord normal (or the exterior point is impossible), whereas the mate rays make angle \(\arccos(H_D/D)\). The pin sees the two steps within \(d\) by disk convexity, so short-arc clipping excludes a tie. There is no opposite seam for a leaf.

For a separate-edge support, say \(U=A\), the remaining possibility is the opposite vacant ordinary side \(RB\). In its full-leg trapezoid use \(A=(x/2,0)\), \(W=(-x/2,0)\), upper base at height \(H_0=F(x-y)\). A strict exterior single lies above that upper base. It is unit to \(A\) and below one to \(W\), so its first coordinate is negative. The upper part of \(A\)'s unit circle has minimum first coordinate \(x/2-|x-y|/2\) at height \(H_0\); negativity requires \(y>2x\). The single is then strictly on the short arc at \(A\) between the actual \(J=(0,F(x))\) and the left intersection \((x-y/2,H_0)\) on \(RB\). The pin sees \(J\) within \(d\) by the actual-double comparison and the side point within \(d\) by convexity. Again a tie is impossible; exchange rows for the other support. This proves the claimed pin-to-\(H\)-only bound even with this arm missing.

Thus \(k=1\) gives \(\mu_{\rm ret}(d)\le c+a+s+2+2=n'+1\). If an interior column is unsaturated, save one and restore at most \(j_s\). Otherwise all switches are marked and all interior columns saturate, so the strengthened zero-cost restoration applies. In either case the original \(\mu(d)\le n\), proving the theorem.

This proof has no finite search or number-of-distances test. It uses the analytic local ledgers of the named sources, including the expressly narrower \(t=5\) local slot theorem only for the both-occupied case. No unrestricted conjecture, priority, or external review claim is made.

[ledger]: https://github.com/blakestone-x/math/blob/542c9be2be40b6f5cb42617bd7848077d201d89b/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[arcs]: https://github.com/blakestone-x/math/blob/542c9be2be40b6f5cb42617bd7848077d201d89b/Erdos-132-convex-lattice/fixed-diameter-polygon-second-rank-optimum-2255/theorem.md
[exterior]: https://github.com/blakestone-x/math/blob/542c9be2be40b6f5cb42617bd7848077d201d89b/Erdos-132-convex-lattice/matching-junction-locality-1963/theorem.md
[visible]: https://github.com/blakestone-x/math/blob/542c9be2be40b6f5cb42617bd7848077d201d89b/Erdos-132-convex-lattice/exposed-targets-pinned-distance-degree-1899/theorem.md
[word]: https://github.com/blakestone-x/math/blob/3b8e5f03d4b62b62ed6b30e83f6a4e6c19a5abc2/Erdos-132-convex-lattice/second-distance-occupancy-defect-1867/theorem.md
[path]: https://github.com/blakestone-x/math/blob/56a2da17afb82989e9ee5ea1c0fc913a432a8159/Erdos-132-convex-lattice/bare-path-edge-one-occupied-all-orders-2579/theorem.md
[short]: https://github.com/blakestone-x/math/blob/8f8e9fd7b26a0de8159f43e8d7b2c5ec3fc615af/Erdos-132-convex-lattice/five-vertex-path-edge-weak-gap-both-jumps-2566/theorem.md
[long]: https://github.com/blakestone-x/math/blob/22b88bc1b307f3b0c278f74b4e44386e116f38ee/Erdos-132-convex-lattice/two-components-long-diameter-path-edge-weak-gap-both-jumps-2278/theorem.md
