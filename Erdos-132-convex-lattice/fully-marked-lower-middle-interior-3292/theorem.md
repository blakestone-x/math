# Fully marked arbitrary-bare forests below the visibility threshold

Normalize the three largest original distances to \(D>1>d\), and put \(p=D^2-1,\ \delta=1-d^2,\ \sigma=D-1\). Let \(n=25\) or \(26\), assume weak original minimum \(m\ge\sqrt{D^2-1/4}-\sqrt3/2\) and an original diameter forest with \(h\ge4\) nontrivial components and a retained path of order \(R\ge8\). Let \(B\) be the number of original bare components. Assume every actual switch, vacant leg and occupied arm is filled and there are no hidden leaves or pins.

**Theorem.** If \(2p/3<\delta<p-2\sigma^2\), then two distances are rare, for every \(B\) and either actual cut status. Here rare means at most \(n\) original unordered pairs. For arbitrary order under the same geometric and marking hypotheses, \(n-2R-5h+6-c+f\le0\) suffices, where \(c\) counts original cut endpoints, \(q\) actual occupied jumps, \(j\) actual ordinary doubles, and \(f=h-q-j\). The endpoint \(\delta=p-2\sigma^2\) is handled by the separate [fully marked upper-band transfer][upper]. No assertion is made for missing flags, pins, hidden leaves, or unrestricted Erdős #132.

## Original budget and band

Suppose failure. The literal weak-minimum selected-seam exclusion and six induced diameter edges in [3282] §1 give no actual selected seam and D≤sec(π/12)<29/28<26/25, hence D²<2d²<1+d². The strict upper condition δ<p−2σ² makes D+d>2. The [3202] §3 two-junction comparison uses δ>2p/3 to give at most one actual ordinary double per vacancy; no occupied jump can contain an ordinary double. Thus f≥0. Let g be the number of cut components. The original unit identity [1960] / [3202] (5), with full flags/arms and no pins/hidden, reads
\[
 1\le \rho=\mu(1)-n=j+2q-g-(h-B)
               = B-(g-q)-f.
\]
Thus B≥1 in failure and f≤B−1−(g−q)≤h−2. Put A,C for original active and cut endpoint sets, F=S∖(A∪C), a=|A|, c=|C|, s=|F|, e original singles. Then n=a+c+s and s=e+j. The original diameter components equal their retained paths because there are no hidden leaves.

## Strip cost c−q and exact terminal allowances

The local strict visibility and all actual unit witnesses in [3282] §§2–3 are valid. For multiple bare edges use the literal [2678] §§1–2 geometry: actual facing terminal cells and immediately neighboring endpoints are unchanged if either or both facing trees are bare; the radial unit step toward the true bare mate sees the original active unit lens and the other actives within one by convexity along that diameter. At a bare endpoint its two neighboring active components, if neither neighbor is cut, are distinct and nonadjacent (h≥4) in the component cycle. The common mate sees each true neighbor at exactly one by the appropriate marked leg or actual filled arm. The two neighbors themselves see each other strictly below one: they cannot form any actual intercomponent cross leg, an arm when one is a cut site from the other jump, or a cut connecting two separate jumps. These are the exact strict PQ<1 inputs of 3284. At a nonstar terminal pivot [3284]'s inward seam neighbor is not one of the true terminal endpoints at its outward jump, so the same strict PQ<1 and exact common mate marks hold. At a true P3 pivot the distinct far unit witnesses remain literal; the other actual leaf is strictly closer than one to the corresponding flank by the two ray positions. Every such comparison is local to the actual marked cells, not to the global number of bare trees.

At a genuine occupied jump with z1 single and z2 simultaneous steps, the proof of [2594] §2 / [2678] §1 charges at most two ends plus z1−1 turns plus 2z2 sides of simultaneous steps if z1>0, altogether c_J−1 since c_J=2+z1+2z2. For z1=0,z2>0 there are no end charges and the simultaneous cap 2z2 suffices. These are exactly the original opposed lists and visible flanks, including genuine opposite cut witnesses for the side across a simultaneous advance; they need no g=q assumption. For the true singleton, use the scalar identity of [3282] §2 and the comparison of 3284: both actual crossed d legs imply
\[
 \frac{\delta}{p+\delta}>\frac12-\frac{p+\delta}{18}
 \ge\frac12-\frac{2\sigma}{9}
 >\frac12-\frac{\sigma}{4}
 =\frac{p-2\sigma^2}{2p-2\sigma^2},
\]
impossible in our range. This calculation uses p+δ<4σ and the actual filled singleton arms. So every occupied strip costs c_J−1 and the disjoint strip total is c−q.

In the remaining original active columns the shared slots of [2594] §3 / [2678] §2 and [3282] §3 apply: actual singles, ordinary doubles, and cut exits use the genuine two immediate flank slots. A double or exit can only occur in the absence of singles at that column. If a real ordinary double is absent at a vacancy it is simply not an assigned source. Strict D+d>2 is exactly the active-pair fallback gate used in [3282] §3: facing diameter flanks would require a missing mark (none here), and the actual intervening marked fallback is owned by a true original terminal leaf sharing the target's real diameter mate. Its own singles and its actual ordinary selected junction must be absent. An empty vacancy can therefore enable this already budgeted fallback, but not an additional charge there. The ordinary bound is 1+e_U. Every special column (nonstar terminal pivots, true P3 pivots, and the two endpoints of each bare) saves its base by the literal local band-specific estimates: [3282] §3 for δ≤4p/5, [3283] for 4p/5≤δ≤19p/20, [3284] for 19p/20<δ<p−2σ². They use the exact flank witnesses above, the inside true wedge and its opposite real unit condition for a double or exit. The only numerical constants are the same six-induced-edge scales. None requires the existence of any particular ordinary double, or a global cut component count. Special columns cannot own an active fallback; each costs at most e_U. There are 2h−a_* special columns, where a_* counts actual P3 components.

## Additional rebate on EVERY true interior column of the long path

The original path v0,…,v_{R−1} has no hidden vertices and all switches marked, so the literal corrected projective gaps α,β alternate by the strictly increasing symmetric three-step mark relation in 3286. Put T=(α+β)/2, C0=cos T and v=(α−β)/2. The three-edge marked identity (same local [3286] computation, stated explicitly in 3288) gives cos v=C0+(p/D²)/(4C0). Since each gap lies in (0,π/3), C0>1/2 and |v|<π/6, yielding C0>√3/2−(51/625)/2>4/5. Remark that this estimate needs only three marked steps, not any upper-band hypothesis.

For an interior vertex U=v_i, 2≤i≤R−3, its true two neighboring polygon vertices are P=v_{i−2}, Q=v_{i+2}; an actual cut only inserts at a jump, never between these original same-row neighbors. They lie on U's concentric parity circle (3286), radius r>0, with opposite ±2T deviations. The other row has radius r′ and r+r′≥D>1, while p=8rr′sin²T cos T. An actual single X at U tying both flanks is on the perpendicular bisector. The true inside-slot wedge puts its U-unit ray inward along the radial bisector, so δ=1−XP²=4r(1−r)sin²T. Either r≥1 and δ≤0, or
\[
 \frac{\delta}{p}
 =\frac{1-r}{2r'\cos T}
 <\frac{1}{2C_0}
 <\frac58<\frac23,
\]
contradiction. This is only a no-two-flank result, NOT a claim that no actual singles can sit there in the lower middle band.

Every actual interior column is ordinary, disjoint from all terminal special columns. The only possible charges there are its own singles: a real ordinary double or cut exit uses terminal ends, and the active fallback from the strict D+d gate is owned only by a terminal leaf. Thus the entire column costs at most e_U, even if multiple singles compete, giving R−4 additional disjoint base rebates. No original geometric contact is deleted. The formula actually permits such rebate on each path of order ≥5, but the proof requires only the longest one.

## Final count and formerly residual no-cut profiles

The strip, exterior column and within-F allowances are respectively c−q, a+e−(2h−a_*)−(R−4), and s. The last bound is the planar diameter theorem, since if d is realized within F it is its diameter; a unit pair within F would make both sites cut endpoints. Hence
\[
 \mu(d)-n\le s-3h+f+a_*-(R-4)
 \le n-2R-5h+6-c+f.
\]
Use a≥R+3h−3−B, a_*≤h−B−1 (the long path is not a star), and f≤h−2. For n≤26,R≥8,h≥4 the RHS is ≤−2. If the new interior rebate is dropped, the raw estimate n−R−5h+2−c+f leaves n=26,R=8,h=4,B=2,f=1 (the other nonbare length must be 3 by the sharper original a,a_* count), or B=3,h=4 and (n,R,f)=(25,8,2),(26,8,1),(26,8,2),(26,9,2), all no-cut. The new rebate closes all of these, without requiring a missing-double geometric proof or claiming any roster realizable.

[3282]: https://github.com/blakestone-x/math/blob/04ee6b38f79589e605b91c6020a2273564886fe5/Erdos-132-convex-lattice/one-bare-middle-deficit-3282/theorem.md
[3283]: https://github.com/blakestone-x/math/blob/58d3ddcbf70e2b144b799a0eb07d67e2fb8b2ac9/Erdos-132-convex-lattice/one-bare-exact-marked-terminals-3283/theorem.md
[3284]: https://github.com/blakestone-x/math/blob/403c4a1d6cafbdf2b2a6c7efc8b1b38be6299f42/Erdos-132-convex-lattice/one-bare-visibility-threshold-3284/theorem.md
[3286]: https://github.com/blakestone-x/math/blob/d7f1c54074d5aabaec73fad147463a7b8b6badfc/Erdos-132-convex-lattice/concentric-interior-rebate-3286/theorem.md
[3288]: https://github.com/blakestone-x/math/blob/003148bbde35cff865c9ebdd663ab2ad13a98fb8/Erdos-132-convex-lattice/one-bare-upper-both-cut-statuses-3288/theorem.md
[upper]: https://github.com/blakestone-x/math/blob/537a6219cc02e31de4636a6fc7a5fa639e7c4975/Erdos-132-convex-lattice/fully-marked-arbitrary-bare-upper-3289/theorem.md
[2594]: https://github.com/blakestone-x/math/blob/0cb944c3065cf89875358c0bc211a51baa0b023d/Erdos-132-convex-lattice/many-multiedge-trees-arbitrary-cuts-no-seam-2594/theorem.md
[2678]: https://github.com/blakestone-x/math/blob/114c4c97454ba20ffe02f6a3525f88db32a4c3d2/Erdos-132-convex-lattice/arbitrary-cuts-pins-bare-hidden-seam-transfer-2678/theorem.md
[1960]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[3202]: https://github.com/blakestone-x/math/blob/b507504edcc0303cd21f00f89fc274e2890ed5db/Erdos-132-convex-lattice/small-outside-population-third-rank-3202/theorem.md
