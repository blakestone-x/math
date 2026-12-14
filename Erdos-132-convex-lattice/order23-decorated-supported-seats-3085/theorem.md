# Order 23: the once-decorated five-site nonstar with two bare edges (3085)

**Theorem.** Let \(S\) consist of 23 distinct planar sites with at most ten actual positive distances. Normalize its largest two distances to \(D>1\) and one; let \(m\) be its minimum and \(w=\sqrt{D^2-1/4}-\sqrt3/2\). Assume \(m<w\), and that no diameter isolate has actual unit contacts to two distinct diameter mates of an original pivot. Suppose its original diameter graph, apart from isolates, consists of two disjoint bare edges and the five-vertex tree with edges
\[
01,\quad 41,\quad 21,\quad 23 ,
\]
where the true leaf \(4\) is strictly intermediate in pivot \(1\)'s original diameter fan between leaf \(0\) and nonleaf \(2\). Then two different lengths occur on at most 23 original unordered pairs each. The bare path, a five-site tree with a different fan order, a selected seam, and eleven actual lengths are not asserted here.

## 1. Original counts and scale

Assume failure. Use [3072] and its hypotheses as stated, including the ten-label vacancy bound at order at least 21. There are nine active sites (original diameter endpoints), one multiedge component which is not a star, and one omitted leaf used only to describe the visible word. Let \(i\) be the number of unsupported isolates (pins), \(B=14-i\) the number of supported isolates, \(j\) the number of actual noncut double supports, \(c\) the number of real cut endpoints, and \(r\) the number of cut-occupied jumps. Then \(i+1\le2\), \(c\ge2r\), and \(j\ge3+i-r\). The original minimum categories from [3072], [2221] are disjoint: at most one active–active minimum (between leaves \(0,4\)); at most \(\min(9,B-c-j)\) active-to-supported minima; at most \(B-1\) supported-to-supported minima; and at most \(3i\) pin-touching minima (including active–pin minima). Active-to-supported minima form a matching, and every original support of such a supported isolate is an actual diameter mate of its matched active. Neither a cut endpoint nor a double can be matched. Supported minimum edges join consecutive supported hull vertices and do not cycle. All these statements apply to the original sites.

The geometric scale in [2954, §1] applies: choose two disjoint diameter edges in the nonstar and one from each bare component, and use the three strong projective gaps and at most one weak gap as there. Thus
\[
 D<1.1,\qquad w<\sqrt3/15,\qquad D/m>D/w>9.5,\qquad
 \sqrt p>4m,\quad p=D^2-1=w^2+\sqrt3w.
\]
In particular if both partners of an actual matched diameter are on a common minimum path, their distance is at least \(D-2m>7.5m\), so their index gap is at least eight. Here “matched diameter” means an actual diameter both of whose active endpoints have supported minimum partners; it does not identify the unit supports of those partners.

For \(i=0\) the minimum count is at most \(1+9+13=23\), impossible. Thus \(i=1,B=13\). Since the minimum is rich, there are at least eight matched active sites, even if all twelve supported minimum edges occur.

## 2. A long supported path is impossible

Select three disjoint matched diameters as follows. If any unmatched active belongs to the five-site nonstar, use both bare edges and an available nonstar edge. If the single unmatched active belongs to a bare edge, use the other bare edge and two disjoint nonstar edges (for example \(01,23\)). If none is unmatched, both bare edges and any nonstar edge suffice. At least two of the three edge pairs are from different diameter components and have all four crossed lengths at most one. The remaining pair is either of that type or has at most one extra crossed diameter because the original diameter graph is a forest.

For two diameter vectors, exchange the heads to bound the vector sum by two in the strong case and by \(D+1\) in the weak case, whichever of their orientations realizes their acute projective angle. Dividing by \(2D\), the respective angular lower bounds are \(2\psi\) and \(2\tau\), with
\[
 \psi=\arccos(1/D),\qquad \tau=\arccos((D+1)/(2D))\le\psi<\pi/6 .
\]
For any three *fixed* actual orientations, some pair has minor angle at least \(2(\psi+\tau)\). If their directions are in a closed semicircle, the two consecutive gaps include at least one strong pair and are both at least their respective lower bounds. The extreme pair gives the sum. Otherwise all circular gaps are below \(\pi\) and one is at least \(2\pi/3\), which is larger than \(2(\psi+\tau)\). The far pair has vector difference at least
\[
 2D\sin(\psi+\tau)
   =\frac{(D+1)\sqrt p+\sqrt{(D-1)(3D+1)}}{D}
   \ \ge\ \frac{(2+\sqrt2)\sqrt p}{D}>12m .
\]
The middle bound uses \((3D+1)/(D+1)\ge2\), and the last uses \(D<1.1\) and \(\sqrt p>4m\).

If all selected partners are on one supported minimum path with at most 13 vertices, orient its selected edges from earlier to later partner. Every gap is at least eight, so every earlier seat lies among indices 0 through 4 and every later among indices 8 through 12, with indices starting at zero. Two selected supported oriented chords then differ by at most \(8m\) from walking on the path at their two ends. The four matching offsets add at most \(4m\). This contradicts the strict difference lower bound.

In particular twelve supported minimum edges on the thirteen sites are impossible. The original count now gives
\[
 24\le 1+\bigl(9-(c-r)\bigr)+11+3.
\]
All terms are tight: \(c=r=0\); there are exactly eleven supported minimum edges on two paths; all nine actives are matched to distinct supported singles, and \(j=4\) doubles are unmatched. A singleton path is impossible: choose the three disjoint edges as above avoiding its matched active if it has one (there is nothing to avoid if it is a double). All selected partners then lie in the other path and the same long-path contradiction applies.

## 3. Literal support order and double locations

Name the bare edges \(56,78\). Use the original convex active order and half-period diameter word of [1964, §§1–3]. Start after the jump into the long block and reverse cyclic orientation, if necessary, so the sibling-fan steps precede the terminal edge. Interchange the two coordinates of the oriented row description if necessary. The ordered diameter entries before the next copy of the first block are then
\[
 (0,1),(4,1),(2,1),(2,3),(5,6),(7,8).
\]
Indeed the intermediate sibling lies strictly between the leaf and nonleaf mate, the next single step introduces terminal \(3\), and each simultaneous jump introduces the endpoints of the next bare edge. The two increasing coordinate intervals are disjoint and concatenate in the actual convex cyclic order, giving \((0,4,2,5,7,1,3,6,8)\) up to cyclic rotation. This is a description of the original diameter order, not deletion of vertex \(4\) from any count.

The intersection of all original active unit disks has strict interior, e.g. at the active bounding-box center because \(D/\sqrt2<1\). By [2255, §2], the positive visible unit arcs on its boundary have as centers all original actives except the strictly intermediate leaf \(4\); successive arcs meet transversely at a corner of just two tight circles. For clarity their center order is exactly the active cyclic order with \(4\) skipped. To see this directly, travel counterclockwise around the boundary. At a transition from center \(R\) to \(T\) at site \(Z\), the two outward normals \(Z-R,Z-T\) make a strictly positive turn \(<\pi\), since there is strict interior and the circles intersect transversely. The directed edge \(T-R\) has angle the midpoint of the two lifted normal angles minus \(\pi/2\). As the successive turn intervals advance once around the circle, the center-edge directions are in that cyclic angular order. Since the directed edges sum to zero and are not collinear, they cannot all lie in any closed semicircle, so their cyclic direction gaps are strictly less than \(\pi\). This center polygon is convex: for any chosen directed edge, the subsequent edge projections onto its left normal start nonnegative and then are nonpositive, with total zero, so all partial sums stay on the left. Every center occurs once by visibility and connectedness of its arc. Thus the center cycle agrees with the convex center order. The supported sites lie on this disk-intersection boundary in their own convex order; a single is in its literal open arc and a double is at its literal corner.

The simultaneous transitions of the displayed original word give the ordinary corner sides. The two at the bare–bare jump are \(57,68\). At the two long-adjacent jumps the choices are respectively \(25\) or \(36\), and \(71\) or \(80\); the latter includes the half-period exchange. The original seam-free, no-cut ledger [2954, §1], [3072] puts every one of the four doubles at ordinary vacancies and gives \(j-M\ge1+\beta+u+i=4\), where \(M\) is the number of missing crossed unit legs. Each long-adjacent vacancy contributes at most one to \(j-M\) by [2604 A] under the original at-most-ten-length hypothesis, and the bare–bare vacancy contributes at most two. Thus \(M=0\) and the doubles are both bare–bare corners and one corner from each of the two long-adjacent pairs. We impose no other unit conditions on the doubles. The single matched to an active has one literal support selected from its original diameter mates other than \(4\); this need not be the other endpoint of any represented edge. Several singles on one arc can occur in any relative order in the enumeration.

## 4. Exact two-path seating obstruction

Use path-local indices on the thirteen supported seats. The two genuine paths are the two intervals obtained by cutting the supported cycle at its two absent minimum sides. Their sizes consist of a shorter path with \(s\in\{2,3,4,5,6\}\) and a longer path with \(13-s\) vertices. If a represented matched diameter stays within one path, orient it by increasing index; if it crosses, orient it from the shorter path to the longer path.

Whenever two represented edges lie in different original components and have the same ordered pair of path memberships, their active vectors satisfy \(|u-v|\ge2\sqrt p>8m\), by the exchanged sum bound and the parallelogram identity. The matched chords differ by at most \(m\) times the sum of the two corresponding endpoint index gaps (each paired endpoint is on the same path). Four real matching offsets add at most \(4m\); hence this integer sum must be at least five. We impose no constraint of this type on edges within the same diameter component.

The exact checker enumerates every literal support choice for all nine matched singles, every permutation within each arc, each of the four double choices, and each cyclic start of the shorter path for its five possible sizes. It first tests the gap of at least eight for intra-path diameters, and has respectively \(24,48,82,216,528\) remaining seatings. Testing the different-component gap-of-five condition then leaves zero in every size. Since every actual choice was included, the residual is empty. Neither matching offsets nor multiplicities are inferred on a subset. No originality or external review claim is asserted.

## Reproduction

Run `sha256sum -c 3085.sha256` and `python3 -IB verify.py | diff -u replay.txt -`.

[3072]: https://github.com/blakestone-x/math/blob/68fb7724cfce257525fe46db5bc952e389faee70/Erdos-132-convex-lattice/strict-seam-free-many-components-3072/theorem.md
[2954]: https://github.com/blakestone-x/math/blob/c067e0e3bc50aeba1867dba4f721aaac85c3c324/Erdos-132-convex-lattice/n22-strict-no-seam-higher-components-2954/theorem.md
[2221]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/strict-gap-matched-seam-geometry-2221/mixed.md
[2604]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/eight-low-full-vacancy-unit-count-2604/theorem.md
[1964]: https://github.com/blakestone-x/math/blob/e86a39f041b79a90441d3a1eef41d95135b16c0c/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[2255]: https://github.com/blakestone-x/math/blob/1d1a0f6e0d2fe92a229e74fe0b529409df8df5df/Erdos-132-convex-lattice/fixed-diameter-polygon-second-rank-optimum-2255/theorem.md
