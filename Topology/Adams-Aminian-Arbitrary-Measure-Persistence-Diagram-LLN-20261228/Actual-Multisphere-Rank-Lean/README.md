# Machine-checked finite orthogonal multisphere Čech-cycle rank

Source: `Topology/Adams-Aminian-Arbitrary-Measure-Persistence-Diagram-LLN-20261228/Multisphere-All-Low-Degrees.md` in blakestone-x/math, exact Git blob `4ff0cfc6d9056b0444ab1971172f86d1a146445d`. This is a formalization of its finite orthogonal-group geometric and cycle-rank mechanism, with standard Lenz/join constructions credited there.

## Statements and boundaries

`MultisphereProof.lean` defines genuine finite Euclidean configurations, Čech faces, a finite oriented subset-chain boundary, explicit join-difference cycles and the linear image of early cycles under quotient by later boundaries.

* The real-inner-product weighted variance identity, squared radius `(g−1)/(2g)`, centroid equality and lower bound hold for points of norm squared 1/2 in pairwise orthogonal groups. A duplicate-group extension of separation at least s has enclosing squared radius at least `(g−1)/(2g)+s²/(4g²)`; for g≥2 and 0<s≤1 the associated square-root gap is at least `s²/(8g²)`. Thus no strictly larger Čech face containing any transversal exists at the later radius chosen with gap `s²/(16g²)`. The Čech face predicate actually quantifies over an enclosing center.
* The oriented deletion boundary is defined by the signed local vertex rank on finite subsets of the dependent sum of all vertex groups. Transversal rank equals group index. For every choice of a nonbase vertex in each group, the alternating join cycle is defined by a finite Boolean cube sum. The boundary cancels by flipping the deleted bit and splitting the finite cube into its two fibers; there is no division by two, so the argument holds over every field. Each cycle has the unique all-nonbase transversal coordinate equal to 1, where all other cycles have coordinate 0.
* All early cycles have genuine Čech faces as support. Actual later boundary columns of all allowed next-dimensional Čech faces vanish on every transversal coordinate. Linear independence holds in the actual quotient by their span. The cardinality of the index set is exactly `∏ i, (q i − 1)`. The theorem `actual_persistent_rank_lower` gives this lower bound on the finrank of the range of the linear map from the early supported cycles to the ambient chain coordinate space modulo the span of later boundary columns. This is the finite chain-level persistent rank calculation; the ordinary homological identification with the image of the Čech persistence map is prose (not a Mathlib homology API formalization). Boundary-squared-zero for arbitrary global chains is not separately proved.
* The actual explicit coordinate embedding `blockEmbed` takes EuclideanSpace ℝ (Fin k) into EuclideanSpace ℝ (Fin g × Fin k). It preserves norms and within-block distances and gives exact pairwise cross-block orthogonality. `explicit_multisphere_rank` specializes the full finite rank theorem to these actual Euclidean block sites, assuming each local configuration has squared norm 1/2 and the stated separation.

No claim is made that the stochastic persistence theorem, existence of large separated spherical packings, its lifetime exponent, arbitrary larger ambient embeddings, perturbation stability/interleaving theory, or Adams–Aminian's complete measure counterexample is formalized in Lean.

## Reproducibility

Lean 4.30.0-rc1 (714601baf118066cbf3f282361339c6d06665b2a), Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Use pinned prebuilt dependency artifacts in the corresponding Mathlib checkout and its .lake/packages; no additional custom axioms or native decisions. Rename the three supplied exact artifacts respectively `MultisphereProof.lean`, `Check.lean`, `build.sh` in a fresh directory. Run `LEAN_BIN=/path/to/pinned/lean SPHERE_DEPS=/path/to/pinned/mathlib/.lake/packages bash build.sh`. The wrapper creates a fresh object and checks the standalone importer.

| File | bytes | SHA-256 |
|---|---:|---|
| MultisphereProof.lean | 30737 | 8b19e4b6d10c18e43e4387e4670d46ee1df15f762df72ca3f7f02d7241ae91ea |
| Check.lean | 3199 | 14902f86401c0183c6351c323dc794b87aa703f8a206c8eb56482a922d5bc7d3 |
| build.sh | 1634 | fd3011c9279967220b30c90171aef3250db13d01a473544f620983b471429f39 |

Author fresh separate-object build and importer both EXIT0. 80 total axiom reports (40 distinct theorem signatures twice): 37 standard propext/Classical.choice/Quot.sound, one propext/Quot.sound, two propext only. No compiler warnings or errors, no sorry/admit declarations or nonstandard axioms. Author combined log SHA-256 `0b29e95bd7647c6a48a695adfe079f9cd665d3704b61077e1f80b1003c855637`. Independent fresh compiler and standalone importer replay EXIT0, 80 reports (74 full standard, 2 propext/Quot.sound, 4 propext only), no warnings/errors/admissions. Root log SHA256 2b3a5dfc97289596f9c4a8974e751fdaee584d071ac7cababfe7d84701c2a4df. Pinned dependency replay, not public CI or expert acceptance.
