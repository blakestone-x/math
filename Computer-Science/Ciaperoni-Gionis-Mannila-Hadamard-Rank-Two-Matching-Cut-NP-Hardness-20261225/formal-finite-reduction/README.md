# Lean finite rank-two Hadamard reduction

**Verification:** independently fetched exact public source, all 10 Git hashes and 9 manifest hashes verified; fresh proof object and standalone importer EXIT0 (21+10 standard axioms reports, author object identical). Separate direct public-source elaboration PASS. Pinned pre-existing dependency caches verified; clean network bootstrap untested. [Independent public replay](independent-public-replay.md) · [Direct public elaboration](independent-public-elaboration.md). Complexity translation and Chvátal NP-completeness are cited prose, not formalized. See [prior research correction](../PRIOR-ART.md).

Actual statements: `target_exact_ranks_iff`, `cut_binary_rect`, `gram_rank_two_sound`, `cut_binary_gram`, `gram_binary_iff`. The exact source covers arbitrary-field rectangular rank-two matching-cut equivalence and binary Gram construction. Use `bash build.sh` with pinned dependencies and compiler as described in [author receipt](author-check.md). The lockfile root package name differs from the lakefile; exact pinned dependency checks are unaffected in the explicit wrapper, clean Lake bootstrap is untested.

[Independent local audit](independent-local-audit.md) · [Checksums](SHA256SUMS)
