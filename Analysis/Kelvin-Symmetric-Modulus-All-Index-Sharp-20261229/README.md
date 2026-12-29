# Sharp all-index eigenvalue bounds for sums of symmetric matrix moduli

[Manuscript (PDF)](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Verification](VERIFICATION.md) · [Exact rational witness checker](verify.py) · [Actual output](verify-output.txt)

Let X₁,…,Xₘ be d×d complex matrices with |ΣXᵢ|≥I, and let S=Σ(|Xᵢ|+|Xᵢ*|)/2. Order eigenvalues decreasingly. For m≥2, the sharp infimum of the largest eigenvalue λ₁(S) is 1 (attained). For every 2≤j≤d, the exact sharp infimum is

```
inf λ_j(S) = cos(π / ceil(d/(j−1))).
```

Every finite expansive decomposition has a strictly larger eigenvalue for j≥2; the infimum is approached by two explicit real rational matrices whose sum is an orthogonal permutation. The proof converts Schur-complement spectral interlacing into a reciprocal chain governed by a path adjacency eigenvalue, then realizes matching extremal chains by paired rank-one constructions.

This gives exact dimension-by-dimension median constants for the symmetric-modulus portion of Bourin–Lee Question 6.3, beyond Aouichaoui–Lee's already-proved dimension-free 1/2 bound. For example the d=4, j=2 infimum is 1/√2, while their d=3,6 examples are prior. No claim about the ordinary right-modulus problem or simultaneous attainment of all individual infima.

Two independent internal proof audits and exact witness checks passed. Root additionally executed a standalone Fraction checker for 66 cases and 21,736 Gram matrix entries; output retained. Not externally refereed, Lean-formalized or definitive priority.
