# Complete right self-injectivity classification

This supplement gives a full kernel-checked mathematical answer to Question 10 of Al-Bar, Assiri, Umar and Zubairu, arXiv:2612.42956v1. For every set X, finite or infinite, its full partial transformation monoid is right self-injective if and only if X has at most one element. The left self-injectivity theorem and historical priority are not asserted as new here.

The Lean model `PM X := X → Option X` is exactly a partial map: `none` means undefined, `some y` is the value y. `mul f g` applies f and then g (the source's maps-on-the-right convention). We prove associativity, two identity laws, and two zero laws. Right associativity of external actions is required but the unit-action law on external acts is deliberately **not** imposed, matching the source.

## Formal theorem and exact scope

* `RankOne` is the right ideal of functions with at most one distinct defined output. `rankOne_mul` proves its closure under right action, and `obstruction_right` proves equivariance of the explicit map. The map transforms a constant partial map defined on at least two different points into a singleton-domain map at a specified point p with the same value, and sends every other ideal token to zero.
* `nonextension` proves no right-equivariant function on the whole regular act can extend this ideal map when distinct points u,v exist. The proof determines the putative extension from its value at the identity; singleton-domain maps force that value to be zero, then a constant map defined at the pair contradicts it.
* `small_extension` proves extension along arbitrary stable-subset inclusions for every right associative action, on a universe-polymorphic carrier, when X is subsingleton. It explicitly constructs the extension from whether b·1 lies in the subact.
* `small_embedding_extension` also proves extension along every injective equivariant map from an arbitrary carrier, via its stable image. The carriers can be in different universes.
* `not_injective_of_pair` converts the obstruction to failure of the actual right-self-injectivity property, and `right_self_injective_iff` is the final arbitrary-X biconditional. The predicate tests all right associative carrier actions in the same universe as X; this is sufficient for the negative direction because the failing regular act is in that universe. The positive inclusion and embedding theorems hold in arbitrary universes, covering the unrestricted mathematical statement.

Nothing here formalizes the paper's question about order-preserving transformations or claims priority for the source's left self-injectivity theorem. Shoji's earlier theorem and bibliographic correction are documented in the accompanying mathematical manuscript.

## Reproduction

Lean 4.30.0-rc1 commit `714601baf118066cbf3f282361339c6d06665b2a`, Mathlib commit `a090f46da78e9af11fee348cd7ee47bf8dd219d2`, with Mathlib's manifest-pinned dependencies and ordinary prepared Lake cache.

```bash
LEAN_BIN=/path/to/lean MATHLIB_ROOT=/path/to/pinned/mathlib bash build.sh
```

Set MATHLIB_DEPS if packages are stored outside Mathlib's default .lake/packages path. The build checks pins and tracked source cleanliness, compiles each proof into a fresh directory, then checks a separate importing source. All 23 axiom reports must match in both runs and use only subsets of propext, Classical.choice, and Quot.sound. No public CI assertion.

Independent portable-wrapper local replay passed: 23 declarations and 46 matching standard-or-fewer source/importer axiom reports. [Receipt](portable-replay-receipt.txt).
