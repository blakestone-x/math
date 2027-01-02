# Fixed smooth surface realization of single-line Braun tensor tables

The normal-center single-line tensor classification previously used variable normal complete-intersection centers of increasing dimension. This proof realizes all its admissible tables simultaneously over **the fixed polynomial center \(k[x,y]\)** at the origin (and the same fixed regular local center), with one multiplicity-one trace row, a jointly spanning three-dimensional primitive target, and the common scalar rank-one locus a line. Every algebraically closed field and every characteristic is covered.

**Combined classification:** Corollary 1 now combines this construction, the companion two-line construction, and the precisely pinned earlier low-image, smooth-conic and full-projective results. Every realizable binary, one-target, target-dimension-three, multiplicity-one Braun table over some normal affine center is already realizable over the fixed smooth polynomial surface. No arbitrary multiple-target or prescribed nonsplit Brauer-class conclusion.

- [Paper](paper.tex): complete characteristic-free construction. The socle of \(k[X,Y]/(X^D,Y^D)\) supplies both tangent products, a degree comparison preserves missing target elements, reciprocal monomials handle all projected-zero scalar ranks, and finite-free substitution realizes arbitrary allowable inactive source dimensions.
- [Exact diagnostic](check.js): run `node check.js`. Uses inseparable prime-power binary factorization, separable prime-field factors, all tangent base coefficients in nine prime fields, and exhaustive scalar-rank index budgets in finite dimensions. 694,747 exact checks passed.
- [Verification](VERIFICATION.md): scope, source status and internal audit receipts.

Predecessor: [single-line normal-center classification, pin 87255ff6410](https://github.com/blakestone-x/math/tree/87255ff6410b041a3cfae292d3f9ba95fb626012/Algebra/Kelvin-Brown-Yakimov-Central-Fiber-Cardinality-Counterexamples-Degree-Two-Domains-Nonnormal-Differential-Ore-20270102/Normal-Three-Generator-Single-Line-Complete-Intersection-Exact-Classification). The predecessor supplies the necessary conditions and exact type classifications; the fixed smooth simultaneous realization is this contribution.

Build the paper with standard LaTeX (`pdflatex -interaction=nonstopmode -halt-on-error paper.tex` twice). Local compiler status belongs in verification. Scope: one primitive target, split PI orders; no arbitrary multi-target or prescribed nonsplit Brauer-class classification; no external peer review or absolute priority claim.
