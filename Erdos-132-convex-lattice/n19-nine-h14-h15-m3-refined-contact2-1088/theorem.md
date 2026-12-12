# Triangle-or-cap pruning at fourteen and fifteen hull vertices

**Theorem.** For nineteen points, exactly nine positive distances, and at least twenty occurrences of the second-largest distance, exclude the following three-diameter types. Use the canonical cyclic census in the applicable verifier:

- Fourteen strict extreme vertices: U5, U6, U7, U8, U23, U31, U48, U53, U68, U71, U86, U101, U131, U132, U144, U147.
- Fifteen strict extreme vertices: U4, U5, U6, U22, U27, U44, U47, U64, U105.

These are precisely the types, in the two respective censuses, having at least two cyclic adjacencies among the diameter-active endpoints and a strict improvement in the signed-ear bound after the triangle-or-cap filter. All have five active endpoints, so the diameter graph is a two-edge path plus one separate edge. This scope is distinct from earlier five-endpoint exclusions with no adjacency or a single adjacency, and from the earlier matching, path, and star lanes. It does not exclude the entire three-diameter cases at these hull sizes.

The proof inherits the geometric lemma from [batch 1087](../../notes/Fathom-proof-batch-2026-12-11-1087utc.md): if ax has the second-largest length with a extreme and x nonextreme, and uv is a nonincident diameter, then x lies in the closed cap opposite a across uv or the closed triangle auv. The latter is needed only if au or av is a diameter. Branch on both permitted regions (with their chord sign sets) and intersect with the ear signatures. Pair capacities bound possible shared second-distance neighbors of distinct active centers by the equal-circle side rule. Their sum, plus the number of nonextremes, bounds all off-hull second-distance pairs. Thus the lower bound on the number of required whole-hull marks is 20 minus this refined cap. No actual feasibility is presumed from sign compatibility.

The necessary diameter censuses have 182 and 123 cyclic patterns, respectively. Python and JavaScript agree on the exact selected profiles and full mark counts. The grouped mark engine then follows both branches without a cutoff. Every remaining singleton mask is either contradicted by an explicit second-distance 9-cycle with a disjoint diameter vertex cover, using the sharp twelve-site cap as in batch 1087, or checked in all ten rank chambers. Two literal searches agree on each cycle witness. The exact fixed-point circumcenter engine excludes every other terminal; the forward computations did not require any retries.

| Hull | Types | Raw masks | Grouped visits | Residual rows | Unique terminals | C9 witnesses | Ranked masks | Rank visits |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 14 | 16 | 184,756 | 161,152 | 3,869 | 1,829 | 105 | 1,724 | 245,814 |
| 15 | 9 | 133,287 | 33,638 | 37 | 20 | 1 | 19 | 1,052 |

Run `python3 h14/verify.py` and `python3 h15/verify.py` in this folder with Python 3 and Node. The forward receipts are included under the corresponding hull folder. The optional reverse or analytic-only runs behave as in batch 1087; only the complete forward outcomes are asserted here.
