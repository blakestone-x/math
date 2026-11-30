# Independent review of the binary affine-16 classification

Review session: November 29, 2026 (America/Chicago); host date November 30,
2026 (UTC).

## Finding

The human proof and the finite certificate establish the stated classification:
for every binary linear map `L : F₂⁴ → F₂⁴` and every constant `t`, a circular
ordering with all labels `L(x_i) + t + x_(i+1)` distinct exists if and only if
`L` is not the identity. The certificate covers every matrix, including all
singular matrices; no classification of similarity types is assumed as an
unverified premise.

The completed claim is one finite classification. It does not establish Sun's
full finite-field assertion, classify all polynomial functions on sixteen
elements, or settle pure quadratics over all binary extension fields.

The mathematical and certificate review is complete. Both the author and
independent fresh source-only builds have passed for all 137 local modules.
Their source hashes and endpoint axiom reports have been checked against
each other, the frozen review manifest, and the current files. Earlier
pending statements below are explicitly historical checkpoints; the final
independent-build addendum records the completed verification status.

## Exact correspondence between the formal model and the stated object

The following points were checked directly in `Affine16Core.lean`.

1. **Vectors.** A value of `BitVec 4` is uniquely determined by its four binary
   coordinates, so the type has exactly sixteen elements. Bitwise exclusive-or
   is coordinatewise addition modulo two. The code consistently uses `^^^`
   for vector addition in both matrix actions and labels.

2. **All linear maps.** `Mat` consists of four unrestricted four-bit columns.
   Its action selects the columns corresponding to the nonzero coordinates of
   the input and takes their exclusive-or. This is exactly multiplication by a
   binary 4-by-4 matrix. Every binary linear map has such a matrix, since it is
   determined by its images of the four standard basis vectors. Conversely,
   every choice of columns defines a binary linear map. The theorem `act_xor`
   proves preservation of vector addition in the concrete model; scalar
   compatibility over the two-element field follows from preservation of zero
   and addition. The separate compiled module `Affine16CoordinateBridge.lean`
   proves the converse explicitly: `act_matrixOf` recovers any xor-additive
   function from its four basis images, and `matrixOf_eq_identity_iff`
   characterizes the identity function. Thus the final classification can be
   stated for arbitrary xor-additive functions, not only matrix inputs.

3. **Encoding coverage.** The four columns form the four base-sixteen digits of
   `encode m`. The theorem `encode_lt` bounds every encoding by 65,536, and
   `decode_encode` recovers every `Mat` from its encoding. Thus a result for
   every code in `[0, 65536)` covers every matrix. The identity is explicitly
   `⟨1, 2, 4, 8⟩`, with code 33,825 (`0x8421`).

4. **A single circle.** `GoodCircle m` asks for a bijection `c : BitVec 4 →
   BitVec 4`, then uses `c (i + 1)` as the successor of `c i`. Here `+ 1` is
   four-bit integer addition, hence addition modulo sixteen. Starting at index
   zero it visits `0, 1, …, 15, 0`. Therefore the successor on vertices is
   `c ∘ (i ↦ i+1) ∘ c⁻¹`, one sixteen-cycle. The definition does not permit a
   disjoint union of smaller cycles. The use of the same underlying type for
   positions and vectors causes no conflation: ordinary addition is used for
   positions, exclusive-or for vector labels.

5. **The literal labels.** The second bijection in `GoodCircle m` is precisely
   `i ↦ act m (c i) ^^^ c (i+1)`. The second bijection in
   `GoodAffineCircle m t` inserts the constant `t`. Bijectivity on the
   sixteen-element type means that the labels list all sixteen vectors once.

The concrete coordinate formalization therefore has the intended meaning.
The field-polynomial consequences use the human identification of the additive
group of `F₁₆` with this coordinate space. They should be described as proved
corollaries of the coordinate theorem, rather than as separately compiled
abstract-field Lean theorems unless such theorems are added.

## Human proof audit

**Translation.** Adding one fixed vector to all labels is a bijection, so the
same ordering works for all sixteen output constants. In Lean,
`xor_translation_bijective` and `affine_iff` prove both directions directly.

**Necessity.** If `L = I`, the label `t` can occur only when
`x_i + x_(i+1) = 0`, equivalently `x_i = x_(i+1)`. Adjacent entries of the
sixteen-element circle are distinct, including the last and first entries.
Thus the label `t` is omitted. The formal `identity_obstruction` uses
surjectivity of the label map and injectivity of the circular listing to
derive precisely this contradiction.

**Similarity transport.** The supplied equations are in the correct order:
`MB = BR`, together with `BQ = QB = I`. For a circle `(u_i)` of `R`, the
circle `(Bu_i)` has labels `B(Ru_i + u_(i+1))`. Both the vertices and labels
remain bijective under `B`. `act_comp`, `act_bijective_of_inverse`, and
`transfer` implement this same argument. There is no assumption that `M` or
`R` is invertible; only the change of basis `B` must be invertible.

**Sufficiency and coverage.** There is one certificate entry for every matrix
code. Each nonidentity entry points to one of the 33 representatives with an
explicit circle and supplies inverse and intertwining identities. The human
proof can therefore conclude by direct coverage without relying on the orbit
generator, a classification of canonical forms, or the claim that the chosen
generators generate `GL(4,2)`. Those facts explain how the data were found, but
the supplied identities and direct circle checks suffice for soundness.

**Counts.** The arithmetic is consistent: `65535 × 16 = 1,048,560`
admitted affine functions and sixteen excluded ones, totaling `16⁵ =
1,048,576`. The 33 successful representatives include the zero matrix and
all singular types. The obstruction is the identity linear part, so exactly
the sixteen translations `x ↦ x+t` are exceptions. Every other invertible
linear part admits a circle, as does every singular linear part.

**Polynomial corollaries.** For a field of sixteen elements, each Frobenius
power `x ↦ x^(2^j)` and each coefficient multiplication are binary linear.
A polynomial `a₀X + a₁X² + a₂X⁴ + a₃X⁸` inducing the identity must equal
`X`: subtracting `X` yields a polynomial of degree at most eight with
sixteen roots. The usual polynomial root bound forces it to be zero.
The same argument gives injectivity of the coefficient parametrization;
there are `16⁴ = 2¹⁶` coefficient quadruples and binary linear maps.
Consequently all affine binary maps are represented. A genuine quadratic
has a nonzero `X²` coefficient, so it cannot be one of the exceptions.
All these degrees are less than fifteen, as required for this subclass of
Sun's recorded finite-field question.

## Certificate and serialization audit

The following files were read in full: `math_notes.md`, `manuscript.tex`,
`verify_certificate.py`, `verify_coordinates.py`, `Affine16Core.lean`,
`Affine16Witnesses.lean`, and `Affine16CoordinateBridge.lean`. The completed finite-check receipts were inspected
against the actual data hashes.

The first checker constructs every matrix value table independently of the
generator. It checks both inverse identities and the conjugacy identity on
all sixteen vectors. It additionally checks each transported circle directly
against its own matrix. The second checker uses four-coordinate tuples,
binary dot products, and coordinatewise addition. Its direct checks do not
depend on the conjugacy equations at all. Both enforce complete coverage.

An additional audit was run for this review to resolve a possible
serialization mismatch between JSON, the human table, and Lean's
little-endian integer encoding. It verified:

- All 33 Lean representative matrix codes equal their JSON counterparts.
- All 33 Lean circle integers unpack to the JSON circle in exactly the same
  cyclic order, including the initial zero and the closing edge.
- Every manuscript circle is the corresponding JSON circle.
- The ranks of all 34 displayed representative matrices, computed by an
  independent binary elimination, equal the manuscript's rank column.
- All 34 stated class sizes equal counts from the full certificate array.

Every check passed. The reviewed data are frozen by:

| File | SHA-256 |
|---|---|
| `representatives.json` | `9c75b273a41bf228077edea409131783ed48b5092b0a21e4fbc4a74ca7f23726` |
| `conjugacy_certificates.json` | `a86de597f9c1e188bf85058beb833ff9c7597df25a538affb1bfa409aa590f07` |

`finite_verification.txt` records 65,535 directly checked circles and all
65,536 inverse/conjugacy certificates. `coordinate_verification.txt` records
65,535 circles checked by coordinate arithmetic. Both report `PASS`.
The independent serialization audit's output is saved in
`independent-serialization-check.txt`.

## Independent prior-work screen

The search repeated the identifier `A229827` across all GitHub file types,
then separately checked manuscript and Markdown extensions. Exact-identifier
pull-request search located the existing project and three LeftToSolve
submissions. Searches also used combinations of complete mapping,
orthomorphism, automorphism, full cycle, Hamiltonian cycle, affine,
linearized polynomial, sixteen, and Sun's circular-permutation wording.

The relevant primary sources were distinguished as follows:

- [The frozen LeftToSolve proof](https://github.com/lefttosolve2/open-math-agents/blob/bb9cf83647a77f310772edb03f4e9a2aa7f787a2/proofs/oeis-a229827.lean)
  was read completely. It refutes the separate finite-subset assertion over
  the rationals, using three points and a cubic. It does not classify binary
  linear maps or the sixteen-element field.
- [Bors and Wang, *Compositions and parities of complete mappings and of
  orthomorphisms*](https://arxiv.org/html/2207.09642v1), especially the
  finite-field discussion and concluding questions, concerns the permutation
  groups generated by complete mappings and their possible parities. For an
  invertible fixed `L`, the present question requires a complete mapping `h`
  for which `h ∘ L` is one full cycle. Group generation does not give this
  fixed-factor assertion. No exact affine-16 classification was located there.
- [Schimanski and Caughman, *Cycle structures of orthomorphisms extending
  partial orthomorphisms of Boolean groups*](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v23i3p41/pdf/),
  Electronic Journal of Combinatorics 23(3), P3.41 (2016), studies the cycle
  distributions of orthomorphisms themselves and extensions of small partial
  orthomorphisms. Its detailed four-dimensional data concern that different
  condition, not the cycle type after composition with every specified `L`.
- [Lev, *Sums and differences along Hamiltonian cycles*](https://arxiv.org/abs/math/0601633)
  treats unweighted adjacent sums and differences in finite abelian groups.
  Its stated problem does not include the fixed linear weighting in the
  present labels.
- [Zhao, Li, and Chen, *Chain-k Mappings: A Combinatorial and Spectral
  Approach to Analyzing Complete Mappings*](https://doi.org/10.54254/2753-8818/2026.HZ28710)
  was screened because it discusses full cycles. Its chain condition uses
  powers of one permutation, and its linear spectral section is over a
  complex hyperplane. It does not state this binary affine classification.
- Recent results on Sun's primitive-product circular permutations, such as
  [Luo and She](https://arxiv.org/abs/2610.06289), require adjacent products
  plus a constant to be primitive. That is a different condition from all
  additive labels being distinct.

No exact earlier classification of the present family was found in this
bounded independent review. That is a search finding, not a guarantee of
historical priority. The theorem is supported by the complete certificate;
its presentation should retain the precise finite scope regardless of
whether further prior literature is subsequently located.

## Lean verification boundary at the historical baseline

The generic soundness proof and representative-witness source were reviewed
for their intended mathematical content. The coordinate-function bridge was
also compiled successfully with only the standard axioms; it defines literal
`GoodAffineFunction` labels and proves equivalence to the matrix formulation.
At this baseline checkpoint, the final module
combining all contiguous certificate chunks was not yet available. A final
Lean completion claim requires that module to cover every code below 65,536,
apply `decode_encode` to arbitrary `Mat`, combine the positive result with
`identity_obstruction` and `affine_iff`, and compile without an unproved
assumption, `sorry`, `admit`, `native_decide`, or a custom axiom.

The baseline review therefore approved the human theorem, the finite
certificate, and the concrete formal definitions, while leaving the final
Lean build and standard-axiom receipt to a later build audit. The later
source and author-build addenda below record that subsequent work.

## Final frozen-source addendum: historical source-only checkpoint

This addendum reviews the assembled final source package. It supersedes the
baseline statement that the final aggregation source was unavailable. The
fresh full-package kernel build was still running when this addendum was
written, so its successful completion and final axiom audit were then separate
requirements. The author-build addendum below records their subsequent
verification. No frozen Lean source, README, or manuscript was changed by
this review.

### Final formal chain

The complete chain was read from its concrete definitions to the expanded
endpoint in `Affine16Main.lean`:

| Stage | Source | Reviewed role |
|---|---|---|
| Pure arithmetic | `Affine16Compute.lean` | Defines the actual representative codes, certificate triples, matrix-column arithmetic, and Boolean checks. |
| Coordinate meaning | `Affine16Core.lean` | Defines four-bit vectors, unrestricted matrix columns, literal circles, translation, identity obstruction, and similarity transport. |
| Inverse reduction | `Affine16Inverse.lean` | Derives the second inverse product from the first on the finite vector space. |
| Checker soundness | `Affine16Fast.lean` | Converts the arithmetic checks into the matrix equalities required by transport. |
| Representative witnesses | `Affine16Witnesses.lean` | Supplies the 33 explicit valid circles and dispatches each matching representative. |
| Full data coverage | `Affine16Block000.lean` through `Affine16Block127.lean` | Checks 128 consecutive blocks of 512 certificate entries each. |
| Interval aggregation | `Affine16Coverage.lean` | Proves existence for every code below 65,536 except the identity code. |
| Arbitrary additive functions | `Affine16CoordinateBridge.lean` | Recovers every xor-additive function from its four basis values and identifies the identity function. |
| Classification | `Affine16Main.lean` | Combines positive coverage, the identity obstruction, translation, and the function bridge into an if-and-only-if theorem. |

The optimized checker now calculates `MB = BR` and `BQ = I`; it does not
separately calculate `QB = I` in every Lean block. This is sound because
`inverse_reverse` proves the missing equality. In detail, `BQ = I` makes
`B` surjective. An endomorphism of the finite sixteen-element set is
injective whenever it is surjective. Applying that injectivity to
`B(Q(Bx)) = Bx` gives `Q(Bx) = x` for all vectors. Evaluation at the four
basis vectors then proves the full matrix equality `QB = I`.
The original JSON checker continues to verify both products independently.

The arithmetic product checks compare four columns, which is sufficient for
binary linear maps. `natAct_sound` identifies the natural-number computation
with the four-bit action, and `mat_eq_of_columns` promotes those four
equalities to equality of matrices. The checker does not assume an
unverified action table, inverse, or canonical-form classification.

`fastChunkCheck_sound` establishes the meaning of each position in a checked
list. `good_from_block` uses the proven length and the bounds
`start ≤ m < start+size` to select exactly entry `m-start`. Its arithmetic
proof recovers `start+(m-start)=m`; the identity exclusion is retained through
that equality. The aggregation applies this result over a binary partition
of the entire integer interval `[0,65536)`.

The matrix endpoint applies `encoded_good` to `encode m`, using the proved
range bound and `decode_encode`. The implication from a nonidentity matrix
to a nonidentity code is also proved, using `decode_identity`; it is not
assumed from a comparison of printed encodings. The reverse direction uses
the general identity obstruction.

The final function endpoint is:

```lean
theorem affine_sun_circle_iff (f : V → V)
    (hf : ∀ x y : V, f (x ^^^ y) = f x ^^^ f y) (t : V) :
    (∃ c : V → V, Function.Bijective c ∧
      Function.Bijective (fun i => f (c i) ^^^ t ^^^ c (i + 1#4))) ↔ f ≠ id
```

Its only mathematical input hypothesis is preservation of vector addition.
In this binary space that is exactly linearity; preservation of zero follows
from the hypothesis and is proved in the bridge. The conclusion is the
literal circle predicate, expanded in the theorem itself. There is no
assumption of a good circle, certificate correctness, an invertible linear
part, a chosen similarity class, or an incomplete range of matrix codes in
this endpoint.

### Exhaustive source-to-data audit

The final `independent-serialization-check.txt` replaces the earlier
serialization receipt and records the hashes of all 137 frozen Lean sources.
The audit checked all of the following directly from the final files:

- Exactly 128 certificate-block files exist, numbered 000 through 127.
  Each imports only `Affine16Compute`, contains exactly 512 literal triples,
  and proves its advertised length by `rfl` and its Boolean check by ordinary
  `decide`.
- All 65,536 literal triples, concatenated in block order, equal the JSON
  certificate array entry for entry. Every block's starting code, half-open
  interval, length, and checked-theorem arguments agree.
- All 128 block imports and all 128 interval leaves occur exactly once.
  An independent recursive construction of the balanced partition of
  `[0,65536)` matched the entire 127-split coverage proof, including every
  threshold, block number, start, length, and leaf theorem reference.
- All 33 representative theorem statements use the correct matrix index,
  and every packed witness is the corresponding JSON circle. The dispatcher
  invokes all 33 matching theorems.
- All 137 local theorem modules are listed exactly once as explicit default
  Lake roots. There are no omitted certificate modules or benchmark modules
  in the final package. Lean 4.19.0 and mathlib commit
  `c44e0c8ee63ca166450922a373c7409c5d26b00b` are pinned.
- A scan of the actual source after stripping comments and strings found
  no `sorry`, `admit`, custom axiom declaration, `native_decide`, unsafe or
  external implementation, custom elaborator, or kernel-check bypass.

The SHA-256 of the ordered 137-row source-hash manifest is
`dd05504ef84784b90d684fe72bf805be6d17cb9ba72547ae2ec922854971b43d`.
The manifest and data/presentation hashes are printed in the receipt. This
source audit is distinct from compiling those sources and inspecting the
resulting theorem axioms.

### Exact similarity-class metadata

The earlier circle proof did not need the 34 representatives to be pairwise
nonsimilar. The final coordinate checker additionally establishes that fact,
which justifies the stronger metadata describing exactly 34 classes and
their sizes.

For each representative matrix `M`, it computes the rank of `p(M)` for every
monic binary polynomial of degrees one through four: 30 polynomials in
total. Similar matrices have equal ranks for each such evaluation, since
`p(BMB⁻¹) = B p(M) B⁻¹`. The 34 rank tuples are pairwise distinct. An
independent packed-matrix implementation used in this review reproduced
that separation, and the coordinate checker's implementation was read.

Full conjugacy coverage places every matrix in a represented class, and
the distinct rank tuples make those classes disjoint. Hence counts of
certificate entries assigned to each representative are the actual class
sizes. This class-count certification uses exact finite arithmetic and the
human similarity-invariance argument; it is not presented as a separate
Lean theorem about rational canonical forms. The main Lean circle theorem
does not depend on it.

### Reviewed counts and additional field orders

| Quantity | Verified count or scope |
|---|---:|
| Binary 4-by-4 matrices covered | 65,536 |
| Matrices admitting a circle | 65,535 |
| Exceptional linear parts | 1: the identity |
| Invertible matrices | 20,160 |
| Singular matrices | 45,376 |
| Similarity classes | 34 |
| Explicit successful representative circles | 33 |
| Constant offsets for each linear part | 16 |
| Affine functions classified | 1,048,576 |
| Admitted affine functions | 1,048,560 |
| Exceptional affine functions | 16: exactly `x ↦ x+t` |
| Certificate blocks | 128, each with 512 entries |
| Local Lean modules | 137 |
| Additional coordinate Frobenius circles | Orders 32 and 64 |

The final manuscript includes both additional circles and the complete
normal-basis and coefficient-scaling argument. Its printed circles were
checked against the final `BinaryFrobeniusSmall.lean` literals and the
frozen Frobenius JSON. The extension note's four lists, including the actual
labels, also agree with independent bit-rotation arithmetic.

The human argument is valid: the normal-basis coordinate map satisfies
`Φ(ρu)=Φ(u)²`, and scaling a squaring circle by `a⁻¹` changes its labels to
`a⁻¹(y_i²+y_(i+1))+c`. Both transformations preserve bijectivity. The existing
singular-affine theorem supplies the mixed quadratic cases, whose linear
parts have kernel `{0,b/a}`. Thus the manuscript's statement about all
genuine quadratics at orders 16, 32, and 64 follows, while its stated formal
boundary remains accurate: the new module directly formalizes the two
coordinate Frobenius circles and constant translations, and the field
identification and scaling are human proofs.

**Source-review conclusion at that checkpoint:** no mathematical or
source-coverage gap was found in the assembled classification or the two
additional finite Frobenius cases. A fresh full build and its axiom receipt
were pending when that checkpoint was written. The author-build addendum
below supersedes that pending status.

## Author fresh-build receipt verified: historical author-only checkpoint

The source-only author build recorded in `verification.txt` has passed.
Its receipt is dated `2026-11-30T04:16:40.836909+00:00` (UTC) and has
SHA-256
`b63da2508fd89111c67597e2c135ee286f9288b79a62bc32acc587bf095cfa8f`.
It reports Lean 4.19.0, compiler commit `6caaee842e94`, and mathlib commit
`c44e0c8ee63ca166450922a373c7409c5d26b00b`.

The receipt was checked against the frozen source review, not accepted solely
on its concluding `PASS` line. All 137 source hashes agree with the manifest
in `independent-serialization-check.txt`, with the current source files, and
with the files in the fresh author-build directory. The pinned configuration
hashes also agree. Every explicit local root has a successful `Built` record.
The final complete default-target build exited with code zero and records
both `All local roots compiled: True` and `Standard axiom audit: True`.
No local compiled objects were copied into that fresh build; only external
pinned dependency caches were shared.

All 128 certificate-block endpoint reports have the axiom set `{propext}`.
Each of the six final endpoints below reports exactly
`{propext, Classical.choice, Quot.sound}`:

| Endpoint | Verified author-build result |
|---|---|
| `Affine16.encoded_good` | PASS; standard axioms only |
| `Affine16.matrix_classification` | PASS; standard axioms only |
| `Affine16.affine_function_classification` | PASS; standard axioms only |
| `Affine16.affine_sun_circle_iff` | PASS; standard axioms only |
| `BinaryFrobeniusSmall.exists_circle32` | PASS; standard axioms only |
| `BinaryFrobeniusSmall.exists_circle64` | PASS; standard axioms only |

Every other axiom report printed in the receipt is a subset of the same
standard set. The ordered source-manifest digest remains unchanged:
`dd05504ef84784b90d684fe72bf805be6d17cb9ba72547ae2ec922854971b43d`.

**Verification status at that author-only checkpoint:** the human proof,
exact finite checks, final source audit, and complete fresh author kernel
build had passed. The independent fresh build was then pending. The final
addendum below records its subsequent completion. The abstract-field
normal-basis and coefficient-scaling arguments retain the human-proof
boundary described above.

## Independent fresh-build receipt verified: final status

The independent source-only build in `independent_build.log` has also passed.
Its receipt is dated `2026-11-30T04:26:36.908438+00:00` (UTC) and has
SHA-256
`62a30e1d1afcc9eb2484410fbeb654b83ab4f28aacae8fc50e185e1eb9db0ee4`.
It uses a distinct fresh build directory from the author run, with the same
Lean 4.19.0 compiler and pinned mathlib revision.

The independent receipt was checked directly. All 140 recorded input hashes
are identical to those in the author receipt and match the current files:
137 Lean modules and three package configuration files. The 137 Lean source
hashes also match the frozen review manifest and the actual source copies in
the independent build directory. Each of the 137 explicit roots has a
successful `Built` record in this second run. The complete default target
exited with code zero, and the receipt records successful compilation of
all local roots and a passing standard-axiom audit.

All 128 certificate-block endpoints again report only `propext`. The six
final endpoints listed in the author-build table—`encoded_good`, the three
classification endpoints, and the order-32 and order-64 Frobenius endpoints—
each again report exactly `{propext, Classical.choice, Quot.sound}`.
Every other axiom set printed in the independent receipt is a subset of
that standard set. The author receipt remains unchanged, and the frozen
source-manifest digest is still
`dd05504ef84784b90d684fe72bf805be6d17cb9ba72547ae2ec922854971b43d`.

**Final verification status: PASS.** The human proof, exact finite checks,
complete source/data audit, fresh author build, and independent fresh build
have all passed. Both full builds certify the same frozen source package
and the same final theorem statements with standard axioms only. No build
remains pending. The formal scope is unchanged: the complete binary affine-16
classification and the two coordinate Frobenius existence results are
kernel-checked; the stated abstract-field transports are human proofs.
