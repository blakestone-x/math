# Downward transport theorem for arbitrary primitive sets

Parent: [Lichtman–Alexeev–Tao translated primitive sum theorem](https://github.com/blakestone-x/math/tree/e9692c03cf55e8e60885847a6e26408656f14529/Number-Theory/LichtmanAlexeevTao-TranslatedErdosPrimitiveSets-UniversalLogTwoShift-ExactFiniteTransportRepair-20270101), Sections 2 and 5.

Here the real weighted chain has literal proper-divisor support on natural numbers, nonnegative rows summing to one at each composite, summable incoming columns, and incoming weight bounded by the state's own weight. The central result `PrimitiveTransport.primitive_infinite_bound` proves summability and the prime bound for **every** (possibly infinite) primitive set of integers ≥2 whenever the prime-weight series is summable. `primitive_infinite_equality` proves equality iff the primitive set is exactly the primes, when every prime has a strictly positive column deficit. `primitive_infinite_gap` gives the strict inequality at any missing prime from its fixed incoming deficit.

The proof uses a direct cut cancellation on the finite downward closure, not path enumeration. The general finite-domain theorem and missing-terminal bound are also formalized. `scaled_repair` proves the exact row saturation and strict capacity transfer for integer witness flows scaled by positive real capacities. `ratio_monotone` proves the weight-ratio comparison in the shift parameter.

The analytic estimates yielding the chain at log 2 (eta'/eta integral and rational logarithmic enclosures) are not formalized here. This package does not itself construct the specific repaired chain, and the source's translated-sum conclusion remains dependent on those analytic estimates and concrete witness.

Pinned Lean 4.30.0-rc1 and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Run `MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean bash build.sh` after building dependencies. The build checks 15 direct source and 15 fresh-import axiom reports.
