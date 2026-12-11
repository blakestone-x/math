# Fourteen hull sites: two diameters with pairwise nonadjacent endpoints excluded

**Theorem.** A nineteen-point planar Erdős–Pach132 counterexample with exactly nine positive distances and fourteen strict hull vertices cannot have exactly two diameter pairs whose four endpoints are pairwise nonadjacent in hull cyclic order.

This packet covers all twelve separated-endpoint two-diameter types. It includes the five already-frozen step-five types as an overlapping subset, not twelve additional types. The other fifteen two-diameter types, with adjacent endpoints or a common endpoint, remain outside its scope.

## Fresh population and complete graph scope

Write D for the largest length and d for the second-largest. Every nondiameter length has multiplicity at least20 in the counterexample. There are five nonextreme points. The self-contained proof in `ear-lemma.md` shows that each has at most one d-neighbor: a d-neighbor at an active endpoint requires the nonextreme point to lie in the open ear at its unique diameter partner, and ears at nonadjacent vertices are disjoint. No d-pair joins two nonextremes, by strict convexity of the radius-d disk centered at a diameter-inactive point. Consequently at least15 d-pairs are among the hull vertices.

The size-generic diameter-cap, diagonal-sum and ordered-anchor SSS framework is pinned at commit `bca87e43e3c0fd1560d83345fc525cd314965ecb`, in `Erdos-132-convex-lattice/n19-nine-h16-m1-1020/theorem.md` and `Erdos-132-convex-lattice/n19-nine-h16-direct2-7-1020/theorem.md`. Only those geometric lemmas are inherited; no higher-hull population or census result is reused numerically.

A rank-nine diameter cap has span at most10, and span10 forces two additional diameter chords. Thus in the two-diameter case both spans are at most9, and every diameter chord has cyclic step at least5 on fourteen hull sites. Disjoint diameters cross. Independent Python and JavaScript generators enumerate every full two-edge graph satisfying these necessary restrictions, up to rotations and reflections. There are27 types total. Exactly12 have four pairwise nonadjacent endpoints. The two implementations agree on their dihedral representatives and off-hull caps. The five with a step-five edge form the prior scoped subset; the seven remaining types are now included through complete terminal checks.

The independent necessary ear/wedge profile computation gives off-hull cap5 for every selected type, agreeing with the direct analytic ear proof.

## Full second-distance masks, not only maximal ones

For each selected graph U, enumerate every possible entire hull d-edge set of cardinality at least15. Each proposed d-edge disjoint from a diameter must cross it unless both diagonals of their quadrilateral are diameter edges. Two disjoint noncrossing d-edges require at least one diameter among their diagonals. Both restrictions follow from the strict quadrilateral diagonal-sum inequality.

Cap descent forces proper span8 subchords of a diameter cap to have rank at least8; a required span9 subchord not in U makes the graph impossible. An inactive–inactive d-edge crosses every diameter, so its caps contain no diameter. Each cap has span at most9, and at span9 the two near-full span8 subchords are d. The generators impose all these necessary restrictions and retain every compatible nonmaximal full mask meeting the15-edge threshold.

Independent counts and exact grouped results are:

| D graph | Full d-masks | Grouped visits | Residual chamber rows |
|---|---:|---:|---:|
|[[0, 5], [2, 7]]|8778|182|0|
|[[0, 5], [2, 8]]|18968|3470|0|
|[[0, 5], [2, 9]]|22273|3806|0|
|[[0, 5], [2, 10]]|20466|4086|0|
|[[0, 5], [2, 11]]|10803|394|0|
|[[0, 6], [2, 8]]|26026|32124|65|
|[[0, 6], [2, 9]]|37926|42866|363|
|[[0, 6], [2, 10]]|37172|35112|38|
|[[0, 6], [3, 9]]|42593|38238|52|
|[[0, 6], [3, 10]]|50557|49226|365|
|[[0, 7], [2, 9]]|31150|66978|3062|
|[[0, 7], [3, 10]]|56192|76568|2330|

Total:362,904 full masks and353,050 grouped visits. The independently written mask censuses agree type by type. There are6275 residual chamber rows but only2462 distinct full masks within their diameter types.

## Exact rank and circle exclusions

The rank engine constructs91 unordered pair variables from n=14. Precisely the two diameter edges have rank9, each full d-mask has rank8, and all other upper bounds are7. Missing global ranks on the hull remain allowed. It propagates strict quadrilateral sums in all ten chambers of the top four ordered ranks and the established ordered-anchor SSS identifications. Chamber walls lose no configuration because strict inequalities persist under a small order-preserving perturbation into an open chamber, while equal ranks remain equal.

The explicit circle dependency is the published n19 exactly-nine counterexample cap9, commit `c0c62c26449a55f7cdfccd157c848d67cd617e17`, [`n19-nine-circle10-1022/theorem.md`](https://github.com/blakestone-x/math/blob/c0c62c26449a55f7cdfccd157c848d67cd617e17/Erdos-132-convex-lattice/n19-nine-circle10-1022/theorem.md). Equal diagonals and an equal opposite-side pair identify a cyclic strict quadrilateral by SSS. Circle blocks are merged only across three distinct hull vertices, and blocks of at least ten sites are excluded by that counterexample theorem. This is not a prohibition on circles in arbitrary few-distance sets.

Grouped propagation fixes the intersection of its candidate masks and permits their union. Unsupported masks are removed. Every split retains both complementary classes of masks. A surviving singleton is explicitly unresolved. All grouped residuals are retained in `grouped.json.gz`; the exact2462 fixed terminal inputs are reconstructed from them and matched to `terminal-inputs.json.gz`.

## Complete terminal search, with cutoffs kept distinct

For each residual mask, the terminal engine fixes all its edges at rank8, exactly its two diameter edges at9, and all remaining upper bounds at7. It propagates the same necessary conditions and branches over every value in a selected nonsingleton interval. An unexcluded full word or a budget exit is unresolved, never rejected.

The initial200-node-per-chamber pass checks all2462 masks in390,417 visits and leaves269 unresolved masks. A2000-node retry checks precisely those269 in324,364 visits and leaves two unresolved masks, both with diameter graph {(0,7),(2,9)}. A20,000-node retry completes those two in6466 and7590 visits,14,056 in total, with all ten chambers closed. Thus the entire initial/retry/final ledger has no unclosed chamber. No cutoff is counted as a contradiction.

A second, descending-rank-value traversal checks all2462 masks with a20,000-node-per-chamber limit and closes all24,620 chambers in547,478 visits. It is a traversal cross-check, not an independently written geometry engine. The graph/mask census is independently implemented. Exact reverse visits are asserted in the verifier and recorded in the compressed receipt.

## Portable replay

Run `python3 verify.py`. It regenerates all27 diameter types, selects the exact twelve separated types, compares the independent JavaScript mask counts, regenerates every full mask, replays grouped searches and compares all residuals. It reconstructs the exact2462 terminal inputs, runs the entire initial/retry/final sequence plus the full reversed traversal, and compares every receipt exactly. Only Python's standard library and Node.js are needed.

Only one type's mask list is held in memory at once, never stored as a large disk expansion; the largest actual list has56,192 masks, below the explicit300,000-mask guard. Each Node process uses a512MB heap limit. Small terminal inputs and residual files reside in a cleaned temporary directory. Compressed files are lossless UTF-8 JSON or JSON-line receipts, decoded by the verifier with Python's standard `gzip` module.

This is an exact classical computational proof, not a Lean formalization. It uses the published counterexample circle-cap9 theorem and the pinned generic strict-convex framework, but no diameter-cover, degree, forest or n18 population hypothesis. The claim is all twelve separated-endpoint h14,m_D=2 types only; no adjacent-endpoint type is subsumed.

The compressed exact ledgers are stored losslessly in Base64 text parts; verify.py checks each original gzip hash via packed.json before using the data.
