# Independent internal audit and exact checks

A persistent Astra referee checked the frozen theorem SHA-256 `7255f58e5cfaa99f3f7c5d37b7e09e49c01777b125db5b04a5c52197cb3b112a` against the original [Grynkiewicz–Wang preprint](https://arxiv.org/html/2601.17922v1), including the strict threshold of Theorem 1.8, exact Kneser sumset formula, and deficit estimate (1.8). Verdict: PASS. An independent derivation checked the four complement rows, threshold interpolation, stabilization at the optimizing threshold, endpoint ties, periodic-hull bookkeeping, and transfer back from finite models.

Replaying the attached exact checker matched the recorded output: 767,331 threshold tests across the abelian groups through order 12, with 91,754 positive deficits. Of these 91,750 fell in the theorem's region, including 2,966 outside the original threshold test; all covered cases passed. The four outside the theorem were not presented as failures of the scalar conjecture.

The checker also verifies 97 cases of an unbounded family with balanced dual thresholds where the interpolation applies and the original strict threshold does not: take the cyclic group of order 18j, the subgroup of multiples of 6 of order 3j, B as its first two cosets, A as B plus any j points of the next coset, and t=2j. For j≥4, the deficit is j², whereas the new sufficient cutoff is at most (2j−1)²/4 and the original cutoff is at least j².

This is an enlarged verified range for the scalar inequalities, not a settlement of the full numerical problem or a restoration of the false structural conjunction. Internal mathematical review is not external peer review or formal verification.
