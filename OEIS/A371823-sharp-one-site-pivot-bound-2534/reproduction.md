# Sources, scope and exact diagnostics

The [one-site theorem](theorem.md) is a finite extremal estimate. It needs neither an asymptotic trajectory result nor the [inflated extension](high-breadth.md). The [asymmetric example](asymmetry.md) is separate.

The tilted grid in the extension is Coleman's construction. For the formula in this notation (even side length) and mask recovery by descents, see M. H. Albert, Micah Coleman, Ryan Flynn and Imre Leader, [*Permutations Containing Many Patterns*](https://cs.otago.ac.nz/research/publications/oucs-2006-09.pdf), §2, especially Proposition 2 and its reference [1]. We use the same coordinate formula for general side length. The extension needs three guarded parts per row and column, simplicity after a deletion, alignment against an unrestricted competitor and a separator around one exceptional site. These arguments are included in full.

A targeted literature check on 2026-12-14 used permutation-pattern packing, uniquely occurring extensions, prefix rank excess and inflation terminology. The count of **distinct types in a whole host** is not the single-site extremum with a per-type rank budget. No priority or external-review claim is made. The deterministic hosts are not claimed to arise in [A371822](https://oeis.org/A371822); no conclusion on [A371823](https://oeis.org/A371823) follows.

## Replay

Use Python 3.10 or later, standard library, assertions enabled.

```sh
set -eo pipefail
python3 -IB verify.py | cmp - replay.txt
```

The [script](verify.py) uses zero-based indices. It checks finite examples and inequalities; it is not used to extrapolate any bound. The [output](replay.txt) is deterministic.

* **cube:** for each length through six, all host permutations and masks. Reports the number of repeated fibers and pivots. Direct enumeration checks the rank continuation inequality, the private-pair test for pivots and a separate occurrence enumerator.
* **cut:** for levels zero through three, prints the level, target length, number of occurrences, number of singleton count classes at the central position cut (including the two extremes), and both excesses. **combined:** level, host length, fiber size, single-site pivot count, both excesses. These occurrences are found without generating them from the four branch choices. The enumerator takes the raw permutations, recursively partitions the host into proper intervals and tries all consecutive pattern chunks that fit, checking that each is a value interval and the relative block orders match. It permits empty chunks. The recursion is exhaustive because every selected part of a host interval is an interval in the target, and conversely the correctly ordered chunks assemble into the target. For the combined host it checks the elementary position/value obstruction to using the extra site, then enumerates on its deletion. Every extension pair at that site is compared with the pairs from **all** omitted sites and base masks.
* **all-grid3:** distinct nonempty types and those with the full descent and inverse ascent counts, checked against all masks. **grid9:** 81 deterministic guards from affine and bilinear cyclic-diagonal choices on the nine subblocks, each with 54 selected sites; simplicity and reconstruction are checked both before and after every one-site deletion, for 4,455 tests.
* **lifted-list:** host length, supplied lifted occurrences, private count in the list and both rank costs, at level zero and grid side nine. This test does not independently exhaust the 8,587-site host; localization is proved analytically.
* **asymmetric:** the two parameters, number of increasing base masks, private count at the crossing site and the two excesses. The count includes an extra diagonal pair beyond the strict rectangle in the proof. The explicit base lists are compared with the occurrence enumerator for all parameter pairs from one through four; the two larger rows use the supplied lists.
