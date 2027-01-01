# Lower exceptional genera and exact invariants in the OpenAI Lipman–Zariski construction

This source-relative extension changes the geometric input of OpenAI/math result #048 (September 23, 2026). Its original candidate counterexample has one exceptional curve of genus 21; our blowup of the anticanonical elliptic quadric model supplies the same residue, pencil, trace and finite-jet hypotheses with three, four or five marked points.

| marked points | exceptional genus | self-intersection | geometric genus | maximal-ideal multiplicity |
|---|---:|---:|---:|---:|
| 3 | 15 | -7 | 30 | 10 |
| 4 | 17 | -8 | 33 | 12 |
| 5 | 19 | -9 | 36 | 14 |
| 6 (source model) | 21 | -10 | 39 | 16 |

The analytic germs have free rank-two tangent sheaf, Gorenstein discrepancy -5, divisorial associated graded ring equal to the section ring of the exceptional fourth root, and normalized maximal-ideal blowup smooth in one step. Algebraization uses the original source's proposition giving the same completed local ring and globally free algebraic tangent sheaf.

- [Original exact pinned OpenAI preprint and source files](https://github.com/openai/math/tree/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/A-singular-normal-affine-surface-with-free-tangent-sheaf-September-23-2026).
- Paper: paper.tex. Verification: VERIFICATION.md.

The result is explicitly conditional on the detailed analytic and algebraization transfer of the original preprint, not an independent general disproof, claim of minimal genus, or external validation. See paper for exact scope. The algebraic models are stated to have the same completed local rings; the resolution statements are about the constructed analytic germs.

## Amendment: genus thirteen with two marked points

This amendment belongs to the existing #1106 source-relative paper, not a separate result count. [Immutable original paper](https://github.com/blakestone-x/math/commit/c7b982520955eab49bf2341ae8d46b3d0c2091f8).

The new global residue comparison on a generic ruling fiber proves the trace isometry directly and removes the source comparison's three-marked-direction requirement. It also fixes a harmless but necessary overall sign in the comparison: the direct global restriction map is the negative of the original residue-dual map. Two marks suffice; the resulting exceptional genus is 13, self-intersection -6, geometric genus 27, maximal-ideal multiplicity 8. The divisorial associated graded algebra is the section ring of L, Hilbert series (1+4t³+t⁶)/(1−t)²; normalized maximal-ideal blowup resolves the analytic germ in one step.

The source's analytic and algebraization machinery remains an explicit dependency. No independent general disproof or minimum-genus claim. See [standalone proof (PDF)](amendment.pdf), [TeX](amendment.tex), and [independent verification](AMENDMENT-VERIFICATION.md).
