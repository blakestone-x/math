# Full proof of FKK Conjecture 2.23

**Arbitrary twisted density tensors over the positive Witt algebra are Noetherian and have rational graded submodule Hilbert series.**

This proves the complete conjecture of [Feigin–Kanel-Belov–Khoroshkin, arXiv:2211.08510v4, §2.6, Conjecture 2.23](https://arxiv.org/html/2211.08510v4), including all ranks and all complex nonintegral twists.

The theorem is stronger: arbitrary finite-dimensional, flat constant **matrix** logarithmic residue systems satisfying the infinitesimal braid relations are permitted. For a polynomial tensor in r variables, every submodule has a finite generating set under PBW degree at most 2r. Each graded submodule has a Hilbert series with denominator dividing the standard product of (1−t^j) for 1≤j≤r.

## Proof architecture

- At weight zero, replace the invalid twisted diagonal inversion by a rational quotient and valuation argument.
- At weight one, retain the nonzero polynomial de Rham cokernel. After an integer shift it has a finite free lattice over the remaining variables. An exact polynomial-primitive computation identifies its logarithmic matrix residues; this permits induction in one fewer variable.
- Collision strata preserve the flat matrix class after an invariant eigenvalue filtration, making the induction close at all ranks and twists.

The matrix residue formula itself is prior: [Hiroe, arXiv:2612.15951v1, Proposition 2.7](https://arxiv.org/html/2612.15951v1) gives it explicitly in the cochain convention, crediting Aomoto and Terasoma. We use it in a polynomial-lattice argument at arbitrary resonances rather than assert a new Gauss–Manin recurrence.

## Files

- `paper.tex` — complete proof
- `checker.js` — optional independent exact integer diagnostic of noncommuting matrix residue identities; run with Node
- `VERIFICATION.md` — independent checks, scope and source attribution

Two independent internal analytic checks passed. External peer review and Lean formalization have not been performed. The checker is diagnostic; the theorem rests on the complete analytic argument.


[Standalone manuscript (PDF)](paper.pdf) · [LaTeX source](paper.tex) · [Verification](VERIFICATION.md).

[Relative fixed matrix twists and uniform higher homology](Relative-Fixed-Matrix-Twists-Uniform-Homology/README.md).
