Compressed periodic Euler-type partition admissibility
================================================

Starting with Aydemir's [arXiv:2612.49489v1](https://arxiv.org/html/2612.49489v1), the paper gives an exact bit-polynomial test for arbitrary-height divisor tables modulo M=R q^ell, polynomial in R, ell, log q. Prime q covers all gcd-class unions; composite q uses the grouped convention. No scan over q or M. Signed carry Gram matrices decide binary coefficients of the unique multiplicity series, including eventual periodic tails. Random access uses the same local formulas.

For fixed R, ell and table, admissibility as q varies is eventually a union of unit residue classes modulo R. In each class either every q>4BR works or at most ell(2B−1) such q work, B=2^{omega(R)+1}+1. Polynomial interpolation gives the exact alternatives and exceptional-root polynomial; a coarse uniform threshold is proved.

Source's binary series criterion and small-height classifications, and Stanley's cyclotomic/clean identity framework, are credited. Not a fully logarithmic algorithm in R or a simple local-pattern classification of every array.

Run node checker.js and node checker-residue.js for exact supplementary diagnostics; see VERIFICATION.md.
