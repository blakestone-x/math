# Circular labels for all affine maps on F₂⁴

For every binary linear map `L : F₂⁴ → F₂⁴` and every constant `c`, there
is a circular ordering of all sixteen vectors whose labels

\[
L(x_i)+c+x_{i+1}
\]

are all distinct **exactly when `L` is not the identity**.

The result classifies all **65,536 binary 4×4 matrices**, and hence all
**1,048,576 affine functions** after allowing the sixteen constants. The
sixteen exceptions are `x ↦ x+c`: their labels omit `c`, because obtaining
that label would force two consecutive vertices to be equal.

Over the field of sixteen elements, the theorem applies to every
linearized polynomial

\[
a_0X+a_1X^2+a_2X^4+a_3X^8+c.
\]

The sole exceptions are `X+c`. In particular, **every genuine quadratic
`aX²+bX+c`, with `a ≠ 0`, works over F₁₆**, including the pure quadratics.
This is a complete finite subclass of Sun's recorded circular-label
problem. The [12 December extension](../Sun-binary-quadratics/README.md) proves the same classification for every binary dimension at least four and determines the pure quadratic case over all binary fields.

## Proof and data

- [Human proof and full representative table](math_notes.md).
- [Proof manuscript](manuscript.pdf).
- [Manuscript source](manuscript.tex).
- [Source statement and prior-work review](source_checks.md).
- [Immutable OEIS source snapshot](sources/A229827.seq).

The positive proof gives a valid circle for each of 33 nonidentity
representatives. Every one of the 65,536 matrix codes has a certificate
`(representative, B, Q)` verifying `BQ = QB = I` and `MB = BR`.
Applying `B` to the representative circle gives the circle for `M`.
The identity representative occurs only for the identity matrix.

The complete data are [representatives.json](representatives.json) and
[conjugacy_certificates.json.bz2](conjugacy_certificates.json.bz2). The latter
is a lossless archive of the exact checked JSON file; run
`python3 unpack_certificate.py` to restore it. The unpacker validates the
original SHA-256 before writing and refuses to overwrite differing data.
No completeness
assumption about a proposed list of canonical forms is needed: the
certificate explicitly covers every matrix code.

## Independent exact checks

Run:

```sh
python3 unpack_certificate.py
python3 verify_certificate.py
python3 verify_coordinates.py
```

The first checker verifies every supplied inverse and conjugacy identity
on all sixteen vectors, then checks all **65,535 transported circles**
directly. The second uses coordinate tuples and binary dot products,
independently checking every actual matrix and its circle. It explicitly
checks the identity obstruction and all sixteen translation bijections,
distinguishes all 34 similarity classes by polynomial rank invariants,
and checks the 32- and 64-element circles against their literal Lean
encodings. The first checker also confirms that the identity is the only
matrix assigned the exceptional representative.

- [First complete verification receipt](finite_verification.txt).
- [Independent coordinate verification receipt](coordinate_verification.txt).

The optional discovery command `python3 generate_certificate.py` regenerates
the two JSON data files and requires GCC or Clang with C++17 support for
[the representative-circle search](find_circle.cpp). Verification of the
supplied data requires only Python 3 and its standard library; neither
checker calls the search or trusts its conclusions.

`python3 generate_lean_coverage.py` reconstructs the 128 block files,
the coverage proof, and the final classification module from the exact
frozen JSON hashes after unpacking. The release fixes blocks at 512 matrix codes to match
the explicit Lake roots. This command does not regenerate the generic
semantic proofs, representative witness proofs, or manuscript tables.
Rebuilding the supplied proof needs neither regeneration command.

## Further binary fields: 32 and 64

Two explicit coordinate circles also prove that every pure quadratic
`aX²+c`, with `a ≠ 0`, works over fields of orders **32 and 64**.
[Complete circles, labels, and field-transport proof](frobenius-extension.md)
· [Lean coordinate certificates](BinaryFrobeniusSmall.lean).

In a normal basis, squaring rotates the binary coordinates. Lean checks
the two circles for that literal rotation and every output constant.
The human proof identifies those coordinates with the field and uses
`x_i = a⁻¹ y_i` to obtain every nonzero coefficient. Combined with the
project's earlier mixed-quadratic theorem, this gives **all genuine
quadratics over fields of orders 16, 32, and 64**. The additional cases
belong to the same circular-label family. They do not classify all
affine maps on 32 or 64 elements.

## Lean verification

Both complete fresh source-only builds have passed in **Lean 4.19.0**,
with mathlib pinned to `c44e0c8ee63ca166450922a373c7409c5d26b00b` and all
transitive revisions recorded in [lake-manifest.json](lake-manifest.json).
The author build and the separate clean rebuild compiled every local
module and the final default target successfully.

The final theorem
[`Affine16.affine_sun_circle_iff`](Affine16Main.lean) states the entire
classification for **every xor-additive function** on `BitVec 4` and every
constant. Its conclusion gives a bijective circular listing whose literal
label map is bijective, exactly when the function differs from the
identity. The position successor is addition modulo sixteen; addition
inside the labels is exclusive-or.

The 128 certificate blocks each cover 512 consecutive matrix codes.
[`Affine16Coverage.lean`](Affine16Coverage.lean) combines them into complete
coverage, while the generic proofs establish certificate soundness,
change-of-basis transport, and the identity obstruction. The coordinate
bridge represents every additive function by its four basis images. With
the additional Frobenius module there are **137 local proof modules**,
all explicitly included in the default Lake target.

Every finite decision uses ordinary kernel reduction. The final endpoint
audits use only `propext`, `Classical.choice`, and `Quot.sound`; there are
no admitted proofs, custom axioms, or `native_decide` calls.

After installing the toolchain specified in `lean-toolchain`, run from
this directory:

```sh
lake exe cache get
python3 build_lean.py --jobs 4
```

The wrapper builds independent local roots in bounded groups, then runs
the complete default `lake build`. Use `--jobs 1` for a lower-memory build.
For a new build of all local proof sources, run `lake clean` before the
wrapper. The published receipts used separate fresh directories and
shared only external pinned dependency caches.

- [Complete author build and endpoint axiom audits](verification.txt).
- [Separate fresh build and endpoint axiom audits](independent_build.log).
- [Independent source and semantic review](independent-review.md).
- [Exact JSON/Lean/table serialization audit](independent-serialization-check.txt).
- [Verification summary and precise formal scope](verification-summary.md).
- [SHA-256 manifest for the complete release](SHA256SUMS.txt).

The formal endpoints use explicit binary coordinates. The identification
with the additive group of F₁₆, and the normal-basis/scaling arguments for
orders 32 and 64, are given as human mathematical proofs in the manuscript.
They are not separately compiled abstract-field theorems.

## Relationship to the earlier work

Sun's finite-field assertion appears in [OEIS A229827](https://oeis.org/A229827/internal).
The project's earlier work classified the cases through eight elements
and handled singular affine maps in general. This certificate includes
all invertible nonidentity maps in binary dimension four, and checks all
singular maps independently as well. It does not assert a classification
of arbitrary polynomial functions on F₁₆ or of all binary extension fields.

The prior-work review found nearby complete-mapping and parity results,
and an existing disproof of Sun's separate finite-subset assertion. No
exact earlier classification of the present affine family was located in
the bounded search. The mathematical claim rests on its complete
certificate, independently of any claim about historical priority.
