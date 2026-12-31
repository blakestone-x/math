# Polynomial moving prime windows: finite algebraic core

The source theorem concerns normality and joint distributions of counts of prime divisors in moving windows for integral polynomials. This Lean module establishes its finite algebraic mechanism, independently of analytic sieve, Poisson or prime-ideal Mertens inputs.

The formal results include:

- Actual finite convolution over any linearly ordered set with a binary operation strictly monotone in both coordinates. A unique extreme nonzero coefficient survives every active-mask choice containing one designated coordinate.
- Exact composite-modulus proof using factorization, minimum p-adic order, scaled integer coefficients and nonzero products in ZMod(p) for prime p. Given gcd(q, all orbit multiplicities)=1, every nontrivial integer character coefficient family has an extreme nonzero convolution coefficient modulo q uniformly over all masks preserving that coordinate. Conversely a nontrivial common divisor gives a common-prime zero obstruction.
- Literal integer shift addition and positive-rational affine composition, with actual lexicographic biorder, inverse and associativity.
- Actual rational-polynomial nonlinear irreducible affine stabilizer and uniqueness up to scalar proportionality, proved using separability, two distinct complex roots, and a finite-root-set affine rigidity argument.
- The exact F(t)=t²−1 and L₁=2n+3, L₂=n+1, L₃=2n+1 triangle factorization. For every finite common set of primes greater than 2 the total distinct count is twice the sum of the counts on n,n+1,n+2; the analogous exact total-multiplicity identity holds for n>0.

The moving-window distribution limit, CRT and sieve estimates, root-count Mertens theorem, and normality/affine-normality claims are not formalized by this module. The paper supplies those analytic bridges.

## Reproduction

Lean 4.30.0-rc1 commit `714601baf118066cbf3f282361339c6d06665b2a`; Mathlib `a090f46da78e9af11fee348cd7ee47bf8dd219d2`. Use a built Mathlib checkout and its existing Lake dependencies. Run `MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean bash build.sh`.

Author exact source compile EXIT0, 41 reports all standard or fewer. The separate checker independently imports the named source module. The builder verifies both SHA256 digests and 41+41 matching reports, and does not alter the dependency checkout.

SHA256:
- PolynomialWindows.lean: 47283b46ebcf73f368cc906ff5e089c50c1daa1c38a6cb9913243fca19389150
- CheckPolynomialWindows.lean: 8318ff50cde6fe53dc03ad645e8838f52a06f2239b9d3e4b1da704850e7acf9d
