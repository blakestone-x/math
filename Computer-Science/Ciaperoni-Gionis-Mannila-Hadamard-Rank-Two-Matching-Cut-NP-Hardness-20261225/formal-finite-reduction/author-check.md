# Full finite rank-two Hadamard Matching Cut reduction — actual Lean author build and independent-import receipt

Actual pinned fresh author wrapper EXIT0, 25 December 2026. Not yet an independent public-source replay. No sorry, admit, replacement axiom or numerical assumption. The proof module reported 21 and standalone importer reported 10 declarations, all dependent solely on standard [propext, Classical.choice, Quot.sound]. This is a kernel-check of the exact finite reduction, not a formal proof of Chvátal's NP-completeness theorem or complexity-language encoding.

Reviewed source manuscript: 25,610 bytes SHA256 9927f6c6372d96c8cc0e1b11e34d5a2e12887fed93aaa52f11e5de9dc7a04a7e (Ciaperoni–Gionis–Mannila Hadamard rank-two matching cut, reviewed v2). Exact correspondence to mathematical Theorems 1–2; classical tensor representation and matching cut source are credited in prose.

## Immutable author-source files

All six notes have prefix Ciaperoni-Gionis-Mannila-Hadamard-Rank2-Matching-Cut-Full-Finite-Reduction-Lean- and suffix -20261225. Strip prefix and suffix for public build basenames:

* HadamardCut.lean — 32894 bytes — SHA256 9740878f5e4eee8da01daf2cdddb75e68dc6b68cc98c08794ec58620f7b9f505
* Check.lean — 868 bytes — SHA256 736b394f58c9951dbbcc856a463c162dc7cf410d6ab200663267bb88651970c3
* build.sh — 1636 bytes — SHA256 97cdc2d63ca2bde710113201406dfb682b87a9d54ba3cc756490997ce158a8e6
* lean-toolchain — 29 bytes — SHA256 1098ca8368e0db12138f33b070187e1f6527984ae0451a587b20e3e661f96a76
* lakefile.lean — 241 bytes — SHA256 b529a8eaad1860bacf2eac9a074898ef3d62ee4dcf6b3bc3b311eaf75d669469
* lake-manifest.json — 3186 bytes — SHA256 81da166f668f55ae71dbc21eaecc1e533aaec9cb0f6e1d8f89147ccfdf0719f0

Lean 4.30.0-rc1, official binary x86_64-unknown-linux-gnu commit 714601baf118066cbf3f282361339c6d06665b2a. Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2; exact additional package pins are checked by wrapper. Actual local source folder hadamard-r4; fresh object directory fresh build directory; proof object SHA256 7636613e056a48965c486a8fdfd2467ca3d5696725cccda3cfbc2160fe319dfc. Author build used:

    cd hadamard-r4
    ROOT=/path/to/pinned-dependencies
    HADAMARD_CUT_DEPS="$ROOT/simplex-pegden-cold/.lake/packages" \
      LEAN_BIN="$ROOT/lean-4.30.0-rc1-linux/bin/lean" ./build.sh

Wrapper confirmed exact pinned commits for nine packages, stages fresh proof and Check sources and builds one process with -j1 --root and explicit LEAN_PATH, then actually elaborates standalone Check.lean importing the newly built object. Exit code zero, final stdout PASS proof module and standalone importer. The declaration outputs in both logs all standard trio, no sorryAx. A future independent public replay should use the immutable published files and a fresh object directory; default cache path from the checked manifest/lakefile is .lake/packages. Create/cache dependencies via the pinned toolchain and Lake as needed, then use wrapper unchanged.

## Actual finite theorem propositions and mapping

Uses real Mathlib SimpleGraph, Matrix.rank over an arbitrary field F, finite vertex and edge types, and explicit graph endpoint maps u,t with adjacency coverage and validity. The supplied injection v : V ↪ (Fin 2 × Fin k) identifies vertices among the full identity block coordinates, with Fintype.card V=k+1. This is exactly source N=k+1 and 2k columns; graph edges may be listed in either orientation (duplicate rows permitted and irrelevant). In the source N≥3 and k=N−1 positive; any canonical such graph has the required injection since N≤2k.

* MatchingCut G: there exists a nonempty vertex subset with nonempty complement, each vertex has at most one neighbor across it. This is literal graph matching-cut property, not a numerical surrogate.
* target v u t: rows indexed by (Fin 2 × Fin k) ⊕ E, columns by Fin 2 × Fin k, top full indicator identity, each edge row sum of the two distinct coordinate unit rows.
* pure_sum_line: over any field, pure vector sum that is again pure, with all four nonzero constituents, forces equality up to nonzero scaling of one constituent line. Exact 2×2 minor product proof, no characteristic assumptions.
* first_line_card, second_line_card, independent_pure_matchingCut: dimension of independent pure tensors restricted to a constituent line; k+1 independent vertices in Fib2×k imply two first-line classes; any cross edge shares second line, classes at most two; genuine matching cut.
* rank_factor: actual rank-bounded field matrix has padded bilinear rank features on Fin k, built from Mathlib column-space basis; pure_pairing proves rank-product feature identity.
* dual_identity_features: exact finite bilinear matrix dual-basis identity gives independent row family and injective pairing with column features, derived from square matrix mutual inverse.
* target_rank_two_sound: actual D,A as Mathlib matrices of ranks≤2,k whose elementwise product equals target imply matching cut, not merely a statement conditional on custom tensor certificate. Proof uses actual rank_factor, dual identity and pure edge-sum equality.
* cut_product_embedding: independent label embeddings on two sides and matching-cross edge injectivity induce a matching pair of injections into Fin k, extended by a permutation; graph vertices inject into product basis so adjacent ones share one coordinate. cut_binary_features extends vertex mapping to a permutation of entire 2k product basis; exact binary constituent vectors for all rows and edge sums.
* target_rank_two_iff: MatchingCut G iff exists actual matrix factors of rank≤2,k with exact elementwise product target.
* hadamard_rank_le, target_rank_exact, saturated_ranks, target_exact_ranks_iff: actual general rank-product inequality, rank target=2k, forced exact ranks, and full exact-rank equivalence.
* cut_binary_rect: each yes-instance has binary (0/1-valued) rectangular factor matrices, exact ranks2,k and exact product.
* gramTarget: target × targetᵀ literal square Gram construction. gram_rank_exact proves actual rank2k. gram_rank_two_sound restricts unrestricted bounded square factorization to first 2k columns, recovering target and matching cut.
* cut_binary_gram: if matching cut, exists actual X with two columns and U with k columns, each 0/1-valued, such that actual Gram ranks (X Xᵀ).rank=2 and (U Uᵀ).rank=k and exact entrywise product equals Gram target. Specializing F=ℝ gives nonnegative Gram factors, hence real CP and PSD by their defining elementary properties. F generic also includes field-independent algebra and complex unrestricted factors.
* gram_binary_iff: arbitrary bounded square Hadamard decomposition iff existence of literal binary Gram factors with those exact Gram ranks. Together with gram_rank_two_sound and cut_binary_gram yields source Theorem2.
* target_isBinary and gram_small_entries show actual input entries respectively 0,1 and 0,1,2 (interpreted in F), assuming edge endpoints distinct, automatically from graph adjacency. Target supplies its own binary Gram factor H.

Unformalized scope: classical NP-hardness of Matching Cut, external reduction-size complexity and complexity classes, ranking/certificate storage conventions, CP/PSD terminology beyond explicit real binary Gram witness, and separate rank-one exact boundary formula. No new novelty claim from Lean checking. The complete finite iff reduction itself is machine-checked. No independent public-source label until another worker performs replay.
