# Independent local Hadamard rank-two finite reduction audit

25 December 2026. PASS for the exact formal source and actual finite theorem propositions; not an independent public-source clean build. All six frozen note texts and author receipt independently SHA-256 hashed in Python, all match manifest and local original sources exactly.

| File | bytes | SHA256 |
|---|---:|---|
| HadamardCut.lean | 32894 | 9740878f5e4eee8da01daf2cdddb75e68dc6b68cc98c08794ec58620f7b9f505 |
| Check.lean | 868 | 736b394f58c9951dbbcc856a463c162dc7cf410d6ab200663267bb88651970c3 |
| build.sh | 1636 | 97cdc2d63ca2bde710113201406dfb682b87a9d54ba3cc756490997ce158a8e6 |
| lean-toolchain | 29 | 1098ca8368e0db12138f33b070187e1f6527984ae0451a587b20e3e661f96a76 |
| lakefile.lean | 241 | b529a8eaad1860bacf2eac9a074898ef3d62ee4dcf6b3bc3b311eaf75d669469 |
| lake-manifest.json | 3186 | 81da166f668f55ae71dbc21eaecc1e533aaec9cb0f6e1d8f89147ccfdf0719f0 |
| Author receipt | 7624 | 0f0d6d849f8b88e632755f396fddff47374661cf020ba27d0cd4f82730395dbc |

Independently inspected the actual installed Lean binary, v4.30.0-rc1, official commit 714601baf118066cbf3f282361339c6d06665b2a, and all nine dependency checkout HEADs against the frozen wrapper: each exact. Preserved author proof object hash 7636613e056a48965c486a8fdfd2467ca3d5696725cccda3cfbc2160fe319dfc and its input sources match. Author logs contain 21 proof-module plus 10 importer reports, each solely [propext, Classical.choice, Quot.sound].

Independent direct execution: with the checked dependency libraries only on LEAN_PATH (no author proof-object directory), Lean -j1 --root=source HadamardCut.lean exited 0, re-elaborating the exact 32,894-byte source and printing all 21 standard-only axiom reports. A second invocation of the exact Check.lean against the preserved, hashed author-built object exited 0 and printed all ten actual theorem signatures and standard-only reports. This latter invocation imports the prior author object, not a newly emitted independent object. Read-only filesystem permission prevented fresh object build and clean Lake bootstrap testing. Public-source replay remains pending publication.

Mathematical scope audit: the actual SimpleGraph MatchingCut proposition requires both sides nonempty and at most one adjacent opposite-side neighbor per vertex. The exact rectangular target uses the full 2k identity rows and supplied adjacency edge sums, with graph-vertex injection and cardinality k+1. The rank reduction uses genuine Matrix.rank, arbitrary Field, padded column-space factorization, dual basis pairing, and an elementary pure-sum minor identity. The cross-edge matching follows from independence and the dimension-two shared second-line restriction. Conversely the matching aligns side-label injections by a permutation and extends to the full product basis, giving actual binary factors. Rank-product inequality and identity saturation force exact positive target ranks. For Gram targets the identity-coordinate column restriction is literal, and the yes witness uses binary X,U and genuine matrix ranks of XX^T, UU^T. These formal declarations establish the finite reduction and exact factorization equivalences; NP-hardness theorem of Chvátal, polynomial encoding, CP/PSD terminology outside the explicit real binary Gram witness, and general rank/classification beyond the canonical rank-two case remain prose.

Reproducibility limitation: the manifest has inherited root package metadata name "wwy-certificate", while lakefile names "hadamard-cut-certificate". The author wrapper does not read that field; it independently validates the exact compiler commit and all nine dependency HEADs and compiles from an explicit LEAN_PATH. Thus this mismatch has no effect on the pinned wrapper against already-prepared dependencies, including the independently executed invocations above. Clean Lake bootstrap with that manifest unchanged was not tested under read-only filesystem permissions. Preserve the frozen author lockfile unchanged and disclose bootstrap limitation rather than claim public clean replay.

No external peer review, independent proof-object kernel replay, or public-source clean build claimed by this audit.
