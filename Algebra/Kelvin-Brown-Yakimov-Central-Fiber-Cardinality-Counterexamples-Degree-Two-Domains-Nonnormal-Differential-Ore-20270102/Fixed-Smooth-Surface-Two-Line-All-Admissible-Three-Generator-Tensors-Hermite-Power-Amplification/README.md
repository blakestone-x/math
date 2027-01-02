# Fixed smooth surfaces realize every admissible two-line Braun tensor table

This is a complete **fixed-center** construction for the single multiplicity-one Braun trace row with a jointly spanning three-dimensional primitive target and a scalar rank-at-most-one locus equal to two distinct projective lines.

The previous variable-normal-center theorem is the exact source and supplies the necessary type G/D/X dimension conditions. The present paper realizes every one of those tables over the actual polynomial ring (k[x,y]) at the origin, for every algebraically closed field in every characteristic. It also gives the fixed local center (k[x,y]_{(x,y)}). The construction combines common square-factor lifts on bent branches (Hermite CRT) and a finite-free power substitution to achieve all allowed inactive dimensions. No extra center coordinates are needed.

- [Paper source](paper.tex): complete proof, including exact target generators, all tensor cases, inactive-direction proof, and tiled prime-order assembly.
- [Executable exact checker](check.js): run `node check.js`. Tests polynomial identities in nine prime fields, both families of bent branches, line intersection, cross-product containment, and finite-free monomial wrap combinatorics. Result: 162,872 checks; diagnostics are not proofs.
- [Verification](VERIFICATION.md): internal audit scope and source status.

Source and comparison: [previous two-line classification](https://github.com/blakestone-x/math/tree/4f50fda60a0826336116cf3ca24656889032e68f/Algebra/Kelvin-Brown-Yakimov-Central-Fiber-Cardinality-Counterexamples-Degree-Two-Domains-Nonnormal-Differential-Ore-20270102/Normal-Three-Generator-Complete-Reducible-Two-Lines-Line-Point-Classification); Braun (1985), DOI 10.1016/0021-8693(85)90020-1; Brown–Yakimov (2018), arXiv:1702.04305.

Build: `pdflatex -interaction=nonstopmode -halt-on-error paper.tex` twice on a complete standard LaTeX installation (amsmath, amssymb, amsthm, geometry, hyperref). Local compile was attempted but the available TeX installation lacked both pdflatex.fmt and the offline Tectonic format resource. No PDF compile or formal verification is claimed.

Scope: split PI orders, not an arbitrary prescribed nonsplit Brauer class; one primitive target, not simultaneous multiple target classification; exact two-line common scalar locus. No external peer review or absolute priority claim.
