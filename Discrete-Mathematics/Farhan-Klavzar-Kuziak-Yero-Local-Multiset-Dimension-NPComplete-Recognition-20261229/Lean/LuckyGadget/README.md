# Lean: exact binary lucky labeling gadget equivalence

25 actual declarations: literal Boolean finite graph adjacency, symmetry/irreflexivity, 9n+7 vertices, exact selected-neighbor sums, all edge signature comparisons, forced pair choices and resolving-signature existence iff binary lucky labeling for simple source graph n≥2. Ordinary shortest-path histogram identity, graph-class restrictions (diameter and twin properties) and NP/coNP complexity implication remain audited prose.

Fresh pinned replay using Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a and Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Proof and importer exit0, 50 standard-or-fewer reports, no warnings/new axioms/admissions. Not a clean public CI or full complexity formalization. [Source](Full.lean) · [Importer](Check.lean) · [Build](build.sh) · [Replay log](replay.log). Set LEAN_DEPS and LEAN_BIN to exact pinned directories; run bash build.sh.
