# Complete congruence classification for the self-quotient correction

Gaba's source [arXiv:2612.45192v1](https://arxiv.org/abs/2612.45192v1), Section 13, asks which squarefree m have the entire bounded class-number correction C_m(q) determined by the residue of the prime q modulo a fixed integer.

**Theorem:** exactly m = 1, 2, 3, 5. Unconditionally. For all other squarefree m, every congruence-only exact-value predictor has positive error density, with a uniform positive lower bound across all moduli for that fixed m.

The paper also supplies an exact formula for the optimal error over every finite modulus, in terms of the largest correction-value multiplicity in each coset of the commutator subgroup of the source's finite Galois group. It is attained by a modulus whose cyclotomic field contains the maximal abelian subfield.

[Standalone proof](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Integer verifier](verify.py) · [Verification output](verification.txt).

## Evidence and scope
The proof uses the source Theorems A–C and its extremal discriminant construction. For prime m, simultaneous maximal Frobenius values prevent cancellation, and Voight (Proposition 8.1) gives an unconditional upper bound of 103 imaginary quadratic order discriminants with class group exponent dividing two, without assuming the exact idoneal list or GRH. For composite squarefree m, a unique extremal repeated class gives a nonzero primitive dihedral character coefficient which cannot cancel across orders. The exact integer script checks every prime below 53, including the full discriminant lists for 2, 3, and 5.

The source already gives m=2 modulo 105 and sharp parity-prediction error for m=6. Neither is claimed as new. No general parity classification is asserted. Two independent internal mathematical reconstructions; no Lean formalization or outside peer review claimed. Exact recent and historical source and registry searches found no matching full classification; priority remains provisional.
