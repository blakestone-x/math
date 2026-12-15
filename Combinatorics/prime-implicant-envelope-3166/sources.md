# Literature context and exact checks

## Scope and prior-art screen

This packet is standalone: no result about permutation patterns, greedy paths or the graph case is needed for the proof. The key observable is the probability-weighted **maximum** over all maximal safe faces through a point, extended by zero outside the safe set. In particular, a point is not charged once for each face covering it.

Targeted searches on 2026-12-15 UTC used prime implicants of bounded-width CNFs, maximal satisfying subcubes, largest minimal certificates, random satisfying restrictions, private witnesses in weighted product spaces, random subset containment in maximal independent sets and minimal hypergraph transversals. Relevant comparisons:

* [Mossé, Sha and Tan, A Generalization of the Satisfiability Coding Lemma and Its Applications, SAT 2022](https://doi.org/10.4230/LIPIcs.SAT.2022.9). Their Theorem 10 gives an encoding for isolated implicants; §1.2 and Fact 12 discuss prime implicants, including their count and enumeration. The present bound instead tests coverage of a random full assignment by the union of the large prime implicants. No coding or enumeration bound from that paper is needed.
* [Talebanfard, On the Structure and the Number of Prime Implicants of 2-CNFs](https://arxiv.org/abs/1408.2662) concerns structure and extremal counts. [Benson et al., Sensitivity and Query Complexity Under Uncertainty](https://doi.org/10.4230/LIPIcs.MFCS.2025.17) relates prime implicants and implicates to hazard-free decision-tree size. Neither comparison turns the coverage bound here into a count of implicants.
* [Lovett, Wu and Zhang, Decision list compression by mild random restrictions](https://arxiv.org/abs/1909.10658) concerns random restrictions and compression of decision lists, which include CNFs. Here no random restriction leaving free coordinates is sampled: the random object is a complete point, and the maximum is over every prime face containing it.
* [Eppstein, Small Maximal Independent Sets and Faster Exact Graph Coloring](https://doi.org/10.7155/jgaa.00064) studies counting and listing small maximal independent sets. [Schillewaert and Verstraete, Maximal Independent Sets in Set Systems](https://arxiv.org/abs/2611.20167), a recent preprint, studies their existence under local hypotheses. Here the hypergraph is fixed but arbitrary, and we test whether a product-random mask lies in any of the specified maximal sets.

These comparisons identify different observables, not an exhaustive novelty review. No claim of priority, solution of a named open problem, external peer review or formal verification is made.

## Reproduction

```sh
set -eo pipefail
sha256sum -c 3166.sha256
node verify.js | cmp - replay.txt
```

The script needs a JavaScript runtime with BigInt support and no external packages. It enumerates the complete points and coordinate faces directly. It tests primality by checking immediate parent faces, then computes private weights, pointwise maxima, moments, and the lightest-pattern deletion inequalities in rational arithmetic. The general-weight checks range over every family on two bits and all families of at most three patterns in the stated three-bit or mixed-alphabet test spaces, including two dependent laws. The product-law checks also compare the exact envelope before and after discarding dominated cylinders and test the equality criterion.

The constant-weight checks include signed formulas on three bits, graphs and triple systems on four vertices, compatible overlap pairs up to width four at three biases, and two disjoint incident-edge pairs. They enumerate the maximum disjoint defect packing on the tested instances and check the tail inequalities and equality criterion, including threshold zero. The replay records diagnostics, not proof premises.
