# Pinned dependencies and reproduction

- **Hierarchy (1680)**: [exact theorem](https://github.com/blakestone-x/math/blob/520174bdc04f783d641ee0ed4f75891556539c88/Random-Permutation-Patterns/prime-divisibility-threshold-hierarchy-1680/theorem.md).
- **Inversion (1681)**: [exact theorem](https://github.com/blakestone-x/math/blob/520174bdc04f783d641ee0ed4f75891556539c88/Random-Permutation-Patterns/sparse-all-order-centering-1681/theorem.md).
- **Single (1692)**: [exact theorem](https://github.com/blakestone-x/math/blob/520174bdc04f783d641ee0ed4f75891556539c88/Random-Permutation-Patterns/prime-valuation-gaussian-1692/theorem.md).
- **Mixed (1700)**: [exact theorem](https://github.com/blakestone-x/math/blob/520174bdc04f783d641ee0ed4f75891556539c88/Random-Permutation-Patterns/typical-host-mixed-prime-factorization-1700/theorem.md).

The four theorem bytes at that commit match the SHA-256 identifiers in §2 of the [frozen statement](theorem.md). The references in §10 are for context; the withdrawn arXiv:2601.13194 preprint is not used as a theorem or proof input.

Run `python3 -IB verify.py | diff -u replay.txt -` from this directory. The [independent audit](independent-audit.md) records its separate finite guard tests. The fixed-cost computations certify the tabulated cases, not the limiting estimates, which are argued in the theorem.
