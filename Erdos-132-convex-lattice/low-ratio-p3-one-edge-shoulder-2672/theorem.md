# Third-rank rarity in low-ratio saturated \(P_3\)-and-one-edge forests (2672)

Let \(S\) be \(n\) distinct planar points with largest three distances \(D>1>d\), least distance \(m\), and unordered multiplicities \(\mu\). Apart from isolates, its diameter graph consists of exactly one \(K_2\) and \(k-1\) copies of \(P_3\), where \(k\ge4\) and subscripts count vertices. In the original cyclic diameter word, assume no cuts (isolate–isolate unit pairs), no pins (isolates without a unit partner), no selected seams (isolates unit to two mates of one diameter pivot), and **both unit legs and exactly one selected ordinary side at every jump**. These components have no switch positions. In the terminology of [2640][base], an ordinary side is selected if its inward two-support unit junction is an actual isolate.

Put \(p=D^2-1\), \(\delta=1-d^2\). Let \(L\) count terminal \(P_3\) leaves with at least two singles, a single being an isolate with just one active unit support.

**Theorem.** If
\[
                         \delta\le p,\qquad \delta/m+m\le\sqrt3 ,
\]
then \(\mu(d)\le n-L\). The diameter is also rare. This covers the shoulder \(D+d\le2\), including \(\delta=p\) when admissible. No bound on the number of sites, number of lengths, successive ratios of ranks, or seam-scale minimum is imposed. No assertion is made for longer diameter paths, unsaturated jumps, high original ratio, or unrestricted #132.

## 1. Original geometry and an exact common-support cap

Use the cyclic list, half-period endpoint exchange and mark-position lemma of [1867][marks] and [1964][word]. The active polygon is strictly convex by the diameter disks at mates, and disjoint diameters properly cross by the strict diagonal sum. Choose one diameter from each of four components; their projective direction gap is at most \(\pi/4\) somewhere. Orient those two segments to have this small angle. The sum of the two exchanged cross vectors has norm \(2D\cos(\theta/2)\), whereas each exchanged cross distance is at most one (different components). Thus
\[
 D\le\sec(\pi/8)<13/12,\quad
 d^2\ge2-D^2>119/144,\quad d>9/10,\quad D^2<2d^2<1+d^2 .
\]
The rational comparison for the first bound is \(2>(238/169)^2\). Each active side is low: an unincident diameter from a different component and a putative high hull side are noncrossing, with two diagonals at most one, contrary to strict diagonal sum. A two-step active chord cannot be a diameter, since diameters from two other distinct components would have to cross it through its one intervening hull vertex. Thus every active side is at most \(d\), and every two-step chord is at most one.

Let \(K\) be the intersection of the active unit disks. It has interior by the strict bounding-box-center bound \(D/\sqrt2<1\). The positive unit arcs in active hull order and the absence of a three-support junction follow from the [2255][vis] disk reading, used in [2594 §§1–2][local] and [2640 §1][base]. Every isolate is therefore either a single or an ordinary-side double, and there are exactly \(k\) distinct doubles. For \(t\) active sites and \(e\) singles,
\[
                               n=t+e+k.
\]
All distances between supported isolates are at most \(d\), as there are no cuts.

Here are the local geometry uses for the broadened deficit range. The exterior side comparison uses an actual common diameter pivot at a seam, or the two opposed terminal mates at a jump. The geometry of the acute flank scan in [2594 §2][local] uses \(D^2<2d^2<1+d^2\), the strict original hull and actual unit visibility for the mixed scan. The witnesses are the inward virtual seam junction and the unit step from a fork pivot toward a leaf. At either \(K_2\) endpoint use the unit step toward the other, exactly as in [2640 §1][base]: both ends see every site other than their mate within one, and the step itself is within one of both ends. The witnesses also cover \(K\) by convexity or the seam height test. Neither the low-deficit conclusion of 2594 nor the \(D+d>2\) active fallback proof is imported. In particular the original virtual ordinary-bracket comparison [2594 §4 (7)][local] only needs these witnesses, the exterior and acute comparisons, and the two-step bound just proved: for an actual supported isolate without support on the opposite shore the bracket is strictly within \(d\). A seam bracket is likewise strictly within \(d\) of a target not supported at its pivot, by the inward seam height comparison of that source. Actual selected brackets are always at most \(d\) from all the other supported isolates.

We will use a direct support cap rather than the bounded-\(\delta/p\) one in 2640. If \(X\) is an isolate, \(V\) active, \(z=XV\), and two distinct \(d\)-targets are both unit to \(V\), then \(m\le z\le1\), and the separation of the targets is
\[
             2\sqrt{1-\left(\frac{z+\delta/z}{2}\right)^2}\ \ge\ 1 .
\]
Indeed concavity of \(z(\sqrt3-z)\), the original hypothesis at \(m\), and \(\delta\le p<\sqrt3-1\) give \(z+\delta/z\le\sqrt3\) on \([m,1]\). Thus two proposed targets known to be strictly below one from one another cannot both occur. This applies to two isolates, to two original active sites with a low pair, and to one active and one single whenever the active is not that single's support. These cases are used separately below.

## 2. Active pairs and true mixed slots

For an active vertex \(U\) and either immediate neighbor \(Y\) of \(U\) in the original hull, a slot \(U\to Y\) pays a \(d\)-pair \(XY\) with \(XU=1\). A true slot has capacity one: the unit circle at \(U\) and the radius-\(d\) circle at \(Y\) intersect at most once in the strict inner half-plane of their side, containing all eligible unit rays. The mixed flank assignments [2594 §3, cases 1–2][local] apply with no suppression or inserted exits: a single uses its own support's neighbor slot, and a double can use one support's slot pointing away from its other support. In the latter case there can be no singles at that chosen support: each such single would be closer than the double to the other active neighbor (the other support of the double) and hence strictly farther than the double from the target neighbor, by strict angular monotonicity along the ordered unit rays, impossible since the single has distance at most \(d\) from the target.

For an active \(d\)-pair, use the two original high-block flanks [2594 §§2–3][local]. If both inward high partners are diameters, this is an unused mark position, impossible here. Otherwise the inward high partner of one endpoint \(X\) is a unit mark at \(U\). The other endpoint \(Y\) immediately precedes or follows \(U\), on the other side from the mark's interval, so the pair is assigned to the true \(U\to Y\) slot. For any actual mate \(V\) of \(U\) the induced cyclic order is \(Y,U,V,X\) or its reversal. The diagonal sum already gives
\[
                      YV+UX>YX+UV=d+D,
\]
so \(YV>d\) without requiring \(D+d>2\). At a \(P_3\) pivot both immediate hull neighbors are exterior to its component. Such a \(Y\) could not be unit to both mates, since a neighbor block has also exactly one shared jump, and its two leg marks use two distinct ends in each block; \(YV=D\) across these distinct components is impossible. Thus the pivot has no active assignment. At a \(P_3\) leaf, the only unit mark is its jump leg; the active assignment therefore uses the inner neighbor on the sibling seam, the same unique slot as any ordinary double assigned at that leaf. Those two nominations are not independent charges.

There is also **no active assignment at either \(K_2\) endpoint**, by the following different argument. In cyclic order write the adjacent terminal cells as \((P,R),(W,V),(Q,S)\), with the hull order \(P,W,Q,\ldots,R,V,S,\ldots\). The marked unit legs are \(PV,RW,QV,SW\). Put \(x=WP,\ y=VR,\ z=WQ,\ b=VS\). The two full-leg trapezoids have \(xy=zb=p\): their equal-length legs and equal diagonals give reflected opposite sides, thus cyclic isosceles trapezoids, and Ptolemy gives the product. Equivalently reflect the two opposite ends in the perpendicular bisector of an ordinary side; the prescribed distinct unit and diameter distances determine each end uniquely on the actual common side of that line. With \(W=(0,0),V=(D,0)\), choose the side containing both \(P,S\) as positive height. Squared-distance subtraction gives
\[
 a=(x+y)/(2D),\ a'=(z+b)/(2D),\
 P=(xa,x\sqrt{1-a^2}),\quad S=(D-ba',b\sqrt{1-a'^2}).
\]
Since \(x+y<1+xy=D^2\), and similarly \(z+b<D^2\), both \(a,a'<D/2<1/\sqrt2\). Hence
\[
 PS^2=1-p-2xb\left(\sqrt{1-a^2}\sqrt{1-a'^2}-aa'\right)<1-p\le d^2 .
\]
Reversing the two shores gives \(QR<d\). The only active flank candidates at \(W\) are \(PS,QR\): one cross-leg unit neighbor of \(W\) and its opposite immediate hull neighbor. At \(V\) the mirror reading gives the same candidates. This treats the wrap, by exchanging endpoints at a half-period if necessary.

## 3. Pivot, leaf and bare-edge column costs

Write \(e_U\) for the singles at active \(U\). Each \(P_3\) leaf costs at most \(1+e_U\) with a saving of one if \(e_U\ge2\): if \(e_U=0\), all active or double nominations use the same true slot from §2; otherwise two-slot capacity suffices.

At a \(P_3\) pivot \(U\), the two exterior hull neighbors \(P,Q\) are from its two neighboring blocks, which are nonadjacent for \(k\ge4\), including the cyclic wrap. Thus \(PQ\le d\). One mate sees \(P\) by its full leg and \(Q\) within \(d\); the second mate has the opposite reading. If a single \(X\) charges both slots, use \(U=(0,0),X=(1,0)\), neighbor heights \(a,-b\) with \(a,b>0\), and lengths \(z_1=UP,z_2=UQ\). The heights have opposite strict signs by the interior unit ray. Their horizontal coordinates are \((z_i^2+\delta)/2\). Expanding at a mate \(V\) gives \(2V\cdot P\ge p+z_1^2,\ 2V\cdot Q\ge p+z_2^2\), with an extra \(\delta\) for the corresponding actual low pair. Weight by \(b,a\) and use \(V_x\le D\), once for each mate, to obtain
\[
 M=\frac{b z_1^2+a z_2^2}{a+b}
 \ge\frac{p-D\delta+\delta\max(a,b)/(a+b)}{D-1}
 \ge (D+1)(3/2-D)>5/6.
\]
But \(a+b\le d\); the smaller height is at most \(d/2\). On the unit-circle lens branch with \(z_i\le d\), its squared span is at most \(1+d^2-\sqrt3\,d\le2-\sqrt3<3/10\). This is the branch \(z_i^2=1+d^2-2\sqrt{d^2-h_i^2}\); the other branch has \(z_i^2>d^2\). The smaller-height span gets at least half the weight, so \(M<13/20\), a contradiction.

If an assigned double \(X\) instead ties \(P\) and is unit to \(Q\), use the mate whose distance to \(P\) is low. The horizontal coordinate at \(Q\) is now \(z_2^2/2\). The same weighted dot-product calculation gives
\[
             b\bigl(z_1^2-(D+1-\delta)\bigr)
              +a\bigl(z_2^2-(D+1)\bigr)\ge0,
\]
impossible since \(z_i^2\le d^2\) and \(D+1-\delta=D+d^2\). The pivot has neither active nor double assignments, and one single cannot pay both true slots, so its cost is at most \(e_U\).

At a bare-edge endpoint \(U\) with mate \(V\), both hull neighbors are actually unit to \(V\) by the marked legs, and those neighbors are mutually at most \(d\) since their blocks are not adjacent. The support cap with \(V\) therefore prohibits a single at \(U\) from paying both slots. Let \(v\in\{0,1,2\}\) be the number of **actual** mixed double contacts assigned at the two bare endpoints. Each of the two selected doubles there can furnish at most one such contact, because it has just one bare support and one outside-neighbor slot at that support. We choose one nomination for any contact with two possible charges. The combined bare-endpoint column cost is at most \(e_W+e_V+v\). Summing all columns gives
\[
                      \#(\text{active or mixed contacts})
                  \le t+e-(k+1)-L+v,                           \tag{1}
\]
since there are \(k-1\) pivot savings and two bare endpoint savings before restoring \(v\).

## 4. Supported-only contacts repay the exact same \(v\)

For completeness, apply the one-selected-side clipping logic [2594 §4][local], [2640 §3][base] as follows. A single tying another supported isolate must have at least one bad short-arc bracket. A bad ordinary bracket nominates the opposite shore of its jump by (7); a bad seam bracket must have its pivot as the other support. A selected bracket is good. Two bad seam nominations cannot coexist for a single pair: only leaves have seam brackets, and a leaf's seam pivot is not a leaf. One seam nomination therefore forces a matched terminal leaf–pivot pair in its unique jump. If both nominations are ordinary, the two supports belong to opposite shores of the same jump unless two jumps share those two distinct supports. The only such repeated pair of centers is the bare edge across its two neighboring jumps. Two different-component singles involving any path support thus cannot tie: the same jump would need both opposite sides unselected. Two singles with the same support cannot tie, since that support is neither its own opposing shore nor its own seam pivot.

At each jump with one selected side, any path single contact is paid from an unselected path support. An unselected pivot contributes at most its extreme single toward that missing bracket: its other ordinary bracket has the other neighboring component and other leaf on the opposite shore, so is good against the nominated partner. Its only competing partners, the selected double and its matched path single, share the same actual support, so the direct cap gives at most one contact. An unselected leaf cannot tie its matched pivot single: the latter already has the good selected bracket, and the opposite shore of its other jump contains the other leaf of its own component, not the nominated leaf. The leaf can therefore only tie the selected double, at most once by the direct cap at the leaf support. The path-single expenses consequently total at most \(2(k-2)+2\) across the \(k-2\) ordinary and two bare-edge jumps. There are no cross-component single pairs to add to this count.

For bare singles, each missing bracket at its own support provides at most one possible extreme, by clipping between a good selected bracket and the extreme toward the missing one, or clipping between the two actual extremes if both brackets are missing. An empty list nominates no site; coincident extremes are counted once. Every partner of an actual bare single is unit to the opposite bare endpoint: a bare single partner must lie there by the preceding single rules, while a double partner must see the bare single on the opposite shore of one of the two bare jumps. Thus each candidate single pays at most one contact over both jumps by the direct cap.

We refine the latter expense to **at most \(2-v\)**, with the same chosen assignments used in (1).

* If the two selections are split between the two bare endpoints, each endpoint has exactly one missing bracket. A mixed double assignment forces no singles at its charged endpoint by §2. Each such assignment deletes that endpoint's actual candidate expense (an empty list supplies none), leaving at most \(2-v\).
* If the two selections are on the same bare endpoint \(U\), no single at \(U\) can tie by the two good brackets. A single at the other endpoint \(V\) can consequently tie only one of the two selected doubles. If a double had an assigned mixed contact, its outside target is the neighbor of \(U\) at the opposite jump, and this target is **actually unit to \(V\)** by the full leg there. A single at \(V\) and that active target are strictly within one of each other, by the single's only support. The direct support cap at \(V\), applied to the charged double, forbids it from also tying that \(V\)-single. Each of the remaining \(2-v\) actual doubles can tie at most one \(V\)-single by the same cap. This covers \(v=0\) too, without assuming distinct extreme nominations.

Finally, there is at most one double–double contact. The two opposite-shore nominations for doubles at different jumps require two distinct common terminal centers (the same center cannot be on the selected and opposing shore of one jump). Only the bare jumps share two, and each has just one selected double. At a single jump there is only one double. Thus the entire supported-only cost is at most \(2k+1-v\). Adding (1) gives
\[
                        \mu(d)\le t+e+k-L=n-L .
\]
The diameter forest has fewer than \(n\) edges. In the stipulated saturation \(\mu(1)=n+1\) exactly, since there are \(2k\) marked legs and \(e+2k\) support incidences; this third-rank bound therefore supplies a genuinely different rare distance.

## 5. Exact strict-shoulder control

The analytic proof does not rely on the following control. Run **sha256sum -c 2672.sha256** and **python3 -IB control.py | diff -u replay.txt -**. All comparisons in the control use rational enclosures with outward integer-square-root endpoints; no floating-point decision is made. Unit and diameter equalities are exact by construction, not inferred from an interval containing equality.

Specifically set \(p=61/2000,\ D=\sqrt{1+p},\ u=\sqrt p/D,\ g=13/125\). Take \(W=(0,0), R=(0,D), A=(-u,p/D),N=(u,p/D), B=(u,1/D), S=(-u,1/D)\) and \(V=(\sqrt{1-((1-p)/(2D))^2}-u,D/2)\). Put \(L=(V_x-\sqrt{D^2-g^2},V_y+g)\), reflect to get \(M\), and take \(T\) as the indicated intersection of the radius-\(D\) circle at \(S\) and the unit circle at \(L\); reflect to obtain \(P\). Here reflection is about \(y=D/2\). This proves the seven stated diameter and eight active-unit identities directly from these coordinates (the horizontal and vertical symmetry also gives \(AP,PM,VA\) from \(ST,TL,VS\)). The inward unit junctions on \(AW,WN,TV,VP\) give four doubles. The six singles have supports \(A,S,A,S,A,S\) and unit half-angle parameters \(12/25,-12/25,59/100,-59/100,19/50,-19/50\). The entire candidate equality roster is declared in the checker and all nonlisted pairs are strictly separated from the diameter and unit; \(TM=PL=d\) and \(TV=VP=m\) are exact by reflection. In this control \(D+d<2\), \(0.991<\delta/p<0.992\), and the original low ratio is less than \(1/2\). There are over eight low labels, so this is a positive geometry and scope control, not a small-palette counterexample, not a #132 failure, and not a claimed new general construction.

[base]: https://github.com/blakestone-x/math/blob/aec7c6510c9f11794b65b5e963c9415347e423dd/Erdos-132-convex-lattice/saturated-no-cut-one-edge-third-rank-2640/theorem.md
[local]: https://github.com/blakestone-x/math/blob/0cb944c3065cf89875358c0bc211a51baa0b023d/Erdos-132-convex-lattice/many-multiedge-trees-arbitrary-cuts-no-seam-2594/theorem.md
[marks]: https://github.com/blakestone-x/math/blob/36e0ea4b2a04b52efd55cf55ed7f8638dc186e27/Erdos-132-convex-lattice/second-distance-occupancy-defect-1867/theorem.md
[word]: https://github.com/blakestone-x/math/blob/36e0ea4b2a04b52efd55cf55ed7f8638dc186e27/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[vis]: https://github.com/blakestone-x/math/blob/36e0ea4b2a04b52efd55cf55ed7f8638dc186e27/Erdos-132-convex-lattice/fixed-diameter-polygon-second-rank-optimum-2255/theorem.md
