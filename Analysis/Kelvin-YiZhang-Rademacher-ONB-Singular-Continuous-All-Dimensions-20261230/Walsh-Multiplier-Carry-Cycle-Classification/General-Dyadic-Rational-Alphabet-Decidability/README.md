# Exact Walsh digit-multiplier decision procedure

A same-source companion to the Yi–Zhang two-digit carry-cycle classification. For any dyadic base, any digit alphabet with at least two digits and strictly positive rational Bernoulli weights, any input alphabet containing zero, and any positive integer multiplier, a finite rational algorithm decides orthogonality and orthonormal-basis completeness. Failure yields explicit finite input or Parseval witnesses. No local spectral assumption. Any Walsh orthonormal basis necessarily has uniform first-digit weights, even for arbitrary positive real weights; nonuniform rational weights remain covered by orthogonality, not positive completeness.

The algorithm uses paired carry reachability, a rational fixed-point linear program bounded using Bessel's inequality, and an exact finite row-span test. It is not a bit-polynomial complexity result and does not cover irrational weights, nondyadic bases, or exponential spectra.

Primary source: [Yi–Zhang, arXiv:2612.46478v1](https://arxiv.org/abs/2612.46478). Classical reachability, weighted-automata linear representations, rational linear programming and Parseval are credited. See manuscript and VERIFICATION.md. Reproduce diagnostics with `node checker.js`.
