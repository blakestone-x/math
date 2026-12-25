# Partial Lean verification of the simplex barrier and hull-capture argument

**Status: 13 specific Lean 4 theorems compiled and independently replayed. The full sharp simplex threshold and Gaussian volume law are NOT yet formalized.**

Exact source `FPTBarrier.lean` (SHA-256 aedb0254df97fb07d0eb1a0720120d0188989dc6a1650117a45ecac70b37cba2) was checked with Lean 4.19.0 and Mathlib commit c44e0c8ee63ca166450922a373c7409c5d26b00b. The author, two independent workers and director separately replayed the source; the independent compiled import check also passed. All thirteen theorem axiom reports contain only `propext`, `Classical.choice`, and `Quot.sound`. There are no placeholders or new axioms.

## Formalized pieces
- Scalar Cramér-rate algebra, exact tilted-rate normalization and the centered variance bound.
- Actual existence of a positive centered tilt via the finite-dimensional intermediate value theorem.
- Product exponential-density comparison and integral transfer on a restricted base measure.
- Independent-block amplification of actual convex-hull failure measures, under the hypothesis that one block has failure measure at most one half.

## Not yet formalized
The simplex probability law/transport, analytic log-concavity and anti-concentration estimate, HLO median sampling bound, pointwise halfspace depth and exact probability integration, Berry–Esseen transfer, and hence the paper's complete sharp upper threshold and Gaussian window remain to be formalized.

## Reproduce in a clean checkout

With official `elan`/Lean available, from this folder:

```sh
lean --version
lake update
lake exe cache get
git -C .lake/packages/mathlib rev-parse HEAD
lake env lean FPTBarrier.lean
```

Expected Mathlib pin: `c44e0c8ee63ca166450922a373c7409c5d26b00b`. The existing replays used a pinned local dependency object cache, **not yet an independently verified clean public checkout**. The source can be recompiled using the instructions above. No external Pegden code is copied. Wesley Pegden's [separate formalization](https://github.com/wpegden/simplex) supplies prior lower-threshold and unspecified-constant upper results and useful conceptual scaffolding; no claim that its existing targets check the new sharp upper side.

- [Exact Lean source](FPTBarrier.lean)
- [Author compile receipt](author-receipt.md)
- [Independent kernel and import replay](independent-replay-recovery4.md)
- [Second independent source replay](independent-replay-taranenko2.md)
- [Director's actual replay stdout](director-replay.log)
- [Main prose proof](../README.md)

### Newer independently replayed v3
[16 partial Lean theorems](v3/README.md), adding the conditional tilted Laplace lower bound and normalized barrier identity/upper inequality. Actual source replay passed; full threshold and Gaussian law not formalized.


[Additional generic quantitative anti-concentration lemma](analytic/README.md): actual Lean source replay by author and independent verifier; tilted-exponential instantiation and full threshold remain open in Lean.


[Seven-module independent analytic source replay](analytic-v2/README.md): five additional actual exponential moment, independence and convolution modules (18 additional printed declarations) and two earlier dependencies all compile, 39 standard axiom reports. Pinned cache rebuild, not full theorem or fresh public checkout.


[Full pointwise normalized-exponential simplex depth theorem](pointwise-depth/README.md): 15 source modules independently replayed, 57 standard axiom reports. Actual pointwise barrier complete in the normalized exponential probability model, not the full random hull theorem or intrinsic uniform volume identity. The previous analytic package is a dependency precursor.


[Actual four-module normalized-exponential simplex hull-capture Lean theorem](hull-capture/README.md): independently replayed finite iid sample miss bound using actual convexHull and measures; no abstract sampling premise. Intrinsic uniform-volume equivalence and asymptotic threshold/Gaussian remain separate.


[Full actual normalized-exponential upper threshold limit in Lean](sharp-upper-limit/README.md): five exact new modules independently replayed and import-only proposition/axioms checked. Finite normalized target/sample law and full first-order limit, intrinsic uniform volume and Gaussian profile separate.
