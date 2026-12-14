# Batch 3106: three or more diameter components at order 23 without a selected seam

**Theorem.** Let \(S\) be 23 distinct planar sites with at least three edge-bearing components in the original diameter graph. Normalize the two largest actual distances to \(D>1\) and \(1\). Assume no diameter-isolate has unit contacts to two distinct original diameter mates of the same pivot. Then two different actual distances each occur on at most 23 original unordered pairs. There is no distance-count cap, cut cap, or condition on the original minimum.

**Proof.** If this failed, [2199] gives an original diameter forest, so the diameter itself is rare and every nondiameter length occurs at least 24 times. At least twelve actual lengths would consume at least \(11\cdot24>253=\binom{23}{2}\) nondiameter pairs. We may thus assume at most eleven actual lengths throughout. Write \(m\) for the original minimum and \(w=\sqrt{D^2-1/4}-\sqrt3/2\).

### Weak band \(m\ge w\)

With an actual isolate–isolate unit cut, [2434] applies for all the present component and palette counts. In the no-cut case with at most ten lengths, apply [2363] for exactly three components and [2771] for at least four. In the no-cut case with eleven lengths and at least four components, apply [2391]. Finally, for eleven lengths and exactly three components, use [2378] if the single edges are not consecutive in the original rolling order. If they are consecutive, there are either two single edges and one multiedge tree, which [2393] covers, or three single edges, covered by [2183]. This exhausts the weak band (including equality).

### Strict band \(m<w\)

At exactly three components, [3105] applies. At five or more, [3072] applies without a palette cap. It remains to exclude four components. By the original strict seam-free population theorem [3078], any failure must have \(a=11\) original active vertices and at least five pins: at 23 sites \(a=12\) is not a roster, and the at-most-four-pin branch is already excluded. If there is no actual minimum joining an active to a pin, the current corrected version of [3075] excludes the remaining case. We therefore assume such an actual pair \(A,X\). For any original diameter mate \(T\) of \(A\), the pin \(X\) satisfies \(TX<1\), hence \(D\le AX+TX<m+1\). In particular \(m\ge D-1\). No pin-touching pairs have been discarded.

The original ledger [3072] yields
\[
 2i\le23-1-11-\beta-u-c+r \le 10
\]
with the original meanings of \(\beta\) (multiedge components), \(u\) (true intermediate fan leaves), \(c\) (cut endpoints) and \(r\) (occupied jumps), since \(\beta\ge1,c\ge2r\). Thus equality holds: \(i=5,\beta=1,u=c=r=0\). Consequently the unique original nonstar is a bare \(P_5\) (it has five vertices and the original retained path omits none), with three other single edges. The seven supported isolates are all genuine noncut doubles, as the unit ledger requires \(j\ge1+\beta+u+i=7\). Equivalently the four jump scores sum to at least seven. A nonfull vacancy contributes at most one and any vacancy at most two. There must be a full doubly selected vacancy incident to the nonstar: otherwise the two nonstar-adjacent jumps contribute at most one each and the other two at most two each.

We now apply the **local centered case-0 chart of [3105, §1][3105]**, not its global three-component theorem. The first and last edges of the bare \(P_5\) and the three original bare edges give an induced five-edge diameter matching, so [3093] gives \(D\le\sec(\pi/10)<1.1\). In particular \(p=D^2-1<.21\); the lower bound \(m\ge D-1\) has just been proved. Here we must have exactly eleven actual lengths, since [3078] has already excluded the ten-or-fewer palette in this four-component branch.

For the chosen full vacancy, the case-0 constraints are literal. Orient from the \(P_5\), use the penultimate and terminal diameters \(ZR,WR\) and opposing terminal \(NS\), with two named ordinary doubles \(X,Y\). The affected blocks have one meeting in the projective half-period; \(Z\) is not on the tested departing edge, so its cross pairs to \(N,S\) are low. Both designated doubles are noncut and low to all sixteen auxiliaries outside the seven anchors. The inward common-mate advance has its original chord \(ZW=z\), and the \(P_5\) has at least two other single advances. The exact numerical angular budget in [3105] charges only two *other* jumps besides the tested one; there are three other jumps here, so the same bound follows by dropping one. All rank envelopes concern the original failure and all eleven actual labels. Thus the four-component configuration satisfies each required case-0 hypothesis of the same zero-open exact checker, and is impossible. This completes the remaining strict case. ∎

The theorem only concerns original order 23 with at least three edge-bearing components and no actual selected seam. In particular it implies nothing about the one- or two-component branches, original sets with a selected seam, order 24, or unrestricted Erdős–Pach #132. All pins below are immutable public statements; no count is transferred from a subset.

[2199]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[2434]: https://github.com/blakestone-x/math/blob/dca5dcb4675ce2ad3d69e13e8b474ee53bdde11a/Erdos-132-convex-lattice/eleven-label-weak-cuts-three-or-more-diameter-components-2434/theorem.md
[2363]: https://github.com/blakestone-x/math/blob/04c3c2877a2dc37889e67c35a705c70128ef33dd/Erdos-132-convex-lattice/ten-label-no-cut-three-and-few-edges-2363/theorem.md
[2771]: https://github.com/blakestone-x/math/blob/3af39790e378d427d92b831f41405bbadf8dd0a4/Erdos-132-convex-lattice/weak-no-cut-many-components-2771/theorem.md
[2391]: https://github.com/blakestone-x/math/blob/22144b2857b54a3453b49d3fcd01830919480780/Erdos-132-convex-lattice/eleven-length-weak-no-cut-forests-arbitrary-single-edge-runs-2391/theorem.md
[2378]: https://github.com/blakestone-x/math/blob/dca5dcb4675ce2ad3d69e13e8b474ee53bdde11a/Erdos-132-convex-lattice/eleven-length-weak-no-cut-forests-separated-single-edges-2378/theorem.md
[2393]: https://github.com/blakestone-x/math/blob/dca5dcb4675ce2ad3d69e13e8b474ee53bdde11a/Erdos-132-convex-lattice/eleven-length-three-diameter-components-two-single-edges-2393/theorem.md
[2183]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/three-diameter-stars-low-deficit-2183/theorem.md
[3105]: https://github.com/blakestone-x/math/blob/412bb2db1130fb244bf44d84c7c8dddf7b4bb043/Erdos-132-convex-lattice/order23-three-components-strict-no-seam-3105/theorem.md
[3072]: https://github.com/blakestone-x/math/blob/68fb7724cfce257525fe46db5bc952e389faee70/Erdos-132-convex-lattice/strict-seam-free-many-components-3072/theorem.md
[3078]: https://github.com/blakestone-x/math/blob/01e50a3e72677a3edc361ec391c583c970a1009c/Erdos-132-convex-lattice/strict-seam-free-four-plus-3078/theorem.md
[3075]: https://github.com/blakestone-x/math/blob/5f4b79b91831591b81a1fc434ba12b7ec6c445a7/Erdos-132-convex-lattice/twelve-isolate-contact-saturation-3075/theorem.md
[3093]: https://github.com/blakestone-x/math/blob/4ad455d4ea64d3a11ad76f967530179e99500b48/Erdos-132-convex-lattice/general-induced-matching-angular-packing-3093/theorem.md
