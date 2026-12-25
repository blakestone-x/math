# Lean formal component: even-sign rigidity

**Status:** Author-local source build and fresh-object wrapper plus standalone import EXIT0; all source and importer axiom reports standard. Independent clean public-source replay PASS: exact public source fetched into a new directory, all hashes checked, existing pinned dependency cache and fresh proof objects, wrapper and standalone importer EXIT0 (20 standard axiom reports). This is the actual even-sign rigidity lemma under the stated spectator spectral assumptions, not the full divisibility hardness theorem.

- [Actual Lean source](DSEvenSign.lean)
- [Standalone importer](Check.lean)
- [Pinned build](build.sh) · [Toolchain](lean-toolchain) · [Dependency manifest](lake-manifest.json)
- [Exact compiler receipt and proposition](author-check.md)
- [Independent public-source replay](independent-public-replay.md)

Use pinned dependency revisions, fetch the Mathlib cache, then `bash build.sh`. The wrapper uses a fresh proof object directory.
