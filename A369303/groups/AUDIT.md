# Scope and replay checks

The [manuscript](proof.tex) proves a local algorithm for one exceptional pair and computes an exact continuation at each [checkpoint 13 start](../symbolic/proof.tex). The [stabilization proof](../stabilization/proof.tex) connects those trials to the leading-8 alternative. The new calculations depend on the marker and frozen-hole hypotheses from the earlier work. They do not require the actual earlier hole sets to be known.

## Points to challenge

* The virtual extension keeps one common leading digit. It agrees with the true rule up to the first exit. Beyond that first exit it agrees only while all ordinary selectors can still take earlier misses and every exceptional answer remains in the new region with the same leading digit. The second search in [splits.py](splits.py) verifies these conditions through the last earlier miss.
* A grouped cutoff certifies occupancy. It need not equal any given constituent type’s last answer. The two ordered tape prefixes recover every used position. The [earlier counterexample](../windows/README.md) to anonymous histograms still applies.
* The constant $c$ includes the initial two pending selector indicators. It rises by one at each ordinary choice of a match. Contacts are possible near the running maximum of the score. The reset proof uses the first eight positions of an aligned ten so that the last two outputs are forced as well.
* All partial sums used here are exact prefix sums. After a match the ten leaves can have different contributions. The computation handles all ten, including the zero score when the last digit is the exceptional selector. No suffix or general interval extremum is inferred from a total.
* The adjacent-count comparison in the parity proof allows signs to reverse. A trajectory from an arbitrary feasible count need not be realizable by the greedy rule. It remains feasible under the algebraic map and merges with the actual trajectory. The digits of the last two outputs are recovered from three match counts, since the pending indicators alone lose information.
* The uniform visit bound requires checking at most twelve free digits and then applying the argument about two consecutive complete $10^{12}$-blocks. The complexity bound counts operations on integers with linearly many digits. Actual Python defaults can limit recursion depth and integer-to-string conversions at extraordinary input lengths.

## Reproducible roles

[queues.py](queues.py) implements the score, reset, rank, selection, parity and first-exit procedures. [verify.py](verify.py) supplies the finite inequalities used by the proof. [check.py](check.py) uses literal decimal strings, explicit sets and direct prefix sums for its comparisons. [splits.txt](splits.txt) records the exact cutoffs both before the first exit and after the remaining earlier misses are gone. The per-endpoint work counts in the transcript describe the last query of each binary search. They exclude the preceding probes.

## Open boundary

For two exceptional pairs, an earlier hit of one may also be an eligible future candidate of the other. Merging the two exceptional types by their union no longer yields two consumed prefixes. The new proof covers the period before this first ambiguity in service and the exact restart at its onset. The eight trials still have many later regions to cross. No determination of the bit or claim of formal verification follows.
