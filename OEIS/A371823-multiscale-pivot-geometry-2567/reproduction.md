# Scope and finite checks

The [proof](theorem.md) is analytic. It treats all finite permutations, not just a particular algorithm's outputs. The count in (3) is **weighted**, not a bound of the same size for the ordinary unrestricted boundary. The fixed-sparsity corollary removes that weight only on the specified pairs. A large unweighted boundary together with a small position-rank budget would require many pivots to have two-sided support across multiple scales. Neither that budget nor that boundary size is asserted for the actual greedy rows.

## Replay

Use standard Python 3.10 or later, with assertions enabled. From this directory:

~~~sh
python3 -IB verify.py | diff -u replay.txt -
~~~

Running the script directly and comparing its six lines to [replay.txt](replay.txt) is equivalent. No network access or external packages are used. All finite comparisons use integers or exact fractions.

- **Small hosts.** All masks in all permutations of lengths 2 through 6, grouped by standardized type. Check distinct pivot slots across sites, the singleton case in both orders, and the value-rank transfer inequality on every window meeting its local coverage premise at $L=1$.
- **Scale charging.** Every nonempty subset of an explicit 12-point rank set, including values next to the first scale boundary. Check the contributions from consecutive gaps and the number of scales. Also check the endpoint inequalities in the displacement estimate by squaring positive quantities.
- **Rounding.** For $L=1,2,3,7$, $h=0,\ldots,8$ and three spacings, start exactly at the rank-cardinality threshold in §5. Snap diameters for the nested equally spaced rank sets down to list scales and test their separation and size.
- **Load split.** On each permutation of seven sites, test 21 local windows using a model displacement band $[2,3]$ and varying thresholds. Check that every retained failing center lies in the minimum-threshold center's interval on its side, still fails a sign at that threshold, and obeys the split load bound. This tests the combinatorial argument alone, not the full active-scale hypothesis.
- **Two witnesses.** Use $L=2$, $R=512$, $m=2R^2$. The masks with position prefixes
  $B_j^\pm=\lfloor(Rj\pm\min(j,m-j))/(2R)\rfloor$
  omit site $R^2+1$. Move that site's value to the bottom of an otherwise increasing host. The two increasing witnesses show the local displacement and matching calculation with one missing center, using the threshold computed from **only these witnesses**. They do not certify a good full fiber.
- **Vertical representatives.** In a separate increasing host of the same size, use 513 explicit prefix paths. Verify separation, the last-window selected counts, and distinct ranks on shared selected labels. Again, this is a test on a chosen family, not classification of all witnesses.

These are regression tests, not exhaustive proof of a universal inequality.

## Context, not dependencies

- [OEIS A371823](https://oeis.org/A371823) motivates studying the effect of insertions on pattern counts.
- Albert, Coleman, Flynn and Leader, [Permutations Containing Many Patterns](https://arxiv.org/abs/math/0609771), study the maximum total number of distinct patterns.
- Bevan, Homberger and Tenner, [Prolific permutations and permuted packings: downsets containing many large patterns](https://arxiv.org/abs/1608.06931), characterize permutations for which all masks of a prescribed high cardinality are unique.
- [The one-site estimate in 2551](https://github.com/blakestone-x/math/blob/ceaf4f369eda0ca41640563caa678b263f7445d7/OEIS/A371823-fair-mask-one-site-aggregate-2551/theorem.md) uses the same two rank budgets, an unweighted maximum per type, and a separate overlap variant.

Here the object is an insertion boundary over all cardinalities, stratified by the available peers in both orders. These contextual comparisons (2026-12-14) are not a claim of priority or an exhaustive novelty search.
