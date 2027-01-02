# Multifold factorizations via cyclic burst-erasure codes

For each prime p≥5 with ord_p(2)=p−1, the irreducible semidirect group (F₂)^(p−1)⋊C_p admits an exact ordered group factorization for every ordered integer factorization of its size. A cycle of affine hyperplanes, lifted using optimal cyclic burst-erasure codes, supplies the previously missing interior prime patterns. A companion covers near-end prime patterns for arbitrary odd p when a+1<ord_p(2).

- [Proof](paper.pdf) and [LaTeX source](paper.tex).
- [Exact supplementary diagnostic](check.py): run `python check.py`, which verifies 260 patterns and 12,036 cyclic shifts across p=5,11,13,19,29,37,53,59,61.
- [Verification and prior-art scope](VERIFICATION.md).

The p=5 order-80 case is known (Kabenyuk Lemmas 6.6, 7.2). The coding theorem is classical (Hollmann–Tolhuizen 2008, Theorem 2.6). This is a new uniform family result, not a solution of Hooshmand's unrestricted factorizable-number question (MO 518284), and not a claim that infinitely many primes satisfy the primitive-root hypothesis. Internal independent checks passed; external priority and peer review remain provisional.
