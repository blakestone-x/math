# Sharp measure in the Erdős–Haight multiple-packing problem

See the [exact source manuscript](https://github.com/blakestone-x/math/blob/671812c6778df59f9b550545f80cd834c552083e/Number-Theory/ErdosHaight-MultiplePacking-ExactSharpMeasure-UniqueExtremizer-1975-20270101/paper.md).

Main literal theorem `Haight.sharp_measure` establishes that every measurable real set S contained in (1,∞) satisfying the pointwise at-most-one-positive-integer-multiple constraint for every x>1 has Lebesgue measure at most 1141/720. The explicit five-interval admissible set is measurable and attains the bound. This proves the sharp value, not only a certificate calculation. The proof includes exact 208-cell integer covering certificate, its transfer to the real profile, the logarithmic harmonic tail on the entire infinite half-line, and integration using the actual Lebesgue measure, countable disjoint union, Tonelli, and real dilation. Countably many scaled breakpoints are removed via almost-everywhere measure theory. No native_decide or new axioms.

The uniqueness assertion in Section 4 and literal positive-number/scaling extensions are not claimed in this package.

Run MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean bash build.sh with Lean 4.30.0-rc1 and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2; the 63 source reports must match fresh imports. The exact certificate can take several minutes.
