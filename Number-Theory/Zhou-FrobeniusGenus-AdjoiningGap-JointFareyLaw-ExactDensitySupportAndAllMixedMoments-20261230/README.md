# Joint Frobenius and genus change after adjoining a gap

Answers the concluding question in [Zhou, arXiv:2612.38981v1](https://arxiv.org/abs/2612.38981v1).

For a uniformly chosen gap of a two-generated numerical semigroup, the normalized Frobenius and genus decreases have an explicit **joint Farey mixture** with optimal-order uniform joint CDF error. The density is a finite sum at every positive discrepancy, and the exact support is characterized by a finite-maximization envelope.

The normalized genus decrease has mean ζ(2)ζ(3)/ζ(5)−5/3. Every mixed integer moment is given by a finite combination of depth-two zeta values. The discrepancy of the normalized decreases has an especially simple exact density and closed moment formula, with support [0,1/8].

Zhou's prior marginal Frobenius formula, rate, mean and Apéry construction are credited. The new results are the joint law, genus identity, mixed moments, density and support.

- [Paper](manuscript.pdf)
- [TeX](manuscript.tex)
- [Exact finite diagnostic](checker.py) and [output](checker.out)
- [Verification](VERIFICATION.md)

## Formal finite genus formula

[Lean 4 actual numerical semigroup and Farey genus identities](Lean/FareyGenus/README.md).
