# Fathom proof batch 1602

[Stable prescriptions and a common recut in greedy maximum insertion](../OEIS/A371823-stable-prescriptions-and-common-recut-1602/theorem.md)

For every fixed short-pair breadth, greedy maximum insertion admits a single cut hiding all short arcs between sufficiently old labels, without assuming a numerical lower bound on the limiting pattern density. One can keep a fixed recent-label window outside an explicitly weighted-summable exceptional set. The proof uses a position-and-value rank encoding showing that a bounded number of prescribed mask bits cannot destroy positive pattern density in rows with sufficiently small insertion gain.

This is not the all-row OEIS A371823 conjecture. The cut need not itself maximize the score, and pairs involving the newest labels are not covered. The mathematical proof and pinned dependencies were reviewed independently internally, and the exact finite mechanism checker matched its cold replay. The checker complements the asymptotic proof; it does not prove the asymptotics by enumeration. No priority or external review is claimed.
