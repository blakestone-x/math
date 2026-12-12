# Independent internal audit: prolificity in density one

**PASS, 2026-12-12.** For each fixed k≥1, non-k-prolific actual rows of the stated greedy path have natural density zero. They are contained in the union of a set with summable reciprocal w-weight and a set of upper Banach density zero. The longest failure run through m is o(w_m). This is not eventual prolificity or a proof for all m>6. This audit is not formal verification or external peer review.

Frozen SHA-256:
```
7c02a5286e6056ab516ede348b6caa7ae557369a66d137e235f796bdad7d0450 density-one.md
bc11404772979b568a916b88746c67d31d1b68bb1db883fa1358636a3c637fcb births.py
859cdbfb7d0b3f0b457597a845f17439999d764b3dbd89d3899b638dfe85b841 births-replay.txt
```

## Dependence on stable prescriptions

I separately audited the recut theorem, SHA-256 188118a120c483c01e420f649b3cac55e4f9b13f23a9ca2a7bc0e172c590e05a. Its history estimate indeed gives O(T/log(2+T)) visible rows outside a **single fixed** exceptional set, uniformly for every pair present throughout the interval. It applies before adding exceptional rows back. Positive eventual density also gives J_M for all directed short arcs, including those across the actual cut; enlarge it for finitely many initial rows. These two inputs are sufficient. The argument does not require the common recut to be maximizing, or to agree with the chosen cut.

## Reconstructing the split charge

At birth the newer endpoint n is known, and at most two directed arcs at a given length l use it. A slow birth with no split in the next H steps supplies H unchanged occurrences, all in the right enlargement of length T+H. Distinct births do not pay for the same row-arc: a directed endpoint pair determines its birth time as the larger label. Thus at most J_(K+l)(T+H)/H births are slow. The argument still applies if the early rows are too small for uniqueness of orientation at threshold K+l: both orientations can be included in that fixed initial bound.

For a fast split at t≤n+H, both endpoint labels were at least n−K, so both new differences are at most K+H. The predecessor had length l; if the old split edge was at offset j=0,…,l−1 from the start, the two new directed lengths are j+1 and l−j. Both are eligible birth lengths since t>2l and t is past the seed. For l=1 both daughters are counted and distinct. For l>1 at least one is shorter. Indeed for a fixed l a directed charged daughter even determines a unique parent: its new endpoint gives t, its old endpoint and orientation identify the parent's start or end, and in the preceding circle that determines one directed length-l arc. Thus the proof's coarser factor l is safe.

Let β(K,l) be the limsup of the supremal length-T count divided by T. The enlarged-interval count is bounded by the corresponding length-(T+H) supremum times (T+H)/T after normalization. Keep K and H fixed in that limit. At l=1 the factor two and the uniform bound β*≤2 give 2β(K,1)≤β*+2J_(K+1)/H. Send H→∞ at each fixed K, then take the supremum over K, obtaining β*=0. Interchanging these last operations would not be justified if J grew with K. For l>1 all the finitely many shorter terms at K+H vanish by the preceding induction before H→∞. No growth assumption on J as a function of K is needed.

## Passage to actual rows

For each block of fixed length L only J_M arcs present at the preceding row need tracking because directed lengths never decrease. The time-uniform fixed-pair estimate bounds rows outside the exceptional set where any tracked arc is visible by O(J_M L/log(2+L)). All other visible short arcs must have been born in that block, already short then. A birth pays for at most L rows. After discarding bounded initial and end pieces, hold L fixed as the interval length tends to infinity, so L times the birth density still tends to zero; only then let L grow. This proves upper Banach density zero outside the exceptional set, not necessarily for the entire failure set.

For fixed k, [Bevan–Homberger–Tenner, Theorem 2.25](https://arxiv.org/html/1608.06931v3#S2.Thmtheorem25) makes M=k+1 exactly the forbidden threshold. The weighted exceptional set has o(w_m) members through m by splitting off any fixed finite head and using monotonicity of w. Since w_m=o(m), the natural density of failures is zero. Every sufficiently long all-failure interval has at least half its rows in that weighted set by the uniform upper Banach bound; shorter intervals are O(1). This gives the claimed longest-run estimate, while allowing infinitely many failures.

## Computation

The submitted checker reproduced the frozen receipt byte for byte. Separately `branch_crosscheck.py` builds the two rooted circles at size three forward through every choice of inserted edge up to size nine. It verifies the live-arc rule against the independent criterion that all internal labels predate the birth, then checks every split, age bound, eligibility, and unique-parent charge for every eligible child at fixed l. It visited 46,232 nodes, 40,320 terminal circles, 149,568 splits, and 207,840 charges. This tests the finite bookkeeping, not the asymptotic limit.
