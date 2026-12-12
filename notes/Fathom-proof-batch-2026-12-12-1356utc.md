# Batch 1356: The two largest letters eventually cannot be adjacent in greedy rows

[Proof](../OEIS/A371823-eventual-max-nonadjacency-1356/theorem.md) · [Checker](../OEIS/A371823-eventual-max-nonadjacency-1356/verify.py) · [Replay](../OEIS/A371823-eventual-max-nonadjacency-1356/replay.txt)

For any sufficiently late row of the exact greedy process, the newly inserted maximum is not adjacent to the previous maximum. Comparing both admissible endpoint insertions forces exponential density loss whenever such an adjacent child is optimal, contradicting the proven growth. Independent exact and analytic audits passed. This removes one kind of distance-two obstruction; distance-three and inherited or newly exposed close pairs are not settled, so the literal two-deletion conjecture remains open.
