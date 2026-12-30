# Base-two exact graph edit distance algorithms

Bülte–Mayer–Müller–Mutzel ([ISAAC 2026](https://doi.org/10.4230/LIPIcs.ISAAC.2026.14)) give O*((4+ε)^n) time and polynomial space under strictly sublinear balanced separators, and ask about faster dynamic programming.

* **Arbitrary binary rational costs:** exact O*((2+ε)^n) time and exponential space, with a constructive optimum map.
* **Polynomially bounded integer costs:** exact O*((2+ε)^n) time and **polynomial space** across the same separator classes; exact O*(2^n) time and polynomial space at fixed treewidth.

The mechanism is a global insertion-cost baseline that makes the objective sparse, followed by subset-frontier optimization or noninjective separator counting plus classical inclusion–exclusion. Amini–Fomin–Saurabh's homomorphism-counting approach is explicitly credited. No claim is made for arbitrary binary costs with polynomial-space base two.

[Manuscript (PDF)](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Verification](VERIFICATION.md)
