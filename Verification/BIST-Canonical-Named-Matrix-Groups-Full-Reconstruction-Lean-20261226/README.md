# Canonical named Mathlib matrix groups: end-to-end full group recovery

**Status:** ten actual Lean modules freshly built with pinned Lean 4.30.0-rc1 and nine built dependency packages; separate actual frozen importer and independent mathematical scope audit passed. Checked declarations use only standard axioms.

Actual Mathlib GL, SL, PGL=GL/center, PSL=SL/center over finite fields, canonical ordinary and projective representations with exact quotient/scalar equivalences, subgroups and heterogeneous faithful subgroup-product embeddings. For group order n≥36, finite family L≤2^ℓ, m=2560(6nD²+n+ℓ) iid uniform ordered-pair queries yield full abstract group recovery for named self or injective product hypothesis with exact sufficient-event failure fraction≤2^(1−n). Full Hom/Epi and universal residual recovery linked. Noncomputable mathematical result, no executable algorithmic complexity claim, arbitrary group iso or cyclic-target hybrid.

Use `bash build.sh` with Lean 4.30.0-rc1 and the pinned built packages (BIST_NAMED_GROUPS_DEPS). The wrapper builds all ten fresh local module objects and runs Check.lean, not a full dependency bootstrap.

[Canonical theorem](BISTNamedGroups.lean) · [Scope audit](scope-audit.md) · [Independent importer](independent-importer.md) · [Build](build.sh) · [Represented-target theorem](../BIST-Represented-Group-End-To-End-Probability-Lean-20261226/README.md)
