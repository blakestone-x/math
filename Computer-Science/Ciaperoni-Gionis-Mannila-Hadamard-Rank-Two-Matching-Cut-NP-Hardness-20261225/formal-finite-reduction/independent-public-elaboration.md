# Independent public-source exact Lean direct elaboration

25 December 2026. PASS. Independently fetched all 10 files from immutable public GitHub commit 925fdcd822307367676371779832b2d194aa1285, folder Computer-Science/Ciaperoni-Gionis-Mannila-Hadamard-Rank-Two-Matching-Cut-NP-Hardness-20261225/formal-finite-reduction. For each UTF-8 byte string I independently computed SHA1 of its Git blob representation and SHA256; all 10 Git blob SHA1s match connector-provided immutable blob IDs, and all 9 SHA256SUMS entries match exact bytes.

| File | bytes | Git blob SHA1 | SHA256 |
|---|---:|---|---|
| HadamardCut.lean | 32894 | c44a8dad8cf980fe86b39a6a52aabfee0350a92d | 9740878f5e4eee8da01daf2cdddb75e68dc6b68cc98c08794ec58620f7b9f505 |
| Check.lean | 868 | e390e2a4388e88015419c2f27d0637e686f940d4 | 736b394f58c9951dbbcc856a463c162dc7cf410d6ab200663267bb88651970c3 |
| build.sh | 1636 | 581622ea2f5a576cf9358fffc798f741ec01a12d | 97cdc2d63ca2bde710113201406dfb682b87a9d54ba3cc756490997ce158a8e6 |
| lean-toolchain | 29 | 2210cba4ff1d0d6de554d9ae30e6beec4639726a | 1098ca8368e0db12138f33b070187e1f6527984ae0451a587b20e3e661f96a76 |
| lakefile.lean | 241 | 1d12a9cd9953233776d743fded40cf41f794bc13 | b529a8eaad1860bacf2eac9a074898ef3d62ee4dcf6b3bc3b311eaf75d669469 |
| lake-manifest.json | 3186 | 5cf08ed2c334eff109196aa555778ca5b1b44ffe | 81da166f668f55ae71dbc21eaecc1e533aaec9cb0f6e1d8f89147ccfdf0719f0 |
| SHA256SUMS | 732 | f9d2a63197e41054059ec5668913f10cec4810e0 | f891b4ad74e2ea5753d4e195411af78be571b4a4a15a217d240359dd1132d722 |
| README.md | 1030 | 4fd5cc3d3a82b4f190f19e5bf97d93b0a2762357 | 6c26941c5c678f7fe93e18cd0d31c48f5bf167890de7162e5dd8113d2ccb2790 |
| author-check.md | 7535 | d9829329fc68a44fee1027c77dcf02bc0733c193 | 1e3e9b0c3c54f7ad99fd16c8a30942ec7d837e9fb881c1eaa0c31b1e235a10e2 |
| independent-local-audit.md | 4208 | 69dbefb03d4e7d70a7de8d15917db37ab3fa32c0 | 75d7eb0546807cb6f9d7d86fa45c66c07512e99385f605005595b1b010afbbc0 |

All six source/build metadata hashes coincide with immutable original author notes. The direct public-source replay used the independently fetched 32,894-byte HadamardCut.lean string itself, passed without any alteration including final newline via printf %s to pinned Lean -j1 --stdin. Working directory was an unrelated temporary directory; LEAN_PATH consisted solely of dependency build-library directories, with no Hadamard source-object directory. The compiler was officially pinned Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a, and all nine dependency checkout HEADs were independently rechecked exact against build.sh and manifest (Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2; eight additional exact pinned commits). No author proof object was imported. The actual invocation exited 0 and emitted exactly 21 axiom reports over:

pure_sum_line, first_line_card, second_line_card, independent_pure_matchingCut, rank_factor, dual_identity_features, target_rank_two_sound, cut_product_embedding, cut_binary_features, target_rank_two_iff, hadamard_rank_le, target_rank_exact, saturated_ranks, target_exact_ranks_iff, gram_rank_exact, gram_rank_two_sound, cut_binary_gram, gram_binary_iff, target_isBinary, gram_small_entries, cut_binary_rect.

Every report listed exclusively [propext, Classical.choice, Quot.sound]. No sorryAx, additional axiom or compilation error. This is an independent exact immutable public-source proof-module re-elaboration and kernel check from source. The subagent's read-only permission does not support emitting a fresh .olean or standalone importer from that new object, so this receipt deliberately does not assert the full fresh public wrapper plus importer; that separate director-run clean wrapper remains required. The previously verified local independent importer used the hashed author object, not this direct public invocation. No claim of rebuilding Mathlib dependencies from zero or external human review. The formally checked scope is actual rank-two finite reduction and binary Gram witnesses; classical NP-completeness and complexity translation remain prose.
