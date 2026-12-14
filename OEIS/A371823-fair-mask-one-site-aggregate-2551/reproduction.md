# Scope, prior context and finite tests

The [proof](theorem.md) is self-contained. The slot-pair injection is the one already used in [2534, §2](https://github.com/blakestone-x/math/blob/828ddff74415ce0df5b4da3bd6c8ee82b3d96921/OEIS/A371823-sharp-one-site-pivot-bound-2534/theorem.md); the exceptional-fiber example there concerns **one type**, not the sum of the largest site contributions over all types. The finite bounded-excursion and localized-decoder approaches impose other restrictions. Here the restriction is on the choice or overlap of sites, not on the presence of a nearby alternative mask.

For related problems, [Albert, Coleman, Flynn and Leader](https://arxiv.org/abs/math/0609771) study the maximum total number of distinct patterns, while [Bevan, Homberger and Tenner](https://arxiv.org/abs/1608.06931) characterize permutations in which deletion of a fixed number of entries always gives distinct patterns. Neither extremal objective is our aggregate pivot count. A targeted check on 2026-12-14 used private or uniquely occurring extensions, pattern multiplicities, permutation packing and prefix-rank terminology. No priority or external-review claim is made. This is not a statement about the maximizing choices of [A371822](https://oeis.org/A371822) or a resolution of [A371823](https://oeis.org/A371823).

## Diagnostic

Run the [script](verify.py) with standard-library Python 3.10 or later and assertions enabled; compare with the [recorded output](replay.txt).

~~~sh
set -eo pipefail
python3 -IB verify.py | cmp - replay.txt
~~~

The enumeration covers every host and every mask for each listed length $m$. It checks the slot-pair injection against actual enlarged-type uniqueness, the exceptional-type accounting, the gap charges including endpoints and singletons, the two-order overlap bound and the weighted removal criterion. The tests use $t=1$ except that the exceptional types at $t=1$ are also tested with $t=2$, where every witness is good through length seven. The symbolic exponential tail estimate and the infinite family of bounds are proved analytically, not inferred from the runs.

All counts in a row are summed over hosts. The columns are length, hosts, types, repeated types, types mixing bad and good masks at $t=1$, all pivots, sum of the per-type peaks, number of positive type-site pairs with both marginals nonsingleton, and number of positive subfamily-existence tests in §4. The last column counts one success per type and threshold, not one per qualifying subfamily. It uses all positive double-nonsingleton sites and thresholds $1/8,1/2,2$; direct subset search is compared with iterative removal.

The final radius tests use two specified paths, selecting opposite halves of an identity permutation of length $2k$, with $t=k/4$. Their discrepancy at the middle gap is $k$, so the open interval for this two-witness family reaches up to both endpoints without including them. These checks use only the specified paths and make no claim to enumerate that whole type.
