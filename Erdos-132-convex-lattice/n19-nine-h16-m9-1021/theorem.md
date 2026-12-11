# Nineteen points, nine distances, sixteen hull sites: nine diameter pairs excluded

**Theorem.** A nineteen-point planar Erdős–Pach counterexample with exactly nine positive distances and sixteen strict hull vertices cannot have exactly nine diameter pairs.

This packet closes m_D=9 only. Combined with the separately completed h16 band m_D=1,...,8, it leaves m_D=10 or11, since 171−8·20=11. The ongoing computations for those higher multiplicities are not imported or claimed complete here.

## 1. Correct inputs and explicit dependencies

All diameter endpoints are strict hull vertices. There are eight nondiameter lengths in the exactly-nine-distance branch, and each occurs at least 20 times. In particular the second-largest distance d has at least 20 incidences.

There are three nonextreme points. For each diameter graph the ear/wedge procedure computes C, an upper bound on the d-degree of a nonextreme. Any diameter-inactive center contains the configuration in its radius-d disk, and strict convexity puts every nonextreme point strictly inside that disk. Hence its d-neighbors must be diameter-active, and no d-pair joins two nonextremes. At least20−3C d-pairs are on the hull. Both census implementations use the input field off=3C; no h17 two-nonextreme bound is retained.

The explicit additional dependency is the published [batch 1018 circle cap of ten](../n19-nine-circle11-1018/theorem.md) for exactly-nine-distance counterexamples at nineteen points, including its eleven-regular-grid and eleven-two-hexagon branches. It is applied only to counterexamples at nineteen points. A geometric circle is not itself declared impossible.

The other dependencies are the generic strict-convex cap-descent, ear/wedge and ordered-anchor SSS framework used in the preceding h16 packets. No degree bound, diameter-cover bound, forest assumption, or n18 population theorem is used. Every array is generated dynamically for16 hull sites and120 chord variables; no fixed larger-hull native array is present.

## 2. Independent complete diameter/cap census

A rank-nine diameter cap has span at most10. Therefore on16 cyclic hull sites every diameter chord has step at least6; every step6 diameter forces its two adjacent longer diameter chords through the span10 near-full-subchord rule. Disjoint diameter chords cross. Enumerate every full nine-edge graph satisfying these necessary conditions and quotient by all rotations and reflections, retaining both forests and cyclic graphs.

Python and JavaScript independently produce19,398 graph orbits and agree orbit-by-orbit on the graph and its off-hull d cap3C. `census-audit.out` records the executed reconciliation, while `verify.py` regenerates it. No old graph list is assumed complete by analogy with a different hull size or population.

## 3. Baseline exact search and its honestly unresolved row

Use ranks1,...,9, setting exactly the nine diameter edges to9 and every other upper bound to8. Proper subchords of span8 within each oriented diameter cap get lower bound8, and those of span9 lower bound9. Missing global ranks on the hull remain allowed.

Propagate strict quadrilateral diagonal-sum inequalities and ordered-anchor SSS equalities in all ten top-four-gap chambers. Strict sum inequalities persist under a sufficiently small order-preserving palette perturbation into an open chamber; therefore chamber walls lose no realizable configuration. If fewer than20−3C intervals can contain rank8, reject; at equality, force every such interval to8. Otherwise branch exhaustively over all values of a non-singleton interval. An unexcluded full word is unresolved, never rejected.

For circle pruning, equal diagonals and an equal opposite-side pair make a strict convex quadrilateral an isosceles trapezoid by SSS, hence cyclic. Merge such circle blocks only across three distinct hull sites. Reject a block of at least11 sites by the batch 1018 counterexample theorem; smaller circle blocks are not rejected by cardinality.

The first200-node/chamber pass uses308,192 visits and leaves43 unresolved graphs. A20,000-node/chamber retry uses64,875 visits. It closes42 of those graphs, but the following graph still reaches its budget in chambers0 and1:

    U={(0,6),(0,7),(0,9),(2,9),(2,11),
       (4,11),(4,13),(6,13),(6,15)}.

It is a diameter seven-cycle0–6–13–4–11–2–9–0 with leaves0–7 and6–15; off=6. The full descending-value baseline pass also leaves precisely these two chambers unresolved and uses357,515 visits overall. Both sets of budget exits are retained verbatim in the compressed receipts. Neither is counted as a proof.

## 4. Complete rank-eight-first fallback

For this single explicitly identified graph, `direct-dfirst.cjs` changes only the branching strategy. After the same propagation, if an interval has H=8 and L<8, choose one such variable and exhaust the two disjoint possibilities:

    rank = 8;     or     L ≤ rank ≤ 7.

These partition its entire previous integer domain. The second branch keeps every lower rank, rather than assigning one guessed value. Repeat until every rank8 incidence is decided, then use the original exhaustive lower-rank branching. This realizes the effect of an early full d-marking search without generating any d-mask file. No new geometric assumption or pruning lemma is introduced.

The fallback checks ALL TEN chambers, not just the two unresolved ones. With a 200,000-node limit per chamber it completes in 93,116 total visits with closed=10 and opens=[]. Since the total is below the per-chamber limit and all ten outcomes are complete, no budget exit is accepted as an exclusion. Its input is frozen in `u6824.json` and checked to equal the independently generated graph6824, including off=6.

Every one of the other 19,397 graphs already has a complete ordinary closure in both baseline traversals. The explicit complete fallback closes the remaining graph universally, independently of which earlier traversal reached its budget. Thus all 193,980 graph/chamber cases are covered and m_D=9 is excluded.

## 5. Reproduction and resource bounds

`verify.py` regenerates all 19,398 graphs, independently compares every cap, runs the initial and reversed searches in batches of at most200 temporary graph files, reproduces every ordinary retry, compares exact compressed receipts, and runs the rank8-first fallback. It uses 512MB JavaScript heap limits and deletes each graph batch. It does not write a full d-mask expansion.

`receipt-check.py` is a fast fixed-count integrity and completion check. It verifies that the baseline's only remaining graph is exactly the fallback input, matches every graph and cap across traversals, checks all other outcomes complete, and requires the fallback's93,116-visit complete receipt. Its executed result is `receipt-check.out`. This check is not represented as a fresh regeneration of the whole search.

All component censuses and searches, including the fallback, completed before freezing. The all-band wrapper is provided for independent replay. Source, compressed JSON-line receipts, summary, explicit fallback input and per-file hashes/sizes are included. A separate fresh audit re-generated all 19,398 graph orbits and ran both the forward and reversed rank-8-first fallback; both complete with the same 93,116 deterministic visits. Source and receipts for both fallback orders are included. The gzip receipts are stored as lossless Base64 text parts, verified against the original hashes in packed.json by both replay scripts.
