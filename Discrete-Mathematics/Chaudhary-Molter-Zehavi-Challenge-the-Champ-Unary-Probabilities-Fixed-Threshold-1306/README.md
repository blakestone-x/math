# Unary-probability challenge-the-champ bribery at fixed threshold one half

The mathematical decision problem posed by Chaudhary, Molter and Zehavi (IJCAI 2024; JAIR 2025) asks whether challenge-the-champ tournament bribery remains NP-hard when probabilities are written in unary and prices in binary.

The main result is **NP-completeness with the threshold fixed at 1/2, every individual probability numerator and denominator in unary, and at most one positive-cost option per challenger**. The reduction combines exact cover, distinct small prime ratios, certified rational log truncation, and a telescoping sequence of fixed-probability challengers.

A separate result treats Mattei et al.'s original common unary probability grid with unrestricted binary rational threshold; this is already implied by earlier product-knapsack work and is fully credited. The paper does **not** assert the simultaneous common-grid and fixed-threshold version, and does not claim novelty for unary-profit product knapsack.

## Files

- [Paper PDF](paper.pdf) and [LaTeX source](paper.tex).
- [First independent mathematical audit](applied-cold-audit.md) and [second independent mathematical audit](independent-cold-audit.md).
- [Exact Python Fraction backstop](check.py) and [replay](replay.txt), supplementing the proof.
- [Primary-source and prior-art note](PRIOR-ART.md).
- [SHA-256 manifest](SHA256SUMS).

Two independent internal cold reviews passed the exact frozen paper. This is not external peer review, Lean formalization, or comprehensive priority certification.
