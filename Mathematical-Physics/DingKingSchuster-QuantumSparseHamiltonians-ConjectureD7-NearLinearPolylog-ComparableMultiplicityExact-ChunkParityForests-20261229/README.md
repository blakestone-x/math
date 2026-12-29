# Near-linear polylogarithmic sparse Pauli moment requirement (D.7 partial)

Source: [Ding–King–Schuster, arXiv:2611.33128v1](https://arxiv.org/abs/2611.33128), Google Quantum AI et al. Definition D.5 / Conjecture D.7 asks whether pairwise-even crossing partitions satisfy |Z(q,b)| ≤ C^q q!/b!.

- **Comparable profiles:** exact conjectured order for every fixed block-size ratio, including ratios with arbitrary growing multiplicity scales, and arbitrary target pair inversion parity.
- **All profiles:** for every epsilon > 0,
  |Z(q,b)| ≤ C_epsilon^q q!/b! · log(e q)^((1+epsilon)(q−2b)).
- **Direct source D.8 consequence:** replace m ≥ (k/2)^3 with m ≥ A_eta k log(e k)^(2+eta) for every eta > 0 under the other source conditions. This is near-linear rather than cubic in cumulant order.

The novel candidate mechanism is chunk coding by first/extra occurrences and acyclic orientations of prefix co-occurrence graphs with induced-forest averaging. All source four-copy results, pair-parity equivalence, and classical acyclic orientation facts are credited. Full unrestricted D.7 is not solved; no independent full simulation/runtime claim.

[Manuscript](manuscript.pdf) | [LaTeX](manuscript.tex) | [Verification](VERIFICATION.md) | [Small exact sanity check](verify_small.py)
