# True elementary-abelian prime-square normalizations need not be Cohen–Macaulay in unramified mixed characteristic

**Theorem.** For every odd prime p, there is a genuine Galois extension with group C_p × C_p of the fraction field of the excellent unramified four-dimensional regular complete local ring W(k)[[X,Y,Z]], with algebraically closed characteristic-p residue field, whose normalization has projective dimension exactly one (depth three), hence is not Cohen–Macaulay.

Three cyclotomic horizontal inertia lines produce a weighted multi-degree coefficient lattice. The rank deficit of their low total-degree moment functions gives a nonzero torsion class in the top generator quotient and proves the normalization needs more generators than its rank. A degreewise Koszul proof gives exact depth and faithful reflexive base change descends projective dimension one, giving a non-CM field normalization over the actual unramified base, not merely a radical field that becomes Galois after adjoining roots of unity.

This is complementary to the preceding [true degree-p Galois freeness theorem](https://github.com/blakestone-x/math/commit/883af6920aa16c4063d5b644f9bb8af4add009db). It is distinct from the earlier [odd-prime biradical result](https://arxiv.org/pdf/2103.12008v2) and the [characteristic-two biquadratic example](https://arxiv.org/pdf/2103.12023v2) of Sridhar. No dimension-three odd-prime example or full higher-order wild-group classification is claimed.

- [Seven-page complete proof](paper.pdf) · [Source](paper.tex) · [Verification](VERIFICATION.md)
- Finite diagnostic: `node check_three_lines.js` · [Output](diagnostic.log)

The exact finite diagnostic is only a check of the moment deficit at small primes; the mathematical proof is uniform. Internal independent mathematical review; external review and priority provisional.
