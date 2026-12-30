# Verification report

## Exact theorem scope

For finite connected simple bipartite cacti on n≥2, adjacency Hamiltonian and global simultaneous transition probabilities: exact uniform mixing iff K₂, K₁,₃, C₄. For all trees, analogous classification even for epsilon global mixing; multicyclic bipartite cacti fail epsilon mixing. The parity and automorphism support bounds hold for arbitrary bipartite and arbitrary unweighted graphs respectively. The weighted integer bipartite parity statement is a separate direct extension only. No epsilon exclusion is claimed for the corona of an even cycle; no first positive mixing examples or local mixing classification.

## Independent mathematical review

- Root analytical review, 30 December 2026: PASS. Independently reconstructed Gaussian reduction modulo (1+i), quantitative rounding and triangle estimates, automorphism support bound, longest-path twin obstruction, core and terminal-block reflection construction, corona spectral-ratio exclusion, and exact positive times. Checked primary Monterde and Balani sources.
- Near-term independent analytical review, 30 December 2026: PASS. Independently reconstructed every proof step, including ties in rounding, weighted row-sum extension, positivity of all denominators, disjoint moved sets, the no-base-one exception in Gelfond–Schneider, and the exact versus epsilon distinction. Checked source Cao–Luo Theorem 1.2, Monterde Corollaries 12,20,28 and Theorem 15, and Balani Theorem 1.1/Corollary 1.2.
- Author compiled the argument independently and repeated the deterministic combinatorial checker. Neither review is external peer review or proof of priority.

## Reproducible finite checks

Run `python3 cactus_qwalk_diag.py` with the Python standard library only.

The checker exhaustively enumerates all labeled simple connected bipartite cacti of order 2 through 6, then runs 1,000 seeded cactus constructions, some with automatic parity adjustment, and tests the structural case split. Every generated reflection used in the terminal-block branch is checked as an exact adjacency-preserving permutation, and at least one is asserted to move fewer than half the vertices. The finite checks do not evaluate quantum dynamics and are not substitutes for proof. The deterministic seed is 20261230.

Replay output:

```
labeled n<=6 {'known small': 8, 'parity': 2480, 'twins': 96, 'cycle': 60}
random cactus {'twins': 132, 'parity': 328, 'known small': 33, 'corona': 74, 'small reflection': 402, 'cycle': 31}
```

This covers 2,644 labeled graphs plus 1,000 seeded constructions. The retained script SHA-256 is `17989ed88e751dd94927e041c8d2de7d176a046b40e6f15d82664746651cb82a`.

## Primary sources and priority boundaries

- [Cao–Luo, arXiv:2612.46170v1](https://arxiv.org/html/2612.46170v1), 29 December 2026, Theorem 1.2 and Section 3.1: regular bipartite integrality and rational normalized mixing times. Section 6 leaves the general cubelike problem open, not this cactus classification. The packet is a companion, not a second independent source count.
- [Monterde, arXiv:2603.20977v1](https://arxiv.org/html/2603.20977v1), 21 March 2026, notably Corollaries 12,20,24,26–28 and Theorems 13,15,17: local twin obstruction, partial tree/unicyclic results, and restricted no-degree-two tree exclusion. Corollary 20's degree term is multiplied by n/2, hence does not impose uniform degree parity for orders divisible by four. Credit the prior twin and restricted tree results.
- [Godsil–Mullin–Roy, 2017](https://doi.org/10.37236/4745) and [Godsil–Zhan, 2017](https://www.combinatorics.org/ojs/index.php/eljc/article/view/v24i3p20): earlier Hadamard, cycle, star and positive cases.
- [Godsil Kyoto lectures](https://www.math.uwaterloo.ca/~cgodsil/pdfs/kyoto.pdf) and [Coutinho–Godsil, 2021, Section 17](https://www.math.uwaterloo.ca/~cgodsil/quagmire/QuantumWalks/pdfs/GrfSpc3.pdf): spectral-ratio principle is earlier.
- [Balani, arXiv:2612.33602v2](https://arxiv.org/abs/2612.33602v2), December 23, even-cycle unconditional quantitative epsilon result; credited.

Targeted current and rolling-90-day searches, older equivalent formulations, and registry/index screening did not reveal the exact full all-tree/all-cactus classification or the global parity/support inequalities. The searches included cactus, tree, claw, degree parity, automorphism support, unicyclic/corona, and Monterde follow-ups. Earlier local/weighted/partial results were identified and credited. External originality is provisional. No external correspondence, submission or claim of journal peer review.

Release replay of retained diagnostic reproduced the reported counts; these are not additional independent fixture counts.
