# Scope, sources and finite checks

This is the one-extra-site cylinder problem, not the minimum linear permutation problem. The present proof uses the local two-window argument for odd thresholds and does not rely on an even-threshold deletion theorem. It claims no prior-art priority or external review.

## References checked 2026-12-14

* [Minimum cylindrical breadth and insertions (2769)](https://github.com/blakestone-x/math/blob/aee1735e7527683880680b994fc853d54c4f5fc8/A371823/minimum-cylindrical-breadth-and-insertions-2769/theorem.md), SHA-256 `c0d2dd288e9f3a87a2ac3a1f3e2fa12e38056c4277b3e2c7689acc72754b9ca6`. This gives the minimum size, the two odd-threshold parents and their toroidal separation. The converse construction here is therefore known; it is the exhaustion of all children at the next size that needs proof.
* D. Bevan, C. Homberger and B. E. Tenner, [Prolific permutations and permuted packings](https://arxiv.org/pdf/1608.06931v3#page=11), JCTA 153 (2018), 98–121. Theorem 2.25 uses the ordinary linear Manhattan breadth. In that setting the minimum size at our threshold is $N-1$, not $N+1$.
* E. Bagno, E. Eisenberg, S. Reches and M. Sigron, [The poset of king permutations on a cylinder](https://arxiv.org/pdf/2006.04268#page=6), §2, for the cyclic breadth distinction and the different requirement that deleted patterns remain kings. That extra requirement is not imposed here.
* T. B. Hughes, [Minimal k-prolific permutations for every odd k](https://mathdiscoveries.org/clearproof/minimal-prolific-permutations), for comparison with the minimum ordinary odd-threshold classification. Our cylinder at two sites above the linear minimum is not that classification.

A search including cylindrical and cyclic breadth, near-minimum prolific permutations, interleaver spread and maximin Manhattan Latin hypercube constructions did not identify this exact one-extra-site statement. That is not evidence sufficient for a historical priority claim.

## Reproduction

```sh
sha256sum -c 2783.sha256
python3 -IB verify.py > check.txt
cmp check.txt replay.txt
```

No dependencies beyond Python 3. Assertions must be enabled. The proof for all odd thresholds at least five is analytic. The finite check assigns positions to successive labels, fixing label zero at position zero. Each next site is free and must satisfy the lower bound against precisely the potentially constraining labels (differences at most $r-2$); at greater differences distinct positions automatically suffice. This enumerates all normalized solutions without dividing out reflection.

For $r=5,7,9$ the checker compares the entire set of solutions with the four predicted words and directly recomputes the breadth after deleting the maximum. It also checks the stronger local statement on **all** admissible partial words of $3t+1$ labels on the same circle, before asking whether the permutation can be completed. For these prefixes it reads both common-edge assignments, checks their defects and endpoint alternatives, and tests the local stride systems directly. The three-label threshold on six sites is a negative control outside the theorem.
