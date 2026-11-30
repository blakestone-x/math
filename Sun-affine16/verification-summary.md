# Verification summary

Release date: November 29, 2026 (America/Chicago). Build receipts record
their actual UTC timestamps, which fall on November 30.

## Results

| Check | Scope | Result and receipt |
|---|---|---|
| Complete author Lean build | All 137 local proof roots, all 65,536 matrix certificates, the final arbitrary-additive-function classification, and the 32/64 coordinate witnesses | **PASS** — [verification.txt](verification.txt) |
| Separate fresh Lean build | Same frozen source files in a different empty build directory; all 137 local roots and the complete default target | **PASS** — [independent_build.log](independent_build.log) |
| First exact certificate checker | Both inverse identities and conjugacy on every vector for all 65,536 matrices; all 65,535 positive circles checked directly | **PASS** — [finite_verification.txt](finite_verification.txt) |
| Independent coordinate checker | Direct matrix arithmetic for all 65,535 positive circles; identity obstruction; translations; all 34 distinct similarity invariants; 32/64 witnesses | **PASS** — [coordinate_verification.txt](coordinate_verification.txt) |
| Independent source and serialization audit | All 65,536 literal certificate triples, 128 intervals, 127 coverage splits, 137 default roots, representative encodings, and final theorem meaning | **PASS** — [independent-serialization-check.txt](independent-serialization-check.txt), [review](independent-review.md) |
| Manuscript rendering | All five pages visually checked; no unresolved references or overflow diagnostics | **PASS** — [pdf-review.txt](pdf-review.txt) |

## Compiled statements

The main endpoint is `Affine16.affine_sun_circle_iff` in
[Affine16Main.lean](Affine16Main.lean). Writing `V` for `BitVec 4`, its full
statement is:

```lean
theorem affine_sun_circle_iff (f : V → V)
    (hf : ∀ x y : V, f (x ^^^ y) = f x ^^^ f y) (t : V) :
    (∃ c : V → V, Function.Bijective c ∧
      Function.Bijective (fun i => f (c i) ^^^ t ^^^ c (i + 1#4))) ↔ f ≠ id
```

The sole mathematical hypothesis is additivity over the binary vector
space. The position successor `i + 1#4` is addition modulo sixteen, so a
bijective `c` is a single full circular ordering. Vector addition in the
labels is exclusive-or. The coordinate bridge proves that every function
satisfying this hypothesis has the required matrix representation.

The package also proves `BinaryFrobeniusSmall.exists_circle32` and
`BinaryFrobeniusSmall.exists_circle64`, for every output constant, in
[BinaryFrobeniusSmall.lean](BinaryFrobeniusSmall.lean). These statements use
literal left rotation of five or six coordinate bits. A normal basis
identifies that operation with squaring in the corresponding finite field.

The field identifications, polynomial root-bound argument, and coefficient
scaling are human proofs in the [manuscript](manuscript.pdf) and
[extension note](frobenius-extension.md). They are not separately compiled
abstract-field Lean statements. The deduction for all mixed quadratics
at orders 32 and 64 also uses the earlier
[singular-affine theorem](../Sun-polynomial-cycles/singular.pdf).

## Trust boundary and build inputs

The compiler is Lean 4.19.0, commit `6caaee842e94`. Mathlib is pinned to
`c44e0c8ee63ca166450922a373c7409c5d26b00b`. The manifest fixes mathlib and
its eight transitive package revisions. Both local source builds use
ordinary Lake commands and include the entire configured default target.

Finite decisions use ordinary `decide` and kernel reduction. The final
classification and Frobenius endpoint axiom sets are exactly
`{propext, Classical.choice, Quot.sound}`. There are no admissions, custom
axioms, native decision calls, or unsafe implementations in the local
proof sources. The independent source review checked the semantic
definitions, the optimized one-sided-inverse argument, and the complete
coverage assembly.

The fresh build directories contain copies of the Lean sources,
`lakefile.lean`, `lean-toolchain`, and the pinned manifest. No compiled
local proof objects were copied into either directory. External pinned
dependency caches are shared. Thus the second build is a separate clean
compilation of the same development, not a second independently invented
formalization or a second proof kernel implementation.

Each build receipt records a SHA-256 digest for every input file. All 140
recorded Lean/configuration inputs agree between the two receipts and the
published files; [build_comparison.txt](build_comparison.txt) records that
comparison and the six endpoint axiom sets. The independent serialization receipt records the frozen
source hashes as well. [SHA256SUMS.txt](SHA256SUMS.txt) lists every release
file other than the checksum list itself. The public build command is:

```sh
lake exe cache get
python3 build_lean.py --jobs 4
```

Run these commands in the package directory with the toolchain named in
`lean-toolchain`. Use `lake clean` first to rebuild all local proof
modules, and `--jobs 1` if less memory is available. The wrapper invokes
real Lake targets in bounded independent groups, then invokes the complete
default target. Neither Python certificate checker participates in Lean's
proof acceptance.

## Exact certificate sizes

- 65,536 binary matrices, including 20,160 invertible and 45,376 singular.
- 34 similarity classes, distinguished independently by polynomial-rank
  invariants.
- 33 positive representative circles, with the identity as the sole
  exceptional matrix.
- 128 Lean certificate blocks, each covering 512 consecutive codes.
- 65,535 transported circles directly checked against their own matrices.
- 1,048,576 affine functions after including all sixteen constants, with
  1,048,560 admitted and sixteen excluded.

These are the scope of one finite classification. The additional field
orders 32 and 64 concern pure quadratics and their mixed-quadratic
corollary; they do not classify all affine maps at those orders.

## Lossless data packaging

The release stores the larger JSON certificate as
`conjugacy_certificates.json.bz2` to keep individual upload requests small.
Run `python3 unpack_certificate.py` before running the two Python checkers
or regenerating the coverage modules. The unpacker uses Python's standard
library and validates the decompressed file against its original SHA-256:

```text
a86de597f9c1e188bf85058beb833ff9c7597df25a538affb1bfa409aa590f07
```

The [archive check receipt](archive-verification.txt) records a fresh
unpack and byte-for-byte comparison with the verified JSON. This packaging
changes no certificate entry, Lean source, or build input. The original
JSON hashes in both finite-check receipts and the independent source review
therefore remain applicable. The Lean build reads its literal certificate
sources and does not require unpacking the archive.
