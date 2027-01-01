# Lean: Tarzi–Cameron H95, literal bounded machine-code Cayley construction

The formalized construction is the semantic core of Theorems 2–3 of the Tarzi–Cameron Rado graph manuscript. It uses the actual `Nat.Partrec.Code.evaln` bounded interpreter from Mathlib, with proved primitive recursiveness, soundness, monotonicity and completeness. The distance word emits zero while the stage's bounded computation has not returned a value at most the current index; then it emits every binary word of the stage length separated by zero delimiters. The order of the binary words is immaterial; the implementation uses increasing integer bits.

Main kernel-checked statements:
- `machine_word_extension_iff`: the actual integer Cayley graph satisfies the extension property for every disjoint pair of finite integer vertex sets iff the supplied partial-recursive machine code halts at every natural input.
- `machineWord_primrec` and `machine_codedEdge_primrec`: word and coded adjacency are primitive recursive regardless of machine totality, with the standard zigzag integer bijection and exact distance formula verified.
- `primitive_recursive_code_transform`: a uniform primitive-recursive map of machine codes to actual total binary-word programs, with the exact evaluation identity.
- `primitive_recursive_realization`: for every primitive-recursive binary test R, a primitive-recursive word with extension iff every n has some m passing R(n,m).
- `diagonal_machine_realization` and `diagonal_coded_realization`: given a code computing the stated diagonal of an enumerated family of total numerical bounds, the primitive-recursive presentation has extension and every actual positive-interval witness eventually exceeds every family member, both in absolute value and zigzag code.

The formalization includes exact state-transition and no-run obstruction arguments. The diagonal-code premise is explicit: no PA syntax, proof enumeration, Σ1 soundness theorem, PA internal proof of arithmetic equivalence or arithmetical-hierarchy classification is formalized. The semantic program reduction is actual. The de Bruijn sharp overhead theorem 1 and back-and-forth isomorphism theorem are not part of this package.

Lean 4.30.0-rc1, Mathlib commit `a090f46da78e9af11fee348cd7ee47bf8dd219d2`. Supply `MATHLIB_ROOT` and `LEAN_BIN`; `bash build.sh` compiles seven modules from fresh source, then checks all 104 named reports in fresh imports against the source reports. Only the standard three axioms are allowed.

Immutable parent: https://github.com/blakestone-x/math/tree/488226004906554862c88899de3dc2f7aa8070a9/Combinatorics/TarziCameron-RadoGraph-PrimitiveRecursiveCayleyWitnessGrowth-ProvabilityAndPiTwoCompleteness-20270101
