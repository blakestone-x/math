# Lean verification of the A202062 counting model and kernel

[CountingTree.lean](CountingTree.lean) starts from actual words, stored in reverse order. It proves that recursive avoidance is equivalent to absence of a 201 sublist, that the direct word enumeration is exact and duplicate-free, and that the compressed generating tree has the same count at every depth. It verifies the three label-transition families and the first five counts.

[CountingKernel.lean](CountingKernel.lean) derives the denominator-cleared two-catalytic-variable functional equation coefficient by coefficient over an arbitrary commutative ring. It proves the low and high row telescoping equations, expands the exact polynomial kernel printed in [the classical proof](full-proof.md), and proves that specializing the catalytic variables to 1 gives the original word count. The equation is derived from the word model, not postulated as an axiom.

[KernelBoundary.lean](KernelBoundary.lean) independently verifies the division-free boundary certificate and the rational identities proving the boundary invariant whenever the stated field denominators are nonzero. It does not establish existence of a formal root or select the counting branch.

All three files replayed independently with standard-library Lean 4.24.0. The named theorem audits use only standard axioms; no placeholders are present. From this folder:

```sh
lean -o CountingTree.olean CountingTree.lean
LEAN_PATH=. lean CountingKernel.lean
lean KernelBoundary.lean
```

**Remaining formal gap.** The [prior review branch](https://github.com/blakestone-x/math/blob/d62e84dc1ce5da0a9e2be4696a512b706ee52b88/201-avoiding-ascent-sequences/formal-scalar-branch.md) formalized the algebraic end of the proof. The link from this genuine counting kernel to that explicit transformed algebraic branch has not yet been formalized here.
