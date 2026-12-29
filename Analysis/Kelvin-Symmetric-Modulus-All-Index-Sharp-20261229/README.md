# Sharp all-index eigenvalue bounds for sums of symmetric matrix moduli

[Manuscript (PDF)](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Verification](VERIFICATION.md) · [Exact rational witness checker](verify.py) · [Actual output](verify-output.txt)

Let X₁,…,Xₘ be d×d complex matrices with |ΣXᵢ|≥I, and let S=Σ(|Xᵢ|+|Xᵢ*|)/2. Order eigenvalues decreasingly. For m≥2, the sharp infimum of the largest eigenvalue λ₁(S) is 1 (attained). For every 2≤j≤d, the exact sharp infimum is

```
inf λ_j(S) = cos(π / ceil(d/(j−1))).
```

Every finite expansive decomposition has a strictly larger eigenvalue for j≥2; the infimum is approached by two explicit real rational matrices whose sum is an orthogonal permutation. The proof converts Schur-complement spectral interlacing into a reciprocal chain governed by a path adjacency eigenvalue, then realizes matching extremal chains by paired rank-one constructions.

This gives exact dimension-by-dimension median constants for the symmetric-modulus portion of Bourin–Lee Question 6.3, beyond Aouichaoui–Lee's already-proved dimension-free 1/2 bound. For example the d=4, j=2 infimum is 1/√2, while their d=3,6 examples are prior. The original manuscript concerns symmetric moduli only; the separate ordinary-modulus companion below resolves the median question as well. Simultaneous attainment of all individual infima is not claimed.

Two independent internal proof audits and exact witness checks passed. Root additionally executed a standalone Fraction checker for 66 cases and 21,736 Gram matrix entries; output retained. Not externally refereed, Lean-formalized or definitive priority.

## Ordinary right-modulus companion: complete median resolution

[Companion (PDF)](Ordinary-Modulus.pdf) · [LaTeX source](Ordinary-Modulus.tex)

Let Q=Σ|Xᵢ| under the same expansiveness condition, order eigenvalues decreasingly, and set r=j−1 for j≥2.

- With exactly two summands, the sharp infimum is 0 for d≤2r; for d>2r it is cos(π/[2(ceil(d/r)−1)]). All these nonleading infima are strict and approached by explicit real decompositions (and real rational approximations).
- With arbitrary m≥2 summands, zero is the exact infimum iff d≤mr. If d>mr, λ_j(Q)>1/√m; the bound is sharp in the first positive band mr<d≤(m+1)r.
- For m=1 or j=1 the sharp infimum is 1, attained.

Together these determine **every median case of the ordinary right-modulus portion of Bourin–Lee Question 6.3**, in dimensions d=2n−1 or 2n and j=n, for every m. Combined with our symmetric-modulus manuscript, both parts now have dimension-specific sharp constants. The prior Aouichaoui–Lee dimension-free symmetric bound and ordinary three-summand zero example are explicitly credited.

The proof uses a common-kernel compression, exact scalar angle-chain and Gram-ladder constructions, controlled scaled Schur inverses, and an exact zero/first-positive-band construction. Two fully independent internal mathematical audits passed, plus a disclosed additional review of the extensions by a prior small-case contributor. Numerical diagnostics support the proof and are not claimed exact certificate arithmetic. No exact result for higher positive bands m≥3 is claimed.
