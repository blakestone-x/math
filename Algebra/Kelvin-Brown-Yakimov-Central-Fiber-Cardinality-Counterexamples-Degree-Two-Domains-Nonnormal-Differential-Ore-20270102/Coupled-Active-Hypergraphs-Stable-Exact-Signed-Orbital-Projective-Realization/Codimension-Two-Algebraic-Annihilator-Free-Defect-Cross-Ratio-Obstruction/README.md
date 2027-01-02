# Algebraic annihilators and free defects do not suffice for fixed-center PI order algebraization

## Result
For every algebraically closed field, including every positive characteristic, we construct two prime PI orders over the completed regular local center k[[x,y,z]]. Their ambient reflexive hulls already algebraize, including an actively ramified quadratic cyclic hull. Their codimension-two defect has smooth algebraic support (x,y), and the hull quotient is a free module over k[[z]]. Even their underlying order modules extend from k[x,y,z]_(x,y,z). Nevertheless **neither order is the completion of any finite torsion-free prime order over that fixed algebraic local center, in any generic Brauer class**.

The obstruction is intrinsic to the finite algebra on the defect line. A radical-cube-zero commutative algebra encodes a four-point pencil cross ratio involving a transcendental factorial-gap series. An algebraization would force an algebraic cross ratio over k(z), contradicting that series. A rank-eight padding in characteristic seven allows trace augmentation to descend without assumptions on separability.

The split example has degree seven (eight in characteristic seven); the ramified ambient chain example has twice that degree. The split example is realized to every finite intrinsic jet by actual polynomial-truncation orders, although the whole completed algebra does not algebraize.

This improves the predecessor [nonalgebraic annihilator obstruction](https://github.com/blakestone-x/math/tree/3c50be90cc329514e5f7ea523cc123ed87d3c0a7/Algebra/Kelvin-Brown-Yakimov-Central-Fiber-Cardinality-Counterexamples-Degree-Two-Domains-Nonnormal-Differential-Ore-20270102/Coupled-Active-Hypergraphs-Stable-Exact-Signed-Orbital-Projective-Realization/Codimension-Two-Defects-Reflexive-Necessity-Nonalgebraizable-Grid). It does not classify all formal defects, assert absolute nonalgebraizability under changes of central coordinates, or claim novelty of pencil theory or general formal algebraization.

## Package
- paper.tex / paper.pdf: statement, complete proof, classical sources and immutable predecessors.
- check.js: finite-field arithmetic diagnostics, rerun with `node check.js`.
- check.log: recorded exact arithmetic execution.
- VERIFICATION.md: independent audit status, finite-check scope and novelty gate.

The theorem is a prose mathematical proof, internally independently audited. The finite diagnostics are illustrations, not proof of transcendence or external peer review.