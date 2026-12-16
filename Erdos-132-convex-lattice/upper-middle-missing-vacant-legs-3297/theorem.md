# Missing vacant legs above the visibility threshold

Let \(n=25\) or \(26\), with three largest original distances \(D>1>d\), \(p=D^2-1,\ \delta=1-d^2,\ \sigma=D-1\). Assume the original weak minimum \(m\ge\sqrt{D^2-1/4}-\sqrt3/2\), an original diameter forest with \(h\ge4\) nontrivial components, and a true retained path of order \(R\ge8\). In the upper band \(p-2\sigma^2\le\delta<p\), keep all original switches and occupied arms, no pins and no hidden leaves, and let \(b\ge1\) count the missing genuine vacant crossed legs. Either actual cut status is allowed.

**Theorem.** If \(b=1\) or \(R\ge10\), then two original distances occur at most \(n\) times. The hypothesis does not permit missing original switch marks or missing occupied arms, and the result does not assert the full Erdős problem. In particular multiple missing vacant legs on \(R=8,9\) are not covered by this conclusion.

Write \(B\) for the number of original bare edges, \(q,g\) for occupied jumps and cut components, \(j\) for genuine ordinary doubles, \(f=h-q-j\), \(e\) for genuine singles, \(A,C\) for original diameter and cut endpoint sets, \(F=S\setminus(A\cup C)\), and \(a,c,s\) for their sizes. Suppose failure. The weak selected-seam and six-induced-edge comparisons of [3282][base] give no actual selected seam and \(D<26/25\). The band satisfies \(\delta>2p/3\), so [3202 §3][vacancy] bounds ordinary doubles at each vacancy by one, and occupied jumps have none. The same original ledger gives
\[
 1\le\rho=\mu(1)-n=B-(g-q)-f-b,\qquad s=e+j,\quad n=a+c+s,
\]
so \(B\ge b+1\) and \(f\le B-1-b-(g-q)\). Every site and flag is original, not a substitute from a deleted polygon.

## Exact local change

Retain the original acute flank/visibility proof and actual augmented scan, including all actual simultaneous steps in cut lists ([2678 §§1–2][cols] and [2081 scan §3][aug]; see 3288 for upper-band visibility). An absent leg is only an unfilled extension of actual polygon lists; it deletes no point, cut, diameter, turn or step. For a noninternal d-pair one must still actually pass a unit on every two-step passage. All ordinary legs belong to their own closed opposed lists, vacant or occupied. In a vacant list the only two unlisted cross pairs are the crossed legs themselves, both actual endpoints from distinct diameter components. Thus across all vacant lists only actual missing legs can contribute direct d-pairs, at most one per missing leg. This payment is disjoint from the occupied strip and external-slot counts. Noninternal (1,1) gives only an actual marked switch (which is unit). XXY remains impossible without a hidden leaf, XZ gives the actual outer terminal leaf slot with its genuinely passed unit and actual next diameter/cut cell, and XYXY is ruled out by its three actual switch marks via 3288.

For mixed XYZ entering a vacant jump, up to reflection and transpose the four actual cells are (P,U),(Q,U),(Q,V),(E,F) and the proposed pair is PF=d. By the actual two passages PV=QF=1, regardless of any absent mark. In particular if a missing leg is an actually passed leg then this word cannot occur in the first place. The complementary unpassed leg VE need not be unit. Nevertheless EF=QV=D and both QE and VE join distinct diameter components, so QE≤1 and VE≤1 (top two lengths). The metric Ptolemy inequality gives
  D² ≤ QE·VF + QF·VE ≤ VF+1,
hence VF≥p, also when VE is precisely the missing leg. This is the only use of VE=1 in the [3288 vacant mixed][out] argument. Its remaining literal inputs PV=QF=1, UV≤d, z=PQ≤2−D, VF≤2−D, actual cyclic order and actual turn give the same [3288 endpoint certificate][out], excluding PF=d. In detail z²≥p²/[4(2−D)²−(2−D)^4/D²], and R(z²)R(VF²)>1 would follow from δ<p, while the endpoint test puts the product below one. Consequently there is no extra mixed pair, let alone one coexisting with the direct d-pair. Mixed XYZ entering an occupied jump still uses the actual first cut, actual marked turn and actual two occupied arms, so the disjoint idle-terminal-leaf payment of 3288 survives unchanged.

## Original column accounting

Apply the upper-band 3289 occupied-strip bound c−q+q₂ (q₂≤q singleton occupied jumps), since occupied marks and original lists are unchanged. For the exterior column count use the actual-slot predicates of [3288][upper]/[3289][full]. The opposed-double/exit comparison at special columns needs only the actual flank/mate upper bounds ≤1 and actual unit predicates on competing sources, not equality in a missing vacant mark. A double, cut exit, or XZ fallback is incompatible with any actual single in that column by the strict comparison with the actual opposite source (the single sees each flank within d); the XZ witness is the genuine unit passage and real next diameter or cut cell. The occupied XYZ idle leaf is exclusive as in 3288; its own ordinary side is occupied and the strict comparison is local to its fully marked arms and actual turn. Thus columns without singles cost at most one, and columns with singles cost at most two by true directed slot capacity.

All true strictly interior columns (distance ≥2 edges from both ends of their original path) still have intact local switch witnesses, no singles, no exterior charge and the usual idle rebate Λ=Σ_{L≥5}(L−4)≥R−4, by 3289. At an undamaged terminal column the 3289 common-mate exclusion is unchanged for a nonstar terminal pivot, terminal leaf or genuine bare end, and an undamaged true P3 pivot still disallows one single tying both flanks (3288 exact reversed-star half-gap). Which exact comparison can a given missing vacant crossed leg spoil? Write the real facing terminal diameters in their actual two shores as A–B, C–D, with same-shore pairs A,C and B,D, and suppose the missing leg is A–D. Only B and C can use A–D as an exact opposite-flank witness: at B the mate is A and the opposite-component actual neighbor is D, while at C the mate is D and neighbor A. This remains valid if one of B,C is a true star pivot (its relevant extreme leaf is that terminal mate) or an endpoint of a bare diameter. The other extreme mate of a star pivot could have the same flank only as a near reference, not as an exact far-unit witness belonging to another jump. An actual cut neighbor instead uses its own actual arm. No missing vacant leg can touch an interior witness, which uses two genuine switches and two mates of the same component. Therefore at most 2b distinct terminals are damaged. Allow any single there to tie both slots, without asserting whether that happens. Every support for singles is a true P3 pivot or one of these damaged terminals. True P3 pivots number ≤h−B−1 since the long path is in another nonbare tree.

Let k be the number of columns needing more than one base debit. Then k≤min(e,h−B−1+2b,floor((e+2b)/2)): each needs a single, and every intact extra needs two, with at most 2b damaged extras allowed at one each. The exterior charge excluding direct vacant legs is a−Λ+k. If the diameter-isolated remainder F has size s, its internal d-pairs are at most s by planar diameter counting (if realized, its largest distance is d).


## Original population and count

The three disjoint groups, with the direct missing vacant-leg payments kept separate, give
\[
  \mu(d)-n\le (c-q+q_2)+(a-\Lambda+k)+b+s-n
            \le k-\Lambda+b.
\]
Here \(\Lambda=\sum_{L\ge5}(L-4)\ge R-4\) as above. From \(a\ge R+3h-3-B,\ c\ge2q\) and the exact ledger,
\[
 e=n-a-c-h+q+f
 \le n-R-4h+2+2B-b-(c-q)-(g-q).
\]
For \(b=1\) we have \(k\le3\). Indeed for \(h=4\), \(h-B+1\le3\) by \(B\ge2\). For \(h=5\) use the same bound if \(B\ge3\), otherwise \(e\le3\). For \(h\ge6\), \(B\le h-1\) gives \(e\le n-R-2h-1\le5\) and \(k\le\lfloor(e+2)/2\rfloor\le3\). Thus \(k+b\le4\le\Lambda\).

For \(R\ge10,\ h\ge5\), \(B\le h-1\) gives \(k+b\le e+b\le n-R-2h\le6\le\Lambda\). For \(R\ge10,\ h=4\), the only additional possibility is \(b=2,B=3\). There \(k\le h-B-1+2b=4\), so again \(k+b\le6\le\Lambda\). All asserted cases contradict failure. The proof does not require the marked-leg surplus allowance to be sharp or any residual row to be realizable.

[base]: https://github.com/blakestone-x/math/blob/04ee6b38f79589e605b91c6020a2273564886fe5/Erdos-132-convex-lattice/one-bare-middle-deficit-3282/theorem.md
[vacancy]: https://github.com/blakestone-x/math/blob/b507504edcc0303cd21f00f89fc274e2890ed5db/Erdos-132-convex-lattice/small-outside-population-third-rank-3202/theorem.md
[cols]: https://github.com/blakestone-x/math/blob/114c4c97454ba20ffe02f6a3525f88db32a4c3d2/Erdos-132-convex-lattice/arbitrary-cuts-pins-bare-hidden-seam-transfer-2678/theorem.md
[aug]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/high-deficit-arbitrary-diameter-forests-2081/scan.md
[upper]: https://github.com/blakestone-x/math/blob/003148bbde35cff865c9ebdd663ab2ad13a98fb8/Erdos-132-convex-lattice/one-bare-upper-both-cut-statuses-3288/theorem.md
[out]: https://github.com/blakestone-x/math/blob/003148bbde35cff865c9ebdd663ab2ad13a98fb8/Erdos-132-convex-lattice/one-bare-upper-both-cut-statuses-3288/outside.md
[full]: https://github.com/blakestone-x/math/blob/537a6219cc02e31de4636a6fc7a5fa639e7c4975/Erdos-132-convex-lattice/fully-marked-arbitrary-bare-upper-3289/theorem.md
