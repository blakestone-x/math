# Independent exact four-module ordinary-minimal LX9 formal replay, 25 December 2026

**Actual PASS all four newly frozen proof modules plus modern standalone Check importer**. Exact independent fresh build in /path/to/fresh-source. Reused only my own independently compiled public immutable 13 predecessor objects from commit 64eff7f09a4f4bef5d237d33f9b751fe60d27c35 (public receipt public-source-replay.md, 14379B SHA3082935e42623731e7c48f66cf55e51c8d338aeb8bfce609cae64e45633aa880). No author proof objects used. New module proof bytes from the supplied exact source, exact source SHA match author. Check.lean and full 17-module wrapper staged from the supplied sources. This is frozen exact new-module source replay building on verified public chain; not public 17-module release replay yet.

Commands:
    cd /path/to/fresh-source
    set -euo pipefail
    p="$PWD"; w=/path/to/working-directory
    export LEAN_PATH="$p:$w/lx9-r4-public-64eff/objects/lx9-lean-build.w5jMs8"
    for d in "$w"/simplex-pegden-cold/.lake/packages/*/.lake/build/lib/lean; do LEAN_PATH="$LEAN_PATH:$d"; done
    export LEAN_PATH
    lean_bin="$w/lean-4.30.0-rc1-linux/bin/lean"
    for f in LX9MinimalSymmetricZorn LX9ExposedPoint LX9PairedCapLocal LX9OrdinaryMinimality; do
      "$lean_bin" -j1 --root="$p" -o "$f.olean" "$f.lean"
    done
    "$lean_bin" -j1 --root="$p" Check.lean

Lean 4.30.0-rc1 commit714601baf118066cbf3f282361339c6d06665b2a, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2 and eight exact previously public-wrapper-validated dependencies, same unchanged cache. All four source outputs exit0, Check.lean actual exit0. Ten new module axiom reports plus two standalone importer reports all standard propext/Classical.choice/Quot.sound, no sorry/admit/native_decide or new axioms.

The final existential theorem is now strictly stronger than earlier explicit K result. It gives some P ⊆ real triples, compact, convex over ℝ, nonempty interior, origin-symmetric, genuine lattice covering for every point, **ordinary inclusion-minimal among all closed convex covering subsets**, with no symmetry restriction on Q in the minimality quantifier. No unimodular basis admits translated copies inside P of all six Kuhn tetrahedral vertex sets. This matches the geometric scope including ordinary minimality required by Lian–Xue v1 Conj1.4; convexity lifts vertex containment to tetrahedron hull containment. Proof uses Zorn for symmetric minimal covering subbody, exposed point outside any hypothesized smaller closed convex covering subset, paired symmetric cap trimming and lattice-isolation/third representative argument to prove ordinary minimality, then inherits no-Kuhn under subset K. Actual theorem printed by stand-alone import. No public 17-module proof release or fresh dependency installation claim, no external acceptance or novelty settled.

Raw exact evidence:
```
SOURCE
ef8ce3a6215496fd1d36d449ca8c8d0dccb4c81a22bdc1dd9ba05a9537ff8cad  LX9ExposedPoint.lean
fd707436193c81ae7dcc5e93d42ea73cfa2b0c40a8ae66093b869d8a2bee378b  LX9MinimalSymmetricZorn.lean
499384031e2a485ccf142cd7672b43e1d3bc67a22d99ffca6271c1e55a999694  LX9OrdinaryMinimality.lean
f60b681f12c9b402a5a656d0359b4c0a0bef57d434cf51bfcd5f5425820a5734  LX9PairedCapLocal.lean
a41ac14ca9c34049294404f4cb93d5882d94a137314b6190820636e38f65246f  Check.lean
7e81fc769a0cc16e5e8bfd0b6fef0db579a59e879564b1831917c549d0c04b54  build.sh
NEW_OBJECTS
20965a59ab792ee1d74b2e599cb526ecd8284adcf54431acc02ade8ae753cee1  LX9ExposedPoint.olean
0b5926b636ed418aab3beb5baf6070c12badd6f70f22b0793ec15f24109c9de5  LX9MinimalSymmetricZorn.olean
551245b42c618fe475bb3636975224d5703111c06705247e98f2446d27aec487  LX9OrdinaryMinimality.olean
0a94c6e26535eb35c5d802c96a2866d4b30dceeca5ca4b02c09141d823753722  LX9PairedCapLocal.olean
PREDECESSOR_OBJECTS
659ebf4eb2e696dd44cd36774ba76bdfbd7435e7ceb4dfe834f7c8cf955bdd6d  LX9Base.olean
3c719f045c047b2042cf4bc95d5c5e0c35d19ea3715544ead5b19d30e61fe73b  LX9Counterexample.olean
afbf86cac6c5ec2af09dfdebd5c3dfcbd0e093a70d0fb402a742954bfd1069b7  LX9CoverTree.olean
276c4be3e4846ce9b4b12a35466661fdcbc18f1a3b729f624d3dc99bfde08a45  LX9Directions.olean
6a11f88fa4e781d5ab5413e08c4e5ecc6fd5015df4ba78122c1df7f6255d6498  LX9Leaves0.olean
dcc7d73705dd50c01d9f93e9d2feeae244d3c1fa6d6d52d447f6a49fbf4d8820  LX9Leaves1.olean
a79a8603959fece75ec65a891f99abe1a59f5bec3dac44509b256e5d3f208d10  LX9Leaves2.olean
62c3ecaa94afe0b90d3814ef24347edc23dfbc8345113c53a923c063cb42159c  LX9Leaves3.olean
637d9b17568e8f99c210512c24d1a039ccba0dbe727c2c424b326fcb60e9bf7e  LX9Leaves4.olean
fbf4a32dd2949923fb080fd2cdb996d325983e66482ed1e5a586aaa6908a7471  LX9Leaves5.olean
f2f7f87ba95480ebd7f3522c4747abd287bc37c38841ab65fc1f67e667ce80bd  LX9Leaves6.olean
068325840687338bad7e5629d82fdd882e2701b62601e175dcfa2bf1d60de65a  LX9Leaves7.olean
43e9029de9f8e2320ac94c81786f08687b371f3d3ef8a88d788667500b3f6363  LX9LinearCert.olean
ACTUAL_REPLAY
Lean (version 4.30.0-rc1, x86_64-unknown-linux-gnu, commit 714601baf118066cbf3f282361339c6d06665b2a, Release)
Try this:
  [apply] abel_nf
'LX9.exists_minimal_symmetric' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.cover_nonempty_interior' depends on axioms: [propext, Classical.choice, Quot.sound]
EXIT0 LX9MinimalSymmetricZorn
'LX9.exposed_outside' depends on axioms: [propext, Classical.choice, Quot.sound]
EXIT0 LX9ExposedPoint
LX9PairedCapLocal.lean:111:35: warning: unused variable `hv`

Note: This linter can be disabled with `set_option linter.unusedVariables false`
'LX9.lattice_gap' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.lattice_isolation' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.third_rep' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.cap_close' depends on axioms: [propext, Classical.choice, Quot.sound]
EXIT0 LX9PairedCapLocal
LX9OrdinaryMinimality.lean:22:2: warning: `push_neg` has been deprecated. Prefer using `push Not` instead.
If you'd rather continue using `push_neg` in your project, you can implement it as follows:
```
open Lean.Parser.Tactic in
macro "push_neg" cfg:optConfig loc:(location)? : tactic =>
  `(tactic| push $cfg:optConfig Not $[$loc]?)
```
'LX9.trim_cover' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.symmetric_minimal_is_ordinary' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.symmetric_minimal_no_Kuhn_counterexample' depends on axioms: [propext, Classical.choice, Quot.sound]
EXIT0 LX9OrdinaryMinimality
LX9.cover_cube (x : LX9.Point) (hx : LX9.Sat LX9.cubeRows x) : LX9.CoverResult LX9.baseRows x
LX9.cover_all (p : LX9.Point) : ∃ z, p - LX9.castZ z ∈ LX9.K
LX9.no_Kuhn (a b c : LX9.ZTriple) (hdet : |LX9.det3 a b c| = 1) :
  ¬∀ t ∈ LX9.family a b c, ∃ p, ∀ v ∈ t, LX9.Sat LX9.baseRows (p + LX9.castZ v)
LX9.symmetric_no_Kuhn_counterexample :
  IsCompact LX9.K ∧
    Convex ℝ LX9.K ∧
      (interior LX9.K).Nonempty ∧
        (∀ x ∈ LX9.K, -x ∈ LX9.K) ∧
          (∀ (p : LX9.Point), ∃ z, p - LX9.castZ z ∈ LX9.K) ∧
            ∀ (a b c : LX9.ZTriple),
              |LX9.det3 a b c| = 1 → ¬∀ t ∈ LX9.family a b c, ∃ p, ∀ v ∈ t, p + LX9.castZ v ∈ LX9.K
'LX9.symmetric_no_Kuhn_counterexample' depends on axioms: [propext, Classical.choice, Quot.sound]
LX9.symmetric_minimal_no_Kuhn_counterexample :
  ∃ P,
    IsCompact P ∧
      Convex ℝ P ∧
        (interior P).Nonempty ∧
          LX9.Symmetric P ∧
            LX9.Cover P ∧
              (∀ Q ⊆ P, IsClosed Q → Convex ℝ Q → LX9.Cover Q → Q = P) ∧
                ∀ (a b c : LX9.ZTriple),
                  |LX9.det3 a b c| = 1 → ¬∀ t ∈ LX9.family a b c, ∃ p, ∀ v ∈ t, p + LX9.castZ v ∈ P
'LX9.symmetric_minimal_no_Kuhn_counterexample' depends on axioms: [propext, Classical.choice, Quot.sound]
PASS import Check.lean
NONSTANDARD
```
