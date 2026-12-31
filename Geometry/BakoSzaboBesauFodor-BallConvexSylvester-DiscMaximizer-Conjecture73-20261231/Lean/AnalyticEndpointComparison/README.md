# Sylvester ball-convex maximizing disk: analytic endpoint proof in Lean 4

This package formalizes the two analytic endpoint ranges of the scalar inequality in Sections 1–2 of [the parent manuscript](https://github.com/blakestone-x/math/blob/e27cf776915fd83aef81163e2193293636f63fbc/Geometry/BakoSzaboBesauFodor-BallConvexSylvester-DiscMaximizer-Conjecture73-20261231/manuscript.tex). Parent Git blob c278625c8526c7b94dca971456884a2ae0db2e9d, SHA-256 696d84cd9d326891dbc95126b0afd56dae462a48330869eb2a07f1cc612a16ba. The paper credits Bakó-Szabó, Besau and Fodor arXiv:2608.29975v1.

The literal kernel, expressed in distance-coordinate t, is sourceV(t)=2(arcsin(t)−t sqrt(1−t²)), sourceH(t)=72t sqrt(1−t²) arcsin(t)−84t²+20t⁴+12 arcsin(t)², sourcePsi(A,t)=6A sourceV(t)+sourceH(t).

* Angular.lean proves exact derivatives, the strict V upper bound, both B bounds, and the endpoint primitive comparisons by monotonic differentiation (equivalent to the integrated inequalities). The π bound needed by the endpoint proof follows from the V upper bound.
* Endpoints.lean proves strict increase of V/sin², disk support separation, and the two actual angular endpoint theorems.
* Source.lean proves literal arcsin/square-root identification and `source_endpoint_comparison`: for 0<A<π, ell in [0,1] with sourceV(ell)=A, if A≤π/2 or A≥19π/20, then sourcePsi(A,sqrt(A/π))<sourcePsi(A,ell).
* Cap.lean proves the capped kernel monotonicity, majorization, equality on the disk support, and strict inequality above it, under the source unimodality hypothesis. `source_endpoint_cap` specializes to the two proved analytic ranges.

This is not a formalization of the middle-interval certificate, cited threshold lemma, probability/measure rearrangement or the full geometric Conjecture 7.3. Strict unimodality is an explicit assumption in the cap theorem. The endpoints and literal support separation are unconditional within their stated hypotheses.

## Reproduction

Lean 4.30.0-rc1; Mathlib commit a090f46da78e9af11fee348cd7ee47bf8dd219d2, with required imports built. Run:
```bash
MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean ./build.sh
```
The script checks pinned Mathlib and source hashes, builds the exact Mathlib trigonometric derivative import (Git blob 6642d8173ff07b192351d0220dba69a0c7c4bac7) into a temporary overlay, builds all local modules and fresh-imports the same declarations. It requires identical reports and checks against the standard axiom whitelist.
