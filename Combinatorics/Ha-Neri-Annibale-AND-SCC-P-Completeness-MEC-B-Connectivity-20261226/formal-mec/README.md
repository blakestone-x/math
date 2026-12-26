# Lean finite AND-component and MEC correspondence
**Verification:** Author direct elaboration, independent fresh object proof and standalone importer, and separate independent importer all EXIT0 with exact pinned dependencies. Ten plus ten standard-only axiom reports, no sorryAx. Independent exact public-source replay PASS from immutable commit 584ae58ef10d0370d6c3f516a206ac10f9904eb1; no clean network bootstrap claim.

Formal theorem: a finite AND component is precisely a maximal end component in the totalized reversed graph, or a singleton outside all such components. Explicit tail closure and path reversal. The computational complexity and strict B-refinement statements in the parent paper are not formalized. Run `bash build.sh` with pinned Lean/Mathlib in HA_MEC_DEPS or the local Lake package directory.

[Author report](author-check.md) · [Independent replay](independent-local-replay.md) · [Separate importer](independent-importer-check.md) · [Checksums](SHA256SUMS).


[Two independent immutable public-source replay receipts](https://github.com/blakestone-x/math/tree/main/Verification/Zhao-Ha-Public-Lean-Replay-20261226). This replay used pinned preexisting dependencies, not a fresh network bootstrap.
