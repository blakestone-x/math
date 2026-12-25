# Actual Lean verification: Kaibel–Pokutta split game and cube free sum

Source: `/agent_notes/Kaibel-Pokutta-Split-Game-Characterization-Free-Sum-Embedding-Lean419-20261225.lean` exact 14665 bytes, SHA256 dcd06c10bcf048f2fd47e38821a754d6192e8ea969d146ff1ebd7b59e1f18de6.
Mathematical manuscript: /agent_notes/Kaibel-Pokutta-Extremal-Simplicial-Cube-Polytopes-Quadratic-Exponential-Growth-Game-Nondegeneracy-Antipodal-Defects-v2-Review-20261225.md (16648 bytes). No priority claim for game terminology.

## Exact formal scope
- For arbitrary positive d and real d-by-d M whose columns sum to one (negative entries allowed), `KPSplit.all_proper_exposure_iff` is an iff between all proper maximizing sets of the actual two-layer functional (u_i-t, -(M^T u)_j+t), with sum u=0 and real t, having at most d vertices and the game condition for every nonnegative probability vector v: card argmax(M^T v) ≤ card supp v.
- Formalizes full finite maximizing-set equivalence, including the normalization of nonconstant u to a probability vector with a zero, both directions, full-support exception, actual balancing vertical parameter, exact equality of mixed-face vertex sets as disjoint sum, pure-layer bound, proper/nonzero guards. Handles d=1.
- `KPFreeSum` verifies explicit mutually inverse real-coordinate embedding and recovery for positive factor dimensions d+1,e+1; additivity, preservation of negatives and antipodal iff, each factor sign vector maps to sign coordinates, no cross-factor antipodes. 
- **Not formalized:** geometric proof that centered affine simplex pairs produce all zero-sum evaluations, convex hull/faces and simpliciality equivalence, free-sum facet polarity and defect cardinal additivity, exponential counting, finite seed verification. Thus finite matrix functional theorem and coordinate embedding are actually Lean verified, not the entire KP paper or geometric theorem.

## Build and replay
Official Lean4.19.0 commit 6caaee842e94, pinned Mathlib commit c44e0c8ee63ca166450922a373c7409c5d26b00b. Import only Mathlib.Analysis.MeanInequalities. Actual local clean module build `lake env lean -o KPSplitGameFreeSum.olean KPSplitGameFreeSum.lean`, separate process imported that compiled object. Exit 0 with no errors/warnings. 12 #check statements including all main and layer lemmas; 7 #print axioms statements all only [propext, Classical.choice, Quot.sound]. No placeholders or extra axioms. This is local pinned-toolchain replay, not public CI.

Reproduce using a Lean project with lean-toolchain leanprover/lean4:v4.19.0, lakefile:
```lean
import Lake
open Lake DSL
package fathom_lean_research
require mathlib from git "https://github.com/leanprover-community/mathlib4.git" @ "c44e0c8ee63ca166450922a373c7409c5d26b00b"
```
Use `MATHLIB_NO_CACHE_ON_UPDATE=1 lake update`, `lake exe cache get Mathlib.Analysis.MeanInequalities`, save exact source as KPSplitGameFreeSum.lean, build as above. Separate replay with LEAN_PATH including current project.
```lean
import KPSplitGameFreeSum
#check KPSplit.all_proper_exposure_iff
#print axioms KPSplit.all_proper_exposure_iff
#print axioms KPFreeSum.recover_embed
#print axioms KPFreeSum.embed_recover
#print axioms KPFreeSum.antipode_iff
#print axioms KPFreeSum.no_cross_antipode
#print axioms KPFreeSum.left_signs
#print axioms KPFreeSum.right_signs
```


Independent root fresh local object compile and isolated import, official Lean 4.19.0 Mathlib c44e0c8ee63ca166450922a373c7409c5d26b00b, exit 0:

```
'KPSplit.all_proper_exposure_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'KPFreeSum.embed_injective' depends on axioms: [propext, Classical.choice, Quot.sound]
'KPFreeSum.no_cross_antipode' depends on axioms: [propext, Classical.choice, Quot.sound]
```
