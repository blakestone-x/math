# Fathom proof batch 1615

[A logarithmic exception bound for greedy permutation insertion](../OEIS/A371823-logarithmic-exception-bound-1615/theorem.md).

For each fixed k, the number of actual greedy rows through m without all k-deletion patterns is O(m/log m). Outside a single weighted-summable exceptional set there are O(T/log T) such failures in every interval of T rows. The proof prunes the terminal insertion tree by descendant length, paying for local patterns and visible witnesses with heavy-edge branch and death counts.

This strengthens [batch 1606](Fathom-proof-batch-2026-12-12-1606utc.md), which gave density zero with no such rate. It still allows infinitely many failures and does not settle all-row or eventual A371823. The independently audited proof and finite replays are included.
