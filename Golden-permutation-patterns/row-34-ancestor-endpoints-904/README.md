# A371823 row 34: 25 exclusions from exact endpoints and two generations of ancestor bounds

At cut/slot (18,0), (22,33), (27,0), and (31,0), the maxima are bounded above, respectively, by 13,170,504,219, 13,159,395,086, 13,172,085,333 and 13,170,840,965. Each is strictly below the attained 13,184,901,083. These addresses were among the 269 that [batch 880](https://github.com/blakestone-x/math/blob/853285b4570612e5fd4e7e49b0fd347fa06ce4a7/notes/Fathom-proof-batch-2026-12-10-880utc.md) had not excluded. The endpoint calculation alone raises the count to 857. Twenty-one further interior addresses are excluded below: **878 of the 1,122 addresses are now excluded; 244 remain.** Zero-based circle 18 is the sixteenth circle to be emptied. This does not identify the winner or its score.

Write C for the number of nonempty standardized linear subsequences. Putting the new maximum at an end gives exactly 2C(parent)+1-L. For append, L is the union size (including empty) of all patterns of the prefixes before an old pivot restricted to values below it. Prepend is the reversed problem. The overlap formula is the [published endpoint identity](https://github.com/blakestone-x/math/blob/a5186fa7a907600311e7f295033bd1ac6da07c6c/Golden-permutation-patterns/row-34-exact-endpoints/README.md). Each inclusion-maximal source subword is enumerated by increasing positions in each cardinality. A mixed-radix rank assigns each permutation a unique integer, storing three 30-bit limbs; the source size is at most 26, so this suffices. Full limbs are compared even on hash collision. Dropping an already visited labeled mask never removes an unseen pattern. The four exact overlaps above are 12,441,124, 24,930,561, 25,369,566 and 11,974,536. The endpoint bound gives no exclusion at (1,33).

Six earlier endpoint scores are exact, not just caps: in row 31, rotations 23 and 24 score 1,556,402,082 and 1,555,473,969; in row 32, rotations 12 and 13 score 3,171,886,382 and 3,172,128,009; in row 33, rotations 12 and 13 score 6,482,536,812 and 6,482,533,313. For those pairs the exact rotated parent scores are 781,190,123, 1,592,061,157 and 3,253,746,652, respectively. The checker identifies the literal words. For the first two inputs see the [row-31 global proof](https://github.com/blakestone-x/math/blob/a5186fa7a907600311e7f295033bd1ac6da07c6c/Golden-permutation-patterns/row-31-global/README.md), especially its second exactly scored candidate (12,11) and its row-30 word beginning with 10. The third input is the [exact row-32 winner](https://github.com/blakestone-x/math/blob/a5186fa7a907600311e7f295033bd1ac6da07c6c/Golden-permutation-patterns/row-32-global/README.md).

**Ancestor bound.** For an insertion the child score is the parent score plus the number of novel patterns. Every novel pattern has an occurrence containing the new maximum; choose the smallest value mask realizing it. At both ancestral generations, generate width-16 disturbance correspondences. For each retained source/forbidden/target triple (Y,N,T), independently check that the marked maximum belongs to Y, that Y and N are disjoint, T is contained in their union, T has smaller binary mask, and the position-sorted anchors in Y and T match in length and all value comparisons. For every free point, check *both* position and value comparisons to every matched anchor. Hence for every allowed filling F, Y union F and T union F give the same pattern. Such a source cannot be the chosen occurrence of a novel pattern. It is not necessary for the generator to find all possible replacements.

Compute the complement of the resulting Boolean cube union by a sharded reduced decision diagram, counting by cardinality (with binomial factors for skipped levels). Intersect the new counts layerwise with valid earlier upper bounds, the positional/factorial bound, and where available an independently certified exact prefix and upper tail. In particular, never subtract one improvement independently from two overlapping bounds. A bound on the parent score may be substituted into a child sum only when that additive decomposition is rederived against pinned inputs. The final row-33 rotation caps in the four reported cases are 6,591,472,671, 6,592,162,823, 6,598,727,449 and 6,591,407,750.

**Twenty-one additional interiors.** Apply the independently checked disturbance-cube argument directly at marked row 34, now at width 18, using the certified rotation cap from row 33 for the unmarked part. In every old-cardinality layer, take the minimum with the certified earlier layer bounds, then add the inherited parent score cap. The checker verifies each retained pattern-preserving substitution over the entire Boolean subcube, and aborts on a missed decision-diagram resource cap. Here are the 21 strict comparisons (positions and slots are zero-based):

|Cut|Slot|Upper on full score|
|--:|--:|--:|
|3|19|13,176,116,079|
|3|27|13,170,574,672|
|5|26|13,175,371,688|
|9|10|13,174,256,345|
|10|31|13,170,310,988|
|11|8|13,152,592,841|
|11|10|13,165,913,313|
|11|20|13,172,832,767|
|12|29|13,130,622,341|
|14|17|13,177,733,160|
|16|3|13,177,892,128|
|17|5|13,165,929,554|
|17|13|13,175,608,975|
|19|11|13,175,222,165|
|20|1|13,164,977,140|
|21|14|13,161,503,285|
|24|11|13,169,707,185|
|24|30|13,155,527,620|
|26|5|13,182,258,256|
|29|25|13,160,070,463|
|30|25|13,169,573,579|

Together with the four endpoints, these are 25 distinct addresses outside the prior 853. The 20 ancestor cut caps are bounds, not exact scores, except the separately identified exact endpoint rotation. The conjectured row-34 winner has not been settled.

**Reproduction.** The input corpus is precisely the 25 Git blobs in `ancestor-inputs.json`, all under the [immutable Golden-permutation-patterns checkout of batch 880](https://github.com/blakestone-x/math/tree/853285b4570612e5fd4e7e49b0fd347fa06ce4a7/Golden-permutation-patterns). They are inherited unchanged in this review tree. The checker verifies the Git blob identifier of every input before using it. The list also identifies primary documents and the preceding transcript for the known exact seed scores, the old incumbent and the old 853 comparisons. No OEIS submission, unrestricted maximum, or exact new global score is claimed.

From the review branch, with Node using no external packages, run `node verify-row34-ancestor-endpoints.cjs /path/to/Golden-permutation-patterns` from the directory containing the checker. This runs all stages. Alternatively pass the following modes, in this logical order: `--mode=ancestors` proves the twenty upstream cut caps (including the six exact ancestor scores); `--mode=endpoints` verifies all four endpoint overlaps and cap arithmetic given those upstream caps; `--mode=direct` verifies the 21 interior bounds given the upstream caps; `--mode=coverage` reconstructs the prior ledger, verifies novelty of all 25 addresses and counts the remaining circles, conditional on the previous three stages. The direct stage may be sharded with `--range=0:7`, `--range=7:14`, `--range=14:21`. In endpoint or ancestor modes `--alt` reverses maximal-source order and uses complementary pattern ranks. `--verbose` prints the layer totals and intermediate ancestor caps.

