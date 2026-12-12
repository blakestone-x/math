# Direct excess-seven theorem at every even rank

**Theorem.** Let \(K\) be a simple connected bridgeless cubic graph of girth at least six, with no cut of fewer than six edges separating two cyclic shores. Subdivide a set of distinct links once to make the unit graph \(U\) of even represented rank \(r\). Choose a maximum matching in \(U\) maximizing the count \(t\) of unmatched ordinary vertices, and write \(j\) for its unmatched subdivision units. If \(j\le7\), then \(U\) has an acyclic matching of at least \(r/2-1\) edges. The result applies at every even rank, without induction on lower ranks.

The [direct \(j\le6\) theorem](excess-six.md) treats the earlier cases. The \(j=7\) proof splits by ordinary exposure:

| Ordinary exposure | Proof |
|---:|---|
| \(t=0\) | [Adjacent-erasure reduction](excess-seven-residual.md) and [three-shore orientation exchange](excess-seven-zero-exposure.md) |
| \(t=1\) | [Exact slack ledger and the nine-shore split](excess-seven-one-exposure.md) |
| \(t\ge2\) | [General boundary ledger and free-port exchange](excess-seven-at-least-two-exposures.md) |

The exchange restores an erased marked edge between shores and substitutes an internal marked edge on its bypass. It preserves matching size and ordinary exposures while making one local feedback deletion unnecessary, paying the saving needed at excess seven. No theorem at arbitrary excess or for general lower-connectivity ordinary cores is asserted.
