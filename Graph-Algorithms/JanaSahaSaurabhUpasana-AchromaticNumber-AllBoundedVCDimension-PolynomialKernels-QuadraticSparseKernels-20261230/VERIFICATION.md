# Verification record

## Mathematical audit

The frozen proof, the explicit integer Ramsey threshold, the quadratic/near-quadratic star-forest capacity and heavy-center argument, and the final sampled-capacity degeneracy refinement each received two independent mathematical audits. The audits reconstructed the relevant mechanisms, including:

- simultaneous false-twin cap and stability of classes;
- exact Hons switch matrix (paired row/column index restriction) and first homogenization; proper independent sides, semi-independent matching, threshold exponents;
- capped star capacity: each wasteful star exhausts a previously active color, at most (k) such steps;
- marked vertices and heavy centers; all unmarked vertices have full neighborhoods contained in the heavy set;
- nowhere dense exponents, radius-one trace bound and edge-list bit encoding;
- sampled independent cover class, linear lower bound for expected capped capacity, high/low degree counts;
- matching-conflict independent set and biclique-free counting.

The primary source was checked at its actual question and theorem statements (ISAAC 2025.42, §1.1 and §6); Hons' actual preprint v2 Corollary 1 and Lemmas 2–3, and the optional Sun–Wang–Zeng Theorem 1.2, were checked directly. Prior-art screening included the exact source and title in the current repository and live WRS index of 14,045 records, followed by focused historical/current searches for achromatic kernels on bounded VC-dimension, bounded expansion, nowhere dense and fixed-degeneracy classes. The original kernel/partial-coloring lemmas and the Ramsey, sparse graph and induced-matching antecedents are credited in the paper. No unrestricted polynomial-kernel or new generic Ramsey claim is made.

## Reproducible finite diagnostics

Run:
```sh
node verify.js
```

The checker independently enumerates all simple labeled graphs of order one through six and computes the achromatic number by brute proper color-class partitions. It verifies the decision-equivalence of capped twins and stability of neighborhood classes. It also tests the capped-star greedy proof for deterministic pseudorandom capacity sequences, exhaustively checks the sampled-capacity inequality on all bipartite graphs with both sides of size at most four, and tests the explicit switch construction on bounded-shatter families of columns.

See [verification.log](verification.log) for the exact replay counts. These finite checks exercise proof mechanisms rather than substitute for the universal proof or the external combinatorial theorems.
