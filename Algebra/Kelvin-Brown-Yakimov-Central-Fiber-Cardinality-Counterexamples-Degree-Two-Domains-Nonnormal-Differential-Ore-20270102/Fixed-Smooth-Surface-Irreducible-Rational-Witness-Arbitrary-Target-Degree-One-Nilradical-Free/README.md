# Irreducible rational witnesses for fixed smooth surface PI tensor realization

An exact **arbitrary-target-dimension** criterion for one-target binary, single multiplicity-one Braun trace-row tables with prescribed irreducible projective target support and no degree-one nilpotents in designated corner fiber cones.

A prescribed support works over the fixed smooth surface \(k[x,y]\) at the origin, or \(k[x,y]_{(x,y)}\), precisely when it is a nondegenerate rational projective curve in the common scalar rank-at-most-one locus, meeting the annihilator of every component with inactive source directions. The construction realizes the **full homogeneous coordinate ring of that curve** as the target fiber cone, not just its reduction. Arbitrary allowed inactive directions are added without creating degree-one nilpotents, using Hermite interpolation and a tame power substitution. Every algebraically closed field and characteristic is covered.

- **[Paper](paper.pdf)** and [source](paper.tex): exact necessity, homogeneous binary rank-one factorization, prime-to-characteristic line restrictions proving every nonzero combined source class survives all powers, and exact prime PI/order trace-row assembly.
- [Checker](check.js): run `node check.js`. Deterministic exact finite CRT, rank-one product, and distinct-line/power residue tests across ten prime fields. 413,295 checks passed. These diagnostics are not a substitute for the proof.
- [Verification](VERIFICATION.md): source pins, recent prior-art screening, proof audits, and reproducible compilation evidence.

This builds on the variable-normal nilradical-free criterion, the fixed smooth surface reduced-support theorem, and the independently completed [all three-generator one-target normal-center criterion over a fixed surface](https://github.com/blakestone-x/math/tree/95d4c0c72b955084c6fb86f83b4fdffc82e2b03d/Algebra/Kelvin-Brown-Yakimov-Central-Fiber-Cardinality-Counterexamples-Degree-Two-Domains-Nonnormal-Differential-Ore-20270102/Fixed-Smooth-Surface-Single-Line-Complete-Three-Generator-Tensor-Classification). The paper also gives a credited illustrative elliptic obstruction at target dimension four, showing why arbitrary normal centers and fixed smooth surfaces cannot have the same unrestricted criterion in all dimensions.

Scope: one primitive target; prespecified irreducible rational support; no general characterization of reducible supports, arbitrary nilpotent target cones, shared multiple targets, or prescribed nonsplit Brauer classes. No external peer-review or absolute originality claim.

