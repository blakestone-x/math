# Batch 3107: four diameter components at order 24 without a selected seam

**Theorem.** Let \(S\) be 24 distinct planar sites with exactly four edge-bearing components in the original diameter graph. Normalize the two largest actual distances to \(D>1\) and \(1\). Assume no original diameter-isolate has actual unit contacts to distinct original diameter mates of the same pivot. Then two distinct actual distances each occur on at most 24 original unordered pairs. There is no imposed palette, minimum, or cut restriction.

**Proof.** If this failed, [2199] gives an original diameter forest, so the diameter is rare and every original nondiameter length occurs at least 25 times. There are at least four original diameter edges; eleven nondiameter labels would therefore require \(11\cdot25+4=279>\binom{24}{2}=276\) pairs. Thus a failure has at most eleven actual lengths. Write \(m\) for the original minimum and \(w=\sqrt{D^2-1/4}-\sqrt3/2\).

## 1. Weak minimum

For \(m\ge w\) use [2434] when an actual isolate–isolate unit cut occurs. Without cuts, use [2771] for at most ten lengths and [2391] for exactly eleven. These scopes include the present \(h=4\) and order 24.

## 2. Strict minimum, at least five pins

Suppose \(m<w\). Write \(a\) for the number of original active vertices and \(i\) for the number of original diameter-isolates without an original unit partner (pins). By [3078], either \(a=12,i=5\), or \(a=11\) with \(i=4\) or \(5\). In either \(i=5\) roster there is a true minimum pair \(A,X\) joining an active to a pin: otherwise [3077] applies. For any true diameter mate \(T\) of \(A\), the pin \(X\) has \(TX<1\), so \(D\le AX+TX<m+1\). In particular \(m\ge D-1\). No active–pin minima have been deleted from any count.

The original graph comprises one nonstar (an original bare \(P_6\) when \(a=12\), or a five-site original nonstar when \(a=11\)) and three bare edges, by [3072] and [3078]. Its original no-seam unit ledger [3072] needs total vacant and occupied jump score at least \(1+\beta+u+i\ge7\), where \(\beta=1\) is the number of multiedge components and \(u\) is the number of true intermediate fan leaves. Each occupied jump contributes at most one. Each vacant jump contributes at most two, and only a full vacancy with two actual ordinary doubles contributes two. If neither nonstar-adjacent jump were such a full doubly selected vacancy, the four jump scores would total at most \(1+2+2+1=6\). Thus one exists.

Apply the *local centered case-0 chart* of [3105, §1][3105], not its three-component order-23 theorem. One original diameter per component gives an induced four-edge matching, hence [3093] gives \(D\le\sec(\pi/8)<1.1\) and \(p=D^2-1<.21\). The \(i=5\) rosters have exactly eleven actual labels, since the at-most-ten refinement of [3078] leaves only \(a=11,i=4\). The original inward terminal advance of the nonstar is literal; the two blocks meet once, so the inside mate has the same low cross roles as in that chart. The two measured ordinary doubles on the full vacancy are actual noncut isolates with exactly their named supports. Beyond the seven anchors, choose any sixteen of the seventeen actual auxiliary sites; each is low to both measured doubles. Family \(0\) thus has the requisite population even if cuts occur elsewhere. Its angular bound only charges two other jumps and two single advances beyond the chosen inward advance. There are three other original jumps, and a nonstar of at least five sites has at least three original single advances. All the original rank, radial floor, and local chart bounds are therefore valid. This contradicts the exact zero-open case-0 chart. No extra numerical run is needed for this use.

## 3. Strict minimum, four pins: the short supported path

The remaining roster is \(a=11,i=4\). By [3078] there are no cuts, and the nine supported sites form one actual minimum path with eight edges, so any two supported sites are at distance at most \(8m\). There is one multiedge component, and the original unit ledger [3072] requires total jump score at least \(1+\beta+u+i\ge6\). Four nonfull jumps would score at most four; therefore at least one jump is a full doubly selected vacancy. For the contradiction it need not be incident to the nonstar.

Normalize this actual full jump in its centered coordinates. Its diameters are \(WR,NS\), its crossed unit legs are \(WS,NR\), and its ordinary sides \(WN,RS\) have positive lengths \(x,y\le1\). With \(W=(-x/2,0)\) and \(N=(x/2,0)\), compare the squared distances of each of \(R,S\) to \(W,N\). Their horizontal coordinates are \(p/(2x)\) and \(-p/(2x)\) respectively, and their equal heights have the same sign by the actual convex order. Choose positive height \(H=\sqrt{1-(x-y)^2/4}\); the crossed unit equations give \(xy=p\). Write \(L(t)=\sqrt{1-t^2/4}\). The measured doubles are necessarily \(X=(0,L(x))\) and \(Y=(0,H-L(y))\). Indeed \(H,L(x),L(y)\ge\sqrt3/2\), so the outward intersection for \(X\) misses the opposite row's unit disks by a vertical distance at least \(\sqrt3>1\); the outward intersection for \(Y\) similarly misses the lower row's disks.

The induced four matching still bounds \(p\le\tan^2(\pi/8)=3-2\sqrt2<.172\). Since \(\min(x,y)^2\le xy=p\), one of \(L(x),L(y)\) is greater than \(.978\), from \(.978^2<1-.172/4\), and the other is at least \(\sqrt3/2>.866\). Since \(H\le1\), this gives
\[
                 |X-Y|=L(x)+L(y)-H>.844>.84.
\]
On the other hand \(w^2+\sqrt3\,w=p\) gives \(m<w<p/\sqrt3\), hence
\[
                 8m<\frac{8\cdot .172}{\sqrt3}<.795
\]
using \(\sqrt3>1.732\). The two originals \(X,Y\) belong to the supported path, a contradiction. This argument is independent of the five-site nonstar's shape and of the number of distance labels.

All cases of failure are excluded. \(\square\)

The result concerns exactly four original edge-bearing diameter components and no actual selected seam at order 24. This is not a theorem about three or fewer components, a selected seam, other orders, or unrestricted Erdős–Pach #132. No counts are transferred from a subset. This packet uses the existing exact [3105] chart and an elementary separation in the four-pin case; it does not depend on a new numerical replay.

[2199]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[2434]: https://github.com/blakestone-x/math/blob/dca5dcb4675ce2ad3d69e13e8b474ee53bdde11a/Erdos-132-convex-lattice/eleven-label-weak-cuts-three-or-more-diameter-components-2434/theorem.md
[2771]: https://github.com/blakestone-x/math/blob/3af39790e378d427d92b831f41405bbadf8dd0a4/Erdos-132-convex-lattice/weak-no-cut-many-components-2771/theorem.md
[2391]: https://github.com/blakestone-x/math/blob/22144b2857b54a3453b49d3fcd01830919480780/Erdos-132-convex-lattice/eleven-length-weak-no-cut-forests-arbitrary-single-edge-runs-2391/theorem.md
[3078]: https://github.com/blakestone-x/math/blob/01e50a3e72677a3edc361ec391c583c970a1009c/Erdos-132-convex-lattice/strict-seam-free-four-plus-3078/theorem.md
[3077]: https://github.com/blakestone-x/math/blob/a13dfd22def309d57a3b75068323a9fe18bbdb61/Erdos-132-convex-lattice/thirteen-isolate-near-saturation-3077/theorem.md
[3072]: https://github.com/blakestone-x/math/blob/68fb7724cfce257525fe46db5bc952e389faee70/Erdos-132-convex-lattice/strict-seam-free-many-components-3072/theorem.md
[3093]: https://github.com/blakestone-x/math/blob/4ad455d4ea64d3a11ad76f967530179e99500b48/Erdos-132-convex-lattice/general-induced-matching-angular-packing-3093/theorem.md
[3105]: https://github.com/blakestone-x/math/blob/412bb2db1130fb244bf44d84c7c8dddf7b4bb043/Erdos-132-convex-lattice/order23-three-components-strict-no-seam-3105/theorem.md
