# Lean finite rank-two Hadamard reduction

**Verification:** author fresh proof and standalone importer passed (21+10 standard axioms reports); separate independent local exact source re-elaboration passed plus importer checked author's hashed object. Independent clean public replay still pending. Complexity translation and Chvátal NP-completeness are cited prose, not formalized. See [prior research correction](../PRIOR-ART.md).

Actual statements: `target_exact_ranks_iff`, `cut_binary_rect`, `gram_rank_two_sound`, `cut_binary_gram`, `gram_binary_iff`. The exact source covers arbitrary-field rectangular rank-two matching-cut equivalence and binary Gram construction. Use `bash build.sh` with pinned dependencies and compiler as described in [author receipt](author-check.md). The lockfile root package name differs from the lakefile; exact pinned dependency checks are unaffected in the explicit wrapper, clean Lake bootstrap is untested.

[Independent local audit](independent-local-audit.md) · [Checksums](SHA256SUMS)
