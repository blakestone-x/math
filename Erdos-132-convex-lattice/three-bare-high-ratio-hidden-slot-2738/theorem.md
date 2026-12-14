# Hidden-minimum signed accounting and weak three-bare high-ratio forests (2738)

Let \(S\) be a finite set of distinct planar sites whose three largest distances are \(D>1>d\). Write \(\mu\) for unordered multiplicities, \(m\) for the minimum, \(p=D^2-1,\ \delta=1-d^2\), and \(w_*=\sqrt{D^2-1/4}-\sqrt3/2\). Suppose the original diameter graph is a forest with \(k\ge3\) nontrivial components, allowing arbitrary stars, longer caterpillars, and bare edges. In the original word a hidden mate is strictly intermediate between the two extreme diameter mates of its pivot. Removing those mates from the description leaves retained paths. Assume
\[
                     m\ge w_*,\qquad 2p/3<\delta<p,\qquad \delta/m+m\ge\sqrt3 .
\]
A pin is a diameter-isolate with no unit partner. Use \(u\) for hidden mates, \(i\) for pins, \(q\) for occupied jumps, \(z\) for vacant jumps with no selected ordinary double, and \(w\) for missing actual arms. Let \(P\) be the number of original minimum pairs involving at least one pin. Let \(C_{\rm nb}\) count occupied incidences at nonbare components (an occupied jump contributes once for each of its nonbare endpoints); let \(A_j=\sum_B(|B|-j)\), summed over retained paths \(B\) having at least four sites.

**General bound.** There is no bound on the number of hidden vertices, pins or bare components. If \(m>w_*\), then
\[
 \mu(m)-n\ \le\
 z+u+\lfloor w/2\rfloor+(P-i)-A_1-\lceil C_{\rm nb}/2\rceil.            \tag{1}
\]
At \(m=w_*\) we instead have
\[
 \mu(m)-n\ \le\
 z+u+\lfloor w/2\rfloor+(P-i)-A_2-k-q.                               \tag{2}
\]
These are original minimum bounds, not conclusions about any deleted subset. In particular the hidden-fan debit is only \(u\) net, versus the separate \(2u\) estimate obtained by bounding its minimum sibling edges independently of its mixed ones.

**Three-bare corollary.** For \(n\ge21\), exactly three bare edges, at most eight actual lengths below one, and successive ratios from \(m\) through one at most two, the diameter forest has two distinct distances of multiplicity at most \(n\). These palette assumptions may be omitted for \(n=21\) in the two-rare claim. More generally the same minimum conclusion works for \(k\ge4\), at least one retained longer path and an arbitrary bare count whenever the full original defect sum is at most two, with the same palette and scale. The result is a closed high-ratio branch. It does not cover arbitrary defect budgets, the opposite ratio band, or all 21-point sets.

## 1. Original supports, scales and coarse eligibility

The words, cuts and original deficit are those of [1960][cuts] and [2678 §2][transfer]. A mixed pair is a pair with one diameter-active end and one diameter-isolate. The relief at a hidden fan does not make its pairs disappear. The bound \(m\ge w_*\) excludes selected seams by [2604 §1][weak]; a doubly selected ordinary vacancy would imply \(\delta<p/\sqrt3\) by the actual two-junction estimate of [2602 §2][pair], even if crossed legs are not marked. Thus each vacancy is either empty or has exactly one ordinary double, and their number is \(j=k-q-z\). Let \(t\) count retained actives, \(e\) the actual noncut singles, \(c\) the cut endpoints, so \(n=t+u+e+c+j+i\). The original unit identity is
\[
             \mu(1)-n=\beta-(z+b+u+i+w+\ell),                        \tag{3}
\]
where \(\beta\) is the bare count, \(b\) the missing original active marks, \(\ell\) simultaneous cut steps. This follows directly from the saved word identities; no rank is recalculated after hiding a site.

The original exchange of diameter heads from three distinct components gives \(D\le2/\sqrt3\), so \(d^2>2/3\). The closed-ratio scale [2705 §1][group] gives, writing \(s=\delta/m\),
\[
 m<1/4,\quad s>D,\quad p\ge\delta>m^2,\quad m<p/D,\quad D-d>m.
\]
Every mixed minimum to an active site \(Y\) forces its isolate to be unit from each of \(Y\)'s actual diameter mates, by \(D-m>d\). If \(Y\) is not a leaf, its shortened extreme-spoke intersection would be a selected seam, impossible. For a true leaf, its unique diameter mate is the required unit support. The other unit neighbors of the isolate do not alter this necessity.

An active minimum can only be between true leaf siblings. Indeed the no-common-mate projection/Ptolemy step in [2705 §1][group] is independent of the number of leaves. If there is a common mate and some endpoint is nonleaf, the actual three-edge path formed by extending its other spoke has distinct vertices. The two-step pair \(UV\) in that calculation is low even with original hidden vertices, by the exact different-component diameter crossing test in [2709 §3][two]: both spokes go across another component's diameter, so their common-row segment cannot cross it, and a unit (or longer) segment would force a strictly larger sum of two crossed distances which are each at most one. Thus the same closed-ratio scalar comparison rules out this minimum. Consecutive actual leaf siblings are the only possibilities: the diameter-radius fan arc is short (its endpoints lie at mutual distance at most one), and any intervening mate would give a strictly smaller chord. A retained leaf is still a true original leaf, since at least two original diameter mates always leave two distinct extremes.

## 2. Hidden minima pay their own signed mixed slots

Here assume \(m>w_*\). Let \(L,L'\) be true sibling leaves at the minimum \(m\), with common original pivot \(O\). Their positive angular gap on the \(D\)-circle is \(\psi=2\arcsin(m/(2D))\). A mixed minimum meeting \(L\) is unit to \(O\) by §1, so its two candidate positions have signed angular offsets \(\pm\eta\) from the ray \(OL\), where
\[
                    \cos\eta=\frac{D^2+1-m^2}{2D}.
\]
They are the only candidates, irrespective of all other unit neighbors of the same isolate. The triangle has two distinct intersections since \(m>w_*>\sigma=D-1\); the angles are acute. Now \(p>m^2\), and \(m>w_*\) implies \(p<m^2+\sqrt3m\). Consequently \((p-m^2)^2<3m^2\); after expanding squares this is precisely
\[
            \frac{D^2+1-m^2}{2D}<\sqrt{1-m^2/(4D^2)}=\cos(\psi/2).
\]
In particular \(\eta>\psi/2\). The mixed candidate on the side of \(L'\) has angle \(|\psi-\eta|<\eta\) to \(OL'\), hence is **closer than \(m\)** to \(L'\), impossible for an actual site. The same applies with \(L,L'\) exchanged. This test uses original angular sides even if one or both leaves are hidden; it does not require a marked leg, an ordinary vacancy, or an actual point realizing the other candidate.

Every active minimum sibling edge in a fan with hidden vertices meets a hidden site. If the two extremes are leaves, the intervening hidden vertices forbid their chord at \(m\). Otherwise there is at most one retained true leaf there (a retained nonstar path has no pivot with two leaf mates). Assign each such minimum edge to an incident hidden site and its signed side toward the other endpoint. This is injective as a slot assignment: a true hidden leaf has only its one pivot \(O\); on either side there can be at most one consecutive min neighbor on the short arc, and its signed unit-circle position is unique. Opposite sides at the same site are different slots, and different fans cannot claim the same hidden leaf. In particular a hidden-active minimum is never charged a second time at a retained vertex or another support. An actual mixed minimum incident to a hidden leaf can only use the two positions at its own \(O\), already tested, and does not use an ordinary-junction quota or a second pivot. Thus the number of original sibling edges in hidden fans **plus** the number of original mixed minima incident to hidden leaves is at most \(2u\). In the population count, those \(u\) sites contribute \(u\); the net extra is at most \(u\).

## 3. Remaining original active and inactive contacts

For supported isolates (all except the \(i\) pins), the pointwise common-support argument of [2705 §2][group] applies unchanged. Actual unit neighbors of one isolate are mutually at most \(d\): either the two ends of its ordinary junction at a **vacant** jump, or the unit mates/arms on one common opposite list of an actual cut; singles are trivial. Missing arms only shrink these neighbor sets. A supported minimum pair therefore has exactly one actual unit partner at each end, and it is common to both. Let \(G\) be the number of nonempty groups of noncut singles at active supports, and let \(c_s\) be the number of cut endpoints with just one actual unit neighbor. The same short unit-circle arc argument pays at most \(e-G+c_s\) supported-isolate pairs. A shore of an occupied cut jump where at least one arm remains contributes an endpoint that has two neighbors (its arm and an actual cut mate). Distinct shores of a jump have distinct endpoints and different jumps have disjoint cut sites. Losing a whole shore requires both of its two distinct arms missing. Thus
\[
                          c-c_s\ge2q-\lfloor w/2\rfloor.            \tag{4}
\]
We do not require an actual first and last cut endpoint to be distinct.

For \(m>w_*\), pay the retained active and mixed expense using [2705 §3][group]. At a retained \(P_3\) with no hidden mates its two leaves and possible sibling cost at most \(3+2G_B\), where \(G_B\in\{0,1\}\) indicates the pivot's nonempty single group. At a hidden star they have no retained sibling minimum and cannot share an isolate minimum: the \(m\)-disk containing both extremes would strictly contain an intermediate mate on their short arc. Mixed to the two extremes therefore costs at most the actual number of nonsingle positions when no singles are present (at most two), and at most four otherwise. Thus \(3+2G_B\le |B|+1+G_B\) is still a valid retained allowance without paying or reusing any hidden sibling expense. At a longer retained path with \(t_B\) sites the two terminal pivot groups cost at most \(2+G_B\): one actual possible selected double or arm at each if its single group is empty, two circle intersections with a nonempty group. No active minimum between retained leaves arises there. Compared with \(t_B+1+G_B\), this saves \(t_B-1\). Groups at ineligible supports only increase the available allowance.

At a bare edge the allowance is \(3+G_B\). With at least one nonempty single group its two leaf circles cost at most four. Without either group, if \(r_B\) of its two jumps are occupied, its two endpoints cost at most \(2+r_B\): at a vacancy there is at most one actual ordinary double and at an occupied jump at most two actual arms for this bare block. The only positive overrun can be \(+1\) for a bare block with two occupied incidences. All such incidences are distinct even around the wrap; subtract the \(C_{\rm nb}\) nonbare incidences from the total \(2q\). Thus the number \(B_*\) of possible extra units satisfies \(B_*\le q-\lceil C_{\rm nb}/2\rceil\).

Consequently the original nonpin minimum count is at most
\[
         t+k+G-A_1+B_*+2u+e-G+c_s .
\]
Here \(2u\) pays exactly the hidden edges of §2 and none of the retained mixed positions. Add \(P\), subtract the actual population and use \(j=k-q-z\) and (4) to obtain (1).

For \(m=w_*\), use the strict original cone of [2705 §3][group] instead. Every true leaf has at most one mixed minimum, so at most \(2k+u\). If \(a\) is the number of retained stars of three sites, all active sibling edges number at most \(a+u\): with \(h\) hidden leaves one has at most \(h+1\) consecutive pairs at a star, and at most \(h\) at a nonstar pivot which has at most one retained leaf mate. Thus the nonpin minimum total is at most \(2k+a+2u+e-G+c_s\). Since \(t=2k+a+A_2\), add \(P\), subtract the original population and use \(G\ge0\), (4), and \(j=k-q-z\) to obtain (2). No strict inward-slot exclusion was applied at equality.

## 4. Pins and the three-bare corollary

For \(k\ge4\), pick four disjoint-component diameters; in projective directions two have gap at most \(\pi/4\) and their exchanged heads are at most one apart. Thus \(D\le\sec(\pi/8)<13/12\), \(p<7/40\). The closed high ratio and \(m<1/4\) imply \(m<.11\), since \(x(\sqrt3-x)\) increases on \([0,1/4]\) and exceeds \(7/40\) at \(.11\). Therefore \(D+3m<\sqrt3\). No pin has an active minimum neighbor: its diameter mate would be unit to the pin by §1. For minima to supported isolates use only the local normal-cell assertions of [2249 §2][normals], not its nineteen-point conclusion. Here their hypotheses are exactly met: for a supported isolate \(Z\) take any actual unit neighbor \(R_Z\), including a cut mate, and the unit normal \(N_Z=Z-R_Z\). From the original disk at \(R_Z\),
\[
 N_Z\cdot(Z-W)\ge |Z-W|^2/2
\]
for every other isolate \(W\). At minimum contacts the normals strictly prefer their own ray. Rays of length \(m\) from a pin separate by at least \(60^\circ\). The normals to contacts in one pin neighborhood, or at two adjacent pins, lie in an open arc shorter than \(120^\circ\), since their pairwise difference is at most \(D+3m<\sqrt3\). The contiguous angular cells separating consecutive rays each have width at least \(60^\circ\); therefore a pin has at most three supported minimum neighbors. The same local normal argument also shows two adjacent pins cannot both attain three: its short common arc must cross both bisectors between each pin's three supported rays, so its midpoint direction is within \(30^\circ\) of their outside-ray bisector; the ray to the other pin lies outside the two cells crossed, at least \(120^\circ\) from that bisector. It would be obtuse to the midpoint in both opposite directions, impossible. This is precisely the two-pin independence conclusion of [2249 §2][normals] with the same \(D+3m\) bound. For at most two pins we get \(P-i\le2i\): if adjacent, their one internal pair costs one but at least one loses its third supported neighbor, and if nonadjacent there is no internal cost.

If all diameter components are stars, [2086][stars] settles \(k\ge4\); \(k=3\) with three bare components is the pure three-edge case of [2072][matching]. Otherwise \(A_1\ge3,\ A_2\ge2,\ k\ge4\). If unit is rich and \(\beta=3\), (3) gives \(z+b+u+i+w+\ell\le2\). For the more general at-most-two-defect assertion assume this directly. Then \(z+u+\lfloor w/2\rfloor+2i\le3\) except when there are **two pins**, in which case it is four. In that last case there are no other defects: every vacant jump has both actual legs and one ordinary double, there are no hidden leaves, and every original switch is marked. At each nonstar terminal a vacancy is forbidden by [2629][F1] in the precise actual-terminal reading of [2717 v2 §1][base]; the hypotheses on order, weak minimum and palette have been supplied. Hence \(C_{\rm nb}\ge1\) (in fact at least two), and (1) still pays all four. Formula (2) pays even four without this step, using \(A_2\ge2\) and \(k\ge4\). This proves the minimum rare in the rich-unit case. Otherwise unit is already rare, and the forest always has rare diameter.

For \(n=21\), any failure has rare diameter and all other multiplicities at least 22. Counting 210 pairs gives at most ten realized lengths, at most eight lows. A ratio above two makes the preceding short-distance equivalence classes have the shorter length as a within-class diameter, totaling at most 21 pairs; alternatively use the rich-gap theorem [1319][gap]. Thus both palette hypotheses can be recovered in a failure, not assumed as part of the unrestricted statement of this particular corollary.

### Reproduction

Run **python3 -IB verify.py** and compare **replay.txt**. The local five-site support control is an actual weak-minimum high-ratio geometry with an original minimum sibling pair and one valid outward mixed position; the inward virtual candidate violates the same minimum. It is not a complete three-bare population. The finite diagnostic checks the original integer deficit combinations, distinct signed fan slots and the two-pin extra occupied debit. The general inequalities are analytic; no originality or external peer-review status is inferred from the diagnostic.

[group]: https://github.com/blakestone-x/math/blob/519444f425b0315635e2b50d4cfa835f3abbd793/Erdos-132-convex-lattice/closed-high-ratio-minimum-saturated-path-forests-2705/theorem.md
[two]: https://github.com/blakestone-x/math/blob/957963d86d334ac6e6cdad4db9188f9a49d7adde/Erdos-132-convex-lattice/weak-two-bare-low-deficit-or-high-ratio-2709/theorem.md
[cuts]: https://github.com/blakestone-x/math/blob/c8303516951ceb2230b7bd448097150b82eee3ff/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[transfer]: https://github.com/blakestone-x/math/blob/62f47d71736a980df0a1ae035ad81b367b474cce/Erdos-132-convex-lattice/arbitrary-cuts-pins-bare-hidden-seam-transfer-2678/theorem.md
[pair]: https://github.com/blakestone-x/math/blob/a396ac9b32f22a9c0dfcaeff4039136c0118790d/Erdos-132-convex-lattice/multiedge-forest-seam-transfer-zero-surplus-2602/theorem.md
[weak]: https://github.com/blakestone-x/math/blob/79800928ee8716c3f75046a90ed2e5a04a015760/Erdos-132-convex-lattice/eight-low-full-vacancy-unit-count-2604/theorem.md
[normals]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/n19-bare-six-vertex-diameter-path-rarity-2249/theorem.md
[stars]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/diameter-star-forests-all-deficits-2086/theorem.md
[matching]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/pure-diameter-matchings-all-orders-2072/theorem.md
[F1]: https://github.com/blakestone-x/math/blob/c32173aeb4c5503249be19f01f0e4fd1abed245f/Erdos-132-convex-lattice/eight-low-f1-three-component-2629/theorem.md
[base]: https://github.com/blakestone-x/math/blob/af2118ff2a5d67416403d3ea6bb61d2c6cf7b711/Erdos-132-convex-lattice/weak-two-bare-low-ratio-single-defect-sum-split-2717/theorem.md
[gap]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
