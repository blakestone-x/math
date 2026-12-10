# Row 34: inherited endpoint caps and two-step replacement completion

At the row-34 greedy step for A371822/A371823, **829 of 1,122 addresses** have certified upper bounds strictly below the feasible prepend score **13,184,901,083**; **293 remain**. Nine complete circle buckets are excluded: **zero-based identifiers 9,10,11,12,13,14,15,16,17**. Relative to batch 781, ten additional addresses and four additional entire circles (9, 11, 14, 15) are excluded. The global maximum and maximizing word **remain open**.

An address \((c,g)\) uses the zero-based rotation \(c\) of the fixed 33-letter parent followed by insertion of 34 into zero-based slot \(g\). The circle identifier is \(e=(c+g)\bmod33\); it is not the cut, slot, or a one-based circle number. Starting from [the pinned batch 781 theorem](https://github.com/blakestone-x/math/tree/a5186fa7a907600311e7f295033bd1ac6da07c6c/Golden-permutation-patterns/row-34-shannon-781), the changes are:

| reason | cut | slot | circle ID | prior upper | new upper |
|:--|--:|--:|--:|--:|--:|
| inherited endpoint | 12 | 23 | 2 | 13,260,589,474 | 13,182,807,923 |
| inherited endpoint | 12 | 30 | 9 | 13,202,592,220 | 13,124,810,669 |
| inherited endpoint | 12 | 32 | 11 | 13,188,006,249 | 13,110,224,698 |
| inherited endpoint | 13 | 1 | 14 | 13,190,810,324 | 13,113,389,698 |
| inherited endpoint | 13 | 2 | 15 | 13,195,816,281 | 13,118,395,655 |
| inherited endpoint | 13 | 6 | 19 | 13,244,186,919 | 13,166,766,293 |
| inherited endpoint | 13 | 8 | 21 | 13,241,516,806 | 13,164,096,180 |
| inherited endpoint | 13 | 22 | 2 | 13,258,197,109 | 13,180,776,483 |
| replacement completion | 9 | 32 | 8 | 13,186,499,546 | 13,183,869,682 |
| replacement completion | 32 | 8 | 7 | 13,188,927,413 | 13,183,473,631 |

## Reuse the exact earlier endpoint shape before bounding the new insertion

Let \(Q\) be [the certified row-32 winner](https://github.com/blakestone-x/math/blob/a5186fa7a907600311e7f295033bd1ac6da07c6c/Golden-permutation-patterns/row-32-global/README.md), with \(C(Q)=3,253,746,652\) nonempty standardized subsequence patterns:
\[
(12,25,4,17,30,9,22,14,1,27,6,19,32,11,24,16,3,29,8,21,13,26,5,18,31,10,23,2,15,28,7,20).
\]
The checker verifies literal equality of the two row-33 parent rotations with \((33,Q)\) at \(c=12\) and \((Q,33)\) at \(c=13\). Adding a maximum at an endpoint forms \(C(Q)+1\) distinct patterns using it, since deleting the distinguished endpoint maximum recovers the continuation (possibly empty). Thus each old parent score is \(2C(Q)+1-L\), with \(L\) the overlap with the old patterns of \(Q\), as in [the endpoint identity](https://github.com/blakestone-x/math/tree/a5186fa7a907600311e7f295033bd1ac6da07c6c/Golden-permutation-patterns/row-34-exact-endpoints). The bound with \(L=0\) alone already yields six new exclusions.

For an append, any pivot in \(Q\) supplies overlaps: choose any subpattern in the prefix strictly before and below that pivot, then append the pivot itself as the maximum. For a prepend apply the same argument to the reversed \(Q\). In each case the verifier selects a longest such prefix subword, of length 25, and examines its subpatterns on 11 through 15 entries. Standardization is encoded by the usual mixed-radix insertion rank (exact since \(15!<2^{53}\)); within each layer, equal patterns yield the same bucket. Occupancy in a \(2^{24}\)-bucket bitmap bounds the distinct count **from below** even when collisions occur. The two 2 MiB bitmaps need not coexist. Distinct cardinalities count independently. The certified overlap lower bounds are 14,939,681 for prepend and 14,987,743 for append, giving parent upper bounds 6,492,553,624 and 6,492,505,562 respectively. These are bounds, not exact old rotation scores.

For every slot on these two old cuts substitute the improved parent upper in the existing decomposition “old patterns plus novel patterns involving 34”. The old cardinality-indexed novelty upper bounds are unchanged, since they count potential novel representatives and do not depend on the numerical old-score bound. The verifier takes the smaller of the new and pinned earlier caps; eight addresses drop, leaving 827 exclusions at this stage.

## A reusable completion rule for duplicate-pattern witnesses

Represent subsets of a word on \(\{1,\ldots,n\}\) by integer label masks, assigning bit \(v-1\) to label \(v\). Among patterns new to the old word, choose the least full mask realizing each pattern. Every such mask contains \(n\); an equal-pattern alternative omitting \(n\) is automatically smaller.

A cube consists of disjoint required and forbidden masks \(S,N\), with \(n\in S\), plus a fixed alternative anchor mask \(T\subset S\cup N\), \(T<S\) in binary order. For all free sets \(F\subseteq [n]\setminus(S\cup N)\), the proposed substitution maps \(S\cup F\) to \(T\cup F\). The comparison is always strict since the same free bits occur in both. A convenient exact certificate that the substitution preserves the pattern for every \(F\) is:
1. List anchors of \(S\) and \(T\) in positional order. Their cardinalities and all pairwise value comparisons agree.
2. Every free label has identical value and position comparison with each matched pair of anchors.
Indeed the match on anchors together with the identity on free labels preserves the two total orders; hence it gives the same standardized permutation. Such a cube contains no least representative.

To find stronger cubes, take two witnessed reductions from a common higher mask \(Z\), restricting to the nonempty intersection of their applicability cubes, with alternatives \(X<Y<Z\). On the image cube at \(Y\), the two-step path \(Y\to Z\to X\) proves that \(Y\) is noncanonical even when it has no known direct reduction. The image cube is obtained by toggling the fixed donor/receiver bits of the second rule, leaving all free bits unchanged. A common free label is fixed in both constituent matches, so their composition preserves it. Thus the same two-anchor test suffices for a composed rule; the process can be iterated, and dropping rules or imposing width limits weakens only the resulting upper bound. This is completion of local reductions, not a claim of global confluence.

The optional generator begins with positional matches on up to three anchors, allowing overlaps provided a shared moved anchor remains required. It intersects selected pairs of reductions as above; it uses one completion round (width 18) for 9/32 and two (width 19) for 32/8. For verification the search algorithm need not be trusted: **every** final cube has its anchors, forbidden labels and alternative recorded in the certificate, and every anchor and free-point comparison is checked directly. There are 1,281 and 1,627 such cubes. The hexadecimal columns in the certificate are source-required, forbidden, target-anchor masks, following the address.

After fixing the top bit present, the verifier counts the complement of the cube union on the 33 old bits exactly by cardinality. It conditions on eight bits, discards incompatible or subsumed cubes and forms the union as a reduced ordered binary decision diagram in each remaining subcube. A diagram node splits on a bit; equal children merge, missing levels contribute \((1+t)^j\) for \(j\) skipped variables, and its weight polynomial is \(P_{\rm low}+tP_{\rm high}\). Combining the 256 disjoint conditions with their fixed weights gives valid novelty caps even if other duplicate patterns remain undetected. The integer tables fit in exact Number arithmetic. Intersect these caps with the pinned per-cardinality and feasible-inserted-rank bounds, and add the pinned old score cap, exactly as in batch 781. These last two drops are disjoint from all eight old-cap drops.

## Replay and scope

Place the three proof artifacts together and run:

    node verify-row34-completion.cjs /path/to/Golden-permutation-patterns

The data root is the directory at [commit a5186fa7](https://github.com/blakestone-x/math/tree/a5186fa7a907600311e7f295033bd1ac6da07c6c/Golden-permutation-patterns) or a later unchanged checkout. Twelve input blobs are checked by Git SHA-1. No subpattern enumeration on 34 labels and no exact row-34 scoring is required. Optional deterministic search replay:

    node generate-row34-completion.cjs > regenerated.rules
    cmp regenerated.rules row34-completion.rules

The numeric frontier is the union of the pinned 781 ledger and the two mechanisms above. This is a finite greedy comparison, not an unrestricted permutation optimum or a sequence-wide conjecture solution.