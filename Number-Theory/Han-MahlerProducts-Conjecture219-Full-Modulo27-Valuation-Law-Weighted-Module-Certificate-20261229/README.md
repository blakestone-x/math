# Han Conjecture 2.19: exact modulo-27 Hankel valuation law

**Complete proof of the literal revised conjecture.** For any integer multiplier with constant term 1 and polynomial residue ρ ≡ 1−x+x⁴+3x⁵+2x⁶ (mod 27), set G(x)=∏ρ(x^(3^j)) and F=xG. For every n≥2, the exact 3-adic valuation of H_n(F) is 2 when n≡1 (mod 27), 1 when n≡10 or 19 (mod 27), and 0 otherwise. In particular all such determinants are nonzero. The excluded index n=1 is a forced zero.

- Primary source: [Han, arXiv:2612.42464v1](https://arxiv.org/abs/2612.42464v1), Part K §7 and Conjecture 2.19, revised author PDF p275, Dec 29 commit `6029029c000933f10a6c16752549b6304736d0b7`.
- [Complete proof PDF](paper.pdf) and [LaTeX](paper.tex).
- Run `node verify.js` (Node.js; no external packages) for the exact finite weighted-module certificate. Every accepted digit word is checked through a finite invariant span, not a bounded sample of determinant indices.
- Run `python verify_independent.py` (Python 3, NumPy, SciPy, SymPy) for the separately reconstructed exact certificate. [Independent reconstruction and finite checks](independent-audit/README.md) and [alternative closure and direct checks](science-audit/README.md).
- [Verification](VERIFICATION.md): two independent mathematical audits, two independently reproduced all-word closure methods, exact determinant corroboration, direct priority screening.
- [Lean generic reachable-module proof](lean/reachability/README.md): seven declarations, 14 standard-or-fewer reports. The concrete matrix data and full theorem are independently executable/prose, not end-to-end Lean formalized.

The contribution is the evaluated modulo-27 law using Chebyshev lifts, isotropic Schur correction and all-word weighted module certificates, not a first claim for classical continued fractions, Cartier identities or modulo-9 methods. AI-assisted. Priority is provisional and internal checks are not external peer review. No other conjecture is claimed.

**Second actual Lean component:** [Schur isotropy and exact valuation deduction](lean/schur/README.md), seven declarations and 14 standard-only reports. The all-index deduction assumes the certificate-derived normal-index, congruence, scalar and cross premises; the literal data are independently executable, not kernel-verified.
