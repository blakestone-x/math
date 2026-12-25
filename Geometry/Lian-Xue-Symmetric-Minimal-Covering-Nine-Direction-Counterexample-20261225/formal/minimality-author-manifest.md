# LX9 full ordinary-minimal symmetric no-Kuhn counterexample — Lean 4.30.0-rc1 author replay

2026-12-25 09:31 UTC; **author compilation complete: all four new exact modules passed exit 0; external fresh independent replay pending**. The 13 predecessor modules already passed independent public immutable source wrapper replay at main commit 64eff7f… (the separate predecessor receipt records exact full commit). This supplement adds ordinary minimality, not merely symmetry and covering. No mathematical assumption from the manuscript is inserted as an axiom.

## Exact theorem

```lean
LX9.symmetric_minimal_no_Kuhn_counterexample :
    ∃ P : Set Point,
      IsCompact P ∧ Convex ℝ P ∧ (interior P).Nonempty ∧ Symmetric P ∧ Cover P ∧
      (∀ Q,Q⊆P→IsClosed Q→Convex ℝ Q→Cover Q→Q=P) ∧
      (∀ a b c : ZTriple,|det3 a b c|=1 →
        ¬ (∀ t∈family a b c,∃ p : Point,∀ v∈t,p+castZ v∈P))
```

Point = ℝ × ℝ × ℝ, ZTriple = ℤ × ℤ × ℤ, origin symmetry, actual all-real lattice covering `Cover P := ∀ x : Point,∃ z : ZTriple,x-castZ z∈P`. Minimality is against every closed convex covering subset, not just symmetric subbodies. Full interior is independently proved by Baire's theorem. The final no-Kuhn property excludes every common unimodular basis, not just a bounded search, using the previously checked finite certificate for K and hereditary exclusion for P⊆K. This supplies full ordinary-minimal symmetric counterexample to Lian–Xue original v1 Conjecture 1.4, as well as the stronger common-family failure in v1 6.1/6.3. Current source v3 Problem 1.4 asks broader classification; no complete classification claim. The formal witness P is a Zorn-extracted subbody of the halfspace-defined K; no identification with the exact original convex hull is needed. No claim that P has exactly 19 difference lattice points is formalized here, although the surrounding paper establishes this via the separate sharp eight-direction result. No external PR.

## Exact new sources, dependency order
- `LX9MinimalSymmetricZorn.lean` — 5086B SHA256 fd707436193c81ae7dcc5e93d42ea73cfa2b0c40a8ae66093b869d8a2bee378b
- `LX9ExposedPoint.lean` — 3610B SHA256 ef8ce3a6215496fd1d36d449ca8c8d0dccb4c81a22bdc1dd9ba05a9537ff8cad
- `LX9PairedCapLocal.lean` — 7240B SHA256 f60b681f12c9b402a5a656d0359b4c0a0bef57d434cf51bfcd5f5425820a5734
- `LX9OrdinaryMinimality.lean` — 7218B SHA256 499384031e2a485ccf142cd7672b43e1d3bc67a22d99ffca6271c1e55a999694

The existing predecessor thirteen source objects and hashes remain unchanged: `author-manifest.md`.

- `LX9MinimalSymmetricZorn`: closed lattice and coset representatives; minimum symmetric subset exists by reverse inclusion Zorn, compact nested nonempty intersections; Baire nonempty interior.
- `LX9ExposedPoint`: strict Hahn–Banach separation from proper closed convex covering Q and a small quadratic term produce unique maximizer of linear exposing functional outside Q.
- `LX9PairedCapLocal`: exact lattice isolation, existence of third representative of antipodal coset using tangent nonzero direction and local closedness of other translated copies, compact shrinking exposed caps.
- `LX9OrdinaryMinimality`: simultaneous cap replacement preserves covering; symmetric minimality implies ordinary minimality; full final theorem.

## Build
Copy exact 17 modules and wrapper into one directory, naming the source files by module name (.lean); name importer Check.lean. Run 
```bash
LX9_DEPS=/path/to/pinned/.lake/packages LEAN_BIN=/path/to/lean-4.30.0-rc1-linux/bin/lean bash build.sh
```
Wrapper creates a fresh object directory, checks all nine git dependency pins, compiles 17 source modules sequentially with one compiler worker, then runs standalone importer. Dependency pins are unchanged from predecessor manifest; Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Installed compiled dependency cache may be reused; proof source objects must be rebuilt for clean public verification.
- `build.sh` 1974B SHA256 7e81fc769a0cc16e5e8bfd0b6fef0db579a59e879564b1831917c549d0c04b54
- `Check.lean` 312B SHA256 a41ac14ca9c34049294404f4cb93d5882d94a137314b6190820636e38f65246f
 
## Author compiler outputs
### LX9MinimalSymmetricZorn
```
Try this:
  [apply] abel_nf
'LX9.exists_minimal_symmetric' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.cover_nonempty_interior' depends on axioms: [propext, Classical.choice, Quot.sound]
```

### LX9ExposedPoint
```
'LX9.exposed_outside' depends on axioms: [propext, Classical.choice, Quot.sound]
```

### LX9PairedCapLocal
```
LX9PairedCapLocal.lean:111:35: warning: unused variable `hv`

Note: This linter can be disabled with `set_option linter.unusedVariables false`
'LX9.lattice_gap' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.lattice_isolation' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.third_rep' depends on axioms: [propext, Classical.choice, Quot.sound]
'LX9.cap_close' depends on axioms: [propext, Classical.choice, Quot.sound]
```

### LX9OrdinaryMinimality
```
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
```

All 10 new axiom reports contain only standard `propext, Classical.choice, Quot.sound`. No sorry or new axiom in compiled files; no use of native_decide. (One warning for unused variable, one deprecated syntax warning; no effect on proof.) The new wrapper itself has not yet run as full 17-source independent verification. Recovery4 received exclusive compiler slot for independent four exact source replay plus importer.
