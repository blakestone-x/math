# Shifted rainbow Schur numbers: a counterfamily, corrected bounds and exact initial range

**Status:** independently internally audited correction of a specific preprint theorem.

Moun–Budden (arXiv:2612.43204v1, Theorem 1) assert RS(n,x+y+c=z)=floor(log₂(n+c))+2 for c≥1,n≥c+3, using exact surjective colorings and pairwise distinct rainbow variables. At n=c+3 only the triple {1,2,n} is eligible: merging colors on 1 and 2 proves RS=n=c+3, contradicting their formula for every c≥2.

The corrected exact initial range is RS=c+3 for c+3≤n≤3c+3, and also at n=3c+4 when c≥2 (A=2 exception handled). The paper proves general residue-palette upper and elementary shifted-valuation/largest-elements lower bounds, and identifies two unsupported steps in the source proof. A separate weakened two-color threshold is derived below the source's high-n threshold, with source high-range result credited. No exact unrestricted three-color threshold outside this range is claimed.

- [Manuscript PDF](manuscript.pdf)
- [LaTeX source](manuscript.tex)
- [Verification](VERIFICATION.md)
