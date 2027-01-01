# Exact partition monoids for commuting invertible mixed matrix powers

This companion extends the scalar-target theorem to arbitrary target matrices under mutual commutation of the two invertible roots. It works over every finite field and for arbitrary positive integer exponents, possibly unequal.

For each primary polynomial g of the target, define the additive monoid of extension degrees admitting the corresponding nonzero scalar equation over extension fields of the residue field. If P is the common characteristic-power factor of the two exponents, every target primary partition must be a multiset union of P-residue-chain split partitions with multiplicities in that scalar monoid. These conditions are necessary and sufficient, and the constructive proof produces commuting invertible roots.

When P = 1 (at least one exponent is prime to the characteristic), each elementary-divisor multiplicity can be tested independently, and an individually target-centralizing representation implies existence of a mutually commuting one. No such individual-centralizer equivalence is asserted for P > 1. Two explicit examples distinguish the unrestricted nonscalar Waring problem, which remains outside scope.

[Immutable scalar-target predecessor](https://github.com/blakestone-x/math/tree/516e1957e5216d48c57d11d6836218605f6bead8/Algebra/Kelvin-Luo-Yang-Cao-Scalar-Mixed-Matrix-Waring-Exact-Dimension-Monoid-Representation-Cycle-Index-20270101).

- `paper.tex`: complete analytical proof modulo the pinned predecessor.
- `checker.py`: exact finite diagnostics with Python and SymPy.
- `checker-output.txt`: actual output.
- `VERIFICATION.md`: review and prior scope.

Run `python checker.py` with SymPy available. The diagnostic is supplementary and does not replace the proof.

- [Compiled paper](paper.pdf) (five pages).

## General finite-ring extension

[Exact centralizer-quotient criterion for arbitrary finite associative rings](../Finite-Associative-Rings-Mixed-Characteristic-Centralizer-Quotients/README.md): commuting mixed unit powers for arbitrary arity, mixed characteristic, with a prime-to-$p$ exponent for each residual prime.
