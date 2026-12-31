# Higher Cartier ranks and factorized BT1 pattern multiplicities for quotient Hermitian curves

For the maximal curves with affine model (y^q+y=x^{(q+1)/t}), (q=p^e), (`t` divides `q+1`), ((q+1)/t≥2), the paper gives exact residue-coefficient and finite Fourier formulas for every power of Cartier and for all sign-pattern multiplicities of the Jacobian's (p)-torsion. In particular the Cartier nilpotence index equals (e), including every positive-genus proper quotient.

The formulas use integer digit-factor products, with arithmetic-operation complexity (O(ept+t)) per rank and (O(ept)) per individual pattern; no bit-complexity or efficient simultaneous enumeration claim.

## Scope and sources
- [Mahyar Shafighi, arXiv:2612.44076v1](https://arxiv.org/abs/2612.44076): the closed (a)-number formula, character labels, monomial arrows, digit-rotation arithmetic and first-order Fourier computation are prior.
- [Pries and Weir, arXiv:1302.6261v2](https://arxiv.org/abs/1302.6261): all ranks and Ekedahl–Oort type of full Hermitian curves ((t=1)).
- [Pries and Ulmer, arXiv:2010.15160v2](https://arxiv.org/abs/2010.15160): general character-orbit determination for Fermat and quotient families, cyclic word classification, pattern methods. We do not claim the first abstract determination of the group scheme.
- [Marie Frank vom Braucke, arXiv:2609.08565v1](https://arxiv.org/abs/2609.08565): earlier first-Cartier results for Fermat-type function fields and subfields.

The contribution is the explicit proper-quotient higher-iterate formula, exact nilpotence, and factorized arbitrary-pattern counts. Absolute priority is not asserted. The statement concerns (J[p]), not higher truncations (J[p^n]).

## Files
- `manuscript.tex`: standalone proof.
- `check.js`: exact integer/residue diagnostic, run with Node.js.
- `VERIFICATION.md`: proof-audit and diagnostic scope.
