# Quantum transport · 20 December 2026

Continued from [milestone 84](https://github.com/blakestone-x/math/commit/aa8edc1cc61891f84021df98fbe7bf6faf192366). [Previous checkpoint](CHECKPOINT-2026-12-19.md) · [Project index](README.md)

## 85. No finite bound on stable readings for two probes

[The arbitrary-count construction](2026-12-20-multistability/README.md) strengthens the finite examples of 19 December. For each pair of distinct fixed lead states and any n, one passive reciprocal four-port gives n stable readings and at least n−1 saddles. The proof uses the two Fermi steps to select one of n energies at each stable state. The rational version uses n+4 simple determinant poles. Every total transmission can stay below any requested positive bound. With bias and temperature differences, one additional pole allows any number of the n selected states to generate power and the rest to consume it.

The reduced equations passed rational box checks for n equal to 2, 5, 10, 100 and 1,000. Existence for arbitrary n, continuation to finite contacts, and stability are analytic arguments. The proof uses very small rates and large energies. Seek bounds or explicit examples at controlled bandwidth, thermal noise and settling time.

## 86. Sparse location counts at the directional maximum

[One shared pole](2026-12-19-modulo/README.md) and six interval switches attain the sharp degree for every growing sublogarithmic pole count. At fixed k the order is L^(1−1/S) ε^(−1/(2S)), where L is log inverse power loss and S is twice the quotient on dividing k by twelve, plus one if the remainder is positive. For growing multiples of twelve below the square-root scale a single additional location can save an unbounded factor. Both factorizations reproduced all thirteen permutations. The leading constants for bounded counts are open.
