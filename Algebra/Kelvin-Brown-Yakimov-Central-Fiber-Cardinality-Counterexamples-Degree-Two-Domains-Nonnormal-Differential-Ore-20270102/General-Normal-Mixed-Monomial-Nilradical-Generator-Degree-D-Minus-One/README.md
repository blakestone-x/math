# Dimension-only nilradical generation for normal mixed monomial fiber cones

For a family of primary monomial ideals in (d) variables whose mixed products are all integrally closed, we prove that the actual (possibly nonreduced) joint fiber cone's ordinary nilradical ideal is generated in total degree at most (d-1). Each surviving nil monomial on (q) coordinates has a nonzero nil divisor of degree at most (q-1). This holds in every characteristic, independently of the number of ideals and Newton weights.

The proof uses a positive fractional coordinate displacement and integral residual on a compact Newton facet. Combining the degree bound with the preceding finite facet-support power bound gives an exact finite algorithm for the nilpotence ideal-power index. An explicit normal ideal in three variables requires degree two: it has no degree-one nil divisor for a surviving degree-two nil label.

- [Manuscript (PDF)](paper.pdf)
- [LaTeX source](paper.tex)
- [Exact finite diagnostic](check.js) and [results](check.json)
- [Verification and limitations](VERIFICATION.md)

Reproduce with `node check.js`. The proof, not the finite diagnostic, establishes the universal bound. No general multiplicity bound, higher-dimensional optimality claim, or arbitrary nonnormal mixed-ideal claim is made.
