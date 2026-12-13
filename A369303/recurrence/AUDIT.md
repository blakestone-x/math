# Referee handoff for the A369303 recurrence

**13 December 2026 · Author's audit guide, pending independent review**

The work in this directory is intended for the public blakestone-x/math repository under Blake Stone's standing research authorization. The parent run coordinates publication. The mathematical claims to test are Theorems 1 and 2 in [the manuscript](proof.tex).

## Points to challenge

1. **Bias over consecutive steps.** With old and new request thresholds, intersect the twenty upper intervals with $(R,\max_r L_r(t)]$. The union difference splits into at most twenty pieces, including the final endpoint among the cuts. Aligned 18-digit suffix blocks within a piece start with a fixed nonempty prefix. Confirm that the $d$-ending bound survives arbitrary joins to that prefix. When a singleton type lies in the old set the piece is empty. When it lies only in the new set the hit is compulsory. The count of 9,900 cases includes both modes and allows irrelevant cases.
2. **Accounting for earlier omissions.** The true new set can contain at most $A+1$ answers outside the threshold union. Earlier answers outside the old union can be counted anew when the union expands. Both costs appear in (2), alongside $A$ old answers and two boundary positions for selector lag.
3. **Maximum surplus.** At a maximizing time $t$, no value above $M-D$ can have appeared by $t-D$ when $D\le t$. Check the first distance separately when $M$ was taken by a request ending in another digit. Count full groups of 100 strictly below $M$. The final bound on surplus must be increased by $A$ to bound holes. A singleton in the first few ranks permits early stopping.
4. **Clean records and trial scope.** The large right-hand marker gives a clean record in actual histories at gross scale $10^{58}$. It is used in the induction only. The smaller artificial trials at $10^{52}$ stop upon selecting $q10^{52}$ and require no right-hand marker. In the true crossing, the last record before exit leaves fewer than 100 unexamined values. After exit, (2) supplies a singleton in $10^{34}$ steps when the previous and current answers both belong to the new block.
5. **Converting records to indices.** If $h_d$ earlier holes persist, a clean record $z$ has index $z-h_d$. At an upper boundary $10T$ the comparison uses $q=1$ of the next scale. For interior indices, every comparison with the trial at $Y=x-2Q$ uses identical last outputs and identical eligible candidates at a common clean record.
6. **Carry count.** For fixed residue $v$ the possible adjacent prefix pairs omit just one extreme pair. The correction is eventually constant. The truncation $\min(t,2)$ retains both the join and every internal pair. At fixed final digit of the common prefix, the deviation predicate vanishes for the empty missing set. This removes the root 10 from the deviations. The factor $E-1$ handles partial sums and the constant corrections.
7. **Negative controls.** The two clearances using 8 and 98 vary the seed with $k$. They test the obstruction and have no consequence for the unknown eventual choice. The [short diagnostic](trials.txt) also does not evaluate the bit.

## Independent checks worth doing

Reconstruct the bias bound by a different digit automaton using the actual subset of forbidden first digits. Recompute (3) from the selected ranks with integer cross-products. Check the adjacent-prefix distribution at additional lengths or digits by direct counting. Independently expand the two products in $P$. Compare the supplied transcripts by running the commands in the [README](README.md).

The [earlier manuscript](../density/proof.tex) is the source for the seed-dependent initial cleared record and the sparse/dense interpretation. The previous stabilization theorem is a useful consistency check. It is unnecessary to assume its very large trial was ever run.
