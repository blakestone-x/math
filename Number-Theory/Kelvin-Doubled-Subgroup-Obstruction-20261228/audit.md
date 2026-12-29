# Independent verification and prior art

Two cold reviewers independently reconstructed the local criterion before reading the proposed proof. Both obtained simple exact coverage from disjoint singleton/pair/triple blocks, and the one-hole alignment forcing a common generator. Both independently derived the count formula by enumerating the same four disjoint classes of exceptional multisets. The proof presented uses the simpler cold reconstruction; the arbitrary-group extension follows from the same sumset lemma, which forces cyclicity of H on failure.

**Independent audit 1:** reconstructed even for arbitrary cyclic H with elementary-two quotient; independently ran exact split-mask enumeration for m=2 through 8. It confirmed 12,353 zero-sum-free multisets, 1,872 omissions, 1,666 exceptions possessing a cyclic-projection zero-sum subsequence, and 828 three-coset exceptions. Every sole omitted point and equation matched, including boundary m=2.

**Independent audit 2:** independently proved the arbitrary H version (incomplete coverage forces cyclicity) and the count by roots of 2x=h. Rather than incremental pruning, enumerated all sorted nonzero multisets at m=2,3,4 via full integer group-ring coefficient multiplication, confirming all 23, 306, and 816 zero-free cases and exceptional counts 12,54,120.

**Director replay:** attached `check.py` executed in Python 3.12.16, exact integer masks and independent implementation, full m=2..8 including count formula assertions and individual omitted points. Rows give m, zero-free multisets, exceptions, exceptions with some cyclic projection zero sum, exceptions using all three nonzero cosets:
```
2 23 12 6 0
3 306 54 46 18
4 816 120 100 48
5 1632 252 228 108
6 1424 216 188 96
7 3960 594 546 270
8 4192 624 552 288
```
Zero discrepancies. Finite checks are supplementary; the proof establishes all orders.

## Attribution and limits

- [Savchev–Chen, Long minimal zero-sum sequences in the group C2⊕C2k](https://math.colgate.edu/~integers/m51/m51.pdf), INTEGERS 12 (2012), A51, pp. 2, 7–12: explicitly uses 2G singleton/pair/triple factorizations and standard block-sum comparisons. Appending minus the total sum of a zero-free length-2m−2 sequence yields a minimal zero-sum sequence of length 2m−1; the prior long minimal sequence classification covers this length for sufficiently large m. Accordingly this is a specialized omission characterization, not a new classification of all these sequences.
- [Chen–Savchev, INTEGERS 14 (2014), A23](https://math.colgate.edu/~integers/o23/o23.pdf), related elementary-two-by-cyclic long-sequence structure.
- [Geroldinger–Yang, Part I](https://arxiv.org/html/2608.19090v1), Theorem 4.7, and [Geroldinger–Wang–Yang, Part II](https://arxiv.org/html/2609.17127v2), Theorem B, Lemma 3.4, §4: prior final-quotient thresholds and subgroup-lifting/common-block mechanisms. Part II asks the unresolved general rank-three or homocyclic problem.
- [Savchev–Chen, long cyclic zero-free sequences](https://arxiv.org/abs/math/0602568) is classical prior; the simple local criterion proof does not need the normalization theorem.

Two prior-art screens found these strong antecedents but no matching exact local omission/count formulation. No exhaustive priority or original named-conjecture solution is asserted. No Lean formalization or external expert review.
