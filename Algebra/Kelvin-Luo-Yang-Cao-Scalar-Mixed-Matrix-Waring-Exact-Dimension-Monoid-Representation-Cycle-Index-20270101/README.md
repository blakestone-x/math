# Scalar mixed matrix Waring equations over finite fields

This paper gives exact criteria and counts for representations of a scalar matrix as a sum of two powers of invertible matrices, over any finite field and for arbitrary positive exponents, possibly unequal.

- Existence in dimension n is equivalent to additive generation by degrees of extension fields admitting a nonzero scalar solution. Arbitrary invertible solutions may always be replaced by commuting semisimple ones.
- For the zero target in odd characteristic, the criterion is divisibility of n by the multiplicative order of q modulo 2^(1+min(v₂(k),v₂(l))); in even characteristic there is no dimension restriction.
- The exact ordered solution count is given by a factored rational-canonical cycle index. The formula includes exponents divisible by the characteristic.

The paper is restricted to scalar targets and does not settle nonscalar Waring coverage or arbitrary weighted coverage. It develops the scalar sector of the questions asked in Luo–Yang–Cao (arXiv:2612.00639v1). Earlier extension-field sufficiency, rational canonical power-map machinery, the root-count product sum, and He’s weighted dimension-two theorem are explicitly credited.

Files:
- `paper.tex`: complete analytical proof.
- `checker.py`: exact finite diagnostic (Python 3.12 and SymPy 1.14.0 used).
- `checker-output.txt`: actual output of the diagnostic.
- `VERIFICATION.md`: scope and reproducibility notes.

Run `python checker.py` in an environment with SymPy installed. The diagnostic does not substitute for the proof.

## Arbitrary nonscalar targets under commutation

[Exact primary partition monoids](Arbitrary-Target-Commuting-Powers-Exact-Partition-Monoids/README.md) extend the scalar theorem to arbitrary target matrices under mutual commutation; when one exponent is prime to the characteristic, individual target-centralizing solvability is equivalent. Unrestricted nonscalar solvability remains distinct. Independent mathematical reviews and exact diagnostics are documented in the companion.
