# Cano et al. Question 14: finite two-stage blocker packing

**Updated formalization:** The [complete new Q14 upper proof](README-RECOLOR.md) extends this 23-declaration core with the actual finite indexed recoloring construction and growth bound. Run `build-recolor.sh` for all 42 declarations.

Mathematical companion to the all-fixed-terminal-graph fractional blocker theorem, Cano et al. arXiv:2403.06291v2 Question 14. This module formalizes the actual finite probability/counting engine under explicit structural hypotheses; it does not claim that the whole list recoloring construction or source asymptotic theorem is Lean formalized.

* The sample space is the actual finite dependent product Fintype.piFinset of vertex color rows. Collision count times the size of one row is bounded by total assignments via an injective coordinate update. For an injective list of prescribed coordinate indices, fixed-assignment count times q^l is bounded by the product cardinal when every row size≥q. Union over injective assignments of l distinct prescribed colors gives a^l times this bound. Filtering on inequalities for an explicit edge Finset gives a nonempty good product sample space of at least half its initial size when 2|E|≤q.
* Given a k-set H and fixed partial range F of at most k−l colors, hitting H forces l distinct prescribed colors from outside F. The conditional hit count is proved from actual finite subset selection, cardinal equivalence and the previous product bound.
* The outer space is actual G.powersetCard l of reserved unused l-sets. If a sampled range contains H, the chosen I is contained in S\H, and |S\H|≤a, under explicit source structural hypotheses. The probability is the mean over all I of the conditional fractions (thus does not reweight I). Actual Finset counting and sums prove the exact bound 2·choose(a,l)·a^l/(choose(|G|,l) q^l).
* `source_probability_packing` uses |G|+1−l≥k/4 and q≥k/(4a), deriving literal constant C=2·l!·choose(a,l)·(16a²)^l and upper hit probability C/k^(2l). This is source l=s+1.
* `fractional_average` proves the finite double-sum averaging inequality, and `source_fractional_bound` proves total blocker weight≥k^(2l)/C. `source_unblocked_range` supplies a genuine sample avoiding every blocker if the number of blockers times C is smaller than k^(2l). These are actual finite event relations, not assumed probabilistic estimates.
* `intersection_budget`, `reserve_room`, `partial_range_structure` separately formalize the structural intersection budget, disjoint reserve selection and the size, avoidance and outside-S bounds of the source partial range.

The source's complete construction of input clique representatives, replacements, small-vertex c-coloring, large-row size constants and conversion to graph list-choosability remain prose. This module gives the deterministic finite product and fractional packing core plus structural lemmas, not full Question 14 in Lean.

## Reproduction
Lean 4.30.0-rc1 (714601baf118066cbf3f282361339c6d06665b2a), Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Run `bash build.sh` with LEAN_BIN and MATHLIB_ROOT set. The script checks exact source hashes and compares the 23 named source and fresh-import axiom reports. No native_decide or admitted proof.
