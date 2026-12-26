# Machine-checked block-polynomial shattering bound and exact degree-three VC constant

**Status:** actual Lean 4.30.0-rc1 fresh module builds against nine pinned Mathlib dependencies and standalone importer checks. No placeholders or extra axioms in the reported theorems. This formalizes Section 2 equation (1) in the matrix-target reconstruction manuscript at commit 66188856, and strengthens its numerical bound.

For arbitrary fields, arbitrary domains, finite variable and block index sets, and blocks of polynomial tests of total degree at most D, shattering t blocks in V variables implies 2^t ≤ choose(V+Dt,V). For D≤3 and V>0 the checked rational bound gives t<6V (hence t<8V). No claim of novelty for the underlying zero-pattern bound. No formalization of the matrix encodings, random sampling, group reconstruction probability, or runtime in this packet.

Use `bash build.sh` with Lean 4.30.0-rc1 and the dependency pins in the script, setting BIST_BLOCK_VC_NUMERIC_DEPS to the pinned packages directory if needed. The dependencies must already be built. The script creates fresh proof objects; it does not bootstrap mathlib.

[Binomial bound](BISTBlockVC.lean) · [Numeric bound](BISTBlockVCNumeric.lean) · [Check](Check.lean) · [Proof scope audit](scope-audit.md) · [Reproduction](build.sh).
