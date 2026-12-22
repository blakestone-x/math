# Correction: the 4306 degree-two triangle-side claim is withdrawn

The proof released in batch 4306 has a parity error. Summing a chord's interlacement row over the original labels in component (A) counts **every** crossing (AB) chord, whether it shares the (A) endpoint or the (B) endpoint of the original chord. The same applies to the row for (B). The original argument incorrectly used these two row sums to select one neighbor separately at each end. This leaves the proposed splice theorem unproved; do not use the theorem as a dependency.

Even in the exactly-three-component setting, where a separate arm row can propagate an active pair around an (AB) cycle, the corrected parity can give alternating crossings rather than a fully interlaced cycle. The original four-cycle replay is valid for **full cyclic interlacement only**. It does not address this alternating case. For example, the abstract slot word `0 1 0 1 2 3 2 3` for cycle chords `e_i = {i, (i+1) mod 4}`, with first directions forward for (i=0,2) and reverse for (i=1,3), has no connected selection of one occurrence per chord. This is only a counterexample to the unrestricted alternating-interlacement splice lemma, not a graph counterexample to the revised conjecture or to the original theorem statement.

The earlier guarded results and the unrelated branching, zero-forcing, token-template, and tree results from batch 4306 are not affected. The previous proof remains in the commit history for audit. The revised Du–Zhan conjecture remains open.


A [new signed proof](../signed-book-splice-4310/theorem.md) recovers the exactly-three-component case and extends it to guarded books. It does not reinstate this withdrawn statement in its full earlier scope.