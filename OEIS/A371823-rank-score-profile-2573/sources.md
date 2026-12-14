# Inputs, scope and reproduction

The [finite inequality](theorem.md) is proved in full, including the variants of earlier estimates it uses. The actual-row conclusions additionally require the two path results below. The cited bytes were checked at the same repository revision on 2026-12-14.

## Imported path results

* [1346, Theorem part 2 and §§2–3](https://github.com/blakestone-x/math/blob/ceaf4f369eda0ca41640563caa678b263f7445d7/OEIS/A371823-summable-greedy-pattern-growth-1346/theorem.md) (SHA-256 `758d668dcda5cc07da378140afdbd6b1993c32bfefc4795f1344006775f57963`): summable absolute changes of normalized density, hence summability of twice its positive increments. The competitor used to bound losses is unrotated, so remains available with either shift convention.
* [2361, §1](https://github.com/blakestone-x/math/blob/ceaf4f369eda0ca41640563caa678b263f7445d7/OEIS/A371823-uniform-deletion-radius-profile-2361/theorem.md) (SHA-256 `c7ba3937da7aa41e569f894dac4476a0fdba5c4ee6f03098c5223a603fa27be1`): the **prefix** bound on the number of rows of breadth at most $M$, uniform in $M$, without removing the exceptional set. This is the form used to prove finite weighted mass of excluded rows. We do not infer weighted summability from density zero alone.

## Method antecedents

* The regular-witness tests, scattered safe gaps and rank tails develop §2 of the same 2361 file. Here a common family of regular types for all scales suffices. The fixed logarithmic parameter used here is verified directly rather than substituted into a trajectory-specific growth range.
* [2410, §1](https://github.com/blakestone-x/math/blob/ceaf4f369eda0ca41640563caa678b263f7445d7/OEIS/A371823-unrestricted-seam-information-2410/theorem.md) (SHA-256 `a2154ff22e5ba48a9038df641f5dc7de72ac5f86595dcedc10fad83937d31354`): far-seam conflict control and the normalized insertion identity.
* [2380, §4](https://github.com/blakestone-x/math/blob/ceaf4f369eda0ca41640563caa678b263f7445d7/OEIS/A371823-score-jump-criterion-2380/theorem.md) (SHA-256 `4f937866e2a6756e21dc8c38b169c8a03bf7b8a814d6b91a4d681da0a9039ca8`): site guards, value lists, and localization of the selected matching.
* [2515, §§3–4](https://github.com/blakestone-x/math/blob/ceaf4f369eda0ca41640563caa678b263f7445d7/OEIS/A371823-localized-partial-symmetry-decoder-2515/theorem.md) (SHA-256 `d76f458a42137364e7647017070791567c3eb113056c1428790414d65d0ba754`): sampled omission counts, the low-count block test, and the graph bound on all possible domains. In the present argument the region of permissible omissions is known in advance, so no ambient-site factor is necessary. No connectedness or assumption on a moved-span ratio is imported.

The quantity $T$ sums the positive parts of **unrotated** insertion gains, not the best rotated gain multiplied by the number of gaps. The distinction between $T$ and the upper estimate $(m-1)\epsilon_m$ matters. The underlying entries are [A371822](https://github.com/oeis/oeisdata/blob/main/seq/A371/A371822.seq) and [A371823](https://github.com/oeis/oeisdata/blob/main/seq/A371/A371823.seq). There is no claim that a numerical rate tested on a finite prefix persists, or that a deletion conjecture follows.

## Exact small diagnostics

Run standard Python 3 with assertions enabled:

~~~sh
python3 -IB verify.py | diff -u replay.txt -
~~~

The code makes no network requests and uses only integers. [Expected transcript](replay.txt).

* On every permutation of size 2 through 5, enumerate all masks, actually construct every unrotated maximum insertion, and check the signed score equation and nonnegative comparison. The table gives sums of $W_x$ and $U T(P)$ over all hosts of each size.
* On the same hosts test all nonempty subsets of interior gaps as arbitrary unsafe sets, using lists of length two. Check every ordered pair of witnesses in every eligible type with a rank disagreement, guard equalities and successful list test. Check the localized map, extension, known region and omission lower bound. The last two columns count cases with a proper region and cases where adding the exterior identities uses some previously unselected site.
* Check every graph on the first $v$ of five labels for $0\le v\le5$. For each cardinality of maximal independent sets, count containment in their union of power sets and check the probability bound by cubing and clearing denominators.
* Translate an entire column index by one in three transposed square grids, omitting the last source and first target columns. Verify both sampled ranks, the flagged regions, inclusion of every true match, and uniqueness of unmarked candidate targets. Here the sample and block lengths are rescaled to make them nontrivial on finite examples. This is not a numerical test of the asymptotic constant $2^{55}$.

The limiting arguments and entropy inequalities are analytic; these diagnostics are not substitutes for them.
