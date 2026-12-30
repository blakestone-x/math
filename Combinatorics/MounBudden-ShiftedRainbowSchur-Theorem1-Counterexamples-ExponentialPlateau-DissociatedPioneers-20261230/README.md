# Shifted Rainbow Schur Numbers: Counterexamples, an Exponential Plateau, and Distinct Subset Sums

[Manuscript (PDF)](manuscript.pdf) · [TeX](manuscript.tex) · [Finite checker](check.cpp) · [Verification](VERIFICATION.md)

Moun and Budden's Theorem 1 in [arXiv:2612.43204v1](https://arxiv.org/html/2612.43204v1) proposes a logarithmic formula for the rainbow Schur number of x+y+c=z. The formula fails for every c≥2, already at n=c+3, where the exact answer is n.

The corrected formula for every n≥c+3 and c=1,2,3,4 is

**RS(n,E₃ᶜ) = max(c+3, ⌊log₂(n+c)⌋+2).**

For every positive shift the answer is c+3 on the full range c+3≤n≤3c+3. Write a=c+1 and b=n+c. For a≥16 this plateau continues at least until b reaches 2^(a+2)/sqrt(12 log₂(2a)+1). The transition threshold in b is between this quantity and 2^(a+1).

For all shifts and interval lengths, the displayed max formula approximates the true answer with additive error O(log log(c+3)). This follows from the first-occurrence reflection dichotomy and a signed-sum argument forcing distinct subset sums, followed by the classical Erdős–Moser variance bound.

The exact all-shift formula beyond the stated ranges remains open here. The separate source results for m≥4 and weakened rainbow numbers are not addressed.

[Lean 4: exact plateau, pioneer bounds and finite subset-sum dissociation](Lean/MounBudden/README.md).
