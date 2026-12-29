# Exact maximal orbit-selecting de Bruijn cycles for abelian alphabet actions

[Manuscript (PDF)](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](verification.md)

For any finite abelian group acting on a finite alphabet with at least one free letter, cyclic span-n words can select exactly one representative per free n-word orbit for all n≥3. For span two the same full period is possible except precisely when the quotient by the sum of letter stabilizers has a unique nonzero involution and the orbit count divided by the quotient order is odd; then the sharp deficit is one.

The proof is a connected Eulerian orbit quotient with adjustable lifted phases, plus a single-loop deletion repair for the exceptional span. [Mitchell–Wild, arXiv:2612.08836v1](https://arxiv.org/abs/2612.08836) already solves the involution case and is credited; extension is general abelian groups with heterogeneous stabilizers. No nonabelian or free-letter-free generalization claimed.

Two independent audits passed. `node checker.js` and `node independent-checker.js` construct and verify actual cyclic windows in finite exact tests.