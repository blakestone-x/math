# Proof obligations and replay

The problem is Scott R. Shannon’s [A369303](https://oeis.org/A369303). The [grouped-request proof](../groups/proof.tex) supplies the origins, occupancy, preceding outputs and the fact that every older hole lacks the current leading digit. The [symbolic proof](../symbolic/proof.tex) and the [stabilization argument](../stabilization/proof.tex) supply the reduction from the eventual leading-8 bit to eight trials. No earlier occupied set is inferred from density alone.

## Points to challenge

* The grid uses padded 14-digit offsets. In trial eight the fixed prefix ends in 8, which may eventually complete 87 across a join. Every final grid maximum here is below $10^{13}$, as checked in the driver. Therefore every selected offset and every smaller offset has first padded digit zero. A virtual score or rank query may look farther than the true answers.
* At first reversal the old leading cutoff is an actual answer. Once the tapes are repartitioned, the last entry on the trailing tape can be smaller. Trial seven exhibits this discrepancy. Its old cutoff ends in 256 and the new trailing tape ends in 255. The shared entry is still present on the other tape.
* In the exchange inequality, the next trailing-only position may exceed the winning shared position. The lower bound uses the rank of that trailing-only position. The actual selection tests all shared contenders above the old leading cutoff.
* The score search tests the prefix strictly before an offset. Allowing the endpoint when pruning a node merely causes extra inspection. After any hit the terminal digits are still counted separately. None of the suffix or interval maxima is approximated by a total.
* A lag-two jump is allowed only after excluding intervening events. The interval iteration includes impossible states as an overestimate. Its final ranks must be unique for three consecutive times. A failure of uniqueness triggers an earlier attempt or stops the certificate. This is a finite verification, with no assumption of global convergence.
* The batch test on page six applies to the first unused leading match before the next trailing-only position. It need not be the answer to a trailing request. The common-run test on page seven bounds the pending selector count and keeps ordinary choices behind the shared region. Direct replay counts every change of priority through first contact. Later long common runs are jumped without counting internal changes.
* The 91 batches include singleton cases. The first begins with the contact step itself. The counters for the two parts of the trial both include this step when recording work. The total number of greedy answers uses the final times directly.

## Tests and limits

[check.py](check.py) uses literal decimal strings and independent ordered lists for short trials. No-event samples are truncated at 20,000 steps. [trial.py](trial.py) performs the long exact integer certificate. Its summaries and endpoint tests are necessary even where short replays agree.

The local enumeration can stall if consecutive order changes are treated separately on long shared intervals. The two compressed shared runs after first contact avoid this problem in the stated range. Extending to other regions may require proving additional grouping criteria, especially when several selectors can simultaneously overtake the ordinary cutoff. Neither the bit nor the full trial is claimed. External mathematical review and formal verification are pending.
