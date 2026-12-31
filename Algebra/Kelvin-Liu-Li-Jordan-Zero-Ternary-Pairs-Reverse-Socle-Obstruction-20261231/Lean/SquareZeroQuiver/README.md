# Lean: exact universal-extension criterion for square-zero loopless quivers

Parent manuscript: *Jordan-zero ternary pairs in split basic algebras: the exact reverse-arrow--socle obstruction*, commit 043981e0ffe20d7e7186a0902b694ce02aa68588, `Algebra/Kelvin-Liu-Li-Jordan-Zero-Ternary-Pairs-Reverse-Socle-Obstruction-20261231`, §4 radical-square-zero corollary. Primary Liu–Li, arXiv:2612.47608v1. The exact parent TeX is included unchanged (Git blob 0b630b39f7ad3346f06d12b7a365d87d43c246f3).

## Exact theorem

**`JordanQuiver.source_universal_extension_iff`** proves the source's complete square-zero quiver criterion for every finite vertex type V and arrow type E, arbitrary source and destination functions src,dst:E→V with src(e)≠dst(e), and every field K with 2≠0:

> Every pair of K-linear maps δ,τ satisfying the normalized Jordan-zero condition has an associative ternary extension iff there are no two arrows with opposite endpoints.

The formal algebra Q is the genuine finite loopless quiver path algebra with all paths of length at least two killed. It is explicitly constructed as vertex-scalar functions and independent arrow-coordinate functions, with multiplication

    (xy)_v = x_v y_v,
    (xy)_e = x_src(e) y_e + x_e y_dst(e),

including all Ring and Algebra K laws. Thus the radical-square-zero ideal and all vertex/arrow basis operations are actual algebra operations. The formalization is not restricted to a finite field or a bounded vertex count, and does not assume an abstract Jordan-zero-product-determined theorem.

The source's normalized Jordan product is `star x y=(2:K)⁻¹ • (x*y+y*x)`. The proof initially uses its unnormalized counterpart and proves exact equivalence under 2≠0. The source permits an arbitrary extension function; `sourceExtension_iff` proves that an extension is automatically linear by evaluation at 1. Thus the final theorem has the precise source normalized condition and arbitrary-function associative-extension conclusion.

## Proof

* `Algebra.lean` gives the actual coordinate ring, field algebra, idempotents and arrow basis, including finite basis expansion.
* `Factor.lean` directly proves Jordan-zero bilinear factorization in this algebra: all disjoint basis pairs have zero Jordan product, the four incident vertex-arrow values coincide by opposite idempotent cancellation and the zero products between e_src+arrow and e_dst−arrow, and the unit determines the extension on each basis element. This proves the specialization of the established zero-Jordan-product-determined reduction without relying on an unformalized theorem.
* `Pair.lean` proves symmetry, the projected complementary-idempotent equations, centrality of δ(1)+τ(1), equality of normalized left/right pairs, and the centered symmetric Jordan derivation.
* `Derivation.lean` normalizes an arbitrary Jordan derivation by an explicit inner derivation so it kills all vertex idempotents. Each arrow image has zero diagonal and support only on its two endpoint orientations. In absence of reverse arrows, only forward support remains, so the normalized map satisfies ordinary Leibniz on every basis pair and therefore all elements.
* `SourceTheorem.lean` combines these facts to construct an actual associative extension for each Jordan-zero pair when there are no reverse arrows. Conversely, for any reverse arrow pair e,f it constructs the linear antiderivation sending the e-coordinate to f and killing every other coordinate, then proves its Jordan-zero property and explicit associative nonextension by the product e_src(e)·arrow(e).

The parent paper's broader higher-radical Peirce classification, dimension formula, and arbitrary off-diagonal-ideal theorem are not asserted as formalized. This packet is the exact named radical-square-zero corollary over arbitrary fields and finite loopless quivers.

## Reproduce

Lean 4.30.0-rc1, Mathlib commit a090f46da78e9af11fee348cd7ee47bf8dd219d2. Run `MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean bash build.sh` with built dependencies. Five proof modules are compiled in a fresh temporary directory; source axiom reports are compared byte-for-byte with a fresh import. Only standard Lean axioms are accepted, no native decision, admissions, or external checker. No compiled outputs included.
