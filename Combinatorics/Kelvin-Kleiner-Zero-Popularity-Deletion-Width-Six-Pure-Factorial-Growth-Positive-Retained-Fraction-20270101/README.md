# Zero-popularity deletion with factorial growth and positive retained fraction

We construct consecutive permutation avoidance classes at **every fixed width m ≥ 6** in which a pattern appearing at most once has limiting popularity zero, yet deleting it changes every surviving pattern frequency in each of two complementary recurrent components. All limiting frequencies exist. Both the original and deleted counts have exact equivalent forms `c₁ n! λ^(n−m+1)` and `c₂ n! λ^(n−m+1)`, with λ > 0 and 0 < c₂ < c₁. In particular, a strictly positive fraction survives deletion.

This is a strengthening of, not a first solution to, the growth-only part of Kleiner's question: Zixuan He's WRS-P010229-v1 (December 18, 2026), Theorem 2, already gives a width-41 factorial-size counterexample with all limiting frequencies, but with vanishing retained fraction due to polynomial prefactors. His Theorem 1 already establishes growth equality and the differentiable-pressure preservation criterion. We explicitly credit these, the original Kleiner and Hassler–Kirgizov sources, and established transfer methods.

- [Paper (PDF)](paper.pdf)
- [LaTeX](paper.tex)
- [Verification and prior-art checks](VERIFICATION.md)
- [Exact finite diagnostic](checker.py): run `python3 checker.py`; compare [recorded output](checker-output.txt).

The proof is analytic at every width ≥6; finite checks are corroboration, not proof. No minimal-width claim, no irreducible full transfer-operator claim, and no claimed priority for the general factorial-growth counterexample.
