# Batch 3104: the ten-active branch at order 23

**Theorem.** Let \(S\) be 23 distinct planar sites with greatest two distinct lengths \(D>1\) and \(1\). Let \(m\) be the original minimum and \(w=\sqrt{D^2-1/4}-\sqrt3/2\). Suppose \(m<w\), the original diameter graph has exactly three edge-bearing components, and no original diameter-isolate has original unit contacts to distinct diameter mates of one original pivot. If fewer than two original distances are rare (occur on at most 23 unordered pairs), there are exactly nine original active vertices and eleven actual lengths. In particular the ten-active branch is closed, with no palette or cut assumption imposed before the reduction.

## 1. A literal full jump with a new radial floor

Assume a failure. Use the original population result [3102] to reduce to \(a=9\) or \(a=10\), always with eleven actual lengths. Suppose \(a=10\). The exact rosters of [3102] apply. In every branch \(c=r=0\) (there is no original unit pair of isolates), and there is at least one actual active-to-supported minimum pair \(A,X\). If \(T\) is any original diameter mate of \(A\), then \(|TX|\le1\), since \(X\) is a diameter-isolate. Thus
\[
             m\ge D-1 .
\]
This does not exclude active–pin minimum pairs; their contributions have already been kept in the original roster proof.

There are two vertex-disjoint terminal edges of the original nonstar's retained path, which has at least five vertices in every roster. The four endpoints induce precisely those two diameter edges (the graph is an original forest, and the retained path joins them through at least its central vertex). Suppressed leaves do not add a diameter between chosen endpoints. Add one original diameter from each of the two other components. These four edges form an induced matching; therefore [3093] gives \(D\le\sec(\pi/8)<13/12\), and \(p=D^2-1<25/144\). The last inequality follows from \(\cos^2(\pi/8)=(2+\sqrt2)/4>144/169\).

Consider the three actual original jumps in the diameter word. A jump scores its number of distinct doubly selected ordinary sides minus its missing crossed unit legs, as in the no-cut unit ledger of [3072] and [2393]. The sum of these scores is at least \(1+\beta+u+i\). In every \(a=10\) roster of [3102] this is at least five. Each score is at most two, and score two means both crossed legs are true units and both ordinary sides have their own actual double (a full doubly selected jump). Thus at least two jumps are full and doubly selected. At most one jump avoids the original nonstar, so one such jump is incident to that nonstar.

## 2. The centered case-0 chart and the scope of its transfer

Use exactly the seven-anchor case 0 of [2393, §§2–3], with coordinates as in [2391, §§2–3]. Orient the jump from the nonstar toward the neighboring block. The original incoming terminal advance has successive actual diameters \(ZR,WR\); the new terminal diameter at the jump is \(NS\), with \(WS=NR=1\). The two ordinary sides \(WN,RS\) have their own actual, distinct doubles \(X,Y\). Since the involved blocks are distinct, they meet in exactly one jump in the original half-period (the third jump joins the remaining blocks). Hence \(ZN,ZS\) are low: \(Z\) lies before the departing terminal edge and receives neither of the two crossed marks of this jump. The other block need not be a bare component: none of these low roles uses a later advancing mate from that block. The common-mate advance \(ZW\) is low by the usual other-component diameter comparison used in [2393]. The centered chart is unchanged: \(x=WN,\ y=RS,\ z=ZW,\ p=xy\). In particular the reflected half-plane choice is determined by the original terminal order and not by a virtual selected point.

Every original site other than its two named active supports is low to each of \(X,Y\). There are no cuts and the original unit disk visibility gives exactly the two actual supports at each selected ordinary junction. Thus the sixteen other sites beyond the seven anchors are literal auxiliaries with all required low contacts to \(X,Y\). No requirement of the case-2–9 central-single-edge or opposite-terminal filters is used. The case-0 angular inequality remains
\[
               x+y+4\sqrt p+z+2m\le(9818/3125)D:
\]
there are two other actual jumps, the \(z\) advance, and at least two more actual single advances since the original nonstar has at least five vertices. The rare diameter, eleven actual labels, and all ten original nondiameter lengths rich on failure give the same original sharp first and subsequent gap bounds and top-low squared deficit bound in [2393, §1]. In particular \(m\ge1/512\). None of these chart or original-role assertions needs the weak minimum inequality once actual no-seam, no-cut and the relevant terminal roles have been imposed.

## 3. Exact replay with only two arithmetic changes

The checker is precisely public 2393's code except for the following two changes, both within zero-based case 0 as used here:

1. In the separation floor, take the lower interval square of \(\sqrt{D^2}-1\) instead of the old weak-band expression \(w\), retaining the absolute floor \(m\ge1/512\).
2. Replace the filter \(p\le255/1000\) in case 0 by \(p\le25/144\).

Only run argument \(0\); the other old mode numbers carry no claim in this packet. The use of 64-bit dyadic endpoints, outward arithmetic, shared rank bins, and population covers is unchanged from the cited public checker. The local run gives zero unresolved boxes, rejecting the forced full doubly selected jump. Therefore \(a=10\) is impossible and [3102] leaves \(a=9\), eleven actual lengths. ∎

```sh
sha256sum -c 3104.sha256
g++ -std=c++20 -O3 verify.cpp -o verify
./verify 0 | diff -u replay.txt -
```

[3102]: https://github.com/blakestone-x/math/blob/886ed7ee3e7a052617cd99befe7a81e77510404d/Erdos-132-convex-lattice/order23-three-component-strict-populations-3102/theorem.md
[3072]: https://github.com/blakestone-x/math/blob/68fb7724cfce257525fe46db5bc952e389faee70/Erdos-132-convex-lattice/strict-seam-free-many-components-3072/theorem.md
[3093]: https://github.com/blakestone-x/math/blob/4ad455d4ea64d3a11ad76f967530179e99500b48/Erdos-132-convex-lattice/general-induced-matching-angular-packing-3093/theorem.md
[2393]: https://github.com/blakestone-x/math/blob/dca5dcb4675ce2ad3d69e13e8b474ee53bdde11a/Erdos-132-convex-lattice/eleven-length-three-diameter-components-two-single-edges-2393/theorem.md
[2391]: https://github.com/blakestone-x/math/blob/22144b2857b54a3453b49d3fcd01830919480780/Erdos-132-convex-lattice/eleven-length-weak-no-cut-forests-arbitrary-single-edge-runs-2391/theorem.md
[2393 checker]: https://github.com/blakestone-x/math/blob/dca5dcb4675ce2ad3d69e13e8b474ee53bdde11a/Erdos-132-convex-lattice/eleven-length-three-diameter-components-two-single-edges-2393/verify.cpp
