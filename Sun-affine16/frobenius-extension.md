# Pure quadratic circles over the fields of orders 32 and 64

Session: November 29, 2026 (America/Chicago); build date November 30, 2026
(UTC). This is a finite extension within the same circular-label project,
not a separate resolution of Sun's general conjecture.

## Result and exact formal scope

**Theorem.** Let `q` be 32 or 64, let `F` be a field of order `q`, and let
`a,c ∈ F` with `a ≠ 0`. There is a circular ordering
`x₀,…,x_(q−1)` of `F` such that

\[
\{a x_i^2+c+x_{i+1}:0\le i<q\}=F,
\]

with indices modulo `q`.

The standalone Lean module `BinaryFrobeniusSmall.lean` kernel-checks explicit
circles for the coordinate Frobenius maps in dimensions five and six, and
proves that any constant may be added to the labels. It uses ordinary
`decide`, not `native_decide`. It proves the existence of a single circle
through every vector, not merely a permutation with several cycles.

The passage from coordinates to arbitrary fields below uses the classical
normal-basis theorem, and the coefficient scaling is proved algebraically in
the human proof. Those field-identification and scaling steps are not claimed
as compiled abstract-field theorems in this module.

## 1. Normal coordinates for squaring

Let `q=2^d`, with `d=5` or `6`. By the normal-basis theorem, there is an
element `θ ∈ F` for which

\[
\theta,\theta^2,\theta^{2^2},\ldots,\theta^{2^{d-1}}
\]

is a basis over the two-element field. The standard theorem is also documented
in [Mathlib's normal-basis module](https://leanprover-community.github.io/mathlib4_docs/Mathlib/FieldTheory/Galois/NormalBasis.html).
Define the additive bijection

\[
\Phi(u_0,\ldots,u_{d-1})=
\sum_{j=0}^{d-1}u_j\theta^{2^j}.
\]

Write `ρ` for left rotation of the coordinate bits by one, so that coordinate
`j` moves to coordinate `j+1` modulo `d`. Since the coordinates lie in
`F₂`, squaring fixes each coefficient. The identity `θ^(2^d)=θ` gives

\[
\Phi(u)^2=\sum_{j=0}^{d-1}u_j\theta^{2^{j+1}}
=\Phi(\rho(u)).
\]

Thus any coordinate circle `(u_i)` whose labels `ρ(u_i)+u_(i+1)` exhaust the
binary vector space yields a field circle `y_i=Φ(u_i)` whose labels
`y_i²+y_(i+1)` exhaust `F`. This works for every field of the specified
order; no particular irreducible polynomial or special normal basis is
assumed.

## 2. The explicit coordinate witnesses

A vector `(u₀,…,u_(d−1))` is displayed as the integer
`u₀+2u₁+⋯+2^(d−1)u_(d−1)`. Vector addition is exclusive-or. In this coding,

\[
\rho(u)=\bigl(2u\bmod 2^d\bigr)
+\left\lfloor u/2^{d-1}\right\rfloor.
\]

The two summands have disjoint bit positions, so their integer sum is their
exclusive-or. Each list below is read cyclically, with its final entry
followed by zero.

### Order 32

Circle:

```text
0,13,14,21,8,27,25,5,31,4,23,30,28,1,18,2,
6,16,7,19,3,9,24,29,12,10,17,11,22,20,26,15
```

Its labels `ρ(u_i) xor u_(i+1)` are:

```text
13,20,9,3,11,14,22,21,27,31,17,1,24,16,7,2,
28,6,29,4,15,10,12,23,18,5,8,0,25,19,26,30
```

Both lists contain every integer from zero through 31 exactly once.

### Order 64

Circle:

```text
0,44,6,3,23,20,59,24,27,50,19,56,16,40,42,31,
11,29,55,5,34,39,26,49,53,14,35,9,21,61,28,36,
45,15,62,10,41,18,22,1,25,52,37,51,46,33,58,54,
30,38,43,57,2,4,17,48,8,32,63,47,60,13,7,12
```

Its labels are:

```text
44,31,15,17,58,19,47,43,4,54,30,33,8,59,10,53,
11,13,42,40,34,21,5,22,37,63,14,7,23,39,28,36,
20,32,55,61,1,50,45,27,6,12,56,9,60,57,3,51,
26,38,46,49,0,25,18,41,48,62,16,35,52,29,2,24
```

Both lists contain every integer from zero through 63 exactly once.

These checks are exact finite facts. The source code encodes the circles in
base `2^d`, with the first vector in the least significant digit. The digits
of the resulting integer are decoded by `cycleOfCode`. Ordinary kernel
reduction proves bijectivity of the circle and of its actual rotation-plus-
successor label map. The closing edge is included through addition modulo
`2^d` in the position index.

## 3. Transport to every nonzero quadratic coefficient

Let `(y_i)` be the field circle obtained above, so that the values
`y_i²+y_(i+1)` are all distinct. Put

\[
x_i=a^{-1}y_i.
\]

Multiplication by `a⁻¹` is a bijection, so `(x_i)` is again a circular
ordering of the entire field. Its labels satisfy

\[
\begin{aligned}
a x_i^2+c+x_{i+1}
&=a(a^{-1}y_i)^2+c+a^{-1}y_{i+1}\\
&=a^{-1}(y_i^2+y_{i+1})+c.
\end{aligned}
\]

The map `z ↦ a⁻¹z+c` is bijective. Hence the new labels still exhaust the
field. This proves the theorem for every `a ≠ 0` and every constant `c`.

The project's earlier [singular-affine theorem](https://github.com/blakestone-x/math/blob/6b4aec0743f2eb0626a7170ee729e66a186e0512/Sun-polynomial-cycles/singular.tex)
already covers every mixed quadratic `aX²+bX+c` with `ab ≠ 0` in
characteristic two. Indeed, its binary linear part has the two distinct
kernel elements `0` and `b/a`. Combining that prior theorem with the new
pure cases gives a human proof for every genuine quadratic over fields of
orders 32 and 64. This is a corollary within the same family; the new Lean
module's direct finite checks concern only the coordinate Frobenius maps.

## 4. Build receipt and boundaries

The module was compiled with Lean 4.19.0 and mathlib commit
`c44e0c8ee63ca166450922a373c7409c5d26b00b`. To reproduce the module build,
run the following from this package directory after installing the pinned
toolchain:

```sh
lake exe cache get
lake build BinaryFrobeniusSmall
```

The complete author receipt is in [verification.txt](verification.txt),
and the [verification summary](verification-summary.md) records the final
status of the whole package. Result for this module: exit code zero, with
no warning. The axiom audit reported:

```text
'BinaryFrobeniusSmall.exists_circle32' depends on axioms: [propext, Classical.choice, Quot.sound]
'BinaryFrobeniusSmall.exists_circle64' depends on axioms: [propext, Classical.choice, Quot.sound]
```

The independent input-to-source comparison checked that the packed integers
decode to the supplied lists, that the displayed labels equal the actual
left-rotation labels including the closing edge, and that all four lists are
permutations of their respective ranges.

The source file SHA-256 at this build was:

```text
BinaryFrobeniusSmall.lean
d60695900fb223a1b6d64fb589c21eff7ce6a00efc687ed6e4109e85bd829652
```

The archived discovery data `frobenius_witnesses.json` has SHA-256
`e20ec44b402493237a0dc5a4fb8db7c19e3cf154c1a1f1b3202b4ac3c9fe33af`.
The Lean theorem does not read or trust that JSON file: its two explicit
integer witnesses are checked from their definitions.

No classification of all affine maps in dimensions five or six is claimed.
No assertion for fields of arbitrary binary extension degree is inferred
from these two witnesses. The previously established obstruction at order
eight remains unaffected.
