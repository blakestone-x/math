# Commuting mixed unit-power sums in arbitrary finite associative rings

This paper gives an exact criterion for expressing an arbitrary element of a finite associative unital ring (including noncommutative and mixed-characteristic rings) as a sum of powers of mutually commuting units.

The exponents may be unequal and there may be any positive number of summands. The common gcd of the exponents must be relatively prime to the characteristic. This permits different prime-to-characteristic exponents in different prime components. The criterion is additive extension-degree monoid membership for the scalar image of the target in each simple matrix factor of its centralizer's semisimple quotient.

The proof constructs simultaneous commuting lifts of semisimple residue solutions by lifting orthogonal idempotents and polynomial representatives of finite-field generators; it then corrects the central radical error using a unit of prime-power order. In mixed characteristic this does not require embedding a residue field into the ring.

For two summands, any individually target-centralizing unit representation can be replaced by a mutually commuting one. The paper gives examples showing why this replacement cannot be asserted for arbitrary arity, and why the residue test may fail when a residual prime divides every exponent.

Immutable predecessors:
- [Scalar mixed matrix Waring](https://github.com/blakestone-x/math/tree/516e1957e5216d48c57d11d6836218605f6bead8/Algebra/Kelvin-Luo-Yang-Cao-Scalar-Mixed-Matrix-Waring-Exact-Dimension-Monoid-Representation-Cycle-Index-20270101).
- [Arbitrary target commuting matrix partition monoids](https://github.com/blakestone-x/math/tree/0a1899490d48112f2c0c169813a440112278e852/Algebra/Kelvin-Luo-Yang-Cao-Scalar-Mixed-Matrix-Waring-Exact-Dimension-Monoid-Representation-Cycle-Index-20270101/Arbitrary-Target-Commuting-Powers-Exact-Partition-Monoids).

Files: `paper.tex` contains the complete proof with pinned scalar dependency; `checker.py` and `checker-output.txt` contain exact finite diagnostics; `VERIFICATION.md` records review and prior scope. Run `python checker.py` (standard library only).

[Compiled paper](paper.pdf).
